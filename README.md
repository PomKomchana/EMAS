<p align="right"><b>English</b> | <a href="README.th.md">ไทย</a></p>

<img src="docs/images/banner-en.png" alt="EMAS, a university campus maintenance reporting app" width="100%">

# EMAS: Engineering Maintenance Alert System

A mobile app for reporting and tracking facility problems on a university campus.

> Team project from our **first year of Computer Engineering** (June – July 2026)

## Download

**[Download the APK for Android](https://github.com/PomKomchana/EMAS/releases/latest)**

1. Open the link above on an Android phone and choose the `.apk` file under Assets.
2. Open the downloaded file and allow installs from this source if asked.
3. Sign up in the app to get started.

The app opens in English. Switch to Thai on the Profile page.

## About

With EMAS, users report campus problems by dropping a pin on a map and attaching a photo, then track the status in the same app. Admins manage maintenance reports and post announcements from a dashboard.

## Project status

EMAS is a **working prototype** built as a first-year project. The main features work with a real database, but the app has not been scaled up or officially adopted by the university.

If there is enough interest, we plan to develop it further, starting with:

- Automated tests and a review of the security rules
- A state management library to support a larger codebase
- A trial with a small group of users and staff before wider use

## How it works

### User

<img src="docs/images/how-it-works-user-en.png" alt="Pin the location, describe the problem, send the report, follow progress" width="100%">

### Admin

<img src="docs/images/how-it-works-admin-en.png" alt="See the overview, open a report, update it, post announcements" width="100%">

## Screenshots

| Home and map | Report form | Report list |
| :---: | :---: | :---: |
| <img src="docs/images/home.png" alt="Home and map" width="240"> | <img src="docs/images/report-form.png" alt="Report form" width="240"> | <img src="docs/images/report-list.png" alt="Report list" width="240"> |

| Announcements | Admin dashboard | Admin report update |
| :---: | :---: | :---: |
| <img src="docs/images/announcements.png" alt="Announcements" width="240"> | <img src="docs/images/admin-dashboard.png" alt="Admin dashboard" width="240"> | <img src="docs/images/admin-report.png" alt="Admin report update" width="240"> |

The screens show test data, and photos of people are blurred.

## Goals

- Make problems easy to report, with a clear location
- Let reporters follow progress from "Pending" to "Done"
- Give admins an overview and let them manage problems by severity
- Notify users of announcements and high-severity incidents posted by admins

## Features

**Users**
- Report problems with a photo and a map location
- Automatic building detection from coordinates (82 mapped buildings and areas)
- Browse reports and filter them by status
- Read announcements and receive notifications
- Find emergency phone numbers

**Admins**
- Dashboard with summary data and charts
- Set severity, update status and add notes on reports
- Create, edit and delete announcements
- Password confirmation before editing or deleting data

## Tech stack

| Layer | Technology | Why we chose it |
| --- | --- | --- |
| Frontend | Flutter, Dart | One codebase for the whole app, with ready-made UI widgets |
| Backend | Firebase, Cloud Functions (Node.js) | No server to run ourselves; functions send notifications when new data is created |
| Database | Cloud Firestore (NoSQL) | Screens update in real time when a report or announcement changes |
| File storage | Firebase Storage | Keeps report and announcement photos outside the database |
| Authentication | Firebase Authentication | Ready-made email and password sign-in |
| Notifications | Firebase Cloud Messaging | Works directly with Cloud Functions |
| Maps and location | flutter_map, geolocator | Lets us place our own pins and read the GPS position |

### What we don't use, or don't use yet

| Technology | Status | Reason |
| --- | --- | --- |
| Custom backend server (REST API) | Not used | Firebase covers what the app needs at this size |
| SQL database | Not used | The app has three main collections (users, reports, news) and few relations between them |
| State management library (Provider, Riverpod, Bloc) | Not yet | `setState` and `StreamBuilder` are enough for now; a library would help as the app grows |
| Automated tests and CI/CD | Not yet | We tested by hand and focused on finishing the core features first |

## What we learned

- Building an app in Flutter: state management, navigation and reusable widgets
- Designing a system with Firebase as the backend and showing real-time data from Firestore
- Separating permissions and services for users and admins
- Using the Ray Casting algorithm (Point-in-Polygon) to find which building a coordinate is in
- Sending automatic push notifications with Cloud Functions
- Working as a team with Git branches and merges

## Team

| Member | Responsibilities |
| --- | --- |
| [@PomKomchana](https://github.com/PomKomchana) | **Lead Developer**, leading the app's development direction, Firebase backend setup and database, admin dashboard and report management, report form with location pinning, report list and detail pages, map modes, home page map (with @yuy02), building detection and boundary data, sign-up, announcements (with @yuy02), Flutter setup, UI/UX |
| [@yuy02](https://github.com/yuy02) | **Developer**, user-side home page and menu, home page map with report pins and pop-up details (with @PomKomchana), login, announcements (with @PomKomchana), push notification system (Cloud Functions), image zoom, emergency contacts, profile editing, loading screen, UI/UX |
| [@kearttisak54-cpu](https://github.com/kearttisak54-cpu) | **Project Manager**, came up with the original idea, first version of the admin side (login, dashboard, report list and details, news management), UI/UX, documentation, presentation slides |
| [@praewatankun9012-bit](https://github.com/praewatankun9012-bit) | **UI/UX Designer & Documentation**, EMAS logo design, main author of the research report, UI/UX, documentation, first version of the profile page, presentation slides |

## Run it locally

Requires a Flutter release that includes Dart 3.12.1 or later.

```bash
git clone https://github.com/PomKomchana/EMAS.git
cd EMAS
flutter pub get
flutter run
```
