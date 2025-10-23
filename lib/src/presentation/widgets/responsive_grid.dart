import 'package:flutter/material.dart';
import '../../domain/entities/product_entity.dart';

class ResponsiveGrid extends StatelessWidget {
  final List<ProductEntity> products;
  const ResponsiveGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Cambia número de columnas según ancho disponible
        final crossAxisCount = constraints.maxWidth > 800
            ? 3
            : constraints.maxWidth > 500
                ? 2
                : 1;

        return GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final product = products[index];

            // Asignar una imagen distinta según el producto
            String imagePath;
            switch (product.name.toLowerCase()) {
              case 'mouse inalámbrico':
                imagePath = 'assets/mouse.jpg';
                break;
              case 'teclado mecánico':
                imagePath = 'assets/teclado.jpg';
                break;
              case 'monitor full hd':
                imagePath = 'assets/monitor.jpg';
                break;
              default:
                imagePath = 'assets/monitor.jpg'; // imagen por defecto
            }

            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Imagen del producto
                  Expanded(
                    flex: 2,
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Texto del producto
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.deepPurple.shade50,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        '${product.name}\n\$${product.price.toStringAsFixed(2)}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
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
}
