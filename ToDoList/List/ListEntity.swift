//
//  ListEntity.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 10.08.2025.
//

import Foundation

struct TaskItemModel: Codable {
    let id: Int
    let todo: String
    let completed: Bool
    let userId: Int
}
struct TasksResponseModel: Codable {
    let todos: [TaskItemModel]
}
