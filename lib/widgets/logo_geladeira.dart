import 'package:flutter/material.dart';

// Geladeira feita com Containers. O Stack coloca o relógio por cima.
class LogoGeladeira extends StatelessWidget {
  const LogoGeladeira({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 80,
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF82B1FF), Color(0xFF2962FF)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _puxador(20),
                const Divider(height: 3, thickness: 3, color: Colors.white),
                _puxador(36),
              ],
            ),
          ),
          const Positioned(
            right: -14,
            bottom: -8,
            child: CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.schedule, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _puxador(double altura) {
    return Container(
      width: 6,
      height: altura,
      margin: const EdgeInsets.all(12),
      color: Colors.white,
    );
  }
}
