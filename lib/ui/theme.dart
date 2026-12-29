import 'package:flutter/material.dart';

class CategoriaEstilo {
  final Color colorPrimario;
  final Color colorSecundario;
  final IconData icono;
  final String emoji;

  const CategoriaEstilo({
    required this.colorPrimario,
    required this.colorSecundario,
    required this.icono,
    required this.emoji,
  });
}

class AppTheme {
  static const Color fondo = Color(0xFFF3F5FB);
  static const Color textoPrincipal = Color(0xFF1A1F36);
  static const Color textoSecundario = Color(0xFF5A6478);

  static const Map<String, CategoriaEstilo> estilosPorCategoria = {
    'geografia': CategoriaEstilo(
      colorPrimario: Color(0xFF1E88E5),
      colorSecundario: Color(0xFF42A5F5),
      icono: Icons.public,
      emoji: '🌍',
    ),
    'cine': CategoriaEstilo(
      colorPrimario: Color(0xFF8E24AA),
      colorSecundario: Color(0xFFAB47BC),
      icono: Icons.movie,
      emoji: '🎬',
    ),
    'literatura': CategoriaEstilo(
      colorPrimario: Color(0xFF6D4C41),
      colorSecundario: Color(0xFF8D6E63),
      icono: Icons.menu_book,
      emoji: '📚',
    ),
    'musica': CategoriaEstilo(
      colorPrimario: Color(0xFFD81B60),
      colorSecundario: Color(0xFFEC407A),
      icono: Icons.music_note,
      emoji: '🎵',
    ),
    'deportes': CategoriaEstilo(
      colorPrimario: Color(0xFF2E7D32),
      colorSecundario: Color(0xFF43A047),
      icono: Icons.sports_soccer,
      emoji: '⚽',
    ),
    'ciencia': CategoriaEstilo(
      colorPrimario: Color(0xFF00897B),
      colorSecundario: Color(0xFF26A69A),
      icono: Icons.science,
      emoji: '🔬',
    ),
    'historia': CategoriaEstilo(
      colorPrimario: Color(0xFFEF6C00),
      colorSecundario: Color(0xFFFB8C00),
      icono: Icons.account_balance,
      emoji: '🏛️',
    ),
    'random': CategoriaEstilo(
      colorPrimario: Color(0xFF3949AB),
      colorSecundario: Color(0xFF5C6BC0),
      icono: Icons.shuffle,
      emoji: '🎲',
    ),
    'gastronomia': CategoriaEstilo(
      colorPrimario: Color(0xFFE53935),
      colorSecundario: Color(0xFFEF5350),
      icono: Icons.restaurant,
      emoji: '🍽️',
    ),
    'arte': CategoriaEstilo(
      colorPrimario: Color(0xFF7B1FA2),
      colorSecundario: Color(0xFF9C27B0),
      icono: Icons.palette,
      emoji: '🎨',
    ),
    'tecnologia': CategoriaEstilo(
      colorPrimario: Color(0xFF455A64),
      colorSecundario: Color(0xFF607D8B),
      icono: Icons.devices,
      emoji: '💻',
    ),
    'naturaleza': CategoriaEstilo(
      colorPrimario: Color(0xFF558B2F),
      colorSecundario: Color(0xFF7CB342),
      icono: Icons.eco,
      emoji: '🌿',
    ),
    'cultura_pop': CategoriaEstilo(
      colorPrimario: Color(0xFFAD1457),
      colorSecundario: Color(0xFFD81B60),
      icono: Icons.star,
      emoji: '⭐',
    ),
    'idiomas': CategoriaEstilo(
      colorPrimario: Color(0xFF0277BD),
      colorSecundario: Color(0xFF039BE5),
      icono: Icons.translate,
      emoji: '🗣️',
    ),
    'mitologia': CategoriaEstilo(
      colorPrimario: Color(0xFF6A1B9A),
      colorSecundario: Color(0xFF8E24AA),
      icono: Icons.auto_awesome,
      emoji: '⚡',
    ),
    'musica_clasica': CategoriaEstilo(
      colorPrimario: Color(0xFF4E342E),
      colorSecundario: Color(0xFF6D4C41),
      icono: Icons.piano,
      emoji: '🎻',
    ),
    'economia': CategoriaEstilo(
      colorPrimario: Color(0xFF00695C),
      colorSecundario: Color(0xFF00897B),
      icono: Icons.trending_up,
      emoji: '💰',
    ),
    'moda': CategoriaEstilo(
      colorPrimario: Color(0xFFC2185B),
      colorSecundario: Color(0xFFE91E63),
      icono: Icons.checkroom,
      emoji: '👗',
    ),
    'ciencia_ficcion': CategoriaEstilo(
      colorPrimario: Color(0xFF283593),
      colorSecundario: Color(0xFF3949AB),
      icono: Icons.rocket_launch,
      emoji: '🚀',
    ),
    'oficios': CategoriaEstilo(
      colorPrimario: Color(0xFF5D4037),
      colorSecundario: Color(0xFF795548),
      icono: Icons.handyman,
      emoji: '🔧',
    ),
  };

  static CategoriaEstilo estiloPara(String? categoriaId) {
    if (categoriaId == null) return estilosPorCategoria['random']!;
    return estilosPorCategoria[categoriaId] ?? estilosPorCategoria['random']!;
  }

  /// Intenta adivinar la categoría a partir del id de la consigna.
  static String categoriaDeConsigna(String? consignaId) {
    if (consignaId == null) return 'random';
    if (consignaId.startsWith('geo_')) return 'geografia';
    if (consignaId.startsWith('cine_')) return 'cine';
    if (consignaId.startsWith('lit_')) return 'literatura';
    if (consignaId.startsWith('mus_')) return 'musica';
    if (consignaId.startsWith('dep_')) return 'deportes';
    if (consignaId.startsWith('cie_')) return 'ciencia';
    if (consignaId.startsWith('his_')) return 'historia';
    if (consignaId.startsWith('ran_')) return 'random';
    if (consignaId.startsWith('gas_')) return 'gastronomia';
    if (consignaId.startsWith('art_')) return 'arte';
    if (consignaId.startsWith('tec_')) return 'tecnologia';
    if (consignaId.startsWith('nat_')) return 'naturaleza';
    if (consignaId.startsWith('pop_')) return 'cultura_pop';
    if (consignaId.startsWith('idi_')) return 'idiomas';
    if (consignaId.startsWith('mit_')) return 'mitologia';
    if (consignaId.startsWith('mc_')) return 'musica_clasica';
    if (consignaId.startsWith('eco_')) return 'economia';
    if (consignaId.startsWith('mod_')) return 'moda';
    if (consignaId.startsWith('cf_')) return 'ciencia_ficcion';
    if (consignaId.startsWith('ofi_')) return 'oficios';
    return 'random';
  }

  static ThemeData temaApp() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF3949AB),
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: fondo,
    );
    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      textTheme: base.textTheme.copyWith(
        bodyLarge: const TextStyle(fontSize: 18, color: textoPrincipal),
        bodyMedium: const TextStyle(fontSize: 16, color: textoPrincipal),
        titleLarge: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: textoPrincipal,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          textStyle: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 4,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        color: Colors.white,
      ),
    );
  }
}