struct UpdateTodoUseCase {
    let repository: TodoRepository
    func execute(id: Int, title: String? = nil, done: Bool? = nil) async throws -> Todo {
        try await repository.update(id: id, title: title, done: done)
    }
}
