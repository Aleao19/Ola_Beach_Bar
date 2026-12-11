import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ResenasRecord extends FirestoreRecord {
  ResenasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "comentario" field.
  String? _comentario;
  String get comentario => _comentario ?? '';
  bool hasComentario() => _comentario != null;

  // "calificacion" field.
  int? _calificacion;
  int get calificacion => _calificacion ?? 0;
  bool hasCalificacion() => _calificacion != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "usuarioRef" field.
  DocumentReference? _usuarioRef;
  DocumentReference? get usuarioRef => _usuarioRef;
  bool hasUsuarioRef() => _usuarioRef != null;

  // "habitacionRef" field.
  DocumentReference? _habitacionRef;
  DocumentReference? get habitacionRef => _habitacionRef;
  bool hasHabitacionRef() => _habitacionRef != null;

  void _initializeFields() {
    _comentario = snapshotData['comentario'] as String?;
    _calificacion = castToType<int>(snapshotData['calificacion']);
    _fecha = snapshotData['fecha'] as DateTime?;
    _usuarioRef = snapshotData['usuarioRef'] as DocumentReference?;
    _habitacionRef = snapshotData['habitacionRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('resenas');

  static Stream<ResenasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ResenasRecord.fromSnapshot(s));

  static Future<ResenasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ResenasRecord.fromSnapshot(s));

  static ResenasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ResenasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ResenasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ResenasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ResenasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ResenasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createResenasRecordData({
  String? comentario,
  int? calificacion,
  DateTime? fecha,
  DocumentReference? usuarioRef,
  DocumentReference? habitacionRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'comentario': comentario,
      'calificacion': calificacion,
      'fecha': fecha,
      'usuarioRef': usuarioRef,
      'habitacionRef': habitacionRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class ResenasRecordDocumentEquality implements Equality<ResenasRecord> {
  const ResenasRecordDocumentEquality();

  @override
  bool equals(ResenasRecord? e1, ResenasRecord? e2) {
    return e1?.comentario == e2?.comentario &&
        e1?.calificacion == e2?.calificacion &&
        e1?.fecha == e2?.fecha &&
        e1?.usuarioRef == e2?.usuarioRef &&
        e1?.habitacionRef == e2?.habitacionRef;
  }

  @override
  int hash(ResenasRecord? e) => const ListEquality().hash([
        e?.comentario,
        e?.calificacion,
        e?.fecha,
        e?.usuarioRef,
        e?.habitacionRef
      ]);

  @override
  bool isValidKey(Object? o) => o is ResenasRecord;
}
