import 'dart:developer';
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl =
      dotenv.env['BASE_URL'] ?? 'https://api.weatherapi.com/v1';
  final String apiKey = dotenv.env['WEATHER_API_KEY'] ?? '';
  WeatherService(this.dio);

  // In-memory cache for search suggestions to avoid duplicate network calls.
  // Key is the normalized (trim + lowercase) query string.
  final Map<String, List<String>> _suggestionsCache = {};

  /// Fetches city suggestions from WeatherAPI's `/search.json` endpoint.
  ///
  /// - Enforces a minimum query length of 3 characters (caller should check
  ///   this as well but we defensively return an empty list for short queries).
  /// - Uses an in-memory cache (`_suggestionsCache`) keyed by the normalized
  ///   query to prevent duplicate network requests.
  /// - Wraps network calls with proper `DioException` handling and returns a
  ///   `List<String>` of readable suggestion strings (e.g. "City, Region, Country").
  Future<List<String>> fetchCitySuggestions({required String query}) async {
    final String key = query.trim().toLowerCase();

    if (key.length < 3) {
      return <String>[];
    }

    // Return cached results when available.
    if (_suggestionsCache.containsKey(key)) {
      return _suggestionsCache[key]!;
    }

    try {
      final Response response = await dio.get(
        '$baseUrl/search.json',
        queryParameters: {'key': apiKey, 'q': query},
      );

      // Expecting a JSON array of location objects from WeatherAPI.
      if (response.data is List) {
        final List data = response.data as List;

        final List<String> suggestions = data
            .map<String>((item) {
              final String name = (item['name'] ?? '').toString();
              final String region = (item['region'] ?? '').toString();
              final String country = (item['country'] ?? '').toString();

              // Build a friendly display string, skipping empty parts.
              final parts = <String>[];
              if (name.isNotEmpty) parts.add(name);
              if (region.isNotEmpty) parts.add(region);
              if (country.isNotEmpty) parts.add(country);

              return parts.join(', ');
            })
            .toList(growable: false);

        // Cache results for this normalized query.
        _suggestionsCache[key] = suggestions;

        return suggestions;
      }

      return <String>[];
    } on DioException catch (e) {
      log('DioException in fetchCitySuggestions: ${e.message}');
      final String errMessage =
          e.response?.data?['error']?['message'] ??
          'Failed to fetch suggestions';
      throw Exception(errMessage);
    } catch (e) {
      log('Unknown error in fetchCitySuggestions: $e');
      throw Exception('Failed to fetch suggestions');
    }
  }

  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    try {
      Response response = await dio.get(
        '$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1',
      );
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errMessage =
          e.response?.data["error"]["message"] ??
          'Opps there was an error, please try later';
      throw Exception(errMessage);
    } catch (e) {
      log(e.toString());
      throw Exception('Opps there was an error, please try later');
    }
  }
}
