import 'package:flutter/material.dart';

import '../models/persona.dart';
import '../screens/home_screen.dart';
import '../screens/personal_screen.dart';
import '../screens/widget_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const home = '/';
  static const personal = '/personal';
  static const widgets = '/widgets';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const HomePage(),
        );
      case personal:
        final persona = settings.arguments;
        if (persona is! Persona) {
          throw ArgumentError('La ruta /personal necesita una Persona.');
        }
        return MaterialPageRoute<Persona>(
          settings: settings,
          builder: (_) => PersonalScreen(persona: persona),
        );
      case widgets:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const WidgetScreen(),
        );
      default:
        return null;
    }
  }
}
