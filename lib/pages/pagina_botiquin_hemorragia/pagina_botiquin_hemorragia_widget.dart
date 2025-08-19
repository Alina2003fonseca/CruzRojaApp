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
import 'pagina_botiquin_hemorragia_model.dart';
export 'pagina_botiquin_hemorragia_model.dart';

class PaginaBotiquinHemorragiaWidget extends StatefulWidget {
  const PaginaBotiquinHemorragiaWidget({super.key});

  static String routeName = 'pagina_botiquin_hemorragia';
  static String routePath = '/paginaBotiquinHemorragia';

  @override
  State<PaginaBotiquinHemorragiaWidget> createState() =>
      _PaginaBotiquinHemorragiaWidgetState();
}

class _PaginaBotiquinHemorragiaWidgetState
    extends State<PaginaBotiquinHemorragiaWidget>
    with TickerProviderStateMixin {
  late PaginaBotiquinHemorragiaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaBotiquinHemorragiaModel());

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
              context.pushNamed(ManualBotiquinPageWidget.routeName);
            },
          ),
          title: Align(
            alignment: AlignmentDirectional(-0.2, 0.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                'https://cdn-icons-png.flaticon.com/512/2688/2688446.png',
                width: 120.0,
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
                          'Hemorragias',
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
                          'Controlar una hemorragia es una habilidad crucial en primeros auxilios que puede salvar una vida. La clave es actuar con rapidez, calma y aplicar la técnica correcta. A continuación, se presenta un esquema de capacitación básica para el control de hemorragias externas.\n\n1. Principios Fundamentales\nSeguridad de la escena: Antes de actuar, asegúrese de que el entorno sea seguro para usted y para la víctima.\n\nPriorizar la vida: Una hemorragia grave es una amenaza inmediata. Detener el sangrado es la primera prioridad después de asegurar la escena.\n\nEvaluación rápida: Identifique la fuente del sangrado y su gravedad. Un sangrado intenso, pulsátil o que empapa la ropa rápidamente es una emergencia que requiere atención inmediata.\n\n2. Pasos para el Control de la Hemorragia\nPaso 1: Aplicar presión directa\n\nEsta es la técnica más importante y efectiva para la mayoría de las hemorragias externas.\n\nPida ayuda: Si está solo, pida a alguien que llame a los servicios de emergencia (911, o el número local).\n\nPosición de la víctima: Recueste a la persona y tranquilícela.\n\nUse un apósito o paño limpio: Si es posible, use una gasa estéril o un paño limpio.\n\nPresione firmemente: Con la palma de la mano, aplique presión constante y directa sobre la herida. No levante el apósito para ver si el sangrado ha parado, ya que esto puede romper los coágulos que se están formando.\n\nSi el apósito se empapa: No lo retire. Simplemente coloque otro paño o gasa encima del primero y continúe aplicando presión.\n\nPaso 2: Elevar la extremidad (si es posible)\n\nSi la hemorragia se encuentra en una extremidad (brazo o pierna), elevar la zona afectada por encima del nivel del corazón puede ayudar a reducir el flujo de sangre.\n\nCombine la elevación con la presión directa.\n\nPaso 3: Vendaje compresivo\n\nUna vez que el sangrado ha disminuido, puede aplicar un vendaje para mantener la presión.\n\nManteniendo la presión sobre la herida, envuelva un vendaje (idealmente elástico) alrededor de la zona.\n\nAsegúrese de que el vendaje sea lo suficientemente ajustado para mantener la presión, pero no tanto como para cortar la circulación por completo. Los dedos o el área distal a la herida deben permanecer con color y temperatura normales.\n\n3. Técnicas Avanzadas y Consideraciones\nTorniquete: Un torniquete es una herramienta de último recurso para detener una hemorragia masiva en una extremidad cuando la presión directa no es suficiente, o si hay un riesgo inminente para la vida del rescatista. Solo debe ser usado por personas que hayan recibido una capacitación formal y con torniquetes comerciales. Nunca use un torniquete improvisado (cinturón, cuerda, bufanda), ya que pueden causar más daño a los tejidos. El torniquete debe colocarse por encima de la herida y la hora de aplicación debe anotarse claramente.\n\nEmpaquetamiento de la herida (\"Wound Packing\"): Esta técnica se usa para heridas profundas donde la presión directa no llega a la fuente del sangrado. Consiste en introducir una gasa hemostática (si está disponible) o una gasa estéril dentro de la herida y luego aplicar presión firme. Al igual que el torniquete, requiere una capacitación específica.\n\nObjetos incrustados: Si hay un objeto incrustado en la herida (cuchillo, trozo de madera), nunca lo retire. Esto podría causar un sangrado aún más grave. Aplique presión alrededor del objeto y asegúrelo en su lugar con apósitos voluminosos.',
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
                                          'https://youtu.be/p7UNkf-06EY?si=PGGL6lTrNEqTzm7V',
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
