import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/views/home_view.dart';
import 'package:weather_app/widgets/get_weather_color.dart';

class CustomMaterialApp extends StatelessWidget {
  const CustomMaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWeatherCubit, WeatherState>(
      builder: (context, state) {
        // 1. استخراج اللون بناءً على حالة الطقس الحالية بأمان
        final String? weatherCondition = BlocProvider.of<GetWeatherCubit>(
          context,
        ).weatherModel?.weatherStateName;
        final MaterialColor themeColor = getWeatherColor(
          condition: weatherCondition,
        );

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const HomeView(),
          theme: ThemeData(
            useMaterial3: false,
            // 2. الطريقة الحديثة لتلوين التطبيق بالكامل بناءً على اللون الأساسي
            colorScheme: ColorScheme.fromSwatch(primarySwatch: themeColor),
            // 3. إجبار الـ AppBar يأخد اللون الأساسي عشان تضمن إنه يتلون صح دايماً
            appBarTheme: AppBarTheme(backgroundColor: themeColor),
          ),
        );
      },
    );
  }
}
