import 'package:get/get.dart';

class Languages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'greeting': 'Hello',
      'yes': 'Yes',
      'no': 'No',
      'label_enter': 'Enter',
      'input_label_systolic_bp': 'Input Systolic BP',
      'input_label_diastolic_bp': 'Input Diastolic BP',
      'input_label_pulse_rate': 'Input Pulse Rate',
      'input_hint_systolic_bp': 'mmHg',
      'input_hint_bpm': 'bpm (optional)'
    },
    'bn_BD': {
      'greeting': 'হ্যালো',
      'yes': 'হ্যাঁ',
      'no': 'না',
      'label_enter': 'Enter',
      'input_label_systolic_bp': 'Input Systolic BP',
      'input_label_diastolic_bp': 'Input Diastolic BP',
      'input_label_pulse_rate': 'Input Pulse Rate',
      'input_hint_systolic_bp': 'mmHg',
      'input_hint_bpm': 'bpm (optional)'
    },
  };

}