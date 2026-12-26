import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/input_controller.dart';
import '../widgets/analog_stick.dart';
import '../widgets/d_pad.dart';
import '../widgets/face_buttons.dart';
import '../widgets/shoulder_button.dart';

class ControllerScreen extends StatelessWidget {
  const ControllerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const _StatusBar(),
            const ShoulderButtons(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: const [
                    Expanded(child: _Panel(left: true)),
                    SizedBox(width: 12),
                    Expanded(child: _Panel(left: false)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Switch 2 Controller',
              style: TextStyle(fontSize: 14, color: Color(0xFF888888))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFFF6B6B)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('Disconnected',
                style: TextStyle(fontSize: 10, color: Color(0xFFFF6B6B))),
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  final bool left;
  const _Panel({required this.left});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A2A2A), Color(0xFF1A1A1A)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF333333), width: 2),
      ),
      padding: const EdgeInsets.all(8),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: left
              ? const [
                  Column(mainAxisSize: MainAxisSize.min, children: [
                    _SmallButton(id: 'minus', label: '\u2212'),
                    SizedBox(height: 12),
                    AnalogStick(stickId: 'left'),
                  ]),
                  SizedBox(width: 16),
                  Column(mainAxisSize: MainAxisSize.min, children: [
                    DPad(),
                    SizedBox(height: 8),
                    _SmallButton(id: 'capture', label: '\u25A1', circle: true),
                  ]),
                ]
              : const [
                  Column(mainAxisSize: MainAxisSize.min, children: [
                    FaceButtons(),
                    SizedBox(height: 8),
                    _SmallButton(id: 'home', label: '\u2302', circle: true),
                  ]),
                  SizedBox(width: 16),
                  Column(mainAxisSize: MainAxisSize.min, children: [
                    _SmallButton(id: 'plus', label: '+'),
                    SizedBox(height: 12),
                    AnalogStick(stickId: 'right'),
                  ]),
                ],
        ),
      ),
    );
  }
}

class _SmallButton extends StatelessWidget {
  final String id;
  final String label;
  final bool circle;

  const _SmallButton({required this.id, required this.label, this.circle = false});

  @override
  Widget build(BuildContext context) {
    final pressed = context.select<InputController, bool>((c) => c.buttons[id] ?? false);
    final input = context.read<InputController>();
    return Listener(
      onPointerDown: (_) => input.setButton(id, true),
      onPointerUp: (_) => input.setButton(id, false),
      onPointerCancel: (_) => input.setButton(id, false),
      child: Container(
        width: 44,
        height: circle ? 44 : 24,
        decoration: BoxDecoration(
          color: pressed ? const Color(0xFF444444) : const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(circle ? 22 : 12),
          border: Border.all(color: const Color(0xFF444444)),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: pressed ? Colors.white : const Color(0xFF888888),
              fontSize: circle ? 18 : 14,
            ),
          ),
        ),
      ),
    );
  }
}
