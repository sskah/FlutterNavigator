import 'package:devfest/model/talk.dart';
import 'package:devfest/navigation/app_routes.dart';
import 'package:devfest/ui/screens/about_screen.dart';
import 'package:devfest/ui/screens/home_screen.dart';
import 'package:devfest/ui/screens/login_screen.dart';
import 'package:devfest/ui/screens/signin_screen.dart';
import 'package:devfest/ui/screens/splash_screen.dart';
import 'package:devfest/ui/screens/talk_detail_screen.dart';
import 'package:flutter/material.dart';

class AppNavigation {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // MAPEAMENTO DAS ROTAS

      case AppRoutes.splash:
        return MaterialPageRoute(
          builder:
              (
                context,
              ) => // O context representa "o momento" em que o app está, para se localizar no fluxo do app
              SplashScreen(
                onNavigateToLogin: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.login,
                  ); //usamos pushReplacementNamed para substituir a tela splash pela tela de destino, nesse caso, a tela de login
                },
              ),
        );

      // Mapeamento da Login Screen
      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (context) => LoginScreen(
            onLoginClick: (email) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.home,
                (route) => false,
                arguments: email,
              );
            },
            onSignInClick: (email) {
              Navigator.pushNamed(context, AppRoutes.signIn, arguments: email);
            },
          ),
        );

      case AppRoutes.signIn:
        final email = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (context) => SignInScreen(
            email: email,
            onCreateAccountClick: (email) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.home,
                (route) => false,
                arguments: email,
              );
            },
            onBackClick: () {
              Navigator.pop(context);
            },
          ),
        );

      case AppRoutes.home:
        final email = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (context) => HomeScreen(
            email: email,
            onAboutClick: () {
              Navigator.pushNamed(context, AppRoutes.about);
            },
            onSpeakerClick: (talk) {
              Navigator.pushNamed(context, AppRoutes.detail, arguments: talk);
            },
            onLogoutClick: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (route) => false,
              );
            },
          ),
        );

      case AppRoutes.detail:
        final talk = settings.arguments as Talk?;
        return MaterialPageRoute(
          builder: (context) => TalkDetailScreen(
            talk: talk,
            onBackClick: () {
              Navigator.pop(context);
            },
          ),
        );

      case AppRoutes.about:
        return MaterialPageRoute(
          builder: (context) => AboutScreen(
            onBackClick: () {
              Navigator.pop(context);
            },
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Rota não encontrada'))),
        );
    }
  }
}
