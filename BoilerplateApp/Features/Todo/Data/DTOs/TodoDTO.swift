import Foundation

struct TodoDTO: Codable {
    let id: Int
    let title: String
    let done: Int

    func toDomain() -> Todo {
        Todo(id: id, title: title, done: done == 1)
    }
}

struct CreateTodoRequest: Encodable {
    let title: String
}

struct UpdateTodoRequest: Encodable {
    let title: String?
    let done: Bool?
}
