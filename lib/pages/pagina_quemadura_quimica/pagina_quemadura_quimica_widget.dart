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
import 'pagina_quemadura_quimica_model.dart';
export 'pagina_quemadura_quimica_model.dart';

class PaginaQuemaduraQuimicaWidget extends StatefulWidget {
  const PaginaQuemaduraQuimicaWidget({super.key});

  static String routeName = 'pagina_quemadura_quimica';
  static String routePath = '/paginaQuemaduraQuimica';

  @override
  State<PaginaQuemaduraQuimicaWidget> createState() =>
      _PaginaQuemaduraQuimicaWidgetState();
}

class _PaginaQuemaduraQuimicaWidgetState
    extends State<PaginaQuemaduraQuimicaWidget> with TickerProviderStateMixin {
  late PaginaQuemaduraQuimicaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaginaQuemaduraQuimicaModel());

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
                'https://st3.depositphotos.com/24479230/36919/v/950/depositphotos_369193662-stock-illustration-warning-chemical-burns-hazard-symbol.jpg',
                width: 71.19,
                height: 100.0,
                fit: BoxFit.contain,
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
                          'Quemadura Quimica',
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
                          'Las quemaduras químicas son lesiones graves que requieren una actuación rápida y adecuada. A continuación, se presenta una capacitación breve sobre los primeros auxilios en caso de quemadura química. Es importante recordar que esta información no reemplaza la capacitación profesional y que, en caso de quemadura grave, se debe buscar atención médica de emergencia de inmediato.\nPrincipios clave:\n\nPrioridad: ¡Detener la quemadura!\nEl objetivo principal es eliminar el agente químico de la piel lo más rápido posible para evitar que siga dañando los tejidos.\nSeguridad personal:Antes de ayudar a la persona afectada, asegúrate de que no corres peligro. Usa equipo de protección personal (EPP) como guantes, gafas y ropa protectora si la situación lo requiere.\nAgua, agua, y más agua:El agua es el tratamiento más eficaz para la mayoría de las quemaduras químicas. El enjuague debe ser abundante y prolongado.\n\nPasos a seguir:\n\n1.  Eliminar la causa:Si es un polvo, cepíllalo suavemente y con cuidado antes de usar agua para evitar que la reacción química se intensifique. Si es un líquido, retira el exceso con una tela absorbente.\n2.  Retirar la ropa y joyas: Quita rápidamente la ropa, joyas, cinturones, zapatos y cualquier otro elemento que haya estado en contacto con la sustancia química. Hazlo con cuidado para no irritar más la piel.\n3.  Enjuagar con agua:\n    * Mantén la zona afectada bajo un chorro de agua fría (no helada) durante al menos 20 minutos.\n    * No uses un chorro de agua fuerte para no dañar más la piel.\n    * Si la quemadura está en la cara o los ojos, enjuaga con abundante agua, manteniendo los párpados abiertos si es en los ojos.\n    * Si la quemadura es grande, usa una ducha de emergencia si está disponible.\n4.  **Cubrir la quemadura:**\n    * Después del enjuague, cubre la zona con un apósito estéril seco o con una tela limpia (como una sábana).\n    * Evita usar algodón, cremas, ungüentos o hielo directamente sobre la quemadura.\n    * Si los dedos de las manos o los pies están quemados, sepáralos con gasas limpias y secas.\n5.  Buscar ayuda médica:\n    * Las quemaduras químicas siempre requieren atención médica. Llama a los servicios de emergencia (911 o el número local) o traslada a la persona a un centro médico.\n    * Si es posible, lleva el envase o la ficha de seguridad de la sustancia química (MSDS) para que los profesionales médicos sepan qué producto fue el causante de la quemadura.\n6.  Controlar el estado de la persona:\n    Observa si la persona presenta signos de shock (piel fría y húmeda, pulso débil, respiración superficial).\n    * Mantén a la persona tranquila y abrígala para evitar la pérdida de calor corporal.\n\nQué NO hacer:\n\n* No apliques ungüentos, cremas, ni remedios caseros.\n* No intentes neutralizar la sustancia química con otra sustancia. Esto puede causar una reacción aún más fuerte.\n* No rompas las ampollas.\n* No intentes despegar la ropa que esté adherida a la quemadura.\n* No dejes a la persona sola.\n* No enfríes demasiado a la persona, solo la zona afectada.',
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
                                          'https://youtu.be/Z6URGjIqTnk?si=SAMsONSIh85DrHJo',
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
                                              'https://youtu.be/s4yDv44R0W4?si=xaTJLMs-5hc6goLH',
                                          autoPlay: false,
                                          looping: true,
                                          mute: true,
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
