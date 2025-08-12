//
//  TaskManager.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 06.08.2025.
//

import Foundation

class TaskManager {
    
    static let shared = TaskManager()
    
    private(set) var spareItems = [ListItem]()
    private(set) var items = [ListItem]()
    
    func set(spareItems: [ListItem]) {
        self.spareItems = spareItems
    }
    func set(items: [ListItem]) {
        self.items = items
    }
    
    func delete(item: ListItem) {
        items.removeAll { $0.id == item.id }
        spareItems.removeAll { $0.id == item.id }
    }
    func insert(item: ListItem) {
        items.append(item)
        spareItems.append(item)
    }
}
