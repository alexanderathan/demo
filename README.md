# Demo — iOS Authentication App

A Swift/UIKit demo app that walks through a complete user registration and authentication flow, backed by the public [reqres.in](https://reqres.in) test API.

## Features

- **Registration** — sign up with email and password, with client-side validation
- **Login** — authenticate and retrieve user profile data
- **Profile View** — display user information (name, avatar) pulled from the API
- **Secure Storage** — credentials persisted safely via the iOS Keychain
- **Logout** — clear session and return to the home screen

## Tech Stack

| Concern | Library |
|---|---|
| UI | UIKit + Storyboards |
| Networking | [TermiNetwork](https://github.com/billp/TermiNetwork) ~0.3 |
| Secure Storage | [KeychainSwift](https://github.com/evgenyneu/keychain-swift) ~19.0 |
| Image Loading | [SDWebImage](https://github.com/SDWebImage/SDWebImage) |
| Keyboard Handling | [IQKeyboardManager](https://github.com/hackiftekhar/IQKeyboardManager) |
| Modal Presentation | [SPStorkController](https://github.com/IvanVorobei/SPStorkController) |
| In-App Alerts | [SwiftMessages](https://github.com/SwiftKickMobile/SwiftMessages) |
| Dependencies | CocoaPods |

**Language:** Swift
**Minimum iOS:** 10.0

## Project Structure

```
Demo/
├── AppDelegate.swift                  # App entry point; configures networking & keyboard
├── Constants.swift                    # Centralised string and config constants
│
├── View Controllers/
│   ├── TabBarController.swift         # Root tab bar (Home / Profile tabs)
│   ├── HomeViewController.swift       # Welcome / landing screen
│   ├── RegisterViewController.swift   # Registration form
│   └── ProfileViewController/
│       ├── ProfileViewController.swift
│       ├── UserProfileViewModel.swift
│       ├── RegisterButtonView.swift
│       └── Table view cells/
│           ├── UserInfoTableViewCell.swift
│           └── LogoutTableViewCell.swift
│
├── Networking/
│   ├── Environment.swift              # API base URL (https://reqres.in/api)
│   ├── APIRouter.swift                # Typed route definitions (register, login)
│   ├── HelperFunctions.swift          # registerHelper / loginHelper wrappers
│   ├── ErrorHandler.swift             # Centralised error handling
│   └── Response Models/
│       ├── Register/RegisterResponse.swift
│       ├── Login/LoginResponse.swift, LoginData.swift, Advertisement.swift
│       └── Error/ResponseError.swift
│
├── Utils/
│   ├── FormValidation.swift           # Email & password validators
│   └── Extensions.swift              # Swift/UIKit extensions
│
└── Assets.xcassets/                   # App icons and image assets
```

## Getting Started

### Prerequisites

- Xcode 12+
- CocoaPods (`gem install cocoapods`)

### Installation

1. Clone the repository:
   ```bash
   git clone <repo-url>
   cd demo
   ```

2. Install CocoaPods dependencies:
   ```bash
   pod install
   ```

3. Open the workspace (not the `.xcodeproj`):
   ```bash
   open Demo.xcworkspace
   ```

4. Select a simulator or device and press **Cmd+R** to build and run.

## API

The app uses the free [reqres.in](https://reqres.in) test API — no account or API key is required.

| Action | Method | Endpoint |
|---|---|---|
| Register | `POST` | `/api/register` |
| Fetch user | `GET` | `/api/users?id=<userID>` |

To switch to a different backend (e.g. a local dev server), update `Environment.swift`:

```swift
case .production:
    return TNEnvironment(scheme: .https, host: "your-host.com", suffix: path("api"))
```

## Architecture

- **MVC** with a lightweight ViewModel for the Profile screen (`UserProfileViewModel`)
- Networking is handled by `TermiNetwork` through a typed `APIRouter` enum
- Form validation follows a protocol-based validator pattern (`ValidatorConvertible`)
- Verbose network logging is enabled by default in `AppDelegate` — set `TNEnvironment.verbose = false` to silence it

## Author

Alexandros Athanasiadis — 2020
