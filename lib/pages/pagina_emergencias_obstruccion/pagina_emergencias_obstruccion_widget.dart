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
import 'pagina_emergencias_obstruccion_model.dart';
export 'pagina_emergencias_obstruccion_model.dart';

class PaginaEmergenciasObstruccionWidget extends StatefulWidget {
  const PaginaEmergenciasObstruccionWidget({super.key});

  static String routeName = 'pagina_emergencias_obstruccion';
  static String routePath = '/paginaEmergenciasObstruccion';

  @override
  State<PaginaEmergenciasObstruccionWidget> createState() =>
      _PaginaEmergenciasObstruccionWidgetState();
}

class _PaginaEmergenciasObstruccionWidgetState
    extends State<PaginaEmergenciasObstruccionWidget>
    with TickerProviderStateMixin {
  late PaginaEmergenciasObstruccionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaEmergenciasObstruccionModel());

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
              context.pushNamed(ProtocoloPageWidget.routeName);
            },
          ),
          title: Align(
            alignment: AlignmentDirectional(-0.2, 0.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                'https://w7.pngwing.com/pngs/110/995/png-transparent-ambulance-computer-icons-emergency-health-care-ambulance-rectangle-logo-ambulance.png',
                width: 150.0,
                height: 90.0,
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
                          'Obstruccion de vias aereas',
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
                          'La obstrucción de la vía aérea, comúnmente conocida como atragantamiento, ocurre cuando un objeto extraño bloquea total o parcialmente el paso del aire a los pulmones. Es una emergencia que requiere una acción rápida y decidida.\n\nCómo Reconocer un Atragantamiento\nSeñal universal: La persona se lleva una o ambas manos al cuello.\n\nNo puede hablar, toser ni respirar.\n\nSu rostro puede tornarse azulado (cianosis).\n\nProcedimiento en un Adulto Consciente\nSi la persona está atragantándose y no puede hablar o toser, sigue estos pasos:\n\nPaso 1: Da Golpes en la Espalda\n\nColócate detrás de la persona.\n\nInclínala un poco hacia adelante.\n\nCon el talón de la mano, da 5 golpes firmes y secos entre sus omóplatos (en la parte superior de la espalda).\n\nPaso 2: Realiza la Maniobra de Heimlich (Compresiones Abdominales)\n\nSi los golpes en la espalda no funcionan, realiza la maniobra de Heimlich.\n\nPárate detrás de la persona.\n\nRodea su cintura con tus brazos.\n\nCierra una mano en un puño y colócala justo por encima de su ombligo.\n\nAgarra tu puño con tu otra mano.\n\nRealiza compresiones rápidas y ascendentes, como si quisieras levantar a la persona.\n\nRepite el procedimiento hasta que el objeto sea expulsado o la persona pierda el conocimiento.\n\nProcedimiento en un Adulto Inconsciente\nSi la persona que se atraganta pierde el conocimiento, sigue estos pasos inmediatamente:\n\nPaso 1: Llama a la Emergencia\n\nPide a alguien que llame al 911 o al número de emergencia y que busque un DEA.\n\nSi estás solo, haz la llamada tú mismo.\n\nPaso 2: Inicia la Reanimación Cardiopulmonar (RCP)\n\nColoca a la persona en el suelo.\n\nComienza las compresiones torácicas como lo harías en la RCP (30 compresiones, 2 ventilaciones).\n\nAntes de dar cada ventilación, revisa dentro de la boca de la persona para ver si puedes ver el objeto. Si lo ves, retíralo cuidadosamente.\n\nAviso Importante\nEste manual es una guía, pero no sustituye un curso formal de primeros auxilios. Te recomendamos encarecidamente buscar capacitación práctica para dominar estas habilidades.\n\n',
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
                                          'https://youtu.be/2txGz7zLdHE?si=RMvS5CS0nuMiQaiD',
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
