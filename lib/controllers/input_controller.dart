import 'package:flutter/foundation.dart';

class StickPosition {
  double x;
  double y;
  StickPosition({this.x = 0.0, this.y = 0.0});
}

class InputController extends ChangeNotifier {
  final Map<String, bool> buttons = {
    'a': false, 'b': false, 'x': false, 'y': false,
    'minus': false, 'plus': false, 'capture': false, 'home': false,
  };
  final Map<String, bool> shoulders = {
    'zl': false, 'l': false, 'r': false, 'zr': false,
  };
  final Map<String, bool> dpad = {
    'up': false, 'down': false, 'left': false, 'right': false,
  };
  final Map<String, StickPosition> sticks = {
    'left': StickPosition(),
    'right': StickPosition(),
  };

  void setButton(String id, bool value) {
    if (buttons.containsKey(id) && buttons[id] != value) {
      buttons[id] = value;
      notifyListeners();
    }
  }

  void setShoulder(String id, bool value) {
    if (shoulders.containsKey(id) && shoulders[id] != value) {
      shoulders[id] = value;
      notifyListeners();
    }
  }

  void setDpad(String id, bool value) {
    if (dpad.containsKey(id) && dpad[id] != value) {
      dpad[id] = value;
      notifyListeners();
    }
  }

  void setStick(String id, double x, double y) {
    final stick = sticks[id];
    if (stick == null) return;
    stick.x = x.clamp(-1.0, 1.0).toDouble();
    stick.y = y.clamp(-1.0, 1.0).toDouble();
    notifyListeners();
  }

  void resetStick(String id) => setStick(id, 0.0, 0.0);
}
