# iOS SwiftUI Boilerplate 2026

Clean Architecture SwiftUI boilerplate with Dependency Injection and sample CRUD API calls (GET, POST, PATCH, DELETE).

## Stack

- **Language:** Swift 5.9+
- **UI:** SwiftUI
- **Architecture:** Clean Architecture (Domain / Data / Presentation)
- **DI:** Manual Dependency Injection via `AppDependencyContainer`
- **Networking:** Native `URLSession` with `async/await`
- **Min iOS:** 17.0

## Project Structure

```
BoilerplateApp/
├── App/
│   └── BoilerplateApp.swift          # @main entry + DI wiring
├── Core/
│   ├── DI/
│   │   └── AppDependencyContainer.swift  # Dependency container
│   └── Network/
│       ├── HTTPClient.swift          # Protocol + URLSession impl
│       ├── APIEndpoint.swift         # Request builder
│       └── NetworkError.swift        # Error types
└── Features/
    └── Todo/                         # Sample feature
        ├── Domain/
        │   ├── Entities/Todo.swift
        │   ├── Repositories/TodoRepository.swift   # Protocol
        │   └── UseCases/
        │       ├── GetTodosUseCase.swift
        │       ├── CreateTodoUseCase.swift
        │       ├── UpdateTodoUseCase.swift
        │       └── DeleteTodoUseCase.swift
        ├── Data/
        │   ├── DTOs/TodoDTO.swift
        │   └── Repositories/TodoRepositoryImpl.swift
        └── Presentation/
            ├── ViewModels/TodosViewModel.swift
            └── Views/
                ├── TodosView.swift
                └── TodoRowView.swift
```

## Architecture Layers

```
View  →  ViewModel  →  UseCase  →  Repository (protocol)
                                        ↑
                               RepositoryImpl (data layer)
                                        ↑
                                   HTTPClient
```

- **Domain** — pure Swift, zero framework imports. Business logic lives here.
- **Data** — implements domain protocols, handles DTOs and network calls.
- **Presentation** — SwiftUI views + `@MainActor` ObservableObject ViewModels.

## Getting Started

1. Clone the repo
2. Open `BoilerplateApp.xcodeproj` in Xcode
3. Set your Team in Signing & Capabilities
4. Run on simulator or device

To point to your own API, update the `baseURL` in `AppDependencyContainer.swift`:
```swift
private let baseURL = URL(string: "https://your-api.com")!
```

## API Calls Demonstrated

| Method | UseCase | Description |
|--------|---------|-------------|
| GET    | `GetTodosUseCase` | Fetch all todos |
| POST   | `CreateTodoUseCase` | Create a new todo |
| PATCH  | `UpdateTodoUseCase` | Toggle done / update title |
| DELETE | `DeleteTodoUseCase` | Delete a todo |

## Adding a New Feature

1. Create `Features/YourFeature/Domain/Entities/YourModel.swift`
2. Create `Features/YourFeature/Domain/Repositories/YourRepository.swift` (protocol)
3. Create use cases under `Domain/UseCases/`
4. Create `Features/YourFeature/Data/DTOs/YourDTO.swift`
5. Create `Features/YourFeature/Data/Repositories/YourRepositoryImpl.swift`
6. Create ViewModel + Views under `Presentation/`
7. Register in `AppDependencyContainer.swift`

## Backend

This boilerplate pairs with [backend_nodejs_mista](https://github.com/pogimista/backend_nodejs_mista) — a Node.js + Express + SQLite REST API with the same layered architecture.
