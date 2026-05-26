import 'package:flutter/material.dart';

MaterialColor getWeatherColor({String? condition}) {
  if (condition == null) {
    return Colors.blue;
  }

  switch (condition.toLowerCase().trim()) {
    // طقس مشمس دافئ
    case 'sunny':
      return Colors.amber; // لون ضوء الشمس الذهبي

    // طقس صافي
    case 'clear':
      return Colors.blue; // أزرق السما الصافي

    // طقس غائم جزئياً (سما مخلوطة بسحاب)
    case 'partly cloudy':
      return Colors.blueGrey;

    // غائم كلياً وضباب كثيف
    case 'cloudy':
    case 'overcast':
      return Colors.grey;

    // شبورة وضباب الرطوبة
    case 'mist':
    case 'fog':
    case 'freezing fog':
      return Colors.teal;

    // أمطار خفيفة ورذاذ مبهج
    case 'patchy rain nearby':
    case 'patchy light drizzle':
    case 'light drizzle':
    case 'patchy light rain':
    case 'light rain':
      return Colors.cyan; // لون المية النظيفة والندى

    // أمطار غزيرة ونوة (سما كحلية مغيمة)
    case 'moderate rain at times':
    case 'moderate rain':
    case 'heavy rain at times':
    case 'heavy rain':
      return Colors.indigo; // الكحلي الداكن

    // عواصف رعدية وبرق
    case 'thundery outbreaks in nearby':
      return Colors.purple; // يعكس إضاءة البرق في السما

    // ثلوج وأجواء قارسة
    case 'patchy snow nearby':
    case 'patchy sleet nearby':
    case 'blizzard':
      return Colors.lightBlue; // أزرق ثلجي فاتح (MaterialColor قياسي)

    default:
      return Colors.blue;
  }
}
