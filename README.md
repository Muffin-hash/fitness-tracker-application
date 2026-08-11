CodeAlpha Task 3: Fitness Tracker App
This project is a fully functional Fitness Tracker App built using Flutter for the CodeAlpha App Development Internship.

Project Structure & Architecture
fitness_tracker_app/
│
├── lib/
│   ├── models/
│   │   └── activity.dart       # Data model for fitness activities (type, duration, calories, date)
│   ├── screens/
│   │   ├── dashboard.dart      # Main dashboard with summary cards and weekly progress chart
│   │   └── add_activity.dart   # Form screen to log new fitness workouts
│   └── main.dart               # App entry point, Provider state management, and theme configuration
│
├── pubspec.yaml                # Project dependencies (provider, fl_chart, intl)
└── README.md                   # Project documentation

Key Features & Requirements Met
    1. Daily Fitness Tracking: Track steps, workouts, and calories burned with a clear, engaging dashboard.
    2. Activity Logging: Allows users to manually add and log new fitness data (exercise type, duration in minutes, calories burned).
    3. Dashboard & Visualizations: Includes summary cards showing total calories burned today and weekly progress bar charts (fl_chart).
    4. State Management: Uses the provider package to manage state across screens efficiently and reactively.

Dependencies (pubspec.yaml)
    • provider: ^6.0.5: For state management.
    • fl_chart: ^0.63.0: For rendering visual graphs and weekly progress charts.
    • intl: ^0.18.1: For date formatting.

How to Run Locally
    1. Prerequisites: Ensure you have Flutter SDK installed (flutter doctor).
    2. Install Dependencies:
       flutter pub get
    3. Run the App:
       flutter run

CodeAlpha Internship Submission
    • Repository Name: CodeAlpha_FitnessTracker
    • Instructions: Upload this folder to GitHub, record a video explanation, post on LinkedIn tagging @CodeAlpha, and submit via the official form.
