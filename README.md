A real-time one-to-one messaging app built with Flutter and Firebase. It covers live presence, typing indicators, read receipts, message actions (reply, edit, pin, star, react) and push notifications through a Cloud Function.

Live Demo: https://chat-app-six-nu-57.vercel.app/

## Features

 -Messaging

   -Sign-up and login with Firebase Authentication
  
   -Real-time one-to-one messaging with Cloud Firestore
  
   -Reply to, edit and delete messages (with a confirmation dialog)
  
   -Message reactions via a long-press menu
  
   -Pin important messages
  
   -Star messages. Stars are stored per user, so only you see yours, and the starred screen works across all conversations
  
   -Message search
  
   -Date separators in conversations
  
   -Profile picture upload
  

## Real-time experience

  -Online/offline presence using Realtime Database onDisconnect()
  
  -Typing indicators
  
  -Read receipts
  
  -Unread message count badges

## Notifications

  -Push notifications through a Cloud Function that looks up the receiver's FCM token and sends the message with Firebase Cloud Messaging (tested with the Firebase Emulator Suite)

## UI/UX

  -Light and dark mode, saved across restarts (Provider and shared_preferences)
  
  -Animations on the login and sign-up screens, a theme toggle animation and Hero transitions
  
  -User-friendly error messages instead of raw exceptions

## Screenshots
| Sign Up | Home / Search | Chat |
|---------|----------------|------|
| <img src="https://github.com/user-attachments/assets/1bcc9822-bfbd-4ee4-b727-cf9009e9a59f" width="250"/> | <img src="https://github.com/user-attachments/assets/e217becb-2311-490c-bc22-1ae4837f881f" width="250"/> | <img src="https://github.com/user-attachments/assets/ccbe8d54-7e9e-49ba-a43c-a15be128a497" width="250"/> |

## Tech Stack

Framework:	Flutter, Dart

Auth:	Firebase Authentication

Database:	Cloud Firestore (messages, users, stars), Realtime Database (presence, typing)

Backend logic:	Firebase Cloud Functions (Node.js), Firebase Cloud Messaging

State management:	Provider

Local storage:	shared_preferences

Image upload:	Cloudinary (cloudinary_public)

Local development:	Firebase Emulator Suite (Auth, Firestore, Realtime Database, Functions)

Deployment:	GitHub and Vercel (Flutter web build)

## Architecture

The app separates UI, state and data access so each part can change without breaking the others.

lib/

  core/components # Reusable UI parts (buttons, message bubble,...)
  
  views/     # UI pages (login, chat, starred messages, ...)
  
  providers/   # Provider state (theme, chat state)
  
  services/    # Firebase access (auth, messages, presence)
  
  models/      # Data classes
  
Data flow: screens listen to Firestore streams (messages, unread counts) and Realtime Database streams (presence, typing). Providers hold UI state such as the theme. Services keep Firebase calls out of the widgets.

## Challenges and Solutions
Reliable presence: used Realtime Database onDisconnect() so a user is marked offline even when the app closes unexpectedly.

Typing indicator and online dot not updating: fixed Realtime Database security rules for the typing indicator, and made the online dot read its status from Realtime Database.

Starred messages across conversations: stored stars per user and created a Firestore composite index to query them in one screen.

Safe local testing: the app connects to the Firebase emulators only when kDebugMode is true, so production builds are unaffected.

Push notifications: wrote a newMessage Cloud Function that finds the receiver's FCM token in Firestore and sends the notification with admin.messaging().

Deployment: deployed the Flutter web build from GitHub to Vercel with a custom vercel.json build configuration.

## Getting Started

Prerequisites

Flutter SDK and Dart

Android Studio or VS Code

A Firebase project

Node.js and the Firebase CLI (npm install -g firebase-tools)

JDK 21 (needed by the Firebase emulators)

Git

## Installation
1. Clone the repository: 'git clone https://github.com/Danobiii/chatApp.git
   
2.  cd chatApp"

3. Install dependencies 'flutter pub get'
4. Connect firebase project 'flutterfire configure'
5. Run the app 'flutter run'

## Roadmap
1.Unit and widget tests for core logic

2.Deploying the notification Cloud Function to production

3.Media sharing (images and files in chat)

4.Group chats

## Author

Chibuike Obi, Flutter Developer

GitHub: [github.com/Danobiii](https://github.com/Danobiii)


