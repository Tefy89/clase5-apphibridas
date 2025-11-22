import 'package:flutter/material.dart';

class HisMessaggeBubble extends StatelessWidget {
  const HisMessaggeBubble({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // BURBUJA DE TEXTO BONITA
          Container(
            decoration: BoxDecoration(
              color: colors.secondaryContainer.withOpacity(0.9),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 4,
                  offset: const Offset(1, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            child: const Text(
              'Mira este gatito que encontré 🐱💛',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 15,
                height: 1.3,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // IMAGEN MÁS BONITA — CON SOMBRA Y BORDES MÁS REDONDEADOS
          const _CatImageBubble(),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

class _CatImageBubble extends StatelessWidget {
  const _CatImageBubble();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(
          'https://images.unsplash.com/photo-1592194996308-7b43878e84a6',

          width: size.width * 0.7,
          height: 180,
          fit: BoxFit.cover,

          loadingBuilder: (_, child, loadingProgress) {
            if (loadingProgress == null) return child;

            return Container(
              width: size.width * 0.7,
              height: 180,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(15),
              child: const Text(
                'Está cargando la foto… 😺📷',
                textAlign: TextAlign.center,
              ),
            );
          },
        ),
      ),
    );
  }
}
