import 'package:fintech_app_ui/core/app_data.dart';
import 'package:fintech_app_ui/core/models/contact_model.dart';
import 'package:flutter/foundation.dart';

class SendMoneyProvider extends ChangeNotifier {
  String _integerPart = '128';
  String _decimalPart = '00';
  bool _editingDecimal = false;

  ContactModel get contact => AppData.sendMoneyContact;
  String get selectedCardNumber => AppData.selectedCardNumber;
  String get integerPart => _integerPart;
  String get decimalPart => _decimalPart;
  bool get hasCustomDecimal => _editingDecimal || _decimalPart != '00';

  void onKeyTap(String key) {
    if (key == '⌫') {
      _deleteDigit();
    } else if (key == '.') {
      _editingDecimal = true;
    } else {
      _appendDigit(key);
    }
    notifyListeners();
  }

  void _appendDigit(String digit) {
    if (_editingDecimal) {
      if (_decimalPart == '00') {
        _decimalPart = digit;
      } else if (_decimalPart.length < 2) {
        _decimalPart = '$_decimalPart$digit';
      }
      return;
    }
    if (_integerPart == '0') {
      _integerPart = digit;
      return;
    }
    if (_integerPart.length >= 6) return;
    _integerPart = '$_integerPart$digit';
  }

  void _deleteDigit() {
    if (_editingDecimal) {
      if (_decimalPart.length == 1 || _decimalPart == '00') {
        _decimalPart = '00';
        _editingDecimal = false;
      } else {
        _decimalPart = _decimalPart.substring(0, _decimalPart.length - 1);
      }
      return;
    }
    if (_integerPart.length <= 1) {
      _integerPart = '0';
      return;
    }
    _integerPart = _integerPart.substring(0, _integerPart.length - 1);
  }
}
