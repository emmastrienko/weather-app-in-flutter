# Weather App 🌤️

A beautiful and modern weather application built with Flutter that provides real-time weather information and forecasts.

## Features

- **Current Weather**: Get real-time weather data for your current location
- **Search Functionality**: Search weather for any city worldwide
- **5-Day Forecast**: View upcoming weather forecasts
- **Beautiful UI**: Modern, gradient-based design with smooth animations
- **Location Services**: Automatic location detection with permission handling
- **Detailed Information**: Temperature, humidity, wind speed, pressure, visibility, sunrise/sunset times

## Screenshots

The app features a modern blue gradient design with:
- Clean weather cards showing current conditions
- Detailed weather metrics in an organized grid
- Horizontal scrolling forecast cards
- Smooth refresh functionality

## Setup Instructions

### Prerequisites

- Flutter SDK (>=3.0.0)
- Android Studio or VS Code
- OpenWeatherMap API key

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd weather-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Get OpenWeatherMap API Key**
   - Visit [OpenWeatherMap](https://openweathermap.org/api)
   - Sign up for a free account
   - Generate an API key

4. **Configure Environment Variables**
   - Copy the example environment file:
   ```bash
   cp .env.example .env
   ```
   - Open `.env` file and replace `your_api_key_here` with your actual OpenWeatherMap API key:
   ```env
   OPENWEATHERMAP_API_KEY=your_actual_api_key_here
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## Permissions

The app requires the following permissions:

### Android
- `INTERNET` - For API calls to fetch weather data
- `ACCESS_FINE_LOCATION` - For precise location detection
- `ACCESS_COARSE_LOCATION` - For approximate location detection

### iOS
- Location When In Use - For getting current location weather data

## Dependencies

```yaml
dependencies:
  flutter: sdk: flutter
  http: ^1.1.0              # HTTP requests
  geolocator: ^10.1.0       # Location services
  permission_handler: ^11.0.1 # Permission handling
  shared_preferences: ^2.2.2  # Local storage
  intl: ^0.19.0             # Internationalization
  cupertino_icons: ^1.0.2   # iOS style icons
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── weather_model.dart    # Weather data models
├── services/
│   └── weather_service.dart  # API service layer
├── screens/
│   └── home_screen.dart      # Main screen
├── widgets/
│   ├── weather_card.dart     # Current weather display
│   ├── weather_details.dart  # Detailed weather info
│   └── forecast_card.dart    # Forecast item widget
└── utils/
    └── weather_utils.dart    # Utility functions
```

## API Integration

The app uses the OpenWeatherMap API to fetch:
- Current weather data
- 5-day weather forecast
- Weather data by city name
- Weather data by coordinates

## Features in Detail

### Current Weather Display
- Large temperature display
- Weather condition with icon
- Location name and current date
- "Feels like" temperature

### Weather Details
- Visibility distance
- Humidity percentage
- Wind speed
- Atmospheric pressure
- Sunrise and sunset times

### Search Functionality
- Search by city name
- Real-time search results
- Error handling for invalid cities

### Location Services
- Automatic current location detection
- Permission request handling
- Fallback options when location is unavailable

## Customization

### Adding New Weather Icons
Edit `weather_utils.dart` to add new weather conditions and their corresponding icons.

### Changing Color Schemes
Modify the gradient colors in `WeatherUtils.getGradientColors()` method.

### Adding New Weather Details
Extend the `Weather` model and update the UI components accordingly.

## Error Handling

The app handles various error scenarios:
- Network connectivity issues
- Invalid API responses
- Location permission denials
- Invalid city names
- API rate limiting

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support, please open an issue in the repository or contact the development team.