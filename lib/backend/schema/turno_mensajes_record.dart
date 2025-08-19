import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TurnoMensajesRecord extends FirestoreRecord {
  TurnoMensajesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "texto" field.
  String? _texto;
  String get texto => _texto ?? '';
  bool hasTexto() => _texto != null;

  // "autorUid" field.
  String? _autorUid;
  String get autorUid => _autorUid ?? '';
  bool hasAutorUid() => _autorUid != null;

  // "autorNombre" field.
  String? _autorNombre;
  String get autorNombre => _autorNombre ?? '';
  bool hasAutorNombre() => _autorNombre != null;

  // "turnoId" field.
  String? _turnoId;
  String get turnoId => _turnoId ?? '';
  bool hasTurnoId() => _turnoId != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _texto = snapshotData['texto'] as String?;
    _autorUid = snapshotData['autorUid'] as String?;
    _autorNombre = snapshotData['autorNombre'] as String?;
    _turnoId = snapshotData['turnoId'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('turno_mensajes');

  static Stream<TurnoMensajesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TurnoMensajesRecord.fromSnapshot(s));

  static Future<TurnoMensajesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TurnoMensajesRecord.fromSnapshot(s));

  static TurnoMensajesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TurnoMensajesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TurnoMensajesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TurnoMensajesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TurnoMensajesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TurnoMensajesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTurnoMensajesRecordData({
  String? texto,
  String? autorUid,
  String? autorNombre,
  String? turnoId,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'texto': texto,
      'autorUid': autorUid,
      'autorNombre': autorNombre,
      'turnoId': turnoId,
      'createdAt': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class TurnoMensajesRecordDocumentEquality
    implements Equality<TurnoMensajesRecord> {
  const TurnoMensajesRecordDocumentEquality();

  @override
  bool equals(TurnoMensajesRecord? e1, TurnoMensajesRecord? e2) {
    return e1?.texto == e2?.texto &&
        e1?.autorUid == e2?.autorUid &&
        e1?.autorNombre == e2?.autorNombre &&
        e1?.turnoId == e2?.turnoId &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(TurnoMensajesRecord? e) => const ListEquality()
      .hash([e?.texto, e?.autorUid, e?.autorNombre, e?.turnoId, e?.createdAt]);

  @override
  bool isValidKey(Object? o) => o is TurnoMensajesRecord;
}
