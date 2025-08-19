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
import 'pagina_botiquin_intrumental_model.dart';
export 'pagina_botiquin_intrumental_model.dart';

class PaginaBotiquinIntrumentalWidget extends StatefulWidget {
  const PaginaBotiquinIntrumentalWidget({super.key});

  static String routeName = 'pagina_botiquin_intrumental';
  static String routePath = '/paginaBotiquinIntrumental';

  @override
  State<PaginaBotiquinIntrumentalWidget> createState() =>
      _PaginaBotiquinIntrumentalWidgetState();
}

class _PaginaBotiquinIntrumentalWidgetState
    extends State<PaginaBotiquinIntrumentalWidget>
    with TickerProviderStateMixin {
  late PaginaBotiquinIntrumentalModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaBotiquinIntrumentalModel());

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
                'https://www.shutterstock.com/image-vector/first-aid-kit-medical-care-260nw-2597770987.jpg',
                width: 184.79,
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
                          'Instrumental',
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
                          'El instrumental de primeros auxilios se refiere al conjunto de herramientas y materiales que se utilizan para brindar atención inmediata a una persona que ha sufrido un accidente o una enfermedad repentina. Estos elementos se encuentran organizados en lo que comúnmente se conoce como \"botiquín de primeros auxilios\".\n\nEl contenido de un botiquín puede variar dependiendo del entorno (casa, automóvil, oficina, etc.) y las necesidades específicas de las personas. Sin embargo, hay un conjunto de elementos básicos que son esenciales para la mayoría de las situaciones.\n\nA continuación, se detalla el instrumental de primeros auxilios más común y su uso:\n\n1. Elementos de Protección Personal\nGuantes desechables (de látex o nitrilo): Son fundamentales para proteger tanto al socorrista como a la víctima del contacto con sangre y otros fluidos corporales, previniendo la transmisión de enfermedades.\n\nMascarilla de protección facial: Se utiliza para realizar reanimación cardiopulmonar (RCP) boca a boca, evitando el contacto directo con la persona.\n\n2. Instrumental para Curación de Heridas\nGasas estériles: Se usan para limpiar, cubrir heridas y aplicar presión directa para controlar hemorragias. Vienen en diferentes tamaños.\n\nVendas elásticas y de gasa: Sirven para sujetar apósitos, aplicar presión en heridas y realizar vendajes compresivos o de inmovilización.\n\nApósitos adhesivos (curitas): Vienen en varios tamaños y se usan para cubrir pequeñas heridas o cortes.\n\nEsparadrapo o cinta adhesiva médica: Para fijar gasas, vendajes y apósitos.\n\nAlgodón: Aunque no se recomienda su uso directamente en heridas abiertas (ya que puede dejar residuos), es útil para aplicar antisépticos en la piel sana o limpiar instrumental.\n\n3. Instrumental de Corte y Manipulación\nTijeras de punta roma o de botón: Son esenciales para cortar vendas, gasas, ropa de la víctima (en caso de ser necesario para exponer una herida) y otros materiales de curación sin riesgo de dañar la piel.\n\nPinzas: Se utilizan para retirar astillas, pequeños objetos o escombros de una herida.\n\n4. Soluciones y Cremas\nAntisépticos (povidona yodada o clorhexidina): Previenen la infección de las heridas. Se aplican sobre la zona afectada.\n\nSuero fisiológico: Se usa para limpiar heridas, lavar ojos en caso de irritación o cuerpos extraños, o enjuagar áreas lesionadas.\n\nJabón neutro: Para limpiar las manos del socorrista y lavar la piel alrededor de la herida antes de desinfectarla.\n\nUngüento antibiótico: Se aplica sobre la herida una vez limpia y desinfectada para prevenir infecciones y mantenerla húmeda, lo que favorece la cicatrización.\n\n5. Instrumental de Diagnóstico y Otros\nTermómetro: Para medir la temperatura corporal y detectar fiebre.\n\nLinterna: Útil para examinar heridas en condiciones de poca luz o para iluminar la zona de trabajo.\n\nVendaje triangular (pañuelo): Un elemento versátil que se puede usar como cabestrillo para inmovilizar un brazo, como vendaje para la cabeza o como compresa para controlar una hemorragia.\n\nFérulas improvisadas (o comerciales): Para inmovilizar fracturas o luxaciones. Se pueden usar tablillas de madera, cartón, periódicos enrollados, etc.\n\nPuntos Clave\nRevisión periódica: Es fundamental revisar el botiquín regularmente para reponer materiales usados y desechar aquellos que estén caducados.\n\nAlmacenamiento: El botiquín debe estar en un lugar accesible y conocido, pero fuera del alcance de los niños.\n\nCapacitación: El instrumental es solo una parte. Lo más importante es saber cómo y cuándo utilizar cada elemento. La capacitación en primeros auxilios es esencial para usar estos instrumentos de manera segura y efectiva.',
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
                                          'https://youtu.be/20zBLNYRqvI?si=bltj1udOWRppmTni',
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
