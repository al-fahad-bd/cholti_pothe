
🚍 Cholti Pothe

Cholti Pothe is a cross-platform transportation and location-based application built with Flutter, Firebase, and a dedicated React/TypeScript administration dashboard.

The project focuses on providing a location-aware mobile experience while giving administrators a centralized platform to manage application data and users.

---

📱 Project Overview

Cholti Pothe is designed as a complete application ecosystem rather than a standalone mobile UI.

It consists of:

- 📱 Flutter Mobile Application
- 🖥️ React + TypeScript Admin Dashboard
- 🔐 Firebase Authentication
- ☁️ Cloud Firestore
- 📍 Location & Geolocation Services
- 🗺️ Interactive Maps
- 🧭 Compass & Location Utilities
- 🌐 Cross-platform Flutter support

---

✨ Key Features

📍 Location & Maps

- Retrieve the user's current location
- Location permission handling
- Geocoding and reverse geocoding
- Interactive map integration
- Coordinate-based location handling
- Compass integration

🔐 Authentication & User Management

- Firebase Authentication
- User registration and login
- User profile management
- Persistent user information
- Authentication state handling

📱 Mobile Application

Built with Flutter to support multiple platforms from a shared codebase.

Supported Flutter targets include:

- Android
- iOS
- Web
- Windows
- macOS
- Linux

🖥️ Administration Dashboard

Cholti Pothe includes a separate web-based administration dashboard built using:

- React
- TypeScript
- React Router
- React Hook Form
- Firebase
- Leaflet / React Leaflet
- Recharts

The dashboard provides a centralized interface for managing application data and monitoring platform information.

---

🏗️ Architecture

The Flutter application follows a modular project structure designed to separate application concerns.

lib/
└── app/
    ├── core/
    │   ├── services/
    │   ├── ...
    │
    ├── modules/
    │   ├── authentication/
    │   ├── home/
    │   ├── profile/
    │   ├── ...
    │
    └── routes/

The overall system can be represented as:

                 ┌──────────────────────┐
                 │   Flutter Mobile App │
                 │                      │
                 │   UI / Modules       │
                 │   Services           │
                 │   Routing            │
                 └──────────┬───────────┘
                            │
                            │
                   Firebase / Services
                            │
              ┌─────────────┴─────────────┐
              │                           │
       Firebase Auth                 Firestore
              │                           │
              └─────────────┬─────────────┘
                            │
                            ▼
                 ┌──────────────────────┐
                 │   Admin Dashboard    │
                 │ React + TypeScript   │
                 └──────────────────────┘

---

🛠️ Technology Stack

Mobile Application

Technology| Purpose
Flutter| Cross-platform application development
Dart| Programming language
GetX| State management, dependency injection and routing
Firebase Auth| Authentication
Cloud Firestore| Cloud database
HTTP| API communication
Geolocator| Location services
Geocoding| Address/location conversion
Flutter Map| Interactive maps
LatLong2| Geographic coordinates
Flutter Compass| Compass functionality
Shared Preferences| Local persistent preferences
Image Picker| Image selection

Administration Dashboard

Technology| Purpose
React| Web application
TypeScript| Type-safe development
React Router| Application routing
React Hook Form| Form management
Firebase| Backend services
Leaflet| Interactive maps
React Leaflet| React map integration
Recharts| Data visualization
AWS S3| File/object storage integration

---

📂 Project Structure

cholti_pothe/
│
├── android/
├── ios/
├── web/
├── windows/
├── macos/
├── linux/
│
├── lib/
│   └── app/
│       ├── core/
│       ├── modules/
│       └── routes/
│
├── test/
│
├── assets/
│
├── admin-dashboard/
│   ├── src/
│   ├── public/
│   ├── package.json
│   └── ...
│
├── pubspec.yaml
└── README.md

---

🚀 Getting Started

Prerequisites

Before running the project, make sure you have:

- Flutter SDK
- Dart SDK
- Android Studio / Xcode for mobile development
- Node.js and npm for the administration dashboard
- A Firebase project

---

📱 Running the Flutter Application

Clone the repository:

git clone https://github.com/al-fahad-bd/cholti_pothe.git

Navigate into the project:

cd cholti_pothe

Install Flutter dependencies:

flutter pub get

Run the application:

flutter run

---

🖥️ Running the Admin Dashboard

Navigate to the dashboard:

cd admin-dashboard

Install dependencies:

npm install

Start the development server:

npm run dev

---

🔥 Firebase Configuration

The application uses Firebase services for authentication and cloud data management.

Before running the project, configure your Firebase project for the required platforms.

Make sure the appropriate Firebase configuration files are added for your development environment.

«Security Note: Never commit private API keys, service-account credentials, secrets, or production credentials to the repository.»

---

🧪 Testing

The Flutter project includes a dedicated test directory.

Run Flutter tests with:

flutter test

For static analysis:

flutter analyze

---

🎯 Engineering Focus

The project was developed with a focus on:

- Modular Flutter development
- Reusable components
- Separation of application concerns
- Firebase integration
- Location-aware functionality
- Map-based interfaces
- Cross-platform development
- Authentication
- Cloud data management
- Administrative tooling

---

📸 Screenshots

«Add screenshots of the most important screens here.»

Mobile Application

Home| Map| Profile
Add Screenshot| Add Screenshot| Add Screenshot

Administration Dashboard

Dashboard| Management| Analytics
Add Screenshot| Add Screenshot| Add Screenshot

---

🎥 Demo

«Add a short demonstration video or GIF showing the main application workflow.»

Recommended demo flow:

Login
  ↓
Home
  ↓
Location / Map
  ↓
Core Application Feature
  ↓
Profile
  ↓
Admin Dashboard

---

🧠 What I Learned

Through Cholti Pothe, I worked with several areas of real-world application development, including:

- Building cross-platform Flutter applications
- Managing application state and dependencies
- Working with Firebase authentication and Firestore
- Implementing location-based functionality
- Working with interactive maps
- Handling user permissions and device services
- Building a separate web administration interface
- Integrating multiple technologies into a single application ecosystem

---

🔮 Future Improvements

Planned improvements may include:

- Improved automated test coverage
- Performance optimization
- Enhanced offline support
- More comprehensive error handling
- Improved application monitoring
- CI/CD automation
- Additional analytics and reporting
- Further refinement of the mobile and administration experiences

---

👨‍💻 Developer

Abdullah Al Fahad

Flutter Developer | Mobile Application Development

GitHub:
https://github.com/al-fahad-bd

LinkedIn:
https://www.linkedin.com/in/al-fahad-bd/

---

⭐ Project

If you find the project useful or interesting, consider giving the repository a ⭐.
