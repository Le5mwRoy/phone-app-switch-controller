import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/input_controller.dart';

class ShoulderButtons extends StatelessWidget {
  const ShoulderButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ShoulderButton(id: 'zl', label: 'ZL'),
          ShoulderButton(id: 'l', label: 'L'),
          ShoulderButton(id: 'r', label: 'R'),
          ShoulderButton(id: 'zr', label: 'ZR'),
        ],
      ),
    );
  }
}

class ShoulderButton extends StatelessWidget {
  final String id;
  final String label;

  const ShoulderButton({super.key, required this.id, required this.label});

  @override
  Widget build(BuildContext context) {
    final pressed = context.select<InputController, bool>((c) => c.shoulders[id] ?? false);
    final input = context.read<InputController>();
    return Listener(
      onPointerDown: (_) => input.setShoulder(id, true),
      onPointerUp: (_) => input.setShoulder(id, false),
      onPointerCancel: (_) => input.setShoulder(id, false),
      child: Container(
        width: 80,
        height: 40,
        decoration: BoxDecoration(
          color: pressed ? const Color(0xFF444444) : const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF444444)),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: pressed ? Colors.white : const Color(0xFF888888),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
