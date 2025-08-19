import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RolesRecord extends FirestoreRecord {
  RolesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "IdRol" field.
  String? _idRol;
  String get idRol => _idRol ?? '';
  bool hasIdRol() => _idRol != null;

  // "NombreRol" field.
  String? _nombreRol;
  String get nombreRol => _nombreRol ?? '';
  bool hasNombreRol() => _nombreRol != null;

  void _initializeFields() {
    _idRol = snapshotData['IdRol'] as String?;
    _nombreRol = snapshotData['NombreRol'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('roles');

  static Stream<RolesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RolesRecord.fromSnapshot(s));

  static Future<RolesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RolesRecord.fromSnapshot(s));

  static RolesRecord fromSnapshot(DocumentSnapshot snapshot) => RolesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RolesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RolesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RolesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RolesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRolesRecordData({
  String? idRol,
  String? nombreRol,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'IdRol': idRol,
      'NombreRol': nombreRol,
    }.withoutNulls,
  );

  return firestoreData;
}

class RolesRecordDocumentEquality implements Equality<RolesRecord> {
  const RolesRecordDocumentEquality();

  @override
  bool equals(RolesRecord? e1, RolesRecord? e2) {
    return e1?.idRol == e2?.idRol && e1?.nombreRol == e2?.nombreRol;
  }

  @override
  int hash(RolesRecord? e) =>
      const ListEquality().hash([e?.idRol, e?.nombreRol]);

  @override
  bool isValidKey(Object? o) => o is RolesRecord;
}
