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
import 'pagina_emergencias_r_c_p_model.dart';
export 'pagina_emergencias_r_c_p_model.dart';

class PaginaEmergenciasRCPWidget extends StatefulWidget {
  const PaginaEmergenciasRCPWidget({super.key});

  static String routeName = 'pagina_emergencias_RCP';
  static String routePath = '/paginaEmergenciasRCP';

  @override
  State<PaginaEmergenciasRCPWidget> createState() =>
      _PaginaEmergenciasRCPWidgetState();
}

class _PaginaEmergenciasRCPWidgetState extends State<PaginaEmergenciasRCPWidget>
    with TickerProviderStateMixin {
  late PaginaEmergenciasRCPModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaEmergenciasRCPModel());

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
                          'RCP en adultos',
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
                          'La Reanimación Cardiopulmonar (RCP) es un procedimiento de emergencia vital para salvar la vida de una persona que ha sufrido un paro cardíaco. Su objetivo es mantener el flujo de sangre y oxígeno hacia el cerebro y otros órganos vitales hasta que llegue la ayuda médica profesional. La RCP de alta calidad y sin interrupciones es la clave para la supervivencia.\n\nPaso a Paso de la RCP en Adultos\n1. Evalúa la Escena y la Persona\n\nAsegúrate de que la escena es segura para ti y para la víctima.\n\nVerifica el estado de conciencia: Toca a la persona, háblale en voz alta y pregunta: \"¿Se encuentra bien?\".\n\n2. Activa el Sistema de Emergencia\n\nSi la persona no responde, pide ayuda inmediatamente.\n\nLlama al 911 o al número de emergencia local y, si hay alguien más contigo, pídele que busque un DEA (Desfibrilador Externo Automático).\n\n3. Inicia las Compresiones (Paso C)\n\nAcuéstate a un lado de la víctima, de rodillas.\n\nColoca el talón de una mano en el centro del pecho de la víctima (en el esternón, entre los pezones).\n\nColoca la otra mano encima de la primera, entrelazando los dedos.\n\nMantén los brazos rectos, usa el peso de tu cuerpo y presiona fuerte y rápido.\n\nFrecuencia: 100 a 120 compresiones por minuto (al ritmo de la canción \"Stayin\' Alive\").\n\nProfundidad: Al menos 5 cm (2 pulgadas).\n\n4. Abre la Vía Aérea (Paso A)\n\nDespués de 30 compresiones, inclina suavemente la cabeza de la víctima hacia atrás con una mano y eleva el mentón con los dedos de la otra mano.\n\n5. Da las Respiraciones (Paso B)\n\nCon la vía aérea abierta, tapa la nariz de la víctima.\n\nHaz un sello hermético con tu boca sobre la boca de la víctima.\n\nDa 2 respiraciones de rescate, asegurándote de que el pecho se eleva en cada una.\n\n6. Continúa el Ciclo\n\nContinúa el ciclo de 30 compresiones y 2 respiraciones de rescate hasta que:\n\nLa persona empiece a moverse.\n\nLlegue el personal de emergencia.\n\nTe sientas agotado y no puedas continuar.\n\nImportante: Si no te sientes cómodo dando respiraciones de rescate, puedes realizar solo compresiones torácicas continuas y sin interrupciones hasta que llegue la ayuda.\n\nAviso Importante\nEste manual es una guía, pero no sustituye un curso formal de RCP con un instructor certificado. Te recomendamos encarecidamente buscar capacitación práctica para dominar estas habilidades.',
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
                                          'https://youtu.be/FEayzgNGGBQ?si=2ok9dBnQkLfvUi5D',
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
