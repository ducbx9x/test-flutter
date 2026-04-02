import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test/bloc/counter_bloc.dart';
import 'package:test/bloc/setting_bloc.dart';
import 'package:test/detail_page.dart';
import 'package:test/login_page.dart';
import 'package:test/di.dart';
import 'package:test/home_page.dart';

class AppRouteConstant {
  AppRouteConstant._();

  static const String initial = '/';
  static const String detailPage = '/detal_page';
  static const String loginScreen = '/login-page';
  static const String register = '/register';
  static const String myHomePage = '/my-home-page';
  static const String watchMovie = '/watch-movie';
  static const String movieHistory = '/movie-history';
  static const String movieListPage = '/movie-list-page';

  // Nested Key
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
}

class AppRoutes {
  static final AppRoutes _singleton = AppRoutes._internal();

  factory AppRoutes() {
    return _singleton;
  }

  AppRoutes._internal();

  /// Khai báo các màn hình mới tại đây
  GoRouter router = GoRouter(
    initialLocation: AppRouteConstant.initial,
    navigatorKey: AppRouteConstant.navigatorKey,
    routes: <RouteBase>[
      GoRoute(
        path: AppRouteConstant.initial,
        builder: (BuildContext context, GoRouterState state) {
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt.get<CounterBloc>()),
              BlocProvider.value(value: getIt.get<SettingBloc>()),
            ],
            child: const LoginProvidePage(),
          );
        },
      ),

      GoRoute(
        path: AppRouteConstant.detailPage,
        builder: (BuildContext context, GoRouterState state) {
          return DetailProviderPage();
        },
      ),

      GoRoute(
        path: AppRouteConstant.loginScreen,
        builder: (BuildContext context, GoRouterState state) {
          return LoginProvidePage();
        },
      ),
    ],
  );
}
