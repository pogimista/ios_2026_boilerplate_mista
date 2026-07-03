import Foundation

final class TodoRepositoryImpl: TodoRepository {
    private let httpClient: HTTPClient
    private let baseURL: URL

    init(httpClient: HTTPClient, baseURL: URL) {
        self.httpClient = httpClient
        self.baseURL = baseURL
    }

    func getAll() async throws -> [Todo] {
        let dtos: [TodoDTO] = try await httpClient.request(
            APIEndpoint(baseURL: baseURL, path: "todos", method: .get)
        )
        return dtos.map { $0.toDomain() }
    }

    func create(title: String) async throws -> Todo {
        let dto: TodoDTO = try await httpClient.request(
            APIEndpoint(baseURL: baseURL, path: "todos", method: .post, body: CreateTodoRequest(title: title))
        )
        return dto.toDomain()
    }

    func update(id: Int, title: String?, done: Bool?) async throws -> Todo {
        let dto: TodoDTO = try await httpClient.request(
            APIEndpoint(baseURL: baseURL, path: "todos/\(id)", method: .patch, body: UpdateTodoRequest(title: title, done: done))
        )
        return dto.toDomain()
    }

    func delete(id: Int) async throws {
        try await httpClient.requestEmpty(
            APIEndpoint(baseURL: baseURL, path: "todos/\(id)", method: .delete)
        )
    }
}
