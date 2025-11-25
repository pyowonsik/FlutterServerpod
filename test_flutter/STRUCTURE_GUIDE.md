# 클린 아키텍처 구조 가이드

## 📁 현재 프로젝트 구조

```
lib/
├── main.dart                          # 앱 진입점 (ProviderScope 포함)
├── core/
│   └── di/
│       └── providers.dart             # 전역 Provider (Serverpod Client)
│
└── feature/
    └── chat/                          # Chat 기능 모듈
        ├── data/
        │   ├── datasource/
        │   │   └── chat_remote_datasource.dart
        │   └── repository/
        │       └── chat_repository_impl.dart
        ├── domain/
        │   ├── entity/
        │   │   └── chat_message.dart
        │   ├── repository/
        │   │   └── chat_repository.dart
        │   └── usecase/
        │       └── get_chat_list_usecase.dart
        ├── di/
        │   └── chat_providers.dart    # Chat 관련 Provider
        └── presentation/
            ├── provider/
            │   └── chat_notifier.dart
            ├── screen/
            │   └── chat_list_screen.dart
            └── widget/
                └── chat_item_widget.dart
```

## 🏗️ 레이어별 역할

### 1. **Domain Layer** (비즈니스 로직)
- **Entity**: 순수 Dart 클래스, 비즈니스 객체
- **Repository Interface**: 데이터 소스 추상화
- **UseCase**: 단일 책임 비즈니스 로직

**의존성**: 외부에 의존하지 않음 (순수 Dart)

### 2. **Data Layer** (데이터 소스)
- **DataSource**: Serverpod Client를 사용한 API 호출
- **Repository Implementation**: Repository 인터페이스 구현

**의존성**: Domain Layer만 의존

### 3. **Presentation Layer** (UI)
- **Provider/Notifier**: Riverpod 상태 관리
- **Screen**: 화면 위젯
- **Widget**: 재사용 가능한 위젯

**의존성**: Domain Layer만 의존

### 4. **DI Layer** (의존성 주입)
- **Core Providers**: 전역 Provider (Serverpod Client 등)
- **Feature Providers**: Feature별 Provider

**의존성**: 모든 레이어를 연결

## 📋 의존성 방향

```
Presentation → Domain ← Data
     ↓            ↑
     └────────────┘
         DI
```

## 🔄 데이터 흐름

1. **UI (Screen)** → `ref.watch(chatNotifierProvider)`
2. **Notifier** → `GetChatListUseCase.call()`
3. **UseCase** → `ChatRepository.getChatList()`
4. **Repository** → `ChatRemoteDataSource.getChatList()`
5. **DataSource** → `Client.greeting.hello()` (Serverpod)

## 📝 새로운 Feature 추가 방법

### 1. Feature 폴더 생성
```
feature/
└── new_feature/
    ├── data/
    ├── domain/
    ├── di/
    └── presentation/
```

### 2. Domain Layer부터 작성
- Entity 정의
- Repository Interface 정의
- UseCase 작성

### 3. Data Layer 구현
- DataSource 작성 (Serverpod Client 사용)
- Repository Implementation 작성

### 4. Presentation Layer 작성
- Notifier 작성 (Riverpod StateNotifier)
- Screen 작성 (ConsumerWidget/ConsumerStatefulWidget)
- Widget 작성 (재사용 가능한 위젯)

### 5. DI 설정
- Feature Provider 작성
- Core Provider에 필요시 추가

## 🎯 실무 프로젝트와의 차이점

### 실무 프로젝트 (BLoC + GetIt)
```
feature/console/console_class_chat/
  lib/
    console_class_chat.dart
    src/
      data/
      di/          # GetIt 설정
      domain/
      presentation/ # BLoC
      route/
```

### 현재 프로젝트 (Riverpod)
```
feature/chat/
  data/
  domain/
  di/              # Riverpod Provider
  presentation/    # Riverpod Notifier
```

**차이점:**
- GetIt → Riverpod Provider로 대체
- BLoC → Riverpod StateNotifier로 대체
- route는 필요시 추가 가능

## ✅ 다음 단계

1. **Home, Search, Profile 기능도 동일한 구조로 리팩토링**
2. **라우팅 추가** (go_router 등)
3. **에러 처리 강화**
4. **로딩 상태 개선**
5. **테스트 코드 작성**



