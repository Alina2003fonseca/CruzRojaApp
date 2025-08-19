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
import 'pagina_botiquin_bioseguridad_model.dart';
export 'pagina_botiquin_bioseguridad_model.dart';

class PaginaBotiquinBioseguridadWidget extends StatefulWidget {
  const PaginaBotiquinBioseguridadWidget({super.key});

  static String routeName = 'pagina_botiquin_bioseguridad';
  static String routePath = '/paginaBotiquinBioseguridad';

  @override
  State<PaginaBotiquinBioseguridadWidget> createState() =>
      _PaginaBotiquinBioseguridadWidgetState();
}

class _PaginaBotiquinBioseguridadWidgetState
    extends State<PaginaBotiquinBioseguridadWidget>
    with TickerProviderStateMixin {
  late PaginaBotiquinBioseguridadModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaBotiquinBioseguridadModel());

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
                'https://thumbs.dreamstime.com/b/icono-de-la-l%C3%ADnea-negra-bioseguridad-elemento-aislado-del-vector-trazo-editable-362130347.jpg',
                width: 110.0,
                height: 75.0,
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
                          'Bioseguridad en emergencias',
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
                          'La bioseguridad en el contexto de las emergencias es un conjunto de protocolos y medidas preventivas que buscan proteger tanto al personal de primeros auxilios como a la persona afectada de la exposición a agentes biológicos (virus, bacterias, hongos, etc.) y fluidos corporales potencialmente infecciosos.\n\nEn situaciones de emergencia, la prioridad es atender a la víctima, pero nunca se debe comprometer la seguridad del rescatista. Aquí se describen los principios y medidas de bioseguridad esenciales.\n\n1. Principios Fundamentales de la Bioseguridad\nPrincipio de universalidad: Considere a todos los pacientes y sus fluidos corporales (sangre, saliva, orina, heces, secreciones) como potencialmente infecciosos, independientemente de su diagnóstico. Siempre use precauciones estándar.\n\nUso de barreras de protección: Utilice equipo de protección personal (EPP) para evitar el contacto directo con cualquier fluido corporal.\n\nManejo seguro de materiales cortopunzantes: Deseche de manera adecuada agujas, bisturís, vidrios rotos y otros objetos que puedan causar lesiones.\n\n2. Equipo de Protección Personal (EPP) Esencial\nEl EPP actúa como una barrera entre el rescatista y los posibles agentes infecciosos.\n\nGuantes desechables: Son la barrera más importante. Deben usarse en cualquier situación donde se pueda tener contacto con sangre, fluidos corporales, heridas o mucosas.\n\nMascarilla de protección: Previene la inhalación de partículas en el aire. Existen diferentes tipos, como las mascarillas quirúrgicas o las N95 (o equivalentes, como FFP2), que ofrecen un mayor nivel de filtración.\n\nProtección ocular: Las gafas de seguridad o protectores faciales evitan que salpicaduras de fluidos corporales entren en los ojos, que son una vía de entrada para muchos patógenos.\n\nBata o delantal impermeable: Protege la ropa y la piel de salpicaduras de sangre y otros fluidos.\n\n3. Protocolos de Actuación en la Emergencia\nEvaluación de la escena: Antes de acercarse a la víctima, evalúe los riesgos. Busque objetos punzocortantes, peligros ambientales y asegúrese de que la escena es segura para usted.\n\nColocación del EPP: Una vez que la escena es segura, póngase el EPP necesario antes de tocar a la víctima.\n\nManejo de heridas y fluidos:\n\nControl de hemorragias: Siempre use guantes al aplicar presión directa sobre una herida.\n\nLimpieza de la herida: Use gasas estériles y evite el contacto directo con la sangre.\n\nResiduos: Deseche todos los materiales contaminados (guantes, gasas, apósitos) en bolsas de plástico selladas o contenedores especiales.\n\nManejo de incidentes con objetos punzocortantes: Si tiene que manejar vidrios rotos o agujas, use pinzas. Nunca los manipule directamente con las manos. Deséchelos en un contenedor rígido y resistente a pinchazos.\n\nReanimación cardiopulmonar (RCP): Si es necesario realizar RCP, use una mascarilla de barrera con válvula unidireccional para evitar el contacto directo con la boca y los fluidos de la víctima.\n\n4. Acciones Posteriores a la Atención\nRetiro del EPP: Retírese los guantes de manera cuidadosa para evitar el contacto con la superficie exterior contaminada. El orden recomendado es: guantes, protección ocular, bata y, por último, la mascarilla.\n\nLavado de manos: Lávese las manos inmediatamente con agua y jabón después de quitarse el EPP. Si no hay acceso a agua, use un desinfectante de manos a base de alcohol.\n\nNotificación de exposición: Si su piel o mucosas (ojos, nariz, boca) han estado en contacto con fluidos corporales de la víctima, informe de inmediato a su supervisor o a un profesional de la salud para recibir la atención y seguimiento médico necesarios.\n\nLa bioseguridad no es una opción, es una responsabilidad. La correcta aplicación de estas medidas asegura la protección del rescatista y le permite brindar una ayuda efectiva y segura.',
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
                                            'https://youtu.be/f2cCJuQ_ozk?si=B_n8oOiMkCLnIxei',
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
