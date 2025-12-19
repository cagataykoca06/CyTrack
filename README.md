[README.md](https://github.com/user-attachments/files/24258110/README.md)
# CyTrack

A cycling activity tracking iOS app built with SwiftUI. Track your cycling rides with real-time location tracking, distance measurement, and speed calculation.

## Features

- 🚴 **Real-time Tracking**: Track your cycling rides with GPS location tracking
- 📍 **Location Services**: Automatic location permission handling with "When In Use" authorization
- 📊 **Ride Metrics**: Real-time distance and average speed calculations
- 🗺️ **Map Visualization**: View your cycling route on an interactive map
- 💾 **Ride Persistence**: Save and store your cycling activities locally
- 🎨 **Clean UI**: Consistent yellow-themed interface with monospaced typography

## Architecture

The app follows a clean **MVVM (Model-View-ViewModel)** architecture with clear separation of concerns:

```
CyTrack/
├── App/                    # App entry point and dependency injection
├── Domain/                 # Business logic and models
│   ├── Models/            # Core data models (Ride, LocationSample)
│   └── Logic/             # Business logic (RideMetrics)
├── Data/                   # Data layer
│   ├── Location/          # Location services (CoreLocationClient, LocationClient protocol)
│   └── Persistence/       # Data storage (RideStore protocol, FileRideStore)
└── Presentation/          # UI layer
    ├── Views/             # SwiftUI views
    └── ViewModels/        # View models for state management
```

### Key Components

- **LocationClient Protocol**: Abstraction for location services, allowing for easy testing and different implementations
- **RideStore Protocol**: Abstraction for data persistence
- **DIContainer**: Dependency injection container for managing app dependencies
- **AppStyle**: Shared styling and theming utilities

## Requirements

- iOS 18.0+
- Xcode 15.0+
- Swift 5.0+

## Setup

1. Clone the repository:
```bash
git clone <repository-url>
cd CyTrack
```

2. Open the project in Xcode:
```bash
open CyTrack.xcodeproj
```

3. Build and run the project (⌘R)

## Usage

### Navigation Flow

1. **ContentView** (Launch Screen)
   - Initial screen with app branding
   - Tap "Start Riding" to begin

2. **RideView**
   - Information screen about the app
   - Tap "Start Tracking" to proceed

3. **ReadyRideView**
   - Automatically requests location permission when first opened
   - Shows permission status
   - Tap "Go to Live Tracking" to start tracking

4. **LiveRideView**
   - Real-time ride tracking interface
   - View distance and average speed
   - See your route on the map (centered with 10km radius)
   - Tap "Start" to begin recording
   - Tap "Stop" to end recording and save the ride

### Location Permissions

The app requests "When In Use" location permission automatically when you first navigate to ReadyRideView. The permission is requested only once per app session.

### Tracking a Ride

1. Navigate to LiveRideView
2. Tap "Start" to begin tracking
3. The app will:
   - Start recording your location
   - Display real-time distance (in kilometers)
   - Calculate and display average speed (in km/h)
   - Show your route on the map
4. Tap "Stop" to end the ride
5. The ride is automatically saved to local storage

## Technical Details

### Location Tracking

- Uses CoreLocation framework
- Filters location data for accuracy (horizontal accuracy ≤ 25 meters)
- Minimum distance filter of 5 meters between location updates
- Configured for fitness activities with best navigation accuracy

### Data Storage

- Rides are stored locally as JSON files
- Uses `FileRideStore` implementation that saves to app's document directory
- File format: `rides.json` (configurable)

### Map Display

- Uses MapKit for route visualization
- Map centers on user location with 10km radius initially
- Automatically adjusts to show the entire route when tracking
- Displays route as a polyline overlay

### Metrics Calculation

- **Distance**: Calculated using cumulative distance between consecutive GPS points
- **Average Speed**: Distance divided by duration
- **Duration**: Time difference between ride start and end (or current time if still recording)

## Project Structure

```
CyTrack/
├── App/
│   ├── CyTrackApp.swift          # App entry point
│   └── DIContainer.swift         # Dependency injection
├── Domain/
│   ├── Models/
│   │   ├── Ride.swift            # Ride data model
│   │   └── LocationSample.swift  # GPS location sample model
│   └── Logic/
│       └── RideMetrics.swift     # Ride metrics calculations
├── Data/
│   ├── Location/
│   │   ├── LocationClient.swift  # Location service protocol
│   │   └── CoreLocationClient.swift  # CoreLocation implementation
│   └── Persistence/
│       ├── RideStore.swift       # Storage protocol
│       └── FileRideStore.swift   # File-based storage implementation
└── Presentation/
    ├── Views/
    │   ├── AppStyle.swift        # Shared styling
    │   ├── ContentView.swift     # Launch screen
    │   ├── RideView.swift        # Info screen
    │   ├── ReadyRideView.swift   # Permission/ready screen
    │   ├── LiveRideView.swift    # Tracking screen
    │   └── MapRouteView.swift    # Map component
    └── ViewModels/
        ├── ReadyRideViewModel.swift   # Ready screen state
        └── LiveRideViewModel.swift    # Tracking screen state
```

## Design Decisions

- **Protocol-Oriented Design**: Using protocols (LocationClient, RideStore) enables easy testing and swapping implementations
- **MVVM Architecture**: Keeps business logic separate from UI, improving testability and maintainability
- **Monospaced Typography**: Consistent monospaced font throughout for a technical, cycling-focused aesthetic
- **Yellow Theme**: Bright, visible background color appropriate for outdoor cycling app

## Future Enhancements

Potential improvements for future versions:
- Ride history view to see past rides
- Export rides to GPX format
- Integration with HealthKit
- Ride statistics and analytics
- Social sharing features
- Offline map support

## License

[Add your license here]

## Author

Created by Cagatay Koca

---

**Note**: This app requires location permissions and will request access when needed. Ensure location services are enabled on your device for full functionality.
