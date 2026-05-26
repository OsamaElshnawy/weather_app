import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/widgets/get_weather_color.dart';

class WeatherInfoBody extends StatelessWidget {
  const WeatherInfoBody({super.key, required this.weatherModel});

  final WeatherModel weatherModel;

  @override
  Widget build(BuildContext context) {
    // 1. سحب اللون الأساسي مرة واحدة فقط لتحسين الأداء
    final MaterialColor themeColor = getWeatherColor(
      condition: weatherModel.weatherStateName,
    );

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            themeColor[500]!,
            themeColor[300]!,
            themeColor[200]!,
            themeColor[100]!,
            themeColor[50]!,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              weatherModel.cityName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            ),
            // تنسيق بسيط للوقت عشان لو الدقائق أقل من 10 تظهر بشكل صح (مثال: 05 بدلاً من 5)
            Text(
              'updated at ${weatherModel.date.hour.toString().padLeft(2, '0')}:${weatherModel.date.minute.toString().padLeft(2, '0')}',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 2. معالجة أمان الرابط لو كان null
                SizedBox(
                  height: 100,
                  width: 100,
                  child: weatherModel.image != null
                      ? Image.network(
                          'https:${weatherModel.image}',
                          fit: BoxFit.cover,
                        )
                      : const Icon(
                          Icons.wb_sunny,
                          size: 50,
                          color: Colors.orange,
                        ),
                ),
                Text(
                  '${weatherModel.temp.round()}°', // استخدام round لعدم إظهار الكسور المزعجة مثل 25.0
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 32,
                  ),
                ),
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start, // لتنسيق النصوص تحت بعضها
                  children: [
                    Text(
                      'Max: ${weatherModel.maxTemp.round()}°',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Min: ${weatherModel.minTemp.round()}°',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              weatherModel.weatherStateName,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            ),
          ],
        ),
      ),
    );
  }
}
