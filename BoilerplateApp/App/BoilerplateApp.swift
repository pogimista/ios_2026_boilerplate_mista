import SwiftUI

@main
struct BoilerplateApp: App {
    private let container = AppDependencyContainer()

    var body: some Scene {
        WindowGroup {
            TodosView()
                .environmentObject(container.makeTodosViewModel())
        }
    }
}
