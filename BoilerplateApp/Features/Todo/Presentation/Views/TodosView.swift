import SwiftUI

struct TodosView: View {
    @EnvironmentObject var viewModel: TodosViewModel
    @State private var newTitle = ""
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                } else {
                    List {
                        ForEach(viewModel.todos) { todo in
                            TodoRowView(todo: todo) {
                                Task { await viewModel.toggleDone(todo) }
                            }
                        }
                        .onDelete { offsets in
                            Task { await viewModel.deleteTodos(at: offsets) }
                        }
                    }
                }
            }
            .navigationTitle("Todos")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { showingAdd = true } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .alert("Add Todo", isPresented: $showingAdd) {
                TextField("Title", text: $newTitle)
                Button("Add") {
                    let title = newTitle
                    newTitle = ""
                    Task { await viewModel.addTodo(title: title) }
                }
                Button("Cancel", role: .cancel) { newTitle = "" }
            }
            .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("OK") { viewModel.errorMessage = nil }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
            .task { await viewModel.fetchTodos() }
        }
    }
}
