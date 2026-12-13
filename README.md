# 📝 Notes App with Firebase

A Flutter practice project demonstrating full CRUD operations, Firebase Authentication, and State Management using the Provider package.

## ✨ Features Implemented

*   **Authentication (Firebase Auth)**
    *   User Registration (Name, Email, Password).
    *   Login and Logout.
    *   Password Reset via Email.
    *   Auth state persistence (Auto-login/Splash screen routing).
    *   Storing user profiles in Firestore (`users` collection) using the Firebase Auth `uid` as the document ID.
*   **Notes Management (Cloud Firestore)**
    *   **Create:** Add new notes (`title`, `desc`, `created_at`, `user_id`).
    *   **Read:** Fetch and display notes belonging *only* to the currently logged-in user.
    *   **Update:** Edit existing notes and save changes to Firestore.
    *   **Delete:** Remove notes from the database.
*   **UI/UX**
    *   Splash Screen with auto-routing based on login status.
    *   Loading states (Spinners) during network requests.
    *   Form validation for empty fields.
    *   Confirmation dialog before logging out.

## 🛠️ Tech Stack & Packages Used

*   **Flutter** (Dart)
*   **Provider** (State Management for Auth and Notes)
*   **Firebase Core** (Initialization)
*   **Firebase Auth** (User authentication)
*   **Cloud Firestore** (NoSQL Database)

## 📂 Project Structure (Key Folders)

*   `models/` - Data models (`NoteModel`, `UserModel`) with `toMap()` and `fromMap()` methods.
*   `providers/` - Logic for interacting with Firebase (`MyAuthProvider`, `NotesProvider`).
*   `screens/` - UI screens (Login, Register, Home, AddNote, UpdateNote).
*   `utils/` - Helper files (RouteHelper, showMsg).

## 🐛 Key Learnings & Best Practices Applied

*   Using the Firebase `uid` as the Firestore Document ID.
*   Safely handling navigation from outside the Widget tree using a `GlobalKey<NavigatorState>`.
*   Storing dates in Firestore using native `Timestamp` to prevent sorting issues and parsing crashes.
*   Separating business logic from UI using `ChangeNotifier` and `Consumer`.

## 📸 Screenshots

<p align="center">
  <img src="assets/ss/ss01.png" alt="App UI" width="200"/>
  <img src="assets/ss/ss02.png" alt="App UI" width="200"/>
  <img src="assets/ss/ss03.png" alt="App UI" width="200"/>
  <img src="assets/ss/ss04.png" alt="App UI" width="200"/>
  <img src="assets/ss/ss05.png" alt="App UI" width="200"/>
  <img src="assets/ss/ss06.png" alt="App UI" width="200"/>
  <img src="assets/ss/ss07.png" alt="App UI" width="200"/>
  <img src="assets/ss/ss08.png" alt="App UI" width="200"/>
  <img src="assets/ss/ss09.png" alt="App UI" width="200"/>
  <img src="assets/ss/ss010.png" alt="App UI" width="200"/>
</p>