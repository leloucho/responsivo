import 'package:flutter/material.dart';

class SecondResponsivePage extends StatelessWidget {
  const SecondResponsivePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 800;

    return Scaffold(
      appBar: AppBar(
        title: Text(isWide ? 'Pantalla Ancha' : 'Pantalla Estrecha'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final useRow = constraints.maxWidth > 800;

          final content = [
            Flexible(
              flex: 1,
              child: FractionallySizedBox(
                widthFactor: useRow ? 0.8 : 1,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: useRow
                        ? CrossAxisAlignment.start
                        : CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Diseño Responsivo con Flutter',
                        style: Theme.of(context).textTheme.headlineSmall,
                        textAlign: useRow ? TextAlign.left : TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Este diseño se adapta automáticamente al tamaño de la pantalla '
                        'usando widgets como Flexible, FractionallySizedBox y LayoutBuilder.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Align(
                        alignment:
                            useRow ? Alignment.centerLeft : Alignment.center,
                        child: ElevatedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Volver'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Flexible(
              flex: 1,
              child: FractionallySizedBox(
                widthFactor: 0.9,
                heightFactor: useRow ? 0.8 : null,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/responsivedemo.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Flexible(
              flex: 1,
              child: FractionallySizedBox(
                widthFactor: 0.9,
                heightFactor: useRow ? 0.8 : null,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        '',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ];

          return useRow
              ? Row(children: content)
              : Column(children: content);
        },
      ),
    );
  }
}
