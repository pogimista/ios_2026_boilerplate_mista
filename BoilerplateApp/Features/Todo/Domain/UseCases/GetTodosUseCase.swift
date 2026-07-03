struct GetTodosUseCase {
    let repository: TodoRepository
    func execute() async throws -> [Todo] {
        try await repository.getAll()
    }
}
