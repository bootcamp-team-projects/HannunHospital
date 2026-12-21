# My Town, My Symptom

Flutter 기반의 증상 관련 정보 프로젝트입니다. 저장소 구조에는 화면, 모델, ViewModel, 데이터베이스 관련 코드가 포함되어 있습니다.

## Tech Stack

- Flutter / Dart
- SQLite via `sqflite`

## Project Structure

- `lib/main.dart` — 앱 진입점
- `lib/view/` — 화면 구성
- `lib/model/` — 데이터 모델
- `lib/vm/` — 화면 상태 및 로직
- `lib/db/` — 데이터베이스 관련 코드
- `lib/config.dart` — 앱 설정

## Run Locally

```bash
flutter pub get
flutter run
```

## Important Note

후속 개선 브랜치에서는 앱 시작 시 로컬 데이터베이스 삭제 동작을 제거했습니다. 증상 선택 화면도 보완했습니다. 자세한 내용과 실행 검증 범위는 [개선 기록](PORTFOLIO_UPGRADE.md)을 확인하세요.

## Status

학습 및 팀 프로젝트 저장소입니다. 데이터 처리 방식과 기능 범위는 코드 검토 후 추가로 문서화할 수 있습니다.
