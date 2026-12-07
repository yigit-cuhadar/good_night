import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:good_night/features/tracked_night/data/drift_tonight_tags_repository.dart';

void main() {
  late AppDatabase db;
  late DriftTonightTagsRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = DriftTonightTagsRepository(db);
  });

  tearDown(() => db.close());

  test('none before anything is saved', () async {
    expect((await repository.get()).valueOrNull, isNull);
  });

  test('the last saved tags read back with their log', () async {
    await repository.save((log: 'a.log', tags: {NightTag.alcohol}));
    await repository.save((
      log: 'b.log',
      tags: {NightTag.nap, NightTag.stress},
    ));

    final saved = (await repository.get()).valueOrNull!;
    expect(saved.log, 'b.log');
    expect(saved.tags, {NightTag.stress, NightTag.nap});
  });

  test('a tag no longer known reads as not picked', () async {
    await db
        .into(db.settings)
        .insert(
          SettingsCompanion.insert(
            key: DriftTonightTagsRepository.key,
            value: '{"log":"a.log","tags":["alcohol","sauna"]}',
          ),
        );

    expect((await repository.get()).valueOrNull?.tags, {NightTag.alcohol});
  });
}
