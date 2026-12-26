# Original version & additive changes
- Original upstream: FastHospital/HannunHospital, main commit cd9ff69758d9db2f48b30a600fd1c347f2efc7a8 (2026-03-09).
- This branch is based directly on the upstream commit; all original screens, images, routes, data and models are retained.
- Original artifacts present: data/final.json, fastapi/ml_h5/stroke.h5, fastapi/ml_h5/stroke_new.h5. File names and Git blobs verified; training dataset, model evaluation, clinical validity and inference not verified.
- New consultation-note screen is local, ephemeral, and user-initiated clipboard only. No diagnosis or risk assessment is added. Existing prototype prediction feature is not validated for medical use.
- API change: no raw patient input logging, same preexisting prediction response format, robust model path. Do not expose the educational prediction API publicly without security, privacy and clinical validation.
- Flutter SDK / real API not available in current editor environment. Run flutter pub get, flutter analyze, flutter test, then validate original and new screens on the same target before merging.
