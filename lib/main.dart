import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'models/consigna.dart';
import 'data/game_state.dart';
import 'screens/setup_screen.dart';
import 'screens/round_screen.dart';
import 'screens/game_over_screen.dart';
import 'ui/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final jsonString = await rootBundle.loadString('assets/consignas.json');
  final data = jsonDecode(jsonString) as Map<String, dynamic>;
  final categorias = (data['categories'] as List)
      .map((c) => Categoria.fromJson(c as Map<String, dynamic>))
      .toList();

  runApp(MyApp(categorias: categorias));
}

class MyApp extends StatelessWidget {
  final List<Categoria> categorias;
  final GameState gameState = GameState();

  MyApp({super.key, required this.categorias});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Juego de Consignas',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.temaApp(),
      initialRoute: '/',
      routes: {
        '/': (context) => SetupScreen(gameState: gameState),
        '/round': (context) =>
            RoundScreen(gameState: gameState, categorias: categorias),
        '/gameover': (context) => GameOverScreen(gameState: gameState),
      },
    );
  }
}