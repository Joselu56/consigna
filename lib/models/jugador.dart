class Jugador {
  final String nombre;
  int puntos;
  bool eliminadoEnJugada;

  Jugador({
    required this.nombre,
    this.puntos = 0,
    this.eliminadoEnJugada = false,
  });
}