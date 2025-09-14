# NoSpoof Flutter App

## Description
This is a Flutter Android app that implements Google Sign-In with device binding using Firebase Authentication and Firestore.

## Project Setup
- The source code is in this directory.
- Ensure you have Flutter installed.

## Firebase Configuration Steps
1. Go to the Firebase Console (https://console.firebase.google.com) and create a new project.
2. Add an Android app to the project. Provide the package name `com.example.nospoof` (or your custom name from android/app/build.gradle).
3. Download the `google-services.json` file and place it in `android/app/`.
4. Enable Firebase Authentication and set up Google as a sign-in provider.
5. Enable Cloud Firestore in the Firebase Console.
6. (Optional) Set up email verification if needed.

## Firestore Security Rules
Paste these rules in the Firestore rules tab in the Firebase Console:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read: if request.auth != null && request.auth.uid == userId;
      allow create: if request.auth != null && request.auth.uid == userId;
      allow update: if request.auth != null && request.auth.uid == userId
                    && request.resource.data.deviceId == resource.data.deviceId;
      allow delete: if false;
    }
  }
}
```

These rules ensure that users can only read and update their own document, and cannot change the deviceId once set.

## Running the App
- Run `flutter pub get` to install dependencies.
- Run `flutter run` to start the app on an Android device/emulator.

## Screenshots/Mockups
- Login Screen: A simple screen with a 'Sign in with Google' button.
- Home Screen: Displays 'Welcome! You are logged in.'
- Access Denied Screen: Shows 'This account is already linked to another device.' with a 'Request Device Reset' button.

## Notes
- The code is commented for clarity.
- For reset, the app sets a flag in Firestore and sends a verification email. Manual reset can be done via Firebase Console by updating the document.
