//
//  TodoListViewModel.swift
//  seminar7
//
//  Created by 전시언 on 12/10/26.
//

import Observation

@MainActor
@Observable
final class TodoListViewModel {
    private let fetchTodosUseCase: FetchTodosUseCase
    
    private(set) var todos: [TodoItem] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    
    init(fetchTodosUseCase: FetchTodosUseCase) {
        self.fetchTodosUseCase = fetchTodosUseCase
    }
    
    func load() async {
        guard !isLoading else { return }
        
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        
        do {
            let result = try await fetchTodosUseCase.execute()
            try Task.checkCancellation()
            todos = result
        } catch {
            guard !Task.isCancelled else { return }
            errorMessage = "목록을 불러오지 못헀어요."
        }
    }
}
