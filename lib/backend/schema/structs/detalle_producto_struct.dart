// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class DetalleProductoStruct extends FFFirebaseStruct {
  DetalleProductoStruct({
    DocumentReference? productoRef,
    String? nombre,
    int? cantidad,
    double? precioUnitario,
    double? subtotal,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _productoRef = productoRef,
        _nombre = nombre,
        _cantidad = cantidad,
        _precioUnitario = precioUnitario,
        _subtotal = subtotal,
        super(firestoreUtilData);

  // "productoRef" field.
  DocumentReference? _productoRef;
  DocumentReference? get productoRef => _productoRef;
  set productoRef(DocumentReference? val) => _productoRef = val;

  bool hasProductoRef() => _productoRef != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  set cantidad(int? val) => _cantidad = val;

  void incrementCantidad(int amount) => cantidad = cantidad + amount;

  bool hasCantidad() => _cantidad != null;

  // "precioUnitario" field.
  double? _precioUnitario;
  double get precioUnitario => _precioUnitario ?? 0.0;
  set precioUnitario(double? val) => _precioUnitario = val;

  void incrementPrecioUnitario(double amount) =>
      precioUnitario = precioUnitario + amount;

  bool hasPrecioUnitario() => _precioUnitario != null;

  // "subtotal" field.
  double? _subtotal;
  double get subtotal => _subtotal ?? 0.0;
  set subtotal(double? val) => _subtotal = val;

  void incrementSubtotal(double amount) => subtotal = subtotal + amount;

  bool hasSubtotal() => _subtotal != null;

  static DetalleProductoStruct fromMap(Map<String, dynamic> data) =>
      DetalleProductoStruct(
        productoRef: data['productoRef'] as DocumentReference?,
        nombre: data['nombre'] as String?,
        cantidad: castToType<int>(data['cantidad']),
        precioUnitario: castToType<double>(data['precioUnitario']),
        subtotal: castToType<double>(data['subtotal']),
      );

  static DetalleProductoStruct? maybeFromMap(dynamic data) => data is Map
      ? DetalleProductoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'productoRef': _productoRef,
        'nombre': _nombre,
        'cantidad': _cantidad,
        'precioUnitario': _precioUnitario,
        'subtotal': _subtotal,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'productoRef': serializeParam(
          _productoRef,
          ParamType.DocumentReference,
        ),
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'cantidad': serializeParam(
          _cantidad,
          ParamType.int,
        ),
        'precioUnitario': serializeParam(
          _precioUnitario,
          ParamType.double,
        ),
        'subtotal': serializeParam(
          _subtotal,
          ParamType.double,
        ),
      }.withoutNulls;

  static DetalleProductoStruct fromSerializableMap(Map<String, dynamic> data) =>
      DetalleProductoStruct(
        productoRef: deserializeParam(
          data['productoRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['productos'],
        ),
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        cantidad: deserializeParam(
          data['cantidad'],
          ParamType.int,
          false,
        ),
        precioUnitario: deserializeParam(
          data['precioUnitario'],
          ParamType.double,
          false,
        ),
        subtotal: deserializeParam(
          data['subtotal'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'DetalleProductoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DetalleProductoStruct &&
        productoRef == other.productoRef &&
        nombre == other.nombre &&
        cantidad == other.cantidad &&
        precioUnitario == other.precioUnitario &&
        subtotal == other.subtotal;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([productoRef, nombre, cantidad, precioUnitario, subtotal]);
}

DetalleProductoStruct createDetalleProductoStruct({
  DocumentReference? productoRef,
  String? nombre,
  int? cantidad,
  double? precioUnitario,
  double? subtotal,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DetalleProductoStruct(
      productoRef: productoRef,
      nombre: nombre,
      cantidad: cantidad,
      precioUnitario: precioUnitario,
      subtotal: subtotal,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DetalleProductoStruct? updateDetalleProductoStruct(
  DetalleProductoStruct? detalleProducto, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    detalleProducto
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDetalleProductoStructData(
  Map<String, dynamic> firestoreData,
  DetalleProductoStruct? detalleProducto,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (detalleProducto == null) {
    return;
  }
  if (detalleProducto.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && detalleProducto.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final detalleProductoData =
      getDetalleProductoFirestoreData(detalleProducto, forFieldValue);
  final nestedData =
      detalleProductoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = detalleProducto.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDetalleProductoFirestoreData(
  DetalleProductoStruct? detalleProducto, [
  bool forFieldValue = false,
]) {
  if (detalleProducto == null) {
    return {};
  }
  final firestoreData = mapToFirestore(detalleProducto.toMap());

  // Add any Firestore field values
  mapToFirestore(detalleProducto.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDetalleProductoListFirestoreData(
  List<DetalleProductoStruct>? detalleProductos,
) =>
    detalleProductos
        ?.map((e) => getDetalleProductoFirestoreData(e, true))
        .toList() ??
    [];
