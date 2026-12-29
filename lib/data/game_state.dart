import 'dart:math';
import '../models/consigna.dart';
import '../models/jugador.dart';

class GameState {
  List<Jugador> jugadores = [];
  int arbitroIndex = 0;

  List<Jugador> activosEnJugada = [];
  List<Jugador> pendientesEnRonda = [];
  List<Jugador> aciertosEnRonda = [];

  Consigna? consignaActual;
  bool jugadaActiva = false;
  bool juegoTerminado = false;
  Jugador? ganador;
  final int puntosParaGanar = 5;

  Set<String> respuestasDichas = {};

  String? mensajeResultado;
  List<String> ganadoresDePuntos = [];

  int _numeroRonda = 1;
  int get numeroRonda => _numeroRonda;

  /// Nombre del árbitro que tendrá la próxima jugada.
  /// Si la jugada está activa, devuelve el siguiente índice.
  /// Si la jugada ya se cerró, el índice ya rotó y devuelve el actual.
  String get proximoArbitroNombre {
    if (jugadores.isEmpty) return '';
    final idx = jugadaActiva
        ? (arbitroIndex + 1) % jugadores.length
        : arbitroIndex;
    return jugadores[idx].nombre;
  }

  Jugador get arbitro => jugadores[arbitroIndex];

  void initJugadores(List<String> nombres) {
    jugadores = nombres.map((n) => Jugador(nombre: n)).toList();
    arbitroIndex = 0;
    juegoTerminado = false;
    ganador = null;
    activosEnJugada = [];
    pendientesEnRonda = [];
    aciertosEnRonda = [];
    respuestasDichas = {};
    mensajeResultado = null;
    ganadoresDePuntos = [];
    jugadaActiva = false;
    _numeroRonda = 1;
  }

  void iniciarJugada(List<Categoria> categorias, String modo) {
    final pool = modo == 'random'
        ? categorias.expand((c) => c.consignas).toList()
        : categorias.firstWhere((c) => c.id == modo).consignas;

    consignaActual = pool[Random().nextInt(pool.length)];
    activosEnJugada = jugadores
        .where((j) => !j.eliminadoEnJugada && j.nombre != arbitro.nombre)
        .toList();
    pendientesEnRonda = List.of(activosEnJugada);
    aciertosEnRonda = [];
    respuestasDichas = {};
    mensajeResultado = null;
    ganadoresDePuntos = [];
    jugadaActiva = true;
    _numeroRonda = 1;
  }

  /// Cambia la consigna actual por otra de la misma temática, manteniendo
  /// el árbitro y la jugada activa. Solo permitido si la ronda actual
  /// todavía no tiene respuestas dichas ni juicios.
  bool cambiarConsigna(List<Categoria> categorias, String modo) {
    if (!jugadaActiva) return false;
    if (consignaActual == null) return false;
    if (respuestasDichas.isNotEmpty) return false;
    if (aciertosEnRonda.isNotEmpty) return false;
    if (pendientesEnRonda.length != activosEnJugada.length) return false;

    final pool = modo == 'random'
        ? categorias.expand((c) => c.consignas).toList()
        : categorias.firstWhere((c) => c.id == modo).consignas;

    final candidatas =
        pool.where((c) => c.id != consignaActual!.id).toList();
    if (candidatas.isEmpty) return false;

    consignaActual = candidatas[Random().nextInt(candidatas.length)];
    respuestasDichas = {};
    aciertosEnRonda = [];
    pendientesEnRonda = List.of(activosEnJugada);
    return true;
  }

  void marcarRespuestaDicha(String respuesta) {
    respuestasDichas.add(respuesta);
  }

  void desmarcarRespuestaDicha(String respuesta) {
    respuestasDichas.remove(respuesta);
  }

  bool get quedanRespuestasPorDecir {
    if (consignaActual == null) return false;
    return respuestasDichas.length < consignaActual!.respuestas.length;
  }

  bool get todasLasRespuestasDichas {
    if (consignaActual == null) return false;
    return respuestasDichas.length >= consignaActual!.respuestas.length;
  }

  bool juzgarJugador(String nombreJugador, bool acerto) {
    if (pendientesEnRonda.isEmpty) return false;

    final j = pendientesEnRonda.firstWhere((p) => p.nombre == nombreJugador);

    if (acerto) {
      aciertosEnRonda.add(j);
    } else {
      j.eliminadoEnJugada = true;
      activosEnJugada.remove(j);
    }
    pendientesEnRonda.remove(j);

    if (pendientesEnRonda.isNotEmpty) {
      return false;
    }

    return _evaluarFinDeRonda();
  }

  bool _evaluarFinDeRonda() {
    if (todasLasRespuestasDichas && activosEnJugada.isNotEmpty) {
      return _cerrarJugadaTodasRespondidas();
    }

    if (activosEnJugada.isEmpty) {
      return _cerrarJugadaSinAciertos();
    }

    if (aciertosEnRonda.length == 1) {
      final unico = aciertosEnRonda.first;
      unico.puntos++;
      ganadoresDePuntos = [unico.nombre];
      mensajeResultado = '¡${unico.nombre} gana la jugada! +1 punto';
      return _verificarFinJuego(unico);
    }

    if (aciertosEnRonda.length >= 2) {
      _numeroRonda++;
      activosEnJugada = List.of(aciertosEnRonda);
      pendientesEnRonda = List.of(aciertosEnRonda);
      aciertosEnRonda = [];
      mensajeResultado =
          'Ronda $_numeroRonda: continúan ${pendientesEnRonda.map((j) => j.nombre).join(", ")}. '
          'Misma consigna: las respuestas ya dichas no se pueden repetir.';
      return false;
    }

    return _cerrarJugadaSinAciertos();
  }

  bool _cerrarJugadaSinAciertos() {
    if (quedanRespuestasPorDecir) {
      final a = arbitro;
      a.puntos++;
      ganadoresDePuntos = [a.nombre];
      mensajeResultado =
          'Nadie acertó y quedaban respuestas sin decir. '
          'El árbitro ${a.nombre} suma 1 punto.';
      return _verificarFinJuego(a);
    } else {
      ganadoresDePuntos = [];
      mensajeResultado =
          'Se dijeron todas las respuestas pero no quedaron jugadores activos.';
      _cerrarJugadaYRotarArbitro();
      return false;
    }
  }

  bool _cerrarJugadaTodasRespondidas() {
    ganadoresDePuntos = activosEnJugada.map((j) => j.nombre).toList();
    for (final j in activosEnJugada) {
      j.puntos++;
    }
    mensajeResultado =
        'Se respondieron todas las respuestas. '
        'Cada jugador activo suma 1 punto: ${ganadoresDePuntos.join(", ")}';

    Jugador? posibleGanador;
    for (final j in jugadores) {
      if (j.puntos >= puntosParaGanar) {
        posibleGanador = j;
        break;
      }
    }
    if (posibleGanador != null) {
      juegoTerminado = true;
      ganador = posibleGanador;
      return true;
    }
    _cerrarJugadaYRotarArbitro();
    return false;
  }

  bool _verificarFinJuego(Jugador ganadorRonda) {
    if (ganadorRonda.puntos >= puntosParaGanar) {
      juegoTerminado = true;
      ganador = ganadorRonda;
      return true;
    }
    _cerrarJugadaYRotarArbitro();
    return false;
  }

  void _cerrarJugadaYRotarArbitro() {
    for (final p in jugadores) {
      p.eliminadoEnJugada = false;
    }
    arbitroIndex = (arbitroIndex + 1) % jugadores.length;
    jugadaActiva = false;
    respuestasDichas = {};
    aciertosEnRonda = [];
    activosEnJugada = [];
    pendientesEnRonda = [];
    consignaActual = null;
    _numeroRonda = 1;
  }

  void continuarTrasJugada() {
    mensajeResultado = null;
    ganadoresDePuntos = [];
  }
}