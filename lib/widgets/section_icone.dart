import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  final IconData icone;
  final String label;
  final VoidCallback? onTap;

  const SectionIcone({
    super.key,
    required this.icone,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, color: const Color(0xFFE91E63), size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFFE91E63),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}