import Foundation

protocol TodoRepository {
    func getAll() async throws -> [Todo]
    func create(title: String) async throws -> Todo
    func update(id: Int, title: String?, done: Bool?) async throws -> Todo
    func delete(id: Int) async throws
}
