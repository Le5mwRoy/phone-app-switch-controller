import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/input_controller.dart';

class DPad extends StatelessWidget {
  const DPad({super.key});

  static const double _cell = 48;

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(width: _cell, height: _cell);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Row(mainAxisSize: MainAxisSize.min, children: [
          gap,
          _DirectionButton(id: 'up', label: '\u25B2'),
          gap,
        ]),
        Row(mainAxisSize: MainAxisSize.min, children: [
          _DirectionButton(id: 'left', label: '\u25C0'),
          gap,
          _DirectionButton(id: 'right', label: '\u25B6'),
        ]),
        Row(mainAxisSize: MainAxisSize.min, children: [
          gap,
          _DirectionButton(id: 'down', label: '\u25BC'),
          gap,
        ]),
      ],
    );
  }
}

class _DirectionButton extends StatelessWidget {
  final String id;
  final String label;

  const _DirectionButton({required this.id, required this.label});

  @override
  Widget build(BuildContext context) {
    final pressed = context.select<InputController, bool>((c) => c.dpad[id] ?? false);
    final input = context.read<InputController>();
    return Listener(
      onPointerDown: (_) => input.setDpad(id, true),
      onPointerUp: (_) => input.setDpad(id, false),
      onPointerCancel: (_) => input.setDpad(id, false),
      child: Container(
        width: _DirectionButtonSize.size,
        height: _DirectionButtonSize.size,
        decoration: BoxDecoration(
          color: pressed ? const Color(0xFF444444) : const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF444444), width: 2),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: pressed ? Colors.white : const Color(0xFFAAAAAA),
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}

class _DirectionButtonSize {
  static const double size = 48;
}
