import Foundation

@MainActor
final class TodosViewModel: ObservableObject {
    @Published var todos: [Todo] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let getTodos: GetTodosUseCase
    private let createTodo: CreateTodoUseCase
    private let updateTodo: UpdateTodoUseCase
    private let deleteTodo: DeleteTodoUseCase

    init(
        getTodos: GetTodosUseCase,
        createTodo: CreateTodoUseCase,
        updateTodo: UpdateTodoUseCase,
        deleteTodo: DeleteTodoUseCase
    ) {
        self.getTodos = getTodos
        self.createTodo = createTodo
        self.updateTodo = updateTodo
        self.deleteTodo = deleteTodo
    }

    func fetchTodos() async {
        isLoading = true
        defer { isLoading = false }
        do {
            todos = try await getTodos.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func addTodo(title: String) async {
        do {
            let todo = try await createTodo.execute(title: title)
            todos.append(todo)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func toggleDone(_ todo: Todo) async {
        do {
            let updated = try await updateTodo.execute(id: todo.id, done: !todo.done)
            if let i = todos.firstIndex(where: { $0.id == todo.id }) {
                todos[i] = updated
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func deleteTodos(at offsets: IndexSet) async {
        for i in offsets {
            do {
                try await deleteTodo.execute(id: todos[i].id)
            } catch {
                errorMessage = error.localizedDescription
            }
        }
        todos.remove(atOffsets: offsets)
    }
}
