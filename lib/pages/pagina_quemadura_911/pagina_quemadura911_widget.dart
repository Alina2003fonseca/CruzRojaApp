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
import 'pagina_quemadura911_model.dart';
export 'pagina_quemadura911_model.dart';

class PaginaQuemadura911Widget extends StatefulWidget {
  const PaginaQuemadura911Widget({super.key});

  static String routeName = 'pagina_quemadura_911';
  static String routePath = '/paginaQuemadura911';

  @override
  State<PaginaQuemadura911Widget> createState() =>
      _PaginaQuemadura911WidgetState();
}

class _PaginaQuemadura911WidgetState extends State<PaginaQuemadura911Widget>
    with TickerProviderStateMixin {
  late PaginaQuemadura911Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaQuemadura911Model());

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
          title: ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRW35GSQQoSlYyt5GENceKOGB65z8xOkVWxGQ&s',
              width: 230.0,
              height: 55.0,
              fit: BoxFit.fitHeight,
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
                          'Derivacion al 911/Referir',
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
                          'Cuando llamas al 911 (o al número de emergencias local) para reportar una emergencia, es fundamental proporcionar información clara y precisa para que los servicios de emergencia puedan responder de manera rápida y efectiva. A continuación se presenta una guía sobre qué decir y cómo actuar durante la llamada.\n\nPuntos Clave para la llamada al 911\n\n1.  Identifícate y mantén la calma:\n    * Mantente tranquilo y habla con claridad. El operador necesita entenderte.\n    * Indica que tienes una emergencia y, si es posible, proporciona tu nombre.\n\n2.  Proporciona la ubicación exacta:\n    Este es el dato más importante.Di la dirección completa: calle, número, ciudad, y cualquier referencia visual (p.ej., \"frente a la gasolinera\", \"al lado del parque\").\n    * Si no conoces la dirección exacta, describe el lugar lo mejor que puedas: \"estamos en la autopista, en el kilómetro 50, en el carril sur\".\n    * Si estás llamando desde un teléfono móvil, el operador podría tener una ubicación aproximada, pero siempre es mejor confirmarla.\n\n3.  Describe la emergencia:\n    * Sé específico y conciso. Describe lo que está ocurriendo.\n    * Ejemplos: \"Hay un incendio en el edificio\", \"un accidente de tráfico con varias personas heridas\", \"una persona tiene un ataque al corazón\".\n    * En el caso de una quemadura, di: \"una persona tiene una quemadura química/eléctrica grave\", \"el brazo de mi amigo está en llamas\".\n\n4.  Describe el estado de la víctima (o las víctimas):\n    * Informa cuántas personas están afectadas.\n    * Describe la edad aproximada y el sexo de la persona, si es relevante.\n    * Describe el estado de la persona: ¿está consciente?, ¿respira?, ¿sangra?, ¿cuáles son los síntomas que presenta?\n\n5.  **Proporciona detalles adicionales:**\n    * ¿Existe algún riesgo para el personal de emergencia? (p.ej., \"el edificio está a punto de colapsar\", \"hay cables de alta tensión caídos\").\n    * ¿Qué tipo de ayuda necesitas? (ambulancia, bomberos, policía).\n\n Referir a la persona a un centro de salud\n\nDespués de la llamada al 911, es importante prepararse para la llegada de los servicios de emergencia. Sin embargo, en algunos casos, especialmente si la quemadura es menor, se podría considerar trasladar a la persona por cuenta propia a un centro de salud.\n\n**Condiciones en las que se debe llamar al 911 (no transportar por cuenta propia):**\n\n* Cualquier quemadura eléctrica.\n* Quemaduras de tercer grado** (piel carbonizada, blanca o con aspecto de cuero).\n*Quemaduras en áreas críticas:cara, manos, pies, genitales o articulaciones principales.\n* Quemaduras químicas que sean grandes o que la sustancia sea desconocida.\n* Si la víctima es un niño (menor de 5 años) o un adulto mayor.\n* Si la quemadura cubre un área grande del cuerpo (más grande que la palma de la mano de la víctima).\n* Si la víctima tiene dificultad para respirar o está en shock.\n* Si sospechas de un daño interno (en el caso de quemaduras eléctricas).\n\nSi decides transportar a la persona (solo en casos de quemaduras leves):\n\n* Estabiliza a la persona** y haz los primeros auxilios necesarios (como enjuagar la quemadura química).\n* Conduce con cuidado y rápido a la clínica u hospital más cercano.\n* Si es posible, llama al centro de salud con antelación para avisar que vas en camino.',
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
                                          'https://youtu.be/cECkv6xUuTY?si=C_gmB3XK1HbEByNJ',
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
