//
//  FetchTodosUseCase.swift
//  seminar7
//
//  Created by 전시언 on 12/10/26.
//

import Foundation

struct FetchTodosUseCase: Sendable {
    private let repository: any TodoRepository
    
    init(repository: any TodoRepository) {
        self.repository = repository
    }
    
    func execute() async throws -> [TodoItem] {
        try await repository.fetchTodos()
    }   
}
