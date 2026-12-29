class Consigna {
  final String id;
  final String consigna;
  final int n;
  final List<String> respuestas;
  final Map<String, List<String>> aliases;

  Consigna({
    required this.id,
    required this.consigna,
    required this.n,
    required this.respuestas,
    this.aliases = const {},
  });

  factory Consigna.fromJson(Map<String, dynamic> json) {
    return Consigna(
      id: json['id'] as String,
      consigna: json['consigna'] as String,
      n: json['n'] as int,
      respuestas: List<String>.from(json['respuestas'] as List),
      aliases: (json['aliases'] as Map<String, dynamic>?)?.map(
            (k, v) => MapEntry(k, List<String>.from(v as List)),
          ) ??
          {},
    );
  }
}

class Categoria {
  final String id;
  final String name;
  final List<Consigna> consignas;

  Categoria({
    required this.id,
    required this.name,
    required this.consignas,
  });

  factory Categoria.fromJson(Map<String, dynamic> json) {
    return Categoria(
      id: json['id'] as String,
      name: json['name'] as String,
      consignas: (json['consignas'] as List)
          .map((c) => Consigna.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }
}