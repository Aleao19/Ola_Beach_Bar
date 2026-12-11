import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PedidosRecord extends FirestoreRecord {
  PedidosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "usuarioRef" field.
  DocumentReference? _usuarioRef;
  DocumentReference? get usuarioRef => _usuarioRef;
  bool hasUsuarioRef() => _usuarioRef != null;

  // "reservaRef" field.
  DocumentReference? _reservaRef;
  DocumentReference? get reservaRef => _reservaRef;
  bool hasReservaRef() => _reservaRef != null;

  // "habitacionRef" field.
  DocumentReference? _habitacionRef;
  DocumentReference? get habitacionRef => _habitacionRef;
  bool hasHabitacionRef() => _habitacionRef != null;

  // "detalleProductos" field.
  List<DetalleProductoStruct>? _detalleProductos;
  List<DetalleProductoStruct> get detalleProductos =>
      _detalleProductos ?? const [];
  bool hasDetalleProductos() => _detalleProductos != null;

  // "fechaPedido" field.
  DateTime? _fechaPedido;
  DateTime? get fechaPedido => _fechaPedido;
  bool hasFechaPedido() => _fechaPedido != null;

  // "total" field.
  double? _total;
  double get total => _total ?? 0.0;
  bool hasTotal() => _total != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  void _initializeFields() {
    _usuarioRef = snapshotData['usuarioRef'] as DocumentReference?;
    _reservaRef = snapshotData['reservaRef'] as DocumentReference?;
    _habitacionRef = snapshotData['habitacionRef'] as DocumentReference?;
    _detalleProductos = getStructList(
      snapshotData['detalleProductos'],
      DetalleProductoStruct.fromMap,
    );
    _fechaPedido = snapshotData['fechaPedido'] as DateTime?;
    _total = castToType<double>(snapshotData['total']);
    _estado = snapshotData['estado'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pedidos');

  static Stream<PedidosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidosRecord.fromSnapshot(s));

  static Future<PedidosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidosRecord.fromSnapshot(s));

  static PedidosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PedidosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPedidosRecordData({
  DocumentReference? usuarioRef,
  DocumentReference? reservaRef,
  DocumentReference? habitacionRef,
  DateTime? fechaPedido,
  double? total,
  String? estado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'usuarioRef': usuarioRef,
      'reservaRef': reservaRef,
      'habitacionRef': habitacionRef,
      'fechaPedido': fechaPedido,
      'total': total,
      'estado': estado,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidosRecordDocumentEquality implements Equality<PedidosRecord> {
  const PedidosRecordDocumentEquality();

  @override
  bool equals(PedidosRecord? e1, PedidosRecord? e2) {
    const listEquality = ListEquality();
    return e1?.usuarioRef == e2?.usuarioRef &&
        e1?.reservaRef == e2?.reservaRef &&
        e1?.habitacionRef == e2?.habitacionRef &&
        listEquality.equals(e1?.detalleProductos, e2?.detalleProductos) &&
        e1?.fechaPedido == e2?.fechaPedido &&
        e1?.total == e2?.total &&
        e1?.estado == e2?.estado;
  }

  @override
  int hash(PedidosRecord? e) => const ListEquality().hash([
        e?.usuarioRef,
        e?.reservaRef,
        e?.habitacionRef,
        const ListEquality().hash(e?.detalleProductos),
        e?.fechaPedido,
        e?.total,
        e?.estado
      ]);

  @override
  bool isValidKey(Object? o) => o is PedidosRecord;
}
