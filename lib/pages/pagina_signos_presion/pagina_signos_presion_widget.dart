import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_youtube_player.dart';
import '/index.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pagina_signos_presion_model.dart';
export 'pagina_signos_presion_model.dart';

class PaginaSignosPresionWidget extends StatefulWidget {
  const PaginaSignosPresionWidget({super.key});

  static String routeName = 'pagina_signos_presion';
  static String routePath = '/paginaSignosPresion';

  @override
  State<PaginaSignosPresionWidget> createState() =>
      _PaginaSignosPresionWidgetState();
}

class _PaginaSignosPresionWidgetState extends State<PaginaSignosPresionWidget>
    with TickerProviderStateMixin {
  late PaginaSignosPresionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaSignosPresionModel());

    animationsMap.addAll({
      'textOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 120.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return YoutubeFullScreenWrapper(
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            fillColor: Color(0xFFC01010),
            icon: Icon(
              Icons.arrow_back_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 30.0,
            ),
            onPressed: () async {
              context.pushNamed(ManualControlPageWidget.routeName);
            },
          ),
          title: Align(
            alignment: AlignmentDirectional(-0.2, 0.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                'https://www.shutterstock.com/image-vector/vital-sign-icon-line-simple-260nw-2190822127.jpg',
                width: 150.0,
                height: 110.0,
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 2.0, 16.0, 0.0),
                        child: Text(
                          'Presion Arterial',
                          textAlign: TextAlign.center,
                          style: FlutterFlowTheme.of(context)
                              .displaySmall
                              .override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .displaySmall
                                      .fontStyle,
                                ),
                                fontSize: 26.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .displaySmall
                                    .fontStyle,
                              ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Text(
                          'La presión arterial es la fuerza que ejerce la sangre contra las paredes de las arterias mientras el corazón bombea. Es una medida vital de cuán bien está funcionando el sistema circulatorio. Se compone de dos valores:\n\nPresión Sistólica: Es el número más alto y representa la presión cuando el corazón late y empuja la sangre hacia las arterias.\n\nPresión Diastólica: Es el número más bajo y representa la presión en las arterias cuando el corazón está en reposo, entre latidos.\n\nAmbos números son importantes para evaluar la salud del corazón y de los vasos sanguíneos.\n\n¿Por qué es importante medir la presión arterial?\nDiagnóstico de Emergencias: Una presión arterial anormalmente baja (hipotensión) puede ser un signo de shock, sangrado interno o una reacción alérgica grave.\n\nMonitoreo de la Salud: Una presión alta (hipertensión) a largo plazo aumenta el riesgo de ataque cardíaco, accidente cerebrovascular y daño renal.\n\nCómo medir la presión arterial\nLa medición se realiza con un tensiómetro (esfigmomanómetro) y, a menudo, un estetoscopio. Aunque los dispositivos automáticos son más comunes, entender el proceso manual es fundamental:\n\nPreparación: La persona debe estar sentada en calma, con el brazo apoyado a la altura del corazón.\n\nColocación: El brazalete se coloca en la parte superior del brazo, justo por encima del codo.\n\nMedición: El brazalete se infla para detener temporalmente el flujo de sangre. Luego, se desinfla lentamente mientras se escucha (con el estetoscopio) el primer latido (presión sistólica) y el último latido (presión diastólica).\n\nNota: Para una capacitación en primeros auxilios, es más importante reconocer los síntomas de presión anormal (mareos, desmayos, dolor de pecho) que dominar la técnica de medición manual, ya que requiere equipo especializado.\n\nValores de Referencia (Adultos)\nNormal: Menos de 120 / 80 mmHg.\n\nElevada: 120-129 / menos de 80 mmHg.\n\nHipertensión (etapa 1): 130-139 / 80-89 mmHg.\n\nHipertensión (etapa 2): 140 / 90 mmHg o más.\n\nRecuerda que estos valores son guías generales y un médico es quien debe realizar el diagnóstico.\n',
                          style:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                        ).animateOnPageLoad(
                            animationsMap['textOnPageLoadAnimation']!),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 0.9,
                          height: 360.0,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                          ),
                          child: Container(
                            width: double.infinity,
                            height: 484.92,
                            child: Stack(
                              children: [
                                PageView(
                                  controller: _model.pageViewController ??=
                                      PageController(initialPage: 0),
                                  scrollDirection: Axis.horizontal,
                                  children: [
                                    FlutterFlowYoutubePlayer(
                                      url:
                                          'https://youtu.be/5F3uUm6nYDk?si=wQWNd6uawMqqX0-I',
                                      autoPlay: false,
                                      looping: true,
                                      mute: false,
                                      showControls: true,
                                      showFullScreen: true,
                                      strictRelatedVideos: true,
                                    ),
                                    Stack(
                                      children: [
                                        Image.network(
                                          'https://picsum.photos/seed/783/600',
                                          width: 100.0,
                                          height: 100.0,
                                          fit: BoxFit.cover,
                                        ),
                                        FlutterFlowYoutubePlayer(
                                          url:
                                              'https://www.youtube.com/watch?v=PQqppdAoBLk',
                                          autoPlay: false,
                                          looping: true,
                                          mute: false,
                                          showControls: true,
                                          showFullScreen: true,
                                          strictRelatedVideos: true,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 1.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 10.0),
                                    child: smooth_page_indicator
                                        .SmoothPageIndicator(
                                      controller: _model.pageViewController ??=
                                          PageController(initialPage: 0),
                                      count: 2,
                                      axisDirection: Axis.horizontal,
                                      onDotClicked: (i) async {
                                        await _model.pageViewController!
                                            .animateToPage(
                                          i,
                                          duration: Duration(milliseconds: 500),
                                          curve: Curves.ease,
                                        );
                                        safeSetState(() {});
                                      },
                                      effect: smooth_page_indicator
                                          .ExpandingDotsEffect(
                                        expansionFactor: 1.5,
                                        spacing: 8.0,
                                        radius: 30.0,
                                        dotWidth: 13.0,
                                        dotHeight: 13.0,
                                        dotColor: Color(0x9D9E9E9E),
                                        activeDotColor: Color(0xFFC01010),
                                        paintStyle: PaintingStyle.fill,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
      ),
    );
  }
}
