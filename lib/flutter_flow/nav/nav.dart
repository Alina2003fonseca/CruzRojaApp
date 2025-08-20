import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NavBarPage() : SplashPageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? NavBarPage() : SplashPageWidget(),
        ),
        FFRoute(
          name: SignUpPageWidget.routeName,
          path: SignUpPageWidget.routePath,
          builder: (context, params) => SignUpPageWidget(),
        ),
        FFRoute(
          name: SignInPageWidget.routeName,
          path: SignInPageWidget.routePath,
          builder: (context, params) => SignInPageWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'HomePage')
              : HomePageWidget(),
        ),
        FFRoute(
          name: SignOutPageWidget.routeName,
          path: SignOutPageWidget.routePath,
          builder: (context, params) => SignOutPageWidget(),
        ),
        FFRoute(
          name: CreateTaskPageWidget.routeName,
          path: CreateTaskPageWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'CreateTaskPage')
              : CreateTaskPageWidget(),
        ),
        FFRoute(
          name: CapacitacionPageWidget.routeName,
          path: CapacitacionPageWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'CapacitacionPage')
              : CapacitacionPageWidget(),
        ),
        FFRoute(
          name: UnidadesPageWidget.routeName,
          path: UnidadesPageWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'UnidadesPage')
              : UnidadesPageWidget(),
        ),
        FFRoute(
          name: ChatdelTurnoPageWidget.routeName,
          path: ChatdelTurnoPageWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'ChatdelTurnoPage')
              : ChatdelTurnoPageWidget(
                  turnoId: params.getParam(
                    'turnoId',
                    ParamType.String,
                  ),
                ),
        ),
        FFRoute(
          name: TurnosActualesPageWidget.routeName,
          path: TurnosActualesPageWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'TurnosActualesPage')
              : TurnosActualesPageWidget(),
        ),
        FFRoute(
          name: SplashPageWidget.routeName,
          path: SplashPageWidget.routePath,
          builder: (context, params) => SplashPageWidget(),
        ),
        FFRoute(
          name: MovilizacionPageWidget.routeName,
          path: MovilizacionPageWidget.routePath,
          builder: (context, params) => MovilizacionPageWidget(),
        ),
        FFRoute(
          name: ProtocoloPageWidget.routeName,
          path: ProtocoloPageWidget.routePath,
          builder: (context, params) => ProtocoloPageWidget(),
        ),
        FFRoute(
          name: QuemdurasPageWidget.routeName,
          path: QuemdurasPageWidget.routePath,
          builder: (context, params) => QuemdurasPageWidget(),
        ),
        FFRoute(
          name: ManualQuemaduraPageWidget.routeName,
          path: ManualQuemaduraPageWidget.routePath,
          builder: (context, params) => ManualQuemaduraPageWidget(),
        ),
        FFRoute(
          name: ManualControlPageWidget.routeName,
          path: ManualControlPageWidget.routePath,
          builder: (context, params) => ManualControlPageWidget(),
        ),
        FFRoute(
          name: ManualBotiquinPageWidget.routeName,
          path: ManualBotiquinPageWidget.routePath,
          builder: (context, params) => ManualBotiquinPageWidget(),
        ),
        FFRoute(
          name: ManualProtocoloWidget.routeName,
          path: ManualProtocoloWidget.routePath,
          builder: (context, params) => ManualProtocoloWidget(),
        ),
        FFRoute(
          name: ManualEmergenciasMedicasWidget.routeName,
          path: ManualEmergenciasMedicasWidget.routePath,
          builder: (context, params) => ManualEmergenciasMedicasWidget(),
        ),
        FFRoute(
          name: ManualMovilizaciondePacientesWidget.routeName,
          path: ManualMovilizaciondePacientesWidget.routePath,
          builder: (context, params) => ManualMovilizaciondePacientesWidget(),
        ),
        FFRoute(
          name: CrearTurnoWidget.routeName,
          path: CrearTurnoWidget.routePath,
          builder: (context, params) => CrearTurnoWidget(),
        ),
        FFRoute(
          name: PaginaQuemaduraTermicaWidget.routeName,
          path: PaginaQuemaduraTermicaWidget.routePath,
          builder: (context, params) => PaginaQuemaduraTermicaWidget(),
        ),
        FFRoute(
          name: PaginaQuemaduraQuimicaWidget.routeName,
          path: PaginaQuemaduraQuimicaWidget.routePath,
          builder: (context, params) => PaginaQuemaduraQuimicaWidget(),
        ),
        FFRoute(
          name: PaginaQuemaduraElectricaWidget.routeName,
          path: PaginaQuemaduraElectricaWidget.routePath,
          builder: (context, params) => PaginaQuemaduraElectricaWidget(),
        ),
        FFRoute(
          name: PaginaQuemadura911Widget.routeName,
          path: PaginaQuemadura911Widget.routePath,
          builder: (context, params) => PaginaQuemadura911Widget(),
        ),
        FFRoute(
          name: PaginaQuemaduraEvalInicialWidget.routeName,
          path: PaginaQuemaduraEvalInicialWidget.routePath,
          builder: (context, params) => PaginaQuemaduraEvalInicialWidget(),
        ),
        FFRoute(
          name: PaginaBotiquinHemorragiaWidget.routeName,
          path: PaginaBotiquinHemorragiaWidget.routePath,
          builder: (context, params) => PaginaBotiquinHemorragiaWidget(),
        ),
        FFRoute(
          name: PaginaBotiquinBioseguridadWidget.routeName,
          path: PaginaBotiquinBioseguridadWidget.routePath,
          builder: (context, params) => PaginaBotiquinBioseguridadWidget(),
        ),
        FFRoute(
          name: PaginaBotiquinInmovilizacionWidget.routeName,
          path: PaginaBotiquinInmovilizacionWidget.routePath,
          builder: (context, params) => PaginaBotiquinInmovilizacionWidget(),
        ),
        FFRoute(
          name: PaginaBotiquinCuracionWidget.routeName,
          path: PaginaBotiquinCuracionWidget.routePath,
          builder: (context, params) => PaginaBotiquinCuracionWidget(),
        ),
        FFRoute(
          name: PaginaBotiquinIntrumentalWidget.routeName,
          path: PaginaBotiquinIntrumentalWidget.routePath,
          builder: (context, params) => PaginaBotiquinIntrumentalWidget(),
        ),
        FFRoute(
          name: EscribirMensajePageWidget.routeName,
          path: EscribirMensajePageWidget.routePath,
          builder: (context, params) => EscribirMensajePageWidget(
            turnoId: params.getParam(
              'turnoId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: PanelAdminUsuariosWidget.routeName,
          path: PanelAdminUsuariosWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'PanelAdminUsuarios')
              : PanelAdminUsuariosWidget(),
        ),
        FFRoute(
          name: PaginaSignosEvaluacionWidget.routeName,
          path: PaginaSignosEvaluacionWidget.routePath,
          builder: (context, params) => PaginaSignosEvaluacionWidget(),
        ),
        FFRoute(
          name: PaginaSignosRitmocardiacoWidget.routeName,
          path: PaginaSignosRitmocardiacoWidget.routePath,
          builder: (context, params) => PaginaSignosRitmocardiacoWidget(),
        ),
        FFRoute(
          name: SolicitarUnidadPageWidget.routeName,
          path: SolicitarUnidadPageWidget.routePath,
          builder: (context, params) => SolicitarUnidadPageWidget(),
        ),
        FFRoute(
          name: PaginaSignosRespiracionWidget.routeName,
          path: PaginaSignosRespiracionWidget.routePath,
          builder: (context, params) => PaginaSignosRespiracionWidget(),
        ),
        FFRoute(
          name: PaginaSignosPresionWidget.routeName,
          path: PaginaSignosPresionWidget.routePath,
          builder: (context, params) => PaginaSignosPresionWidget(),
        ),
        FFRoute(
          name: PaginaSignosTemperaturaWidget.routeName,
          path: PaginaSignosTemperaturaWidget.routePath,
          builder: (context, params) => PaginaSignosTemperaturaWidget(),
        ),
        FFRoute(
          name: PaginaProtocoloActivacionWidget.routeName,
          path: PaginaProtocoloActivacionWidget.routePath,
          builder: (context, params) => PaginaProtocoloActivacionWidget(),
        ),
        FFRoute(
          name: PaginaProtocoloRolesWidget.routeName,
          path: PaginaProtocoloRolesWidget.routePath,
          builder: (context, params) => PaginaProtocoloRolesWidget(),
        ),
        FFRoute(
          name: PaginaProtocoloEvacuacionWidget.routeName,
          path: PaginaProtocoloEvacuacionWidget.routePath,
          builder: (context, params) => PaginaProtocoloEvacuacionWidget(),
        ),
        FFRoute(
          name: PaginaProtocoloProcedimientoWidget.routeName,
          path: PaginaProtocoloProcedimientoWidget.routePath,
          builder: (context, params) => PaginaProtocoloProcedimientoWidget(),
        ),
        FFRoute(
          name: PaginaProtocoloExtintoresWidget.routeName,
          path: PaginaProtocoloExtintoresWidget.routePath,
          builder: (context, params) => PaginaProtocoloExtintoresWidget(),
        ),
        FFRoute(
          name: PaginaEmergenciasEvalWidget.routeName,
          path: PaginaEmergenciasEvalWidget.routePath,
          builder: (context, params) => PaginaEmergenciasEvalWidget(),
        ),
        FFRoute(
          name: PaginaEmergenciasRCPWidget.routeName,
          path: PaginaEmergenciasRCPWidget.routePath,
          builder: (context, params) => PaginaEmergenciasRCPWidget(),
        ),
        FFRoute(
          name: PaginaEmergenciasObstruccionWidget.routeName,
          path: PaginaEmergenciasObstruccionWidget.routePath,
          builder: (context, params) => PaginaEmergenciasObstruccionWidget(),
        ),
        FFRoute(
          name: PaginaEmergenciasDificultadWidget.routeName,
          path: PaginaEmergenciasDificultadWidget.routePath,
          builder: (context, params) => PaginaEmergenciasDificultadWidget(),
        ),
        FFRoute(
          name: PaginaEmergenciasConvulsionesWidget.routeName,
          path: PaginaEmergenciasConvulsionesWidget.routePath,
          builder: (context, params) => PaginaEmergenciasConvulsionesWidget(),
        ),
        FFRoute(
          name: PaginaMovilizacionSeguridadWidget.routeName,
          path: PaginaMovilizacionSeguridadWidget.routePath,
          builder: (context, params) => PaginaMovilizacionSeguridadWidget(),
        ),
        FFRoute(
          name: PaginaMovilizacionDecisionWidget.routeName,
          path: PaginaMovilizacionDecisionWidget.routePath,
          builder: (context, params) => PaginaMovilizacionDecisionWidget(),
        ),
        FFRoute(
          name: PaginaMovilizacionTransladoWidget.routeName,
          path: PaginaMovilizacionTransladoWidget.routePath,
          builder: (context, params) => PaginaMovilizacionTransladoWidget(),
        ),
        FFRoute(
          name: PaginaMovilizacionLevantamientoWidget.routeName,
          path: PaginaMovilizacionLevantamientoWidget.routePath,
          builder: (context, params) => PaginaMovilizacionLevantamientoWidget(),
        ),
        FFRoute(
          name: PaginaMovilizacionFijacionWidget.routeName,
          path: PaginaMovilizacionFijacionWidget.routePath,
          builder: (context, params) => PaginaMovilizacionFijacionWidget(),
        ),
        FFRoute(
          name: RolesWidget.routeName,
          path: RolesWidget.routePath,
          builder: (context, params) =>
              params.isEmpty ? NavBarPage(initialPage: 'Roles') : RolesWidget(),
        ),
        FFRoute(
          name: AgregarRolWidget.routeName,
          path: AgregarRolWidget.routePath,
          builder: (context, params) => AgregarRolWidget(),
        ),
        FFRoute(
          name: EditarRolCopyWidget.routeName,
          path: EditarRolCopyWidget.routePath,
          builder: (context, params) => EditarRolCopyWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/splashPage';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
