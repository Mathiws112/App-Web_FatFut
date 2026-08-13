import 'package:flutter/material.dart';

void main() {
  runApp(const FatFutApp());
}

class FatFutApp extends StatelessWidget {
  const FatFutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FatFut',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const MainLayoutScreen(),
    );
  }
}

// Pantalla principal con el BottomNavigationBar
class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const Center(child: Text('Sección MÁS / Configuración', style: TextStyle(fontSize: 18))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepOrange,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'Más',
          ),
        ],
      ),
    );
  }
}

// Pantalla de Inicio según tu boceto
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Categoría seleccionada (por defecto 'Todos')
  String _categoriaSeleccionada = 'Todos';

  final List<String> _categorias = ['Todos', 'Hamburguesas', 'Perros', 'Papas', 'Bebidas'];

  // Lista simulada de productos
  final List<Map<String, dynamic>> _productos = [
    {'nombre': 'Fat Burger', 'precio': '\$22.000', 'categoria': 'Hamburguesas', 'emoji': '🍔'},
    {'nombre': 'Perro Especial', 'precio': '\$16.000', 'categoria': 'Perros', 'emoji': '🌭'},
    {'nombre': 'Papas Criollas', 'precio': '\$10.000', 'categoria': 'Papas', 'emoji': '🍟'},
    {'nombre': 'Gaseosa 400ml', 'precio': '\$5.000', 'categoria': 'Bebidas', 'emoji': '🥤'},
    {'nombre': 'Doble Queso Burger', 'precio': '\$25.000', 'categoria': 'Hamburguesas', 'emoji': '🍔'},
    {'nombre': 'Perro Suizo', 'precio': '\$18.000', 'categoria': 'Perros', 'emoji': '🌭'},
  ];

  @override
  Widget build(BuildContext context) {
    // Filtrado dinámico de productos
    final productosFiltrados = _categoriaSeleccionada == 'Todos'
        ? _productos
        : _productos.where((p) => p['categoria'] == _categoriaSeleccionada).toList();

    return Column(
      children: [
        // 1. HEADER (Logo, Título FatFut y Buscar)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              const SizedBox(height: 10),

              // 2. CARRUSEL
              SizedBox(
                height: 140,
                child: PageView(
                  children: [
                    _buildBannerCard('🔥 20% OFF en Combos', Colors.orange.shade300),
                    _buildBannerCard('⚡ Domicilio Gratis hoy', Colors.deepOrange.shade300),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 3. FILTROS (Categorías horizontales)
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categorias.length,
                  itemBuilder: (context, index) {
                    final cat = _categorias[index];
                    final isSelected = cat == _categoriaSeleccionada;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: FilterChip(
                        label: Text(cat),
                        selected: isSelected,
                        selectedColor: Colors.deepOrange,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                        onSelected: (bool selected) {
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

              // 4. GRID DE PRODUCTOS (Filtrado Dinámico)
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
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: Colors.deepOrange.shade50,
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