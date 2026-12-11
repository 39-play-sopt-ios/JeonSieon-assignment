//
//  TodoListView.swift
//  seminar7
//
//  Created by 전시언 on 12/10/26.
//

import SwiftUI

struct TodoListView: View {
    @State private var viewModel: TodoListViewModel
    
    init(viewModel: TodoListViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        Text("ToDo APP")
        
        List(viewModel.todos) { todo in
            TodoRowView(todo: todo)
        }
        .overlay {
            if viewModel.isLoading {
                ProgressView()
            } else if let message = viewModel.errorMessage {
                VStack(spacing: 12) {
                    Text(message)
                    
                    Button("다시 시도") {
                        Task {
                            await viewModel.load()
                        }
                    }
                }
            } else if viewModel.todos.isEmpty {
                Text("등록된 할 일이 없어요.")
            }
        }
        .task {
            await viewModel.load()
        }
    }
}

#Preview {
    TodoListView(
        viewModel: TodoListViewModel(
            fetchTodosUseCase: FetchTodosUseCase(
                repository: DefaultTodoRepository(
                    service: MockTodoService()
                )
            )
        )
    )
}
