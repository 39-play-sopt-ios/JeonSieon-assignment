//
//  MockTodoService.swift
//  seminar7
//
//  Created by 전시언 on 12/10/26.
//

import Foundation

struct MockTodoService: TodoService {
    func fetchTodos() async throws -> [TodoDTO] {
        try await Task.sleep(for:.milliseconds(300))
        
        return [
            TodoDTO(id: 1,
                    title: "세미나 복습하기",
                    completed: false
            ),
            TodoDTO(
                id: 2,
                title: "과제 제출하기",
                completed: true
            ),
            TodoDTO(
                id: 3,
                title: "기경 참석하기",
                completed: true
            )
        ]
    }
}
