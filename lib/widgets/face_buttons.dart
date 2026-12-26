import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/input_controller.dart';

class FaceButtons extends StatelessWidget {
  const FaceButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Row(mainAxisSize: MainAxisSize.min, children: [
          FaceButton(id: 'x', label: 'X', color: Color(0xFFF1C40F), textColor: Colors.black),
        ]),
        SizedBox(height: 8),
        Row(mainAxisSize: MainAxisSize.min, children: [
          FaceButton(id: 'y', label: 'Y', color: Color(0xFF3498DB)),
          SizedBox(width: 44),
          FaceButton(id: 'a', label: 'A', color: Color(0xFF2ECC71)),
        ]),
        SizedBox(height: 8),
        Row(mainAxisSize: MainAxisSize.min, children: [
          FaceButton(id: 'b', label: 'B', color: Color(0xFFE74C3C)),
        ]),
      ],
    );
  }
}

class FaceButton extends StatelessWidget {
  final String id;
  final String label;
  final Color color;
  final Color textColor;

  const FaceButton({
    super.key,
    required this.id,
    required this.label,
    required this.color,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final pressed = context.select<InputController, bool>((c) => c.buttons[id] ?? false);
    final input = context.read<InputController>();
    return Listener(
      onPointerDown: (_) => input.setButton(id, true),
      onPointerUp: (_) => input.setButton(id, false),
      onPointerCancel: (_) => input.setButton(id, false),
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: pressed
              ? const []
              : const [BoxShadow(color: Color(0x44000000), offset: Offset(0, 4))],
        ),
        transform: Matrix4.translationValues(0, pressed ? 4 : 0, 0),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
