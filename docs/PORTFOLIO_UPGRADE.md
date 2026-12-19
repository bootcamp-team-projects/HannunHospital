# Portfolio upgrade: healthcare app

This branch is based on the existing `yeeun` branch. It preserves its Flutter interface and team history.

- Seed the bundled hospital directory only when empty, using an atomic transaction.
- Do not delete local databases at startup.
- Configure the prediction API explicitly; remote endpoints require HTTPS.
- Validate response shape and model scores; do not display raw error bodies.
- The model output is educational, not a diagnosis or calibrated disease probability.
- No actual patient data or validated clinical claims are introduced.

Run with an authorized backend:
```sh
flutter pub get
flutter run --dart-define=DISEASE_API_URL=https://your-verified-backend.example
flutter test test/disease_api_test.dart
```
Android emulator local development can explicitly use http://10.0.2.2:8000.
The backend and clinical validation are not included. Before sending real symptom data, confirm consent, retention and privacy safeguards. The bundled hospital directory may be outdated. Flutter execution has not been verified in this workspace.
