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
import 'pagina_emergencias_dificultad_model.dart';
export 'pagina_emergencias_dificultad_model.dart';

class PaginaEmergenciasDificultadWidget extends StatefulWidget {
  const PaginaEmergenciasDificultadWidget({super.key});

  static String routeName = 'pagina_emergencias_dificultad';
  static String routePath = '/paginaEmergenciasDificultad';

  @override
  State<PaginaEmergenciasDificultadWidget> createState() =>
      _PaginaEmergenciasDificultadWidgetState();
}

class _PaginaEmergenciasDificultadWidgetState
    extends State<PaginaEmergenciasDificultadWidget>
    with TickerProviderStateMixin {
  late PaginaEmergenciasDificultadModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaEmergenciasDificultadModel());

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
                          'Dificultad respiratoria',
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
                          'La dificultad respiratoria es un síntoma que indica que una persona no está recibiendo suficiente oxígeno. A diferencia de un atragantamiento, la vía aérea no está completamente bloqueada, pero la respiración es difícil y trabajosa. Esta es una emergencia médica que requiere atención profesional inmediata.\n\nCómo Reconocer la Dificultad Respiratoria\nPresta atención a las siguientes señales:\n\nRespiración rápida o lenta: La persona respira de manera anormalmente rápida o, por el contrario, muy lentamente.\n\nRespiración ruidosa: Se pueden escuchar silbidos (sibilancias), ronquidos o un gorgoteo al respirar.\n\nUso de músculos accesorios: Se observa que la persona se esfuerza para respirar, usando los músculos del cuello y los hombros.\n\nCambio en el color de la piel: Los labios, la cara o las uñas pueden ponerse azules o pálidos.\n\nSensación de pánico: La persona se muestra ansiosa o asustada.\n\nPosición de la persona: Puede inclinarse hacia adelante en busca de aire.\n\nProcedimiento: Qué Hacer\nPaso 1: Llama al 911 (o al número de emergencia)\n\nEsta es una emergencia. Llama a los servicios de emergencia de inmediato y describe lo que está sucediendo.\n\nPaso 2: Mantén la Calma\n\nHabla con la persona de forma tranquila y tranquilizadora. Tu calma puede reducir su ansiedad y ayudarla a respirar mejor.\n\nPaso 3: Ayuda a la Persona a Sentarse\n\nNo la acuestes. Ayúdala a sentarse en una posición cómoda, preferiblemente inclinada hacia adelante. Esta posición facilita la expansión de los pulmones.\n\nPaso 4: Afloja la Ropa Ajustada\n\nAfloja cualquier prenda que pueda restringir la respiración, como cuellos de camisa, corbatas o cinturones.\n\nPaso 5: No Ofrezcas Comida o Bebida\n\nNo le des nada a la persona para comer o beber. Esto podría empeorar la situación.\n\nPaso 6: Administra Medicación si es Necesario\n\nSi la persona tiene un inhalador (para asma) o alguna otra medicación prescrita para problemas respiratorios, ayúdala a usarla si te lo pide y te sientes cómodo haciéndolo.\n\nAviso Importante\nEste manual es una guía, no un sustituto de la atención médica profesional. Una vez que has llamado a los servicios de emergencia, tu rol es brindar apoyo y consuelo hasta que lleguen los profesionales.',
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
                                          'https://youtu.be/mukDo9sNlnI?si=xTvrWcOw8JtIj4aN',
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
