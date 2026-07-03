import Foundation

final class AppDependencyContainer {
    private let baseURL = URL(string: "http://localhost:3000")!

    private lazy var httpClient: HTTPClient = URLSessionHTTPClient(session: .shared)

    private lazy var todoRepository: TodoRepository = TodoRepositoryImpl(
        httpClient: httpClient,
        baseURL: baseURL
    )

    func makeTodosViewModel() -> TodosViewModel {
        TodosViewModel(
            getTodos: GetTodosUseCase(repository: todoRepository),
            createTodo: CreateTodoUseCase(repository: todoRepository),
            updateTodo: UpdateTodoUseCase(repository: todoRepository),
            deleteTodo: DeleteTodoUseCase(repository: todoRepository)
        )
    }
}
