# 🌤️ Weather App

A Flutter weather forecast application using **Cubit** for state management and **Dio** for HTTP networking. This project demonstrates clean architecture, dynamic weather-driven theming, and secure environment configuration for API credentials.

---

## 📌 Features

- **Search weather by city** with current conditions and daily temperature extremes.
- **Dynamic UI theme** that changes AppBar color and background gradients based on weather type.
- **Dio-powered HTTP layer** with structured error handling for reliable network responses.
- **Null-safe model parsing** to protect against mismatched API responses.
- **Environment-based configuration** for secure API key management using `flutter_dotenv`.

---

## 🧩 Tech Stack

- Flutter
- flutter_bloc / Cubit
- Dio
- flutter_dotenv
- Clean architecture style with separate models, services, cubits, views, and widgets

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK installed
- A valid WeatherAPI key
- A terminal or command prompt

### Setup

1. Clone the repository:

```bash
git clone https://github.com/OsamaElshnawy/weather_app.git
cd weather_app
```

2. Install dependencies:

```bash
flutter pub get
```

3. Create a `file.env` file in the project root with the following content:

```env
WEATHER_API_KEY=your_weatherapi_key
BASE_URL=https://api.weatherapi.com/v1
```

4. Run the app:

```bash
flutter run
```

---

## 📁 Project Structure

- `lib/main.dart` — app entrypoint
- `lib/cubits/` — state management logic
- `lib/models/` — weather data objects
- `lib/services/` — API client and network logic
- `lib/views/` — UI pages
- `lib/widgets/` — reusable UI components

---

## 🔧 Notes

- The app expects API credentials to be stored in `file.env` and should not be committed to version control.
- Replace `your_weatherapi_key` with your own key from [WeatherAPI](https://www.weatherapi.com/).

---

## 📜 License

This repository does not include an explicit license. Add one if you want to allow reuse.
