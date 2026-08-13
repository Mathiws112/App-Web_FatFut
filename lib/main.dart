import 'package:flutter/material.dart';

void main() {
  runApp(const FatFutApp());
}

// ============================================================
// APP PRINCIPAL
// ============================================================

class FatFutApp extends StatefulWidget {
  const FatFutApp({super.key});

  @override
  State<FatFutApp> createState() => _FatFutAppState();
}

class _FatFutAppState extends State<FatFutApp> {
  // false = claro, true = oscuro
  bool _modoOscuro = false;

  void _cambiarTema(bool valor) {
    setState(() {
      _modoOscuro = valor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FatFut',

      // Tema claro
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),

      // Tema oscuro
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      // Tema actual
      themeMode: _modoOscuro ? ThemeMode.dark : ThemeMode.light,

      home: MainLayoutScreen(
        modoOscuro: _modoOscuro,
        onCambiarTema: _cambiarTema,
      ),
    );
  }
}

// ============================================================
// LAYOUT PRINCIPAL
// ============================================================

class MainLayoutScreen extends StatefulWidget {
  final bool modoOscuro;
  final ValueChanged<bool> onCambiarTema;

  const MainLayoutScreen({
    super.key,
    required this.modoOscuro,
    required this.onCambiarTema,
  });

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeScreen(),
      MoreScreen(
        modoOscuro: widget.modoOscuro,
        onCambiarTema: widget.onCambiarTema,
      ),
    ];

    return Scaffold(
      body: SafeArea(child: pages[_selectedIndex]),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'Más'),
        ],
      ),
    );
  }
}

// ============================================================
// PANTALLA DE INICIO
// ============================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _categoriaSeleccionada = 'Todos';

  final List<String> _categorias = [
    'Todos',
    'Hamburguesas',
    'Perros',
    'Papas',
    'Bebidas',
  ];

  final List<Map<String, dynamic>> _productos = [
    {
      'nombre': 'Fat Burger',
      'precio': '\$22.000',
      'categoria': 'Hamburguesas',
      'emoji': '🍔',
    },
    {
      'nombre': 'Perro Especial',
      'precio': '\$16.000',
      'categoria': 'Perros',
      'emoji': '🌭',
    },
    {
      'nombre': 'Papas Criollas',
      'precio': '\$10.000',
      'categoria': 'Papas',
      'emoji': '🍟',
    },
    {
      'nombre': 'Gaseosa 400ml',
      'precio': '\$5.000',
      'categoria': 'Bebidas',
      'emoji': '🥤',
    },
    {
      'nombre': 'Doble Queso Burger',
      'precio': '\$25.000',
      'categoria': 'Hamburguesas',
      'emoji': '🍔',
    },
    {
      'nombre': 'Perro Suizo',
      'precio': '\$18.000',
      'categoria': 'Perros',
      'emoji': '🌭',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final productosFiltrados = _categoriaSeleccionada == 'Todos'
        ? _productos
        : _productos
              .where((p) => p['categoria'] == _categoriaSeleccionada)
              .toList();

    return Column(
      children: [
        // HEADER
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.deepOrange,
                child: Text('🍔', style: TextStyle(fontSize: 20)),
              ),

              const SizedBox(width: 12),

              const Text(
                'FatFut',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Buscar...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // CONTENIDO
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              const SizedBox(height: 10),

              // CARRUSEL
              SizedBox(
                height: 140,
                child: PageView(
                  children: [
                    _buildBannerCard(
                      '🔥 20% OFF en Combos',
                      Colors.orange.shade300,
                    ),
                    _buildBannerCard(
                      '⚡ Domicilio Gratis hoy',
                      Colors.deepOrange.shade300,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // CATEGORÍAS
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categorias.length,
                  itemBuilder: (context, index) {
                    final cat = _categorias[index];

                    final isSelected = cat == _categoriaSeleccionada;

                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(cat),
                        selected: isSelected,
                        selectedColor: Colors.deepOrange,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : null,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                        onSelected: (selected) {
                          setState(() {
                            _categoriaSeleccionada = cat;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              // GRID DE PRODUCTOS
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),

                itemCount: productosFiltrados.length,

                itemBuilder: (context, index) {
                  final prod = productosFiltrados[index];

                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(12),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Container(
                            height: 60,
                            width: 60,

                            decoration: BoxDecoration(
                              color: Colors.deepOrange.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(12),
                            ),

                            child: Center(
                              child: Text(
                                prod['emoji'],
                                style: const TextStyle(fontSize: 32),
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            prod['nombre'],
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 4),

                          Text(
                            prod['precio'],
                            style: const TextStyle(
                              color: Colors.deepOrange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBannerCard(String titulo, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),

      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Center(
        child: Text(
          titulo,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// ============================================================
// PANTALLA "MÁS"
// ============================================================

class MoreScreen extends StatelessWidget {
  final bool modoOscuro;
  final ValueChanged<bool> onCambiarTema;

  const MoreScreen({
    super.key,
    required this.modoOscuro,
    required this.onCambiarTema,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // PERFIL
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.deepOrange,

                  child: Icon(Icons.person, color: Colors.white, size: 30),
                ),

                const SizedBox(width: 12),

                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        'Hola, Mathiws 👋',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 3),

                      Text(
                        'Gestiona tu cuenta',
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: 'Editar perfil',
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // MENÚ
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),

              children: [
                // MI CUENTA
                const Text(
                  'Mi cuenta',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                _buildMenuItem(
                  icon: Icons.person_outline,
                  title: 'Mi perfil',
                  subtitle: 'Datos personales y cuenta',
                  onTap: () {},
                ),

                _buildMenuItem(
                  icon: Icons.location_on_outlined,
                  title: 'Mis direcciones',
                  subtitle: 'Gestiona tus direcciones de entrega',
                  onTap: () {},
                ),

                _buildMenuItem(
                  icon: Icons.payment_outlined,
                  title: 'Métodos de pago',
                  subtitle: 'Tarjetas y métodos de pago',
                  onTap: () {},
                ),

                const SizedBox(height: 20),

                // PEDIDOS
                const Text(
                  'Mis pedidos',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                _buildMenuItem(
                  icon: Icons.receipt_long_outlined,
                  title: 'Mis pedidos',
                  subtitle: 'Consulta tus pedidos anteriores',
                  onTap: () {},
                ),

                _buildMenuItem(
                  icon: Icons.favorite_border,
                  title: 'Favoritos',
                  subtitle: 'Tus comidas favoritas',
                  onTap: () {},
                ),

                const SizedBox(height: 20),

                // AYUDA Y CONFIGURACIÓN
                const Text(
                  'Ayuda y configuración',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                _buildMenuItem(
                  icon: Icons.notifications_none,
                  title: 'Notificaciones',
                  subtitle: 'Configura tus notificaciones',
                  onTap: () {},
                ),

                _buildMenuItem(
                  icon: Icons.help_outline,
                  title: 'Ayuda y soporte',
                  subtitle: 'Preguntas frecuentes y soporte',
                  onTap: () {},
                ),

                // CONFIGURACIÓN
                _buildMenuItem(
                  icon: Icons.settings_outlined,
                  title: 'Configuración',
                  subtitle: 'Preferencias de la aplicación',
                  onTap: () {
                    _mostrarConfiguracion(context);
                  },
                ),

                _buildMenuItem(
                  icon: Icons.info_outline,
                  title: 'Acerca de FatFut',
                  subtitle: 'Información de la aplicación',
                  onTap: () {},
                ),

                const SizedBox(height: 16),

                // CERRAR SESIÓN
                Card(
                  elevation: 0,
                  color: Colors.red.withOpacity(0.08),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: ListTile(
                    leading: Icon(Icons.logout, color: Colors.red.shade700),

                    title: Text(
                      'Cerrar sesión',
                      style: TextStyle(
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    trailing: Icon(
                      Icons.chevron_right,
                      color: Colors.red.shade300,
                    ),

                    onTap: () {
                      _showLogoutDialog(context);
                    },
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ITEM DEL MENÚ
  // ============================================================

  static Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,

      margin: const EdgeInsets.only(bottom: 8),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),

        leading: Container(
          width: 42,
          height: 42,

          decoration: BoxDecoration(
            color: Colors.deepOrange.withOpacity(0.10),

            borderRadius: BorderRadius.circular(10),
          ),

          child: Icon(icon, color: Colors.deepOrange),
        ),

        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),

        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),

        trailing: const Icon(Icons.chevron_right, color: Colors.grey),

        onTap: onTap,
      ),
    );
  }

  // ============================================================
  // CONFIGURACIÓN DEL TEMA
  // ============================================================

  void _mostrarConfiguracion(BuildContext context) {
    showModalBottomSheet(
      context: context,

      showDragHandle: true,

      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),

              child: Column(
                mainAxisSize: MainAxisSize.min,

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    'Configuración',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Personaliza tu experiencia en FatFut.',
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  // TEMA
                  ListTile(
                    contentPadding: EdgeInsets.zero,

                    leading: Container(
                      width: 45,
                      height: 45,

                      decoration: BoxDecoration(
                        color: Colors.deepOrange.withOpacity(0.10),

                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: Icon(
                        modoOscuro ? Icons.dark_mode : Icons.light_mode,
                        color: Colors.deepOrange,
                      ),
                    ),

                    title: const Text(
                      'Modo oscuro',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),

                    subtitle: Text(
                      modoOscuro
                          ? 'Tema oscuro activado'
                          : 'Tema claro activado',
                    ),

                    trailing: Switch(
                      value: modoOscuro,

                      activeColor: Colors.deepOrange,

                      onChanged: (valor) {
                        onCambiarTema(valor);

                        setModalState(() {});
                      },
                    ),
                  ),

                  const SizedBox(height: 8),

                  // INFORMACIÓN DEL TEMA
                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest,

                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 20,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            'El cambio de tema se aplica a toda la aplicación.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ============================================================
  // DIÁLOGO CERRAR SESIÓN
  // ============================================================

  static void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text('Cerrar sesión'),

          content: const Text('¿Estás seguro de que quieres cerrar sesión?'),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Cancelar'),
            ),

            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.deepOrange),

              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Cerrar sesión'),
            ),
          ],
        );
      },
    );
  }
}
