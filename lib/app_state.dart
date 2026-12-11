import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  int _resNoches = 3;
  int get resNoches => _resNoches;
  set resNoches(int value) {
    _resNoches = value;
  }

  int _resHuespedes = 2;
  int get resHuespedes => _resHuespedes;
  set resHuespedes(int value) {
    _resHuespedes = value;
  }

  bool _resExtraSurf = false;
  bool get resExtraSurf => _resExtraSurf;
  set resExtraSurf(bool value) {
    _resExtraSurf = value;
  }

  bool _resExtraKayak = false;
  bool get resExtraKayak => _resExtraKayak;
  set resExtraKayak(bool value) {
    _resExtraKayak = value;
  }

  DateTime? _resLlegada;
  DateTime? get resLlegada => _resLlegada;
  set resLlegada(DateTime? value) {
    _resLlegada = value;
  }

  DateTime? _resSalida;
  DateTime? get resSalida => _resSalida;
  set resSalida(DateTime? value) {
    _resSalida = value;
  }

  bool _resEligeSalida = false;
  bool get resEligeSalida => _resEligeSalida;
  set resEligeSalida(bool value) {
    _resEligeSalida = value;
  }

  int _resCapacidadMaxima = 1;
  int get resCapacidadMaxima => _resCapacidadMaxima;
  set resCapacidadMaxima(int value) {
    _resCapacidadMaxima = value;
  }
}
