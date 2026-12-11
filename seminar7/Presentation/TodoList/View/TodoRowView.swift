//
//  TodoRowView.swift
//  seminar7
//
//  Created by 전시언 on 12/10/26.
//

import SwiftUI

struct TodoRowView: View {
    let todo: TodoItem

    var body: some View {
        HStack {
            Image(systemName: todo.isCompleted
                  ? "checkmark.circle.fill"
                  : "circle"
            )

            Text(todo.title)
        }
    }
}
