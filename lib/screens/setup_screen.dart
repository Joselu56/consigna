import 'package:flutter/material.dart';
import '../data/game_state.dart';
import '../ui/theme.dart';

class SetupScreen extends StatefulWidget {
  final GameState gameState;
  const SetupScreen({super.key, required this.gameState});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final List<TextEditingController> _controllers = [];

  @override
  void initState() {
    super.initState();
    _controllers.add(TextEditingController());
    _controllers.add(TextEditingController());
  }

  void _agregarCampo() {
    if (_controllers.length >= 6) return;
    setState(() => _controllers.add(TextEditingController()));
  }

  void _quitarCampo(int index) {
    if (_controllers.length <= 2) return;
    setState(() {
      _controllers[index].dispose();
      _controllers.removeAt(index);
    });
  }

  void _empezar() {
    final nombres = <String>[];
    for (final c in _controllers) {
      final t = c.text.trim();
      if (t.isNotEmpty) nombres.add(t);
    }
    if (nombres.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Necesitás al menos 2 jugadores')),
      );
      return;
    }
    widget.gameState.initJugadores(nombres);
    Navigator.pushNamed(context, '/round');
  }

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalJugadores = _controllers.length;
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
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                child: Column(
                  children: [
                    const Text(
                      '🎲 Juego de Consignas',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Cargá los jugadores y empezá la partida',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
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
                            itemCount: _controllers.length,
                            itemBuilder: (context, i) {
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
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 4),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: color,
                                        foregroundColor: Colors.white,
                                        child: Text('${i + 1}'),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: TextField(
                                          controller: _controllers[i],
                                          style: const TextStyle(
                                              fontSize: 18),
                                          decoration: InputDecoration(
                                            labelText:
                                                'Jugador ${i + 1}',
                                            labelStyle: const TextStyle(
                                                fontSize: 16),
                                            border: InputBorder.none,
                                          ),
                                        ),
                                      ),
                                      if (totalJugadores > 2)
                                        IconButton(
                                          icon: const Icon(
                                              Icons.remove_circle,
                                              color: Colors.redAccent),
                                          onPressed: () =>
                                              _quitarCampo(i),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (totalJugadores < 6)
                          OutlinedButton.icon(
                            onPressed: _agregarCampo,
                            icon: const Icon(Icons.person_add),
                            label: const Text('Agregar jugador'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor:
                                  const Color(0xFF3949AB),
                              side: const BorderSide(
                                  color: Color(0xFF3949AB)),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 14),
                              textStyle: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _empezar,
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Empezar juego'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2E7D32),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 18),
                              textStyle: const TextStyle(
                                  fontSize: 19,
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