cp env.example.json env.json
# isi SUPABASE_URL dan SUPABASE_ANON_KEY di env.json
flutter pub get
flutter run --dart-define-from-file=env.json
