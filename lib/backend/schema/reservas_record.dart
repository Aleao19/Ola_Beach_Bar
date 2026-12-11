import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReservasRecord extends FirestoreRecord {
  ReservasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "codigoReserva" field.
  String? _codigoReserva;
  String get codigoReserva => _codigoReserva ?? '';
  bool hasCodigoReserva() => _codigoReserva != null;

  // "usuarioRef" field.
  DocumentReference? _usuarioRef;
  DocumentReference? get usuarioRef => _usuarioRef;
  bool hasUsuarioRef() => _usuarioRef != null;

  // "habitacionRef" field.
  DocumentReference? _habitacionRef;
  DocumentReference? get habitacionRef => _habitacionRef;
  bool hasHabitacionRef() => _habitacionRef != null;

  // "fechaLlegada" field.
  DateTime? _fechaLlegada;
  DateTime? get fechaLlegada => _fechaLlegada;
  bool hasFechaLlegada() => _fechaLlegada != null;

  // "fechaSalida" field.
  DateTime? _fechaSalida;
  DateTime? get fechaSalida => _fechaSalida;
  bool hasFechaSalida() => _fechaSalida != null;

  // "fechaCreacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "cantidadHuespedes" field.
  int? _cantidadHuespedes;
  int get cantidadHuespedes => _cantidadHuespedes ?? 0;
  bool hasCantidadHuespedes() => _cantidadHuespedes != null;

  // "cantidadNoches" field.
  int? _cantidadNoches;
  int get cantidadNoches => _cantidadNoches ?? 0;
  bool hasCantidadNoches() => _cantidadNoches != null;

  // "precioNoche" field.
  double? _precioNoche;
  double get precioNoche => _precioNoche ?? 0.0;
  bool hasPrecioNoche() => _precioNoche != null;

  // "subtotal" field.
  double? _subtotal;
  double get subtotal => _subtotal ?? 0.0;
  bool hasSubtotal() => _subtotal != null;

  // "descuento" field.
  double? _descuento;
  double get descuento => _descuento ?? 0.0;
  bool hasDescuento() => _descuento != null;

  // "totalExtras" field.
  double? _totalExtras;
  double get totalExtras => _totalExtras ?? 0.0;
  bool hasTotalExtras() => _totalExtras != null;

  // "total" field.
  double? _total;
  double get total => _total ?? 0.0;
  bool hasTotal() => _total != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "extras" field.
  List<DocumentReference>? _extras;
  List<DocumentReference> get extras => _extras ?? const [];
  bool hasExtras() => _extras != null;

  void _initializeFields() {
    _codigoReserva = snapshotData['codigoReserva'] as String?;
    _usuarioRef = snapshotData['usuarioRef'] as DocumentReference?;
    _habitacionRef = snapshotData['habitacionRef'] as DocumentReference?;
    _fechaLlegada = snapshotData['fechaLlegada'] as DateTime?;
    _fechaSalida = snapshotData['fechaSalida'] as DateTime?;
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
    _cantidadHuespedes = castToType<int>(snapshotData['cantidadHuespedes']);
    _cantidadNoches = castToType<int>(snapshotData['cantidadNoches']);
    _precioNoche = castToType<double>(snapshotData['precioNoche']);
    _subtotal = castToType<double>(snapshotData['subtotal']);
    _descuento = castToType<double>(snapshotData['descuento']);
    _totalExtras = castToType<double>(snapshotData['totalExtras']);
    _total = castToType<double>(snapshotData['total']);
    _estado = snapshotData['estado'] as String?;
    _extras = getDataList(snapshotData['extras']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reservas');

  static Stream<ReservasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReservasRecord.fromSnapshot(s));

  static Future<ReservasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReservasRecord.fromSnapshot(s));

  static ReservasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReservasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReservasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReservasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReservasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReservasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createReservasRecordData({
  String? codigoReserva,
  DocumentReference? usuarioRef,
  DocumentReference? habitacionRef,
  DateTime? fechaLlegada,
  DateTime? fechaSalida,
  DateTime? fechaCreacion,
  int? cantidadHuespedes,
  int? cantidadNoches,
  double? precioNoche,
  double? subtotal,
  double? descuento,
  double? totalExtras,
  double? total,
  String? estado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'codigoReserva': codigoReserva,
      'usuarioRef': usuarioRef,
      'habitacionRef': habitacionRef,
      'fechaLlegada': fechaLlegada,
      'fechaSalida': fechaSalida,
      'fechaCreacion': fechaCreacion,
      'cantidadHuespedes': cantidadHuespedes,
      'cantidadNoches': cantidadNoches,
      'precioNoche': precioNoche,
      'subtotal': subtotal,
      'descuento': descuento,
      'totalExtras': totalExtras,
      'total': total,
      'estado': estado,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReservasRecordDocumentEquality implements Equality<ReservasRecord> {
  const ReservasRecordDocumentEquality();

  @override
  bool equals(ReservasRecord? e1, ReservasRecord? e2) {
    const listEquality = ListEquality();
    return e1?.codigoReserva == e2?.codigoReserva &&
        e1?.usuarioRef == e2?.usuarioRef &&
        e1?.habitacionRef == e2?.habitacionRef &&
        e1?.fechaLlegada == e2?.fechaLlegada &&
        e1?.fechaSalida == e2?.fechaSalida &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.cantidadHuespedes == e2?.cantidadHuespedes &&
        e1?.cantidadNoches == e2?.cantidadNoches &&
        e1?.precioNoche == e2?.precioNoche &&
        e1?.subtotal == e2?.subtotal &&
        e1?.descuento == e2?.descuento &&
        e1?.totalExtras == e2?.totalExtras &&
        e1?.total == e2?.total &&
        e1?.estado == e2?.estado &&
        listEquality.equals(e1?.extras, e2?.extras);
  }

  @override
  int hash(ReservasRecord? e) => const ListEquality().hash([
        e?.codigoReserva,
        e?.usuarioRef,
        e?.habitacionRef,
        e?.fechaLlegada,
        e?.fechaSalida,
        e?.fechaCreacion,
        e?.cantidadHuespedes,
        e?.cantidadNoches,
        e?.precioNoche,
        e?.subtotal,
        e?.descuento,
        e?.totalExtras,
        e?.total,
        e?.estado,
        const ListEquality().hash(e?.extras)
      ]);

  @override
  bool isValidKey(Object? o) => o is ReservasRecord;
}
