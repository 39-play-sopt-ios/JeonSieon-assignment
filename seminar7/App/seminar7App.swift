//
//  seminar7App.swift
//  seminar7
//
//  Created by 전시언 on 12/10/26.
//

import SwiftUI

@main
struct seminar7App: App {
    private let viewModel: TodoListViewModel
    
    init() {
        let service = MockTodoService()
        
        let repository = DefaultTodoRepository(
            service: service
        )
        
        let useCase = FetchTodosUseCase(
            repository: repository
        )
        
        viewModel = TodoListViewModel(
            fetchTodosUseCase: useCase
        )
    }
    
    var body: some Scene {
        WindowGroup {
            TodoListView(viewModel: viewModel)
        }
    }
}
