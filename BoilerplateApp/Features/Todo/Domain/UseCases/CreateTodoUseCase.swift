struct CreateTodoUseCase {
    let repository: TodoRepository
    func execute(title: String) async throws -> Todo {
        try await repository.create(title: title)
    }
}
