//
//  TodoItem.swift
//  seminar7
//
//  Created by 전시언 on 12/10/26.
//

import Foundation

struct TodoItem: Identifiable, Sendable {
    let id: Int
    let title: String
    let isCompleted: Bool
}
