import 'package:flutter/material.dart';
import '../data/game_state.dart';
import '../models/consigna.dart';
import '../models/jugador.dart';
import '../ui/theme.dart';

class RoundScreen extends StatefulWidget {
  final GameState gameState;
  final List<Categoria> categorias;
  const RoundScreen({super.key, required this.gameState, required this.categorias});

  @override
  State<RoundScreen> createState() => _RoundScreenState();
}

class _RoundScreenState extends State<RoundScreen> {
  String? _modoSeleccionado;

  void _elegirConsigna() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Elegí la temática',
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        _itemTematica(
                          ctx,
                          'Random (todas)',
                          AppTheme.estiloPara('random'),
                          () {
                            Navigator.pop(ctx);
                            _iniciar('random');
                          },
                        ),
                        ...widget.categorias
                            .where((c) => c.id != 'random')
                            .map((c) {
                          final est = AppTheme.estiloPara(c.id);
                          return _itemTematica(
                            ctx,
                            c.name,
                            est,
                            () {
                              Navigator.pop(ctx);
                              _iniciar(c.id);
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _itemTematica(
      BuildContext ctx, String titulo, CategoriaEstilo est, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Material(
        color: est.colorPrimario.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: est.colorPrimario,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(est.icono, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(est.emoji, style: const TextStyle(fontSize: 26)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _iniciar(String modo) {
    setState(() {
      _modoSeleccionado = modo;
      widget.gameState.iniciarJugada(widget.categorias, modo);
    });
  }

  void _cambiarConsigna() {
    if (_modoSeleccionado == null) return;
    final ok = widget.gameState
        .cambiarConsigna(widget.categorias, _modoSeleccionado!);
    if (ok) {
      setState(() {});
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              'No se puede cambiar la consigna: la ronda ya está en curso'),
        ),
      );
    }
  }

  void _juzgar(String nombre, bool acerto) {
    setState(() {
      final termino = widget.gameState.juzgarJugador(nombre, acerto);
      if (termino && widget.gameState.juegoTerminado) {
        Navigator.pushReplacementNamed(context, '/gameover');
      }
    });
  }

  void _continuarTrasMensaje() {
    setState(() {
      widget.gameState.continuarTrasJugada();
    });
  }

  @override
  Widget build(BuildContext context) {
    final gs = widget.gameState;
    final arbitro = gs.arbitro;
    final siguienteArbitro = gs.proximoArbitroNombre;

    if (gs.juegoTerminado) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/gameover');
      });
    }

    final categoriaId = AppTheme.categoriaDeConsigna(gs.consignaActual?.id);
    final estilo = AppTheme.estiloPara(categoriaId);

    final jugadorActual = gs.pendientesEnRonda.isNotEmpty
        ? gs.pendientesEnRonda.first
        : null;

    final hayMensaje = gs.mensajeResultado != null;
    final jugadaCerrada = gs.consignaActual == null;

    return Scaffold(
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [estilo.colorPrimario, estilo.colorSecundario],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(estilo.icono,
                              color: Colors.white, size: 26),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Árbitro: ${arbitro.nombre}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'No responde: solo lee y juzga',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.85),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(estilo.emoji,
                            style: const TextStyle(fontSize: 30)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _chip(
                          icon: Icons.repeat,
                          label: 'Ronda ${gs.numeroRonda}',
                        ),
                        const SizedBox(width: 8),
                        _chip(
                          icon: Icons.emoji_events,
                          label: 'Meta: ${gs.puntosParaGanar} pts',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: jugadaCerrada && !hayMensaje
                ? _pantallaElegirTarjeta(estilo)
                : hayMensaje
                    ? _pantallaMensaje(
                        gs, estilo, jugadaCerrada, siguienteArbitro)
                    : _pantallaJuego(gs, estilo, jugadorActual),
          ),
        ],
      ),
    );
  }

  Widget _chip({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _pantallaElegirTarjeta(CategoriaEstilo estilo) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: estilo.colorPrimario.withOpacity(0.12),
                borderRadius: BorderRadius.circular(32),
              ),
              child: Icon(estilo.icono,
                  size: 64, color: estilo.colorPrimario),
            ),
            const SizedBox(height: 24),
            const Text(
              'Turno de elegir tarjeta',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'El árbitro elige la temática o deja que sea random',
              style: TextStyle(
                fontSize: 15,
                color: AppTheme.textoSecundario,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _elegirConsigna,
              icon: const Icon(Icons.style),
              label: const Text('Elegir tarjeta'),
              style: ElevatedButton.styleFrom(
                backgroundColor: estilo.colorPrimario,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                    horizontal: 36, vertical: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pantallaMensaje(GameState gs, CategoriaEstilo estilo,
      bool jugadaCerrada, String siguienteArbitro) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(
                  jugadaCerrada ? Icons.emoji_events : Icons.autorenew,
                  size: 56,
                  color: estilo.colorPrimario,
                ),
                const SizedBox(height: 12),
                Text(
                  gs.mensajeResultado!,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (gs.ganadoresDePuntos.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: gs.ganadoresDePuntos
                        .map((n) => Chip(
                              avatar: const Icon(Icons.add_circle,
                                  color: Colors.green),
                              label: Text('$n +1'),
                              backgroundColor: Colors.green.shade50,
                            ))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (jugadaCerrada) ...[
          Card(
            color: Colors.amber.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.swap_horiz,
                      color: Color(0xFFEF6C00), size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Próximo árbitro: $siguienteArbitro',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _continuarTrasMensaje,
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Pasar a la siguiente jugada'),
            style: ElevatedButton.styleFrom(
              backgroundColor: estilo.colorPrimario,
              foregroundColor: Colors.white,
            ),
          ),
        ] else ...[
          ElevatedButton.icon(
            onPressed: _continuarTrasMensaje,
            icon: const Icon(Icons.play_arrow),
            label: const Text('Continuar la ronda'),
            style: ElevatedButton.styleFrom(
              backgroundColor: estilo.colorPrimario,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ],
    );
  }

  Widget _pantallaJuego(
      GameState gs, CategoriaEstilo estilo, Jugador? jugadorActual) {
    final consigna = gs.consignaActual!;
    final totalResp = consigna.respuestas.length;
    final dichas = gs.respuestasDichas.length;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(estilo.emoji,
                        style: const TextStyle(fontSize: 26)),
                    const SizedBox(width: 8),
                    const Text(
                      'Consigna',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textoSecundario,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$dichas / $totalResp dichas',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: estilo.colorPrimario,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  consigna.consigna,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: _cambiarConsigna,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Cambiar consigna'),
                    style: TextButton.styleFrom(
                      foregroundColor: estilo.colorPrimario,
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (jugadorActual != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: estilo.colorPrimario,
                        foregroundColor: Colors.white,
                        child: Text(
                          jugadorActual.nombre.substring(0, 1).toUpperCase(),
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w800),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Es el turno de',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppTheme.textoSecundario,
                              ),
                            ),
                            Text(
                              jugadorActual.nombre,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              _juzgar(jugadorActual.nombre, true),
                          icon: const Icon(Icons.check_circle),
                          label: const Text('Acertó'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2E7D32),
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              _juzgar(jugadorActual.nombre, false),
                          icon: const Icon(Icons.cancel),
                          label: const Text('Falló'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFC62828),
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.checklist,
                size: 22, color: AppTheme.textoSecundario),
            const SizedBox(width: 8),
            const Text(
              'Respuestas válidas (tildá las dichas)',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppTheme.textoSecundario,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...consigna.respuestas.map((r) {
          final dicha = gs.respuestasDichas.contains(r);
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            color: dicha ? Colors.green.shade50 : Colors.white,
            child: CheckboxListTile(
              title: Text(
                r,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: dicha ? FontWeight.w700 : FontWeight.w500,
                  decoration: dicha ? TextDecoration.lineThrough : null,
                ),
              ),
              value: dicha,
              activeColor: const Color(0xFF2E7D32),
              onChanged: (v) {
                setState(() {
                  if (v == true) {
                    gs.marcarRespuestaDicha(r);
                  } else {
                    gs.desmarcarRespuestaDicha(r);
                  }
                });
              },
            ),
          );
        }),
        const SizedBox(height: 24),
      ],
    );
  }
}