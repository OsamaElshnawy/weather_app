import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/widgets/get_weather_color.dart';

class NoWeatherBody extends StatelessWidget {
  const NoWeatherBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubitWeatherModel = BlocProvider.of<GetWeatherCubit>(
      context,
    ).weatherModel;
    final String weatherState = cubitWeatherModel?.weatherStateName ?? 'Clear';

    // سحب اللون الأساسي بناءً على الحالة المستخرجة بأمان
    final MaterialColor themeColor = getWeatherColor(condition: weatherState);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            themeColor[500]!,
            themeColor[300]!,
            themeColor[100]!,
            themeColor[50]!,
          ],
        ),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'There is no weather 😔 start',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24),
              ),
              Text(
                'searching now 🔍',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
