# **Project: TalkFree — Flutter Chat App with Firebase**

This document outlines the plan and architecture for building the TalkFree chat application using Flutter and Firebase, based on the provided native Android blueprint.

## **Overview**

TalkFree is a real-time chat application that allows users to sign up, log in, see a list of other users, and engage in one-on-one conversations. User profiles include a name and a profile picture.

**Core Features:**
*   User Authentication (Email/Password)
*   User list display
*   Real-time one-on-one chat
*   Profile picture management

**Technology Stack:**
*   **Frontend**: Flutter
*   **Backend**: Firebase
    *   Firebase Authentication
    *   Firebase Realtime Database
    *   Firebase Storage

## **Flutter Project Structure**

```
/lib
  /src
    /models
      user_model.dart
      message_model.dart
    /screens
      /splash
        splash_screen.dart
      /auth
        login_screen.dart
        signup_screen.dart
      /main
        main_screen.dart
      /chat
        chat_screen.dart
      /profile
        profile_screen.dart
    /widgets
      user_list_item.dart
      chat_bubble.dart
    /services
      firebase_auth_service.dart
      firebase_db_service.dart
      firebase_storage_service.dart
    /utils
      constants.dart
  main.dart
  app_router.dart
/pubspec.yaml
```

## **Dependencies (`pubspec.yaml`)**

*   `flutter`
*   `firebase_core`: For initializing Firebase.
*   `firebase_auth`: For authentication.
*   `firebase_database`: For the real-time chat.
*   `firebase_storage`: For profile pictures.
*   `go_router`: For declarative navigation.
*   `provider`: For state management.
*   `image_picker`: For selecting profile pictures.
*   `transparent_image`: For placeholder images.

## **Firebase Setup**

*   **Authentication**: Email/Password enabled.
*   **Realtime Database**: Rules will be set up for secure access.
*   **Storage**: Rules will secure profile picture uploads.

### **Database Schema (Realtime Database)**
```json
{
  "Users": {
    "uid1": {
      "uid": "uid1",
      "name": "Alice",
      "email": "alice@example.com",
      "profileImage": "https://.../profiles/uid1.jpg"
    }
  },
  "Chats": {
    "chat_room_id_1": {
        "messageId1": {
          "id": "messageId1",
          "senderId": "uid1",
          "receiverId": "uid2",
          "message": "Hello!",
          "timestamp": 1700000000000
        }
    }
  }
}
```
*To make chat queries more efficient, messages between two users will be stored under a combined chat room ID (e.g., a sorted combination of `uid1` and `uid2`).*

## **Current Plan: Initial Setup**

1.  **Add Dependencies**: Add all required packages to `pubspec.yaml`.
2.  **Configure Firebase**: Set up the Firebase project in the console and add the `firebase_options.dart` file to the Flutter project (I will need you to do this step from the Firebase console).
3.  **Create `main.dart`**: Set up the main application entry point with Firebase initialization.
4.  **Implement `app_router.dart`**: Configure the initial routes for the splash, login, and main screens using `go_router`.
5.  **Create `splash_screen.dart`**: Build the splash screen UI and logic to navigate to the appropriate screen based on auth state.

Let's start by adding the dependencies.
