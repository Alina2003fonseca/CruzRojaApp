import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SolicitudesUnidadRecord extends FirestoreRecord {
  SolicitudesUnidadRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "solicitanteUid" field.
  String? _solicitanteUid;
  String get solicitanteUid => _solicitanteUid ?? '';
  bool hasSolicitanteUid() => _solicitanteUid != null;

  // "solicitanteNombre" field.
  String? _solicitanteNombre;
  String get solicitanteNombre => _solicitanteNombre ?? '';
  bool hasSolicitanteNombre() => _solicitanteNombre != null;

  // "telefono" field.
  String? _telefono;
  String get telefono => _telefono ?? '';
  bool hasTelefono() => _telefono != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "prioridad" field.
  String? _prioridad;
  String get prioridad => _prioridad ?? '';
  bool hasPrioridad() => _prioridad != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "updatedAt" field.
  DateTime? _updatedAt;
  DateTime? get updatedAt => _updatedAt;
  bool hasUpdatedAt() => _updatedAt != null;

  // "ubicacion" field.
  String? _ubicacion;
  String get ubicacion => _ubicacion ?? '';
  bool hasUbicacion() => _ubicacion != null;

  void _initializeFields() {
    _solicitanteUid = snapshotData['solicitanteUid'] as String?;
    _solicitanteNombre = snapshotData['solicitanteNombre'] as String?;
    _telefono = snapshotData['telefono'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _prioridad = snapshotData['prioridad'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _updatedAt = snapshotData['updatedAt'] as DateTime?;
    _ubicacion = snapshotData['ubicacion'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('solicitudes_unidad');

  static Stream<SolicitudesUnidadRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SolicitudesUnidadRecord.fromSnapshot(s));

  static Future<SolicitudesUnidadRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => SolicitudesUnidadRecord.fromSnapshot(s));

  static SolicitudesUnidadRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SolicitudesUnidadRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SolicitudesUnidadRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SolicitudesUnidadRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SolicitudesUnidadRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SolicitudesUnidadRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSolicitudesUnidadRecordData({
  String? solicitanteUid,
  String? solicitanteNombre,
  String? telefono,
  String? descripcion,
  String? prioridad,
  DateTime? createdAt,
  DateTime? updatedAt,
  String? ubicacion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'solicitanteUid': solicitanteUid,
      'solicitanteNombre': solicitanteNombre,
      'telefono': telefono,
      'descripcion': descripcion,
      'prioridad': prioridad,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'ubicacion': ubicacion,
    }.withoutNulls,
  );

  return firestoreData;
}

class SolicitudesUnidadRecordDocumentEquality
    implements Equality<SolicitudesUnidadRecord> {
  const SolicitudesUnidadRecordDocumentEquality();

  @override
  bool equals(SolicitudesUnidadRecord? e1, SolicitudesUnidadRecord? e2) {
    return e1?.solicitanteUid == e2?.solicitanteUid &&
        e1?.solicitanteNombre == e2?.solicitanteNombre &&
        e1?.telefono == e2?.telefono &&
        e1?.descripcion == e2?.descripcion &&
        e1?.prioridad == e2?.prioridad &&
        e1?.createdAt == e2?.createdAt &&
        e1?.updatedAt == e2?.updatedAt &&
        e1?.ubicacion == e2?.ubicacion;
  }

  @override
  int hash(SolicitudesUnidadRecord? e) => const ListEquality().hash([
        e?.solicitanteUid,
        e?.solicitanteNombre,
        e?.telefono,
        e?.descripcion,
        e?.prioridad,
        e?.createdAt,
        e?.updatedAt,
        e?.ubicacion
      ]);

  @override
  bool isValidKey(Object? o) => o is SolicitudesUnidadRecord;
}
