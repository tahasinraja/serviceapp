# Service Booking App Blueprint

## Overview

This document outlines the architecture, features, and implementation details of the Service Booking App. The app allows users to browse different service categories, view service details, and book services. It is built using Flutter and Firebase.

## Project Structure

```
lib/
├── main.dart
├── login_screen.dart
├── registration_screen.dart
├── service_categories_screen.dart
└── service_details_screen.dart
```

## Features

### 1. User Authentication (Firebase Auth)

*   **Registration:** Users can create a new account using their email and password. Passwords are required to match, and any Firebase authentication errors are displayed to the user via a `SnackBar`.
*   **Login:** Registered users can log in using their credentials. Upon successful login, they are redirected to the home screen. Login errors from Firebase are also shown in a `SnackBar`.

### 2. Service Browsing (Firestore Integration)

*   **Splash Screen:** A simple splash screen is displayed for 3 seconds when the app is launched before redirecting to the login screen.
*   **Home Screen:** The home screen displays a dynamic list of service categories fetched from a Firestore collection. The UI is presented in a responsive grid view.
*   **Service Details:** Tapping on a service category navigates the user to a details screen that shows a list of services and their prices for that specific category. The details screen also includes a form for the user to enter their name and contact number.

### 3. Theming

*   **Dark/Light Mode:** The app supports both light and dark themes, with a toggle switch in the app bar of the home screen.
*   **Custom Fonts:** The app uses Google Fonts for a consistent and modern typography.
*   **Material Design 3:** The app is built with Material Design 3, using `ColorScheme.fromSeed` to generate a color palette from a primary seed color.

## Data Model

### `service_categories` collection

This collection in Firestore stores the different categories of services offered.

*   **Document Structure:**
    *   `name`: (String) The name of the service category (e.g., "Bike", "Car").
    *   `icon`: (String) A string identifier for the Material Icon to be displayed (e.g., "motorcycle", "directions_car").

*   **Data Seeding:** Initial data for this collection is automatically added from the `main.dart` file on the first run if the collection is empty.

## Navigation

The app uses the `go_router` package for declarative navigation. The routes are defined in `lib/main.dart` and include:

*   `/`: Splash Screen
*   `/login`: Login Screen
*   `/register`: Registration Screen
*   `/home`: Home Screen (displays service categories)
*   `/category/:name`: Service Details Screen (displays services for a given category)

## Current Plan

The next steps in the development process are:

1.  **Firebase Firestore Integration:**
    *   [x] Fetch service categories from Firestore.
    *   [ ] Fetch service details (individual services and prices) from a subcollection in Firestore.
    *   [ ] Store user bookings in a `bookings` collection.
2.  **Booking Logic:** Implement the booking functionality to save booking details to Firestore, associated with the logged-in user.
3.  **User Profile:** Create a user profile page where users can view and manage their past and upcoming bookings.
4.  **UI/UX Polish:** Enhance the user interface with animations and improved visual feedback.
5.  **Error Handling and Logging:** Implement more robust error handling and logging throughout the application.
