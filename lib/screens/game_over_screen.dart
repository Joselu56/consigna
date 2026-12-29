import 'package:flutter/material.dart';
import '../data/game_state.dart';
import '../ui/theme.dart';

class GameOverScreen extends StatelessWidget {
  final GameState gameState;
  const GameOverScreen({super.key, required this.gameState});

  @override
  Widget build(BuildContext context) {
    final ganador = gameState.ganador;
    final ordenados = List.of(gameState.jugadores)
      ..sort((a, b) => b.puntos.compareTo(a.puntos));

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3949AB), Color(0xFF5C6BC0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 8),
                child: Column(
                  children: [
                    const Icon(Icons.emoji_events,
                        color: Color(0xFFFFD54F), size: 84),
                    const SizedBox(height: 12),
                    Text(
                      '¡${ganador?.nombre ?? "Nadie"} gana!',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Llegó a ${ganador?.puntos ?? 0} puntos',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(top: 16),
                  decoration: const BoxDecoration(
                    color: AppTheme.fondo,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            itemCount: ordenados.length,
                            itemBuilder: (context, i) {
                              final j = ordenados[i];
                              final esGanador = j.nombre == ganador?.nombre;
                              final colores = [
                                const Color(0xFF1E88E5),
                                const Color(0xFF8E24AA),
                                const Color(0xFF2E7D32),
                                const Color(0xFFEF6C00),
                                const Color(0xFFD81B60),
                                const Color(0xFF00897B),
                              ];
                              final color = colores[i % colores.length];
                              return Card(
                                margin: const EdgeInsets.symmetric(
                                    vertical: 6),
                                color: esGanador
                                    ? const Color(0xFFFFF8E1)
                                    : Colors.white,
                                child: ListTile(
                                  contentPadding:
                                      const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 8),
                                  leading: CircleAvatar(
                                    radius: 24,
                                    backgroundColor: color,
                                    foregroundColor: Colors.white,
                                    child: Text(
                                      j.nombre
                                          .substring(0, 1)
                                          .toUpperCase(),
                                      style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w800),
                                    ),
                                  ),
                                  title: Text(
                                    j.nombre,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: esGanador
                                          ? FontWeight.w800
                                          : FontWeight.w600,
                                    ),
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (esGanador)
                                        const Icon(Icons.emoji_events,
                                            color: Color(0xFFFFB300)),
                                      const SizedBox(width: 6),
                                      Text(
                                        '${j.puntos}',
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const Text(' pts',
                                          style: TextStyle(
                                              fontSize: 13,
                                              color: AppTheme
                                                  .textoSecundario)),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pushReplacementNamed(
                                  context, '/');
                            },
                            icon: const Icon(Icons.replay),
                            label: const Text('Nueva partida'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2E7D32),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 18),
                              textStyle: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800),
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
    );
  }
}