import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/selection_card_child2_widget.dart';
import '/components/selection_card_child3_widget.dart';
import '/components/selection_card_child_widget.dart';
import '/components/selection_card_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'reservar_model.dart';
export 'reservar_model.dart';

/// Pagina llamada Reservar para la app del hotel Olas Beach Bar & Rooms.
///
/// Todo en espanol. Usar colores del tema (fondo Primary Background crema,
/// Primary teal, Secondary coral). AppBar con flecha de volver, titulo
/// 'Reservar' y subtitulo 'Bungalow #1'. Una tarjeta blanca redondeada con un
/// calendario para elegir fechas de llegada y salida (usar el widget de
/// calendario de FlutterFlow en modo rango o un calendario mensual) con el
/// titulo del mes 'Octubre 2026'. Debajo una tarjeta blanca 'Huespedes' con
/// texto 'Maximo 2 en bungalow' y a la derecha un contador con boton circular
/// '-', el numero 2 y boton circular '+' color Primary. Debajo una tarjeta
/// blanca 'Extras' con dos filas con checkbox: 'Clase privada de surf' con
/// precio '$50' y 'Tour en kayak' con precio '$35'. Debajo un resumen de
/// costos: fila '$55 x 3 noches' con '$165.00', fila en color Secondary
/// 'Descuento app (10%)' con '-$16.50', una linea divisoria y fila en negrita
/// 'Total' con '$148.50'. Abajo un boton ancho color Primary 'Confirmar
/// reserva'.
class ReservarWidget extends StatefulWidget {
  const ReservarWidget({
    super.key,
    required this.habitacionRef,
  });

  final DocumentReference? habitacionRef;

  static String routeName = 'Reservar';
  static String routePath = '/reservar';

  @override
  State<ReservarWidget> createState() => _ReservarWidgetState();
}

class _ReservarWidgetState extends State<ReservarWidget> {
  late ReservarModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReservarModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                shape: BoxShape.rectangle,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
                    child: Container(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 8.0,
                            buttonSize: 40.0,
                            fillColor: Colors.transparent,
                            icon: Icon(
                              Icons.arrow_back_rounded,
                              color: FlutterFlowTheme.of(context).primaryText,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              context.safePop();
                            },
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Reservar',
                                style: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .override(
                                      font: GoogleFonts.cabin(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontStyle,
                                      lineHeight: 1.4,
                                    ),
                              ),
                              StreamBuilder<HabitacionesRecord>(
                                stream: HabitacionesRecord.getDocument(
                                    widget.habitacionRef!),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 50.0,
                                        height: 50.0,
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                          ),
                                        ),
                                      ),
                                    );
                                  }

                                  final textHabitacionesRecord = snapshot.data!;

                                  return Text(
                                    textHabitacionesRecord.nombre,
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          font: GoogleFonts.roboto(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  );
                                },
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ].divide(SizedBox(width: 16.0)),
                      ),
                    ),
                  ),
                  Container(
                    height: 1.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).alternate,
                      shape: BoxShape.rectangle,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: SingleChildScrollView(
                primary: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Container(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            wrapWithModel(
                              model: _model.selectionCardModel1,
                              updateCallback: () => safeSetState(() {}),
                              child: SelectionCardWidget(
                                title: 'Seleccionar fechas',
                                child: () => SelectionCardChildWidget(
                                  alLlegada: () async {
                                    final _datePickedDate =
                                        await showDatePicker(
                                      context: context,
                                      initialDate: getCurrentTimestamp,
                                      firstDate: getCurrentTimestamp,
                                      lastDate: DateTime(2050),
                                      builder: (context, child) {
                                        return wrapInMaterialDatePickerTheme(
                                          context,
                                          child!,
                                          headerBackgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                          headerForegroundColor:
                                              FlutterFlowTheme.of(context).info,
                                          headerTextStyle: FlutterFlowTheme.of(
                                                  context)
                                              .headlineLarge
                                              .override(
                                                font: GoogleFonts.cabin(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineLarge
                                                          .fontStyle,
                                                ),
                                                fontSize: 32.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineLarge
                                                        .fontStyle,
                                              ),
                                          pickerBackgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                          pickerForegroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          selectedDateTimeBackgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                          selectedDateTimeForegroundColor:
                                              FlutterFlowTheme.of(context).info,
                                          actionButtonForegroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          iconSize: 24.0,
                                        );
                                      },
                                    );

                                    if (_datePickedDate != null) {
                                      safeSetState(() {
                                        _model.datePicked = DateTime(
                                          _datePickedDate.year,
                                          _datePickedDate.month,
                                          _datePickedDate.day,
                                        );
                                      });
                                    } else if (_model.datePicked != null) {
                                      safeSetState(() {
                                        _model.datePicked = getCurrentTimestamp;
                                      });
                                    }
                                    if (FFAppState().resEligeSalida) {
                                      FFAppState().resSalida =
                                          _model.datePicked;
                                      safeSetState(() {});
                                    } else {
                                      FFAppState().resLlegada =
                                          _model.datePicked;
                                      safeSetState(() {});
                                    }

                                    FFAppState().resNoches =
                                        functions.calcularNoches(
                                            FFAppState().resLlegada,
                                            FFAppState().resSalida,
                                            FFAppState().resNoches);
                                    safeSetState(() {});
                                  },
                                  alSalida: () async {},
                                ),
                              ),
                            ),
                            wrapWithModel(
                              model: _model.selectionCardModel2,
                              updateCallback: () => safeSetState(() {}),
                              child: SelectionCardWidget(
                                title: 'Huéspedes',
                                child: () => SelectionCardChild2Widget(
                                  capacidadMaxima:
                                      FFAppState().resCapacidadMaxima,
                                ),
                              ),
                            ),
                            wrapWithModel(
                              model: _model.selectionCardModel3,
                              updateCallback: () => safeSetState(() {}),
                              child: SelectionCardWidget(
                                title: 'Extras',
                                child: () => SelectionCardChild3Widget(),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                borderRadius: BorderRadius.circular(16.0),
                                shape: BoxShape.rectangle,
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context).alternate,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(24.0),
                                child: Container(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            functions.textoNochesReserva(
                                                FFAppState().resNoches),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.roboto(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                          Text(
                                            functions.textoSubtotalReserva(
                                                FFAppState().resNoches),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.roboto(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Descuento app (10%)',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.roboto(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondary,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                          Text(
                                            functions.textoDescuentoReserva(
                                                FFAppState().resNoches),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.roboto(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondary,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 4.0, 0.0, 4.0),
                                        child: Container(
                                          child: Divider(
                                            height: 16.0,
                                            thickness: 1.0,
                                            indent: 0.0,
                                            endIndent: 0.0,
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Total',
                                            style: FlutterFlowTheme.of(context)
                                                .titleMedium
                                                .override(
                                                  font: GoogleFonts.roboto(
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleMedium
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleMedium
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                          Text(
                                            functions.textoTotalReserva(
                                                FFAppState().resNoches,
                                                FFAppState().resExtraSurf,
                                                FFAppState().resExtraKayak),
                                            style: FlutterFlowTheme.of(context)
                                                .titleMedium
                                                .override(
                                                  font: GoogleFonts.roboto(
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleMedium
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                ),
                              ),
                            ),
                            StreamBuilder<HabitacionesRecord>(
                              stream: HabitacionesRecord.getDocument(
                                  widget.habitacionRef!),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 50.0,
                                      height: 50.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }

                                final buttonHabitacionesRecord = snapshot.data!;

                                return FFButtonWidget(
                                  onPressed: () async {
                                    _model.serviciosDisponibles =
                                        await queryServiciosRecordOnce();
                                    _model.codigoNuevo =
                                        await actions.generarCodigoReserva();

                                    var reservasRecordReference =
                                        ReservasRecord.collection.doc();
                                    await reservasRecordReference.set({
                                      ...createReservasRecordData(
                                        usuarioRef: currentUserReference,
                                        habitacionRef: widget.habitacionRef,
                                        fechaLlegada: FFAppState().resLlegada,
                                        fechaSalida: FFAppState().resSalida,
                                        fechaCreacion: getCurrentTimestamp,
                                        cantidadHuespedes:
                                            FFAppState().resHuespedes,
                                        cantidadNoches: FFAppState().resNoches,
                                        precioNoche: buttonHabitacionesRecord
                                            .precioNoche,
                                        subtotal: functions.calcularSubtotal(
                                            FFAppState().resNoches,
                                            false,
                                            false),
                                        descuento: functions.calcularDescuento(
                                            FFAppState().resNoches,
                                            false,
                                            false),
                                        totalExtras:
                                            functions.calcularTotalExtras(
                                                FFAppState().resExtraSurf,
                                                FFAppState().resExtraKayak),
                                        total: functions.calcularTotal(
                                            FFAppState().resNoches,
                                            FFAppState().resExtraSurf,
                                            FFAppState().resExtraKayak),
                                        estado: 'Pendiente',
                                        codigoReserva: _model.codigoNuevo,
                                      ),
                                      ...mapToFirestore(
                                        {
                                          'extras': functions
                                              .obtenerExtrasSeleccionados(
                                                  _model.serviciosDisponibles!
                                                      .toList(),
                                                  FFAppState().resExtraSurf,
                                                  FFAppState().resExtraKayak),
                                        },
                                      ),
                                    });
                                    _model.reservaCreada =
                                        ReservasRecord.getDocumentFromData({
                                      ...createReservasRecordData(
                                        usuarioRef: currentUserReference,
                                        habitacionRef: widget.habitacionRef,
                                        fechaLlegada: FFAppState().resLlegada,
                                        fechaSalida: FFAppState().resSalida,
                                        fechaCreacion: getCurrentTimestamp,
                                        cantidadHuespedes:
                                            FFAppState().resHuespedes,
                                        cantidadNoches: FFAppState().resNoches,
                                        precioNoche: buttonHabitacionesRecord
                                            .precioNoche,
                                        subtotal: functions.calcularSubtotal(
                                            FFAppState().resNoches,
                                            false,
                                            false),
                                        descuento: functions.calcularDescuento(
                                            FFAppState().resNoches,
                                            false,
                                            false),
                                        totalExtras:
                                            functions.calcularTotalExtras(
                                                FFAppState().resExtraSurf,
                                                FFAppState().resExtraKayak),
                                        total: functions.calcularTotal(
                                            FFAppState().resNoches,
                                            FFAppState().resExtraSurf,
                                            FFAppState().resExtraKayak),
                                        estado: 'Pendiente',
                                        codigoReserva: _model.codigoNuevo,
                                      ),
                                      ...mapToFirestore(
                                        {
                                          'extras': functions
                                              .obtenerExtrasSeleccionados(
                                                  _model.serviciosDisponibles!
                                                      .toList(),
                                                  FFAppState().resExtraSurf,
                                                  FFAppState().resExtraKayak),
                                        },
                                      ),
                                    }, reservasRecordReference);

                                    context.pushNamed(
                                      ConfirmacionWidget.routeName,
                                      queryParameters: {
                                        'reservaRef': serializeParam(
                                          _model.reservaCreada?.reference,
                                          ParamType.DocumentReference,
                                        ),
                                      }.withoutNulls,
                                    );

                                    safeSetState(() {});
                                  },
                                  text: 'Confirmar reserva',
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 52.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.roboto(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                );
                              },
                            ),
                          ].divide(SizedBox(height: 24.0)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
