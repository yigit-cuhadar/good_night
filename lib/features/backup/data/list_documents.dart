import 'package:cloud_firestore/cloud_firestore.dart';

/// Every document at [path], by [fromMap]: the server's, or a throw, when
/// [fromServer]; otherwise, offline, those the device's cache holds.
Future<List<T>> listDocuments<T>(
  FirebaseFirestore firestore,
  String path,
  T Function(String id, Map<String, dynamic> data) fromMap, {
  required bool fromServer,
}) async {
  final snapshot = await firestore
      .collection(path)
      .get(
        GetOptions(source: fromServer ? Source.server : Source.serverAndCache),
      );
  return [for (final doc in snapshot.docs) fromMap(doc.id, doc.data())];
}
