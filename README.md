# Cloudly ☁️

A modern weather application built with **SwiftUI** that provides real-time weather information, hourly forecasts, and multi-day weather predictions with a clean and intuitive user interface.

## Features

* 🌍 Current weather based on device location
* 🔍 Search weather by city name
* ⏰ Hourly weather forecast
* 📅 Multi-day weather forecast
* 💾 Save favorite locations
* 🎨 Dynamic weather backgrounds
* 📱 Built entirely with SwiftUI
* ⚡ Clean MVVM architecture
* 🔗 Dependency Injection for better scalability
* 🌐 REST API integration

## Screenshots

| Home Screen    | Search Screen  | Hourly Forecast |
| -------------- | -------------- | --------------- |
| Add Screenshot | Add Screenshot | Add Screenshot  |

## Architecture

The project follows the **MVVM (Model-View-ViewModel)** architecture pattern to ensure separation of concerns and maintainability.

### Project Structure

```text
cloudly
├── Core
│   ├── DI
│   ├── Managers
│   └── Constants
├── Weather
│   ├── Model
│   ├── Repository
│   ├── Services
│   ├── ViewModel
│   └── View
└── Resources
```

## Technologies

* Swift
* SwiftUI
* MVVM
* Core Location
* URLSession
* Async/Await
* Dependency Injection
* Xcode

## Getting Started

### Prerequisites

* Xcode 16+
* iOS 18+
* Swift 6+

### Installation

1. Clone the repository

```bash
git clone https://github.com/Yomnaa-Elzairy/cloudly.git
```

2. Navigate to the project folder

```bash
cd cloudly
```

3. Open the project

```bash
open cloudly.xcodeproj
```

4. Add your weather API key

Create or update:

```swift
APIKey.swift
```

```swift
enum APIKey {
    static let weatherAPIKey = "YOUR_API_KEY"
}
```

5. Build and run the application.

## API

Weather data is provided through a weather service API.

The app retrieves:

* Current weather
* Hourly forecast
* Daily forecast
* Location-based weather information

## Future Improvements

* 🌙 Dark mode enhancements
* 🗺️ Weather map integration
* 🔔 Weather alerts
* 📊 Additional weather metrics
* 🌍 Localization support
* 📍 Recent searches history

## Author

**Yomna Elzairy**

iOS Developer

GitHub: https://github.com/Yomnaa-Elzairy

---

Made with ❤️ using SwiftUI.
