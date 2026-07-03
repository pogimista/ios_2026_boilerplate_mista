struct DeleteTodoUseCase {
    let repository: TodoRepository
    func execute(id: Int) async throws {
        try await repository.delete(id: id)
    }
}
