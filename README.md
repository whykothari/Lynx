# Lynx

## Github Processes
- Develop features in separate branches
- Create a pull request when merging a branch (if no one responds timely, then just merge)
  - Squash all branch commits into one commit when merging to keep main commit history clean.

## Setup
- Firebase config files are not in git. Run `flutterfire configure` against the Lynx Firebase project to generate `lib/firebase_options.dart`, `ios/Runner/GoogleService-Info.plist`, and `ios/firebase_app_id_file.json`.
