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
import 'pagina_botiquin_curacion_model.dart';
export 'pagina_botiquin_curacion_model.dart';

class PaginaBotiquinCuracionWidget extends StatefulWidget {
  const PaginaBotiquinCuracionWidget({super.key});

  static String routeName = 'pagina_botiquin_curacion';
  static String routePath = '/paginaBotiquinCuracion';

  @override
  State<PaginaBotiquinCuracionWidget> createState() =>
      _PaginaBotiquinCuracionWidgetState();
}

class _PaginaBotiquinCuracionWidgetState
    extends State<PaginaBotiquinCuracionWidget> with TickerProviderStateMixin {
  late PaginaBotiquinCuracionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaBotiquinCuracionModel());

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
                'https://cdn-icons-png.flaticon.com/512/5710/5710953.png',
                width: 110.0,
                height: 70.0,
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
                          'Desinfeccion y Curacion',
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
                          'La correcta desinfección y curación de heridas son pasos fundamentales en la atención de primeros auxilios. Un manejo adecuado previene infecciones, reduce el dolor y acelera el proceso de cicatrización. A continuación, se presenta una guía de capacitación básica sobre este tema.\n\n1. Desinfección de Heridas\nEl objetivo de la desinfección es limpiar la herida y eliminar los microorganismos (bacterias, virus, hongos) que pueden causar una infección.\n\nPaso a paso:\n\nLávese las manos: Antes de tocar la herida, lávese bien las manos con agua y jabón para evitar la transferencia de gérmenes. Si es posible, use guantes desechables.\n\nLimpie la herida: Use agua corriente (a ser posible, estéril) o solución salina para enjuagar la herida. Esto ayuda a eliminar la suciedad, los escombros y las bacterias superficiales.\n\nUse un antiséptico: Aplique un antiséptico como povidona yodada o clorhexidina. El peróxido de hidrógeno (agua oxigenada) y el alcohol no se recomiendan para heridas abiertas, ya que pueden dañar los tejidos sanos. Aplique el antiséptico desde el centro de la herida hacia afuera.\n\nSeque con cuidado: Use una gasa estéril para secar la herida con suaves toques. No frote, ya que podría irritar el tejido.\n\n2. Curación de Heridas\nUna vez desinfectada, la herida debe ser protegida para favorecer la cicatrización y evitar una nueva contaminación.\n\nPaso a paso:\n\nAplique un ungüento: Si tiene a la mano, puede aplicar una capa fina de pomada antibiótica. Esto ayuda a mantener la herida húmeda, lo cual es ideal para la cicatrización, y previene la infección.\n\nCubra la herida: Use una gasa estéril o un apósito adhesivo (curita) del tamaño adecuado. Asegúrese de que la gasa sea lo suficientemente grande para cubrir la herida completamente y que el adhesivo no quede sobre el área lesionada.\n\nFije el apósito: Use cinta adhesiva médica para asegurar la gasa. Si la herida es pequeña, una curita es suficiente.\n\nCambie el apósito: El apósito debe cambiarse al menos una vez al día, o con mayor frecuencia si se moja o se ensucia. Al cambiarlo, repita los pasos de limpieza y desinfección si es necesario.\n\nMonitoree la herida: Observe la herida para detectar signos de infección, como enrojecimiento, hinchazón, aumento del dolor, pus o un olor desagradable. Si observa alguno de estos síntomas, busque atención médica.\n\nPuntos Clave para Recordar\nPriorice la seguridad: Siempre lávese las manos y use guantes si es posible.\n\nNo use alcohol ni agua oxigenada para heridas abiertas.\n\nEvite el uso de algodón ya que puede dejar residuos en la herida.\n\nBusque atención médica si la herida es profunda, sangra abundantemente, no deja de sangrar, está en la cara o articulaciones, o si sospecha de una infección.\n\nEsta capacitación es un primer paso para la atención básica. Si desea profundizar en el tema o certificarse en primeros auxilios, le recomiendo buscar cursos con instituciones reconocidas en su área, como la Cruz Roja o la Media Luna Roja.',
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
                                          'https://youtu.be/ad3MxT9vzn4?si=0VxxfuzzfBD0Y97c',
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
