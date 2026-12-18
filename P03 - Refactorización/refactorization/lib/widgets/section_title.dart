import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    required this.changeIndex,
    required this.currentIndex,
  });

  final VoidCallback changeIndex;
  final int currentIndex;



  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Productos destacados',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25243A),
          ),
        ),
        sectionInfo(),
      ],
    );
  }

  Widget sectionInfo() {

    switch(currentIndex){
    case 1:
      return TextButton(
        onPressed: () => changeIndex,
        child: const Text(
          'Ver todos',
          style: TextStyle(color: Color(0xFF5146D8), fontWeight: FontWeight.w600),
        ),
      );
    default:
      return Text(
                  '${products.length} productos',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF858397),
                  ),
                ),
    }
  }
}
