# NewsBay

NewsBay is a modern SwiftUI-based news and social platform, designed with MVVM architecture. It features user authentication, a dynamic dashboard, profile management, and persistent local storage using SwiftData. The app is modular, testable, and leverages best practices for networking, data handling, and UI design.

---

## Features
- **User Authentication**: Secure login, sign-up, and token refresh flows.
- **Dashboard**: View featured and recent posts, search, and pagination.
- **Profile Management**: View and edit user profile, logout, and manage user data.
- **Persistent Storage**: Uses SwiftData for local data persistence (login, profile, tokens).
- **Networking**: Asynchronous API requests with Alamofire, error handling, and logging.
- **Custom UI Components**: Reusable buttons, fields, and profile icons.
- **MVVM Pattern**: Clean separation of concerns for scalability and testability.
- **Unit Testing**: Comprehensive test coverage for core features.
- **App Configurations with Schema**: Three build schemes: Dev/Staging/Production with XCConfig

---

## Architecture
- **SwiftUI**: Declarative UI framework for building modern iOS interfaces.
- **MVVM**: ViewModels manage business logic and state, keeping Views simple and reactive.
- **Networking Layer**: `AFWrapper` and `NetworkingClient` abstract API calls, handle errors, and decode responses.
- **Storage Layer**: `SwiftDataHandler` and `StorageClient` manage local data using SwiftData models.
- **Utilities**: Helpers for configuration, logging, validation, and navigation.
- **Testing**: Uses XCTest for unit and UI tests, with mocks for networking and storage.

---

## Project Structure
```
NewsBay-AnushkaSamarasinghe/
├── NewsBay/
│   ├── App/                  # App entry point and configuration
│   ├── Features/
│   │   ├── Base/             # Base ViewModel and shared logic
│   │   └── Scenes/
│   │       ├── Models/       # Data models (Login, Post, User, etc.)
│   │       └── Views + ViewModels/
│   │           ├── CustomViews/ # Reusable UI components
│   │           ├── Auth/     # Login & SignUp views and VMs
│   │           └── Main/     # Dashboard, Profile, Tabs, etc.
│   ├── Services/
│   │   ├── Network/          # Networking layer
│   │   └── Storage/          # Local data persistence
│   └── Utilities/            # Helpers, extensions, protocols, configurations
├── NewsBayTests/             # Unit tests
├── NewsBayUITests/           # UI tests
└── ...
```

---

## Setup & Installation
1. **Requirements**:
   - Xcode 15+
   - iOS 17+ (SwiftData required)
   - Swift 5.9+

2. **Clone the repository**:
   ```sh
   git clone https://github.com/AnushkaSamarasinghe/NewsBay-AnushkaSamarasinghe.git
   cd NewsBay-AnushkaSamarasinghe
   ```

3. **Open in Xcode**:
   - Open `NewsBay.xcodeproj` in Xcode.

4. **Install dependencies**:
   - The project uses Swift Package Manager (SPM) for dependencies (Alamofire, SwiftyJSON, etc.). Xcode will resolve these automatically.

5. **Configure Environment**:
   - Edit the `Info.plist` or `.xcconfig` files in `NewsBay/App/` and `NewsBay/Utilities/AppConfig/` to set API endpoints and environment variables as needed.

---

## Running the App
- Select the `NewsBay` scheme and run on a simulator or device.
- The app will launch to the login screen. Use the sign-up flow or test credentials as configured in your backend.

---

## Unit Testing

### Test Coverage
- **Authentication**: Login, token refresh, error handling
- **Dashboard**: Fetching posts, pagination, search
- **Profile**: Data persistence, logout
- **Networking**: API error and success cases
- **Storage**: Save, fetch, and clear data

### Running Tests
- In Xcode, select the `NewsBay` scheme.
- Press `Cmd+U` to run all unit and UI tests.
- Test plans are defined in `NewsBayTests/` and `NewsBayUITests/`.
- Example test files:
  - `AuthenticationRepositoryTests.swift`
  - `PostsViewModelTests.swift`
  - `SwiftDataHandlerTests.swift`
  - `NetworkLayerTests.swift`

### Mocking
- Tests use mock networking and storage clients to simulate API responses and local data.
- See test files for examples of dependency injection and async test patterns.

---

## Dependencies
- [SwiftUI](https://developer.apple.com/xcode/swiftui/)
- [SwiftData](https://developer.apple.com/documentation/swiftdata)
- [Alamofire](https://github.com/Alamofire/Alamofire)
- [SwiftyJSON](https://github.com/SwiftyJSON/SwiftyJSON)

---

## Contributing
Pull requests are welcome! For major changes, please open an issue first to discuss what you would like to change.
