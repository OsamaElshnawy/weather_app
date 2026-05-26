import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/widgets/get_weather_color.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  final List<String> _suggestions = <String>[];
  bool _isLoading = false;

  final WeatherService _weatherService = WeatherService(Dio());

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      final String trimmed = query.trim();

      if (trimmed.length < 3) {
        if (mounted) {
          setState(() {
            _suggestions.clear();
            _isLoading = false;
          });
        }
        return;
      }

      if (mounted) setState(() => _isLoading = true);

      try {
        final List<String> results = await _weatherService.fetchCitySuggestions(
          query: trimmed,
        );

        if (mounted) {
          setState(() {
            _suggestions
              ..clear()
              ..addAll(results);
            _isLoading = false;
          });
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _suggestions.clear();
            _isLoading = false;
          });
        }
      }
    });
  }

  void _onSuggestionSelected(String suggestion) {
    final cubit = BlocProvider.of<GetWeatherCubit>(context);
    final pureCityName = suggestion.split(',').first.trim();
    cubit.getWeather(cityName: pureCityName);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubitWeatherModel = BlocProvider.of<GetWeatherCubit>(
      context,
    ).weatherModel;
    final String weatherState = cubitWeatherModel?.weatherStateName ?? 'Clear';
    final MaterialColor themeColor = getWeatherColor(condition: weatherState);

    return Scaffold(
      backgroundColor: themeColor[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Search a City',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                // Search TextField with dynamic theme styling
                Container(
                  decoration: BoxDecoration(
                    color: themeColor,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: themeColor,
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _controller,
                    onChanged: _onQueryChanged,
                    autocorrect: true,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search city name...',
                      hintStyle: TextStyle(color: themeColor[50], fontSize: 14),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      border: InputBorder.none,
                      prefixIcon: Icon(
                        Icons.location_on,
                        color: Colors.black87,
                        size: 20,
                      ),
                      suffixIcon: _isLoading
                          ? Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.black87,
                                  ),
                                ),
                              ),
                            )
                          : _controller.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(
                                Icons.clear,
                                color: Colors.black87,
                                size: 18,
                              ),
                              onPressed: () {
                                _controller.clear();
                                _onQueryChanged('');
                              },
                            )
                          : null,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Display suggestions in a fully scrollable list
                Expanded(
                  child: _suggestions.isEmpty
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _controller.text.trim().length < 3
                                  ? Icons.location_city_outlined
                                  : Icons.search_off_outlined,
                              size: 56,
                              color: themeColor[500],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _controller.text.trim().length < 3
                                  ? 'Type at least 3 characters'
                                  : 'No cities found',
                              style: TextStyle(
                                fontSize: 14,
                                color: themeColor[500],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        )
                      : ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemCount: _suggestions.length,
                          itemBuilder: (BuildContext context, int index) {
                            final String suggestion = _suggestions[index];
                            final List<String> parts = suggestion.split(',');
                            final String cityName = parts.first.trim();
                            final String restOfDetails = parts
                                .skip(1)
                                .join(',')
                                .trim();

                            return Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () => _onSuggestionSelected(suggestion),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        color: Colors.black87,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              cityName,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 15,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            if (restOfDetails.isNotEmpty)
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  top: 2,
                                                ),
                                                child: Text(
                                                  restOfDetails,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black87,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
