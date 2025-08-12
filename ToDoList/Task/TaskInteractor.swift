//
//  TaskInteractor.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 11.08.2025.
//

import UIKit

protocol TaskInteractorProtocol: NSObjectProtocol {
    var presenter: (any TaskPresenterProtocol)? { get set }
    
    func savePersistentChanges()
    func createTask(id: Int32, title: String, todo: String, createdDate: String, completed: Bool) -> ListItem
}

class TaskInteractor: NSObject {
    
    weak var presenter: (any TaskPresenterProtocol)?
    
    private let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
}

extension TaskInteractor: TaskInteractorProtocol {
    
    func savePersistentChanges() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Persistent save error: \(error)")
            }
        }
    }
    
    func createTask(id: Int32, title: String, todo: String, createdDate: String, completed: Bool) -> ListItem {
        let newItem = ListItem(context: context)
        newItem.id = id
        newItem.title = title
        newItem.todo = todo
        newItem.createdDate = createdDate
        newItem.completed = completed
        
        return newItem
    }
}
