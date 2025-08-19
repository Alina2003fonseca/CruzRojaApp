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
import 'pagina_quemadura_eval_inicial_model.dart';
export 'pagina_quemadura_eval_inicial_model.dart';

class PaginaQuemaduraEvalInicialWidget extends StatefulWidget {
  const PaginaQuemaduraEvalInicialWidget({super.key});

  static String routeName = 'pagina_quemadura_eval_inicial';
  static String routePath = '/paginaQuemaduraEvalInicial';

  @override
  State<PaginaQuemaduraEvalInicialWidget> createState() =>
      _PaginaQuemaduraEvalInicialWidgetState();
}

class _PaginaQuemaduraEvalInicialWidgetState
    extends State<PaginaQuemaduraEvalInicialWidget>
    with TickerProviderStateMixin {
  late PaginaQuemaduraEvalInicialModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaQuemaduraEvalInicialModel());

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
              context.pushNamed(ManualQuemaduraPageWidget.routeName);
            },
          ),
          title: Align(
            alignment: AlignmentDirectional(-0.2, 0.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUp8-AJt-jHagNhUviQX_pxVui9jZWPScPxw&s',
                width: 65.0,
                height: 60.0,
                fit: BoxFit.cover,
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
                          'Evaluación inicial',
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
                          '1. Evaluación de la profundidad (Grado de la quemadura)\nLa profundidad de una quemadura indica qué tan profundo ha llegado el daño a través de las capas de la piel. Esto afecta el dolor, el aspecto de la quemadura y el tipo de tratamiento necesario.\n\nPrimer Grado (Quemadura superficial):\n\nCaracterísticas: Afecta solo la capa más superficial de la piel (epidermis). La zona se ve roja, está dolorosa y puede estar ligeramente hinchada. No hay ampollas. Un ejemplo común es una quemadura de sol leve.\n\nPronóstico: Generalmente se cura en 3 a 6 días sin dejar cicatriz.\n\nSegundo Grado (Quemadura de espesor parcial):\n\nCaracterísticas: Afecta la epidermis y parte de la siguiente capa (dermis). La zona se ve roja, con ampollas y es muy dolorosa. La piel quemada puede tener un aspecto húmedo o brillante.\n\nPronóstico: La curación puede tardar de 1 a 3 semanas. Las quemaduras de segundo grado profundas pueden dejar cicatrices.\n\nTercer Grado (Quemadura de espesor total):\n\nCaracterísticas: Afecta todas las capas de la piel y puede llegar a la grasa, el músculo o incluso el hueso. La zona puede verse blanca, negra (carbonizada), marrón o con un aspecto de cuero seco.\n\nPronóstico: Las quemaduras de tercer grado no duelen en la zona central porque los nervios han sido destruidos. Requieren atención médica inmediata y, a menudo, injertos de piel para sanar.\n\n2. Evaluación de la extensión (Porcentaje de la superficie corporal quemada)\nLa extensión se refiere al tamaño del área quemada y se mide como un porcentaje de la superficie total del cuerpo. Un método rápido y común para adultos es la Regla de los Nueve de Wallace:\n\nCabeza y cuello: 9%\n\nCada brazo: 9%\n\nParte anterior del tronco: 18%\n\nParte posterior del tronco: 18%\n\nCada pierna: 18%\n\nÁrea genital: 1%\n\nPara los niños, las proporciones son diferentes debido a que la cabeza es más grande y las extremidades son más cortas.\n\nUna manera más simple y rápida para cualquier edad es usar la \"regla de la palma de la mano\", donde la palma de la mano de la víctima (incluyendo los dedos) representa aproximadamente el 1% de su superficie corporal total.\n\n3. Evaluación de la localización\nLa ubicación de la quemadura es un factor crucial para determinar su gravedad. Las quemaduras en ciertas áreas se consideran graves, independientemente de su grado o extensión:\n\nCara y cuello: Pueden causar problemas respiratorios e hinchazón de las vías aéreas.\n\nManos y pies: Pueden afectar la función y el movimiento.\n\nGenitales y perineo: Tienen un alto riesgo de infección y pueden causar problemas a largo plazo.\n\nArticulaciones mayores (codos, rodillas, hombros): Pueden limitar el movimiento y causar deformidades.\n\nResumen de la gravedad de la quemadura\nLa combinación de estos tres factores (profundidad, extensión y localización) ayuda a clasificar la quemadura como menor, moderada o grave.\n\nQuemadura menor: Quemaduras de primer grado que no son extensas, o quemaduras de segundo grado que afectan un área menor al 15% del cuerpo en adultos (10% en niños) y que no están en áreas críticas.\n\nQuemadura mayor o grave: Cualquier quemadura de tercer grado, cualquier quemadura eléctrica, o quemaduras de segundo grado que cubran un área extensa o que afecten las áreas críticas mencionadas. Estas quemaduras requieren atención médica de emergencia y, a menudo, un centro especializado en quemados.',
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
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: FlutterFlowYoutubePlayer(
                                        url:
                                            'https://youtu.be/gmAhgtrTLYA?si=5GQ6N9OCLwQ3gfDK',
                                        autoPlay: false,
                                        looping: true,
                                        mute: false,
                                        showControls: true,
                                        showFullScreen: true,
                                        strictRelatedVideos: true,
                                      ),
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
