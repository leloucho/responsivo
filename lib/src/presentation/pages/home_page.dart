import 'package:flutter/material.dart';
import '../controllers/ui_controller.dart';
import '../widgets/responsive_grid.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final UIController controller = UIController();

  @override
  void initState() {
    super.initState();
    controller.loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return OrientationBuilder(
      builder: (context, orientation) {
        final isPortrait = orientation == Orientation.portrait;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Productos Responsivos'),
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                tooltip: 'Ir a interfaz 2',
                onPressed: () => Navigator.pushNamed(context, '/second'),
              ),
            ],
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Pantalla: ${size.width.toStringAsFixed(0)} x ${size.height.toStringAsFixed(0)} | '
                      '${isPortrait ? 'Vertical' : 'Horizontal'}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ResponsiveGrid(products: controller.products),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
