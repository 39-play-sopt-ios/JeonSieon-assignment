//
//  TodoService.swift
//  seminar7
//
//  Created by 전시언 on 12/10/26.
//

import Foundation

protocol TodoService: Sendable {
    func fetchTodos() async throws -> [TodoDTO]
}
