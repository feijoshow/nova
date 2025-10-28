import 'package:flutter/material.dart';
import '../pages/splash_page.dart';
import '../pages/login_page.dart';
import '../pages/home_page.dart';
import '../pages/crop_tracking/crop_list_page.dart';
import '../pages/crop_tracking/add_crop_page.dart';
import '../pages/crop_tracking/crop_detail_page.dart';
import '../pages/weather/weather_page.dart';
import '../pages/weather/weather_forecast_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => const SplashPage(),
          settings: settings,
        );
        
      case '/login':
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
          settings: settings,
        );
        
      case '/home':
        return MaterialPageRoute(
          builder: (_) => const HomePage(),
          settings: settings,
        );
        
      case '/crops':
        return MaterialPageRoute(
          builder: (_) => const CropListPage(),
          settings: settings,
        );
        
      case '/add-crop':
        return MaterialPageRoute(
          builder: (_) => const AddCropPage(),
          settings: settings,
        );
        
      case '/edit-crop':
        final crop = settings.arguments;
        return MaterialPageRoute(
          builder: (_) => AddCropPage(crop: crop),
          settings: settings,
        );
        
      case '/crop-detail':
        final crop = settings.arguments;
        return MaterialPageRoute(
          builder: (_) => CropDetailPage(crop: crop),
          settings: settings,
        );
        
      case '/weather':
        return MaterialPageRoute(
          builder: (_) => const WeatherPage(),
          settings: settings,
        );
        
      case '/weather-forecast':
        return MaterialPageRoute(
          builder: (_) => const WeatherForecastPage(),
          settings: settings,
        );
        
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }
}