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
import 'pagina_botiquin_inmovilizacion_model.dart';
export 'pagina_botiquin_inmovilizacion_model.dart';

class PaginaBotiquinInmovilizacionWidget extends StatefulWidget {
  const PaginaBotiquinInmovilizacionWidget({super.key});

  static String routeName = 'pagina_botiquin_inmovilizacion';
  static String routePath = '/paginaBotiquinInmovilizacion';

  @override
  State<PaginaBotiquinInmovilizacionWidget> createState() =>
      _PaginaBotiquinInmovilizacionWidgetState();
}

class _PaginaBotiquinInmovilizacionWidgetState
    extends State<PaginaBotiquinInmovilizacionWidget>
    with TickerProviderStateMixin {
  late PaginaBotiquinInmovilizacionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaBotiquinInmovilizacionModel());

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
                'https://png.pngtree.com/png-clipart/20230812/original/pngtree-cervical-collar-color-icon-aid-immobilizer-recovery-vector-png-image_10287614.png',
                width: 100.0,
                height: 60.0,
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
                          'Inmovilizacion',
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
                          'La inmovilización de una lesión es una técnica de primeros auxilios que tiene como objetivo prevenir un mayor daño en huesos, articulaciones o tejidos blandos. Se utiliza en casos de fracturas, luxaciones o esguinces graves. La inmovilización adecuada reduce el dolor, evita que los fragmentos de hueso lesionen nervios o vasos sanguíneos y facilita el traslado seguro del paciente.\n\n1. Principios Fundamentales de la Inmovilización\nEvaluación inicial: Antes de inmovilizar, evalúe la lesión. No mueva la extremidad a menos que sea absolutamente necesario para la seguridad del paciente. Si hay sangrado, contrólelo primero.\n\nReducción del dolor: La inmovilización correcta alivia el dolor al evitar el movimiento de la zona lesionada.\n\nPrevención de daño adicional: Una fractura inestable puede dañar los tejidos circundantes con el movimiento. La inmovilización previene este daño.\n\nPosición neutra: Inmovilice la extremidad en la posición en la que la encontró. Si la extremidad está en una posición antinatural o torcida, no intente enderezarla, ya que podría causar más daño.\n\nVerificación de la circulación: Después de inmovilizar, siempre verifique la circulación, la sensibilidad y el movimiento (CSM) de la extremidad distal a la lesión (por ejemplo, los dedos de la mano o del pie).\n\n2. Tipos de Inmovilización\na) Inmovilización de Extremidades Superiores (Brazo y Antebrazo)\nEvaluación: Revise la circulación (pulsos en la muñeca), sensibilidad (si puede sentir el tacto) y movimiento (si puede mover los dedos, aunque no lo haga si le causa dolor).\n\nPreparación de la férula: Puede usar una férula comercial o materiales improvisados como un periódico enrollado, una revista, o cartón. La férula debe ser lo suficientemente larga para inmovilizar la articulación por encima y por debajo de la fractura.\n\nColocación de la férula: Con cuidado, deslice la férula debajo de la extremidad lesionada. Si es posible, pida a alguien que sostenga la extremidad en una posición neutra mientras usted coloca la férula.\n\nAsegurar la férula: Use vendajes, cinta adhesiva o tiras de tela para asegurar la férula. No apriete demasiado. Evite colocar los vendajes directamente sobre la lesión.\n\nUso de cabestrillo: Una vez inmovilizado, use un cabestrillo para sostener el brazo y mantener la inmovilización. Un pañuelo o una bufanda grande pueden servir.\n\nb) Inmovilización de Extremidades Inferiores (Pierna y Tobillo)\nEvaluación: Revise la circulación (pulsos en el pie), la sensibilidad y el movimiento de los dedos del pie.\n\nPreparación de la férula: Use un objeto rígido y largo (como una tabla o un palo) que se extienda más allá de las articulaciones del tobillo y la rodilla.\n\nColocación de la férula: Con la ayuda de otra persona, coloque la férula a un lado de la pierna.\n\nAsegurar la férula: Fije la férula con vendajes o tiras de tela en varios puntos, evitando la zona de la fractura.\n\nInmovilización del tobillo: Si la lesión es en el tobillo, puede usar dos férulas (una a cada lado) y asegurarlas con vendajes.\n\nc) Inmovilización de la Columna Vertebral y el Cuello\n¡PRECAUCIÓN! La inmovilización de la columna cervical es una técnica avanzada. Solo debe ser realizada por personal capacitado. El manejo incorrecto puede causar parálisis o la muerte.\n\nSospecha de lesión: Siempre sospeche de una lesión en la columna vertebral si la persona ha sufrido un trauma de alta energía (caída de altura, accidente de tránsito) o tiene dolor de cuello o espalda.\n\nProtocolo: No mueva a la víctima. Pida a la persona que no mueva la cabeza, el cuello o la espalda.\n\nEstabilización manual: Un rescatista debe sostener manualmente la cabeza de la víctima en una posición neutra, sin aplicar fuerza, hasta que llegue personal médico especializado con equipos adecuados (collarín cervical, tabla espinal).\n\n3. Materiales para la Inmovilización\nFérulas comerciales: Existen férulas de diferentes tipos, como las férulas de aire o las moldeables.\n\nMateriales improvisados:\n\nRígidos: Palos, cartones, periódicos enrollados, revistas, ramas.\n\nBlandos: Ropa, mantas, cojines.\n\nVendaje: Vendas elásticas, tiras de tela, cinturones.\n\n4. Puntos Clave para Recordar\nNo intente enderezar la extremidad: Inmovilice en la posición en que la encontró.\n\nEvalúe constantemente: Revise la circulación, sensibilidad y movimiento después de inmovilizar.\n\nBusque ayuda profesional: La inmovilización es una medida temporal. El paciente siempre debe ser evaluado por un médico.\n\nPriorice la seguridad: La inmovilización del cuello y la columna vertebral es una tarea de alto riesgo. Deje que el personal profesional se encargue de ello.\n\nPara una formación completa, se recomienda encarecidamente inscribirse en un curso de primeros auxilios certificado, donde podrá practicar estas técnicas bajo la supervisión de instructores calificados.\n\n\n\n\n\n\n\n',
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
                                          'https://youtu.be/BaMkmQHPbao?si=g11xf9eIdnECCp7a',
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
