import 'package:flutter/material.dart';

void main() {
  runApp(const MiRefugioApp());
}

// ============================================================================
// PALETA CUTE 🎀
// ============================================================================
class CuteColors {
  static const Color rosaFondo = Color(0xFFFFF0F5);
  static const Color rosaPrincipal = Color(0xFFFFB6C1);
  static const Color rosaFuerte = Color(0xFFFF8FAB);
  static const Color lavanda = Color(0xFFD8BFD8);
  static const Color menta = Color(0xFFB5EAD7);
  static const Color amarilloSuave = Color(0xFFFFF3B0);
  static const Color textoOscuro = Color(0xFF6B4C57);
  static const Color blancoCrema = Color(0xFFFFFDF9);
}

// ============================================================================
// 1. APLICACIÓN PRINCIPAL
// ============================================================================
class MiRefugioApp extends StatelessWidget {
  const MiRefugioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Refugio de Mascotas 🐾',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: CuteColors.rosaFondo,
        colorScheme: ColorScheme.fromSeed(
          seedColor: CuteColors.rosaPrincipal,
          brightness: Brightness.light,
          surface: CuteColors.blancoCrema,
        ),
        fontFamily: 'Comic Sans MS',
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: CuteColors.textoOscuro),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: CuteColors.rosaFuerte,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
          ),
        ),
        cardTheme: CardThemeData(
          color: CuteColors.blancoCrema,
          elevation: 3,
          shadowColor: CuteColors.rosaPrincipal.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const RefugioScreen(),
    );
  }
}

// ============================================================================
// 2. MODELO DE DATOS
// ============================================================================
class Mascota {
  final String nombre;
  final String raza;
  final String foto;
  final int edadMeses;
  final String tamano;
  final String descripcion;
  bool favorito;

  Mascota({
    required this.nombre,
    required this.raza,
    required this.foto,
    required this.edadMeses,
    required this.tamano,
    required this.descripcion,
    this.favorito = false,
  });
}

// ============================================================================
// 3. PANTALLA PRINCIPAL (STATEFULWIDGET)
// ============================================================================
class RefugioScreen extends StatefulWidget {
  const RefugioScreen({super.key});

  @override
  State<RefugioScreen> createState() => _RefugioScreenState();
}

class _RefugioScreenState extends State<RefugioScreen> {
  final List<Mascota> mascotas = [
    Mascota(
      nombre: 'Castor',
      raza: 'Castor Americano',
      foto: 'images/castor.jpeg',
      edadMeses: 18,
      tamano: 'Mediano',
      descripcion: 'Muy trabajador, le encanta nadar y construir refugios de madera. 🦫💕',
    ),
    Mascota(
      nombre: 'Gato Blanco',
      raza: 'Persa / Mestizo',
      foto: 'images/gato.jpeg',
      edadMeses: 12,
      tamano: 'Pequeño',
      descripcion: 'Un gatito blanco, tranquilo y bastante curioso. Le encanta estar acostado al sol. 🐱☀️',
    ),
    Mascota(
      nombre: 'Gato Negro',
      raza: 'Bombay',
      foto: 'images/gato2.jpeg',
      edadMeses: 15,
      tamano: 'Pequeño',
      descripcion: 'Un minino oscuro con grandes ojos brillantes. Es muy cariñoso y juguetón. 🖤✨',
    ),
    Mascota(
      nombre: 'Gato Naranja',
      raza: 'Atigrado / Tabby',
      foto: 'images/gato3.jpeg',
      edadMeses: 8,
      tamano: 'Pequeño',
      descripcion: 'Súper enérgico y amigable, siempre listo para jugar con hilos y pelotas. 🧶🧡',
    ),
    Mascota(
      nombre: 'Pato',
      raza: 'Pato Doméstico',
      foto: 'images/pato.jpeg',
      edadMeses: 10,
      tamano: 'Pequeño',
      descripcion: 'Le encanta el agua, dar paseos al aire libre y graznar alegremente. 🦆💛',
    ),
    Mascota(
      nombre: 'Perro',
      raza: 'Mestizo',
      foto: 'images/perro1.jpeg',
      edadMeses: 24,
      tamano: 'Mediano',
      descripcion: 'Un gran compañero, leal, inteligente y perfecto para pasear por el parque. 🐶🎾',
    ),
  ];

  String textoBusqueda = '';

  @override
  Widget build(BuildContext context) {
    final mascotasFiltradas = mascotas.where((mascota) {
      final query = textoBusqueda.toLowerCase();
      return mascota.nombre.toLowerCase().contains(query) ||
          mascota.raza.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('🐾 Refugio de Mascotas 🐾'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Buscador tipo "pastilla"
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Container(
              decoration: BoxDecoration(
                color: CuteColors.blancoCrema,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: CuteColors.rosaPrincipal.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: '¿A quién buscas hoy? 🔍💗',
                  hintStyle: TextStyle(color: CuteColors.textoOscuro.withOpacity(0.5)),
                  prefixIcon: const Icon(Icons.search, color: CuteColors.rosaFuerte),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                ),
                onChanged: (val) {
                  setState(() {
                    textoBusqueda = val;
                  });
                },
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            child: Text(
              '✨ Destacados para adopción ✨',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: CuteColors.rosaFuerte,
              ),
            ),
          ),

          // Carrusel horizontal con marquitos tiernos
          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: mascotas.length,
              itemBuilder: (context, index) {
                final mascota = mascotas[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetalleMascotaScreen(mascota: mascota),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: CuteColors.rosaPrincipal, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: CuteColors.lavanda.withOpacity(0.4),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(21),
                        child: Image.asset(
                          mascota.foto,
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            width: 120,
                            color: CuteColors.amarilloSuave,
                            child: const Icon(Icons.pets, size: 40, color: CuteColors.rosaFuerte),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              '🐶🐱 Todas las mascotas 🐱🐶',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: CuteColors.rosaFuerte,
              ),
            ),
          ),

          // Lista vertical de tarjetitas
          Expanded(
            child: mascotasFiltradas.isEmpty
                ? const Center(
                    child: Text(
                      'No se encontraron mascotitas 🥺💗',
                      style: TextStyle(color: CuteColors.textoOscuro, fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: mascotasFiltradas.length,
                    itemBuilder: (context, index) {
                      return _buildMascotaCard(mascotasFiltradas[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Tarjeta tierna para cada mascota
  Widget _buildMascotaCard(Mascota mascota) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: CuteColors.blancoCrema,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: CuteColors.rosaPrincipal.withOpacity(0.25),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        leading: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: CuteColors.menta, width: 3),
          ),
          child: CircleAvatar(
            radius: 28,
            backgroundColor: CuteColors.amarilloSuave,
            foregroundImage: AssetImage(mascota.foto),
            onForegroundImageError: (exception, stackTrace) {},
            child: const Icon(Icons.pets, color: CuteColors.rosaFuerte),
          ),
        ),
        title: Text(
          mascota.nombre,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: CuteColors.textoOscuro,
          ),
        ),
        subtitle: Text(
          '${mascota.raza} • ${mascota.edadMeses} meses 🎂',
          style: TextStyle(color: CuteColors.textoOscuro.withOpacity(0.7)),
        ),
        trailing: IconButton(
          icon: Icon(
            mascota.favorito ? Icons.favorite : Icons.favorite_border,
            color: mascota.favorito ? CuteColors.rosaFuerte : CuteColors.lavanda,
          ),
          onPressed: () {
            setState(() {
              mascota.favorito = !mascota.favorito;
            });
          },
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetalleMascotaScreen(mascota: mascota),
            ),
          );
        },
      ),
    );
  }
}

// ============================================================================
// 4. PANTALLA DE DETALLE (STATELESSWIDGET)
// ============================================================================
class DetalleMascotaScreen extends StatelessWidget {
  final Mascota mascota;

  const DetalleMascotaScreen({super.key, required this.mascota});

  Widget _buildDato(String etiqueta, String valor, IconData icono) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: CuteColors.blancoCrema,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: CuteColors.lavanda.withOpacity(0.25),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icono, color: CuteColors.rosaFuerte, size: 20),
          const SizedBox(width: 10),
          Text(
            '$etiqueta: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: CuteColors.textoOscuro,
            ),
          ),
          Expanded(
            child: Text(
              valor,
              style: const TextStyle(fontSize: 15, color: CuteColors.textoOscuro),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CuteColors.rosaFondo,
      appBar: AppBar(
        title: Text('💗 ${mascota.nombre} 💗'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen grande con marco tierno
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: CuteColors.rosaPrincipal, width: 5),
                boxShadow: [
                  BoxShadow(
                    color: CuteColors.rosaPrincipal.withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(23),
                child: Image.asset(
                  mascota.foto,
                  width: double.infinity,
                  height: 260,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 260,
                    color: CuteColors.amarilloSuave,
                    child: const Icon(Icons.pets, size: 80, color: CuteColors.rosaFuerte),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            _buildDato('Nombre', mascota.nombre, Icons.badge),
            _buildDato('Raza', mascota.raza, Icons.pets),
            _buildDato('Edad', '${mascota.edadMeses} meses', Icons.cake),
            _buildDato('Tamaño', mascota.tamano, Icons.straighten),
            _buildDato(
              'Favorito',
              mascota.favorito ? 'Sí 💖' : 'Aún no 🥺',
              Icons.favorite,
            ),

            const SizedBox(height: 10),
            const Divider(color: CuteColors.rosaPrincipal, thickness: 1.5),
            const SizedBox(height: 10),

            const Text(
              '📝 Descripción:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: CuteColors.rosaFuerte,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: CuteColors.menta.withOpacity(0.3),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                mascota.descripcion,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.4,
                  color: CuteColors.textoOscuro,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}