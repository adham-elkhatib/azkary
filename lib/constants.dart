import 'package:shared_preferences/shared_preferences.dart';

import 'Data/Model/Governorate/governorate.dart';

int selectedGovernorate = 0;

Future saveGovernorate(int governorateIndex) async {
  final prefs = await SharedPreferences.getInstance();
  return await prefs.setInt("selectedGovernorate", governorateIndex);
}

Future<int> getGovernorate() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    selectedGovernorate = prefs.getInt("selectedGovernorate")!;
  } catch (_) {
    selectedGovernorate = 0;
  }
  return selectedGovernorate;
}

final List<Governorate> governorates = [
  Governorate(name: 'بني سويف', latitude: 29.0661, longitude: 31.0998),
  Governorate(name: 'الأسكندرية', latitude: 31.2001, longitude: 29.9187),
  Governorate(name: 'اسوان', latitude: 24.0889, longitude: 32.8998),
  Governorate(name: 'اسيوط', latitude: 27.1800, longitude: 31.1837),
  Governorate(name: 'البحيرة', latitude: 30.9647, longitude: 30.7916),
  Governorate(name: 'القاهرة', latitude: 30.0444, longitude: 31.2357),
  Governorate(name: 'الدقهلية', latitude: 31.0364, longitude: 31.3806),
  Governorate(name: 'دمياط', latitude: 31.4165, longitude: 31.8133),
  Governorate(name: 'الفيوم', latitude: 29.3084, longitude: 30.8428),
  Governorate(name: 'الغربية', latitude: 30.7894, longitude: 31.0010),
  Governorate(name: 'الجيزة', latitude: 30.0131, longitude: 31.2089),
  Governorate(name: 'الأسماعلية', latitude: 30.6043, longitude: 32.2722),
  Governorate(name: 'كفر الشيخ', latitude: 31.1097, longitude: 30.9355),
  Governorate(name: 'الأقصر', latitude: 25.6872, longitude: 32.6396),
  Governorate(name: 'مطروح', latitude: 31.3536, longitude: 27.2373),
  Governorate(name: 'المنيا', latitude: 28.1185, longitude: 30.7444),
  Governorate(name: 'المنوفية', latitude: 30.5697, longitude: 31.0109),
  Governorate(name: 'الوادي الجديد', latitude: 25.6769, longitude: 28.8955),
  Governorate(name: 'شمال سيناء', latitude: 30.6381, longitude: 33.7976),
  Governorate(name: 'بورسعيد', latitude: 31.2794, longitude: 32.2409),
  Governorate(name: 'القليوبية', latitude: 30.2861, longitude: 31.9127),
  Governorate(name: 'قنا', latitude: 26.1550, longitude: 32.7163),
  Governorate(name: 'البحر الأحمر', latitude: 26.3541, longitude: 33.3961),
  Governorate(name: 'الشرقية', latitude: 30.5189, longitude: 31.5799),
  Governorate(name: 'سوهاج', latitude: 26.5569, longitude: 31.6948),
  Governorate(name: 'جنوب سيناء', latitude: 28.5450, longitude: 33.9756),
  Governorate(name: 'السويس', latitude: 29.9668, longitude: 32.5498),
  Governorate(name: 'حلوان', latitude: 29.8377, longitude: 31.3369),
];
