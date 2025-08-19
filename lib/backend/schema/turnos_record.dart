import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TurnosRecord extends FirestoreRecord {
  TurnosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Rol" field.
  String? _rol;
  String get rol => _rol ?? '';
  bool hasRol() => _rol != null;

  // "Base" field.
  String? _base;
  String get base => _base ?? '';
  bool hasBase() => _base != null;

  // "hora_inicio" field.
  DateTime? _horaInicio;
  DateTime? get horaInicio => _horaInicio;
  bool hasHoraInicio() => _horaInicio != null;

  // "hora_fin" field.
  DateTime? _horaFin;
  DateTime? get horaFin => _horaFin;
  bool hasHoraFin() => _horaFin != null;

  // "activo" field.
  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  // "Empleado" field.
  String? _empleado;
  String get empleado => _empleado ?? '';
  bool hasEmpleado() => _empleado != null;

  void _initializeFields() {
    _rol = snapshotData['Rol'] as String?;
    _base = snapshotData['Base'] as String?;
    _horaInicio = snapshotData['hora_inicio'] as DateTime?;
    _horaFin = snapshotData['hora_fin'] as DateTime?;
    _activo = snapshotData['activo'] as bool?;
    _empleado = snapshotData['Empleado'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('turnos');

  static Stream<TurnosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TurnosRecord.fromSnapshot(s));

  static Future<TurnosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TurnosRecord.fromSnapshot(s));

  static TurnosRecord fromSnapshot(DocumentSnapshot snapshot) => TurnosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TurnosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TurnosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TurnosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TurnosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTurnosRecordData({
  String? rol,
  String? base,
  DateTime? horaInicio,
  DateTime? horaFin,
  bool? activo,
  String? empleado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Rol': rol,
      'Base': base,
      'hora_inicio': horaInicio,
      'hora_fin': horaFin,
      'activo': activo,
      'Empleado': empleado,
    }.withoutNulls,
  );

  return firestoreData;
}

class TurnosRecordDocumentEquality implements Equality<TurnosRecord> {
  const TurnosRecordDocumentEquality();

  @override
  bool equals(TurnosRecord? e1, TurnosRecord? e2) {
    return e1?.rol == e2?.rol &&
        e1?.base == e2?.base &&
        e1?.horaInicio == e2?.horaInicio &&
        e1?.horaFin == e2?.horaFin &&
        e1?.activo == e2?.activo &&
        e1?.empleado == e2?.empleado;
  }

  @override
  int hash(TurnosRecord? e) => const ListEquality().hash(
      [e?.rol, e?.base, e?.horaInicio, e?.horaFin, e?.activo, e?.empleado]);

  @override
  bool isValidKey(Object? o) => o is TurnosRecord;
}
