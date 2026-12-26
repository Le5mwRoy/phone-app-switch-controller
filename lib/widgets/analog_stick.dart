import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/input_controller.dart';

class AnalogStick extends StatefulWidget {
  final String stickId;
  final double size;

  const AnalogStick({super.key, required this.stickId, this.size = 80.0});

  @override
  State<AnalogStick> createState() => _AnalogStickState();
}

class _AnalogStickState extends State<AnalogStick> {
  static const double _knobSize = 34.0;
  Offset _knob = Offset.zero;
  bool _active = false;

  double get _maxR => (widget.size / 2) - (_knobSize / 2);

  void _update(Offset local) {
    final center = Offset(widget.size / 2, widget.size / 2);
    var d = local - center;
    if (d.distance > _maxR) {
      d = Offset.fromDirection(d.direction, _maxR);
    }
    setState(() => _knob = d);
    context
        .read<InputController>()
        .setStick(widget.stickId, d.dx / _maxR, d.dy / _maxR);
  }

  void _end() {
    setState(() {
      _active = false;
      _knob = Offset.zero;
    });
    context.read<InputController>().resetStick(widget.stickId);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (d) {
        setState(() => _active = true);
        _update(d.localPosition);
      },
      onPanUpdate: (d) => _update(d.localPosition),
      onPanEnd: (_) => _end(),
      onPanCancel: _end,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: const Color(0xFF2A2A2A),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF444444), width: 2),
        ),
        child: Center(
          child: Transform.translate(
            offset: _knob,
            child: Container(
              width: _knobSize,
              height: _knobSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _active
                    ? const Color(0xFF00D2FF)
                    : const Color(0xFF666666),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
