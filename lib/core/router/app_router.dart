import 'package:cardholder/core/router/router_path_names.dart';
import 'package:cardholder/presentation/auth/pages/auth_page.dart';
import 'package:cardholder/presentation/auth/pages/signin_page.dart';
import 'package:cardholder/presentation/auth/pages/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();

  static final messengerKey = GlobalKey<ScaffoldMessengerState>();

  static final AppRouter instance = AppRouter._();

  static BuildContext? get navContext => _navigatorKey.currentContext;

  //final ctx = navigatorKey.currentState?.overlay?.context;

  final GoRouter router = GoRouter(
    navigatorKey: _navigatorKey,
    initialLocation: "/auth",
    routes: [
      GoRoute(
        path: '/',
        name: RouterPathNames.initialPath,
        builder: (context, state) => const Scaffold(),
      ),
      GoRoute(
        path: '/auth',
        name: RouterPathNames.auth,
        builder: (context, state) => const AuthPage(),
        routes: [
          GoRoute(
            path: '/sign-up',
            name: RouterPathNames.signUp,
            builder: (context, state) => const SignupPage(),
          ),
          GoRoute(
            path: '/sign-in',
            name: RouterPathNames.signIn,
            builder: (context, state) => const SigninPage(),
          ),
        ],
      ),
    ],
  );
}
