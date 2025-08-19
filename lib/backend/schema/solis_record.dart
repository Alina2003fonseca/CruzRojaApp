import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SolisRecord extends FirestoreRecord {
  SolisRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user_id" field.
  DocumentReference? _userId;
  DocumentReference? get userId => _userId;
  bool hasUserId() => _userId != null;

  // "ubi" field.
  String? _ubi;
  String get ubi => _ubi ?? '';
  bool hasUbi() => _ubi != null;

  // "obs" field.
  String? _obs;
  String get obs => _obs ?? '';
  bool hasObs() => _obs != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  bool hasPhone() => _phone != null;

  void _initializeFields() {
    _userId = snapshotData['user_id'] as DocumentReference?;
    _ubi = snapshotData['ubi'] as String?;
    _obs = snapshotData['obs'] as String?;
    _phone = snapshotData['phone'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('solis');

  static Stream<SolisRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SolisRecord.fromSnapshot(s));

  static Future<SolisRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SolisRecord.fromSnapshot(s));

  static SolisRecord fromSnapshot(DocumentSnapshot snapshot) => SolisRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SolisRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SolisRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SolisRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SolisRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSolisRecordData({
  DocumentReference? userId,
  String? ubi,
  String? obs,
  String? phone,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user_id': userId,
      'ubi': ubi,
      'obs': obs,
      'phone': phone,
    }.withoutNulls,
  );

  return firestoreData;
}

class SolisRecordDocumentEquality implements Equality<SolisRecord> {
  const SolisRecordDocumentEquality();

  @override
  bool equals(SolisRecord? e1, SolisRecord? e2) {
    return e1?.userId == e2?.userId &&
        e1?.ubi == e2?.ubi &&
        e1?.obs == e2?.obs &&
        e1?.phone == e2?.phone;
  }

  @override
  int hash(SolisRecord? e) =>
      const ListEquality().hash([e?.userId, e?.ubi, e?.obs, e?.phone]);

  @override
  bool isValidKey(Object? o) => o is SolisRecord;
}
