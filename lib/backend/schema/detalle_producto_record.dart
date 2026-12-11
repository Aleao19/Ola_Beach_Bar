import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DetalleProductoRecord extends FirestoreRecord {
  DetalleProductoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "productoRef" field.
  DocumentReference? _productoRef;
  DocumentReference? get productoRef => _productoRef;
  bool hasProductoRef() => _productoRef != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  bool hasCantidad() => _cantidad != null;

  // "precioUnitario" field.
  double? _precioUnitario;
  double get precioUnitario => _precioUnitario ?? 0.0;
  bool hasPrecioUnitario() => _precioUnitario != null;

  // "subtotal" field.
  double? _subtotal;
  double get subtotal => _subtotal ?? 0.0;
  bool hasSubtotal() => _subtotal != null;

  void _initializeFields() {
    _productoRef = snapshotData['productoRef'] as DocumentReference?;
    _nombre = snapshotData['nombre'] as String?;
    _cantidad = castToType<int>(snapshotData['cantidad']);
    _precioUnitario = castToType<double>(snapshotData['precioUnitario']);
    _subtotal = castToType<double>(snapshotData['subtotal']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('DetalleProducto');

  static Stream<DetalleProductoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DetalleProductoRecord.fromSnapshot(s));

  static Future<DetalleProductoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DetalleProductoRecord.fromSnapshot(s));

  static DetalleProductoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DetalleProductoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DetalleProductoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DetalleProductoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DetalleProductoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DetalleProductoRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createDetalleProductoRecordData({
  DocumentReference? productoRef,
  String? nombre,
  int? cantidad,
  double? precioUnitario,
  double? subtotal,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'productoRef': productoRef,
      'nombre': nombre,
      'cantidad': cantidad,
      'precioUnitario': precioUnitario,
      'subtotal': subtotal,
    }.withoutNulls,
  );

  return firestoreData;
}

class DetalleProductoRecordDocumentEquality
    implements Equality<DetalleProductoRecord> {
  const DetalleProductoRecordDocumentEquality();

  @override
  bool equals(DetalleProductoRecord? e1, DetalleProductoRecord? e2) {
    return e1?.productoRef == e2?.productoRef &&
        e1?.nombre == e2?.nombre &&
        e1?.cantidad == e2?.cantidad &&
        e1?.precioUnitario == e2?.precioUnitario &&
        e1?.subtotal == e2?.subtotal;
  }

  @override
  int hash(DetalleProductoRecord? e) => const ListEquality().hash(
      [e?.productoRef, e?.nombre, e?.cantidad, e?.precioUnitario, e?.subtotal]);

  @override
  bool isValidKey(Object? o) => o is DetalleProductoRecord;
}
