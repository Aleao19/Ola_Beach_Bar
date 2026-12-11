import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HabitacionesRecord extends FirestoreRecord {
  HabitacionesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "descripcionCorta" field.
  String? _descripcionCorta;
  String get descripcionCorta => _descripcionCorta ?? '';
  bool hasDescripcionCorta() => _descripcionCorta != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "ubicacion" field.
  String? _ubicacion;
  String get ubicacion => _ubicacion ?? '';
  bool hasUbicacion() => _ubicacion != null;

  // "precioNoche" field.
  double? _precioNoche;
  double get precioNoche => _precioNoche ?? 0.0;
  bool hasPrecioNoche() => _precioNoche != null;

  // "capacidad" field.
  int? _capacidad;
  int get capacidad => _capacidad ?? 0;
  bool hasCapacidad() => _capacidad != null;

  // "imagen" field.
  String? _imagen;
  String get imagen => _imagen ?? '';
  bool hasImagen() => _imagen != null;

  // "galeria" field.
  List<String>? _galeria;
  List<String> get galeria => _galeria ?? const [];
  bool hasGaleria() => _galeria != null;

  // "wifi" field.
  bool? _wifi;
  bool get wifi => _wifi ?? false;
  bool hasWifi() => _wifi != null;

  // "cercaMar" field.
  bool? _cercaMar;
  bool get cercaMar => _cercaMar ?? false;
  bool hasCercaMar() => _cercaMar != null;

  // "seguridad" field.
  bool? _seguridad;
  bool get seguridad => _seguridad ?? false;
  bool hasSeguridad() => _seguridad != null;

  // "parqueo" field.
  bool? _parqueo;
  bool get parqueo => _parqueo ?? false;
  bool hasParqueo() => _parqueo != null;

  // "destacada" field.
  bool? _destacada;
  bool get destacada => _destacada ?? false;
  bool hasDestacada() => _destacada != null;

  // "activa" field.
  bool? _activa;
  bool get activa => _activa ?? false;
  bool hasActiva() => _activa != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _descripcionCorta = snapshotData['descripcionCorta'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _tipo = snapshotData['tipo'] as String?;
    _categoria = snapshotData['categoria'] as String?;
    _ubicacion = snapshotData['ubicacion'] as String?;
    _precioNoche = castToType<double>(snapshotData['precioNoche']);
    _capacidad = castToType<int>(snapshotData['capacidad']);
    _imagen = snapshotData['imagen'] as String?;
    _galeria = getDataList(snapshotData['galeria']);
    _wifi = snapshotData['wifi'] as bool?;
    _cercaMar = snapshotData['cercaMar'] as bool?;
    _seguridad = snapshotData['seguridad'] as bool?;
    _parqueo = snapshotData['parqueo'] as bool?;
    _destacada = snapshotData['destacada'] as bool?;
    _activa = snapshotData['activa'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('habitaciones');

  static Stream<HabitacionesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HabitacionesRecord.fromSnapshot(s));

  static Future<HabitacionesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HabitacionesRecord.fromSnapshot(s));

  static HabitacionesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HabitacionesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HabitacionesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HabitacionesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HabitacionesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HabitacionesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createHabitacionesRecordData({
  String? nombre,
  String? descripcionCorta,
  String? descripcion,
  String? tipo,
  String? categoria,
  String? ubicacion,
  double? precioNoche,
  int? capacidad,
  String? imagen,
  bool? wifi,
  bool? cercaMar,
  bool? seguridad,
  bool? parqueo,
  bool? destacada,
  bool? activa,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'descripcionCorta': descripcionCorta,
      'descripcion': descripcion,
      'tipo': tipo,
      'categoria': categoria,
      'ubicacion': ubicacion,
      'precioNoche': precioNoche,
      'capacidad': capacidad,
      'imagen': imagen,
      'wifi': wifi,
      'cercaMar': cercaMar,
      'seguridad': seguridad,
      'parqueo': parqueo,
      'destacada': destacada,
      'activa': activa,
    }.withoutNulls,
  );

  return firestoreData;
}

class HabitacionesRecordDocumentEquality
    implements Equality<HabitacionesRecord> {
  const HabitacionesRecordDocumentEquality();

  @override
  bool equals(HabitacionesRecord? e1, HabitacionesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.nombre == e2?.nombre &&
        e1?.descripcionCorta == e2?.descripcionCorta &&
        e1?.descripcion == e2?.descripcion &&
        e1?.tipo == e2?.tipo &&
        e1?.categoria == e2?.categoria &&
        e1?.ubicacion == e2?.ubicacion &&
        e1?.precioNoche == e2?.precioNoche &&
        e1?.capacidad == e2?.capacidad &&
        e1?.imagen == e2?.imagen &&
        listEquality.equals(e1?.galeria, e2?.galeria) &&
        e1?.wifi == e2?.wifi &&
        e1?.cercaMar == e2?.cercaMar &&
        e1?.seguridad == e2?.seguridad &&
        e1?.parqueo == e2?.parqueo &&
        e1?.destacada == e2?.destacada &&
        e1?.activa == e2?.activa;
  }

  @override
  int hash(HabitacionesRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.descripcionCorta,
        e?.descripcion,
        e?.tipo,
        e?.categoria,
        e?.ubicacion,
        e?.precioNoche,
        e?.capacidad,
        e?.imagen,
        const ListEquality().hash(e?.galeria),
        e?.wifi,
        e?.cercaMar,
        e?.seguridad,
        e?.parqueo,
        e?.destacada,
        e?.activa
      ]);

  @override
  bool isValidKey(Object? o) => o is HabitacionesRecord;
}
