import 'dart:ffi';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Moves this process to the time zone [name] ("Asia/Tokyo") until the
/// test ends, as `TZ=<name> flutter test` starts it there: every local
/// [DateTime] is then read on that clock.
void travelTo(String name) {
  _setZone(name);
  // Dart's own copy of the environment still says where it started.
  addTearDown(() => _setZone(Platform.environment['TZ']));
}

void _setZone(String? name) {
  final key = _cString('TZ');
  if (name == null) {
    _unsetenv(key);
  } else {
    final value = _cString(name);
    _setenv(key, value, 1);
    _free(value);
  }
  _free(key);
  _tzset();
}

Pointer<Uint8> _cString(String ascii) {
  final units = [...ascii.codeUnits, 0];
  return _malloc(units.length)..asTypedList(units.length).setAll(0, units);
}

final _libc = DynamicLibrary.process();

final _malloc = _libc
    .lookupFunction<
      Pointer<Uint8> Function(Size),
      Pointer<Uint8> Function(int)
    >('malloc');

final _free = _libc
    .lookupFunction<
      Void Function(Pointer<Uint8>),
      void Function(Pointer<Uint8>)
    >('free');

final _setenv = _libc
    .lookupFunction<
      Int Function(Pointer<Uint8>, Pointer<Uint8>, Int),
      int Function(Pointer<Uint8>, Pointer<Uint8>, int)
    >('setenv');

final _unsetenv = _libc
    .lookupFunction<Int Function(Pointer<Uint8>), int Function(Pointer<Uint8>)>(
      'unsetenv',
    );

final _tzset = _libc.lookupFunction<Void Function(), void Function()>('tzset');
