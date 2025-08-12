//
//  TaskPresenter.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 11.08.2025.
//

import Foundation
import RxSwift
import RxRelay

protocol TaskPresenterProtocol: NSObjectProtocol {
    
    var view: (any TaskViewProtocol)? { get set }
    var interactor: (any TaskInteractorProtocol)? { get set }
    var router: (any TaskRouterProtocol)? { get set }
    
    func viewDidLoad()
    func viewWillDisappear()
}

class TaskPresenter: NSObject {
    
    weak var view: (any TaskViewProtocol)?
    var interactor: (any TaskInteractorProtocol)?
    var router: (any TaskRouterProtocol)?
    
    private let disposeBag = DisposeBag()
    let titleRelay = BehaviorRelay<String>(value: "")
    let todoRelay = BehaviorRelay<String>(value: "")
    
    var item: ListItem?
    var id: Int32
    var createdDate: String
    
    init(item: ListItem?) {
        self.item = item
        
        if let item = item {
            titleRelay.accept(item.title)
            todoRelay.accept(item.todo)
            
            id = item.id
            createdDate = item.createdDate
        } else {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "dd/MM/yy"
            let creationDate = Date()
            
            id = Int32(creationDate.timeIntervalSince1970)
            createdDate = dateFormatter.string(from: creationDate)
        }
    }
}

extension TaskPresenter: TaskPresenterProtocol {
    
    func viewDidLoad() {
        view?.show(title: titleRelay.value, todo: todoRelay.value, createdDate: createdDate)
    }
    
    func viewWillDisappear() {
        DispatchQueue.global(qos: .background).async { [weak self] in
            guard let self = self else { return }
            
            let title = titleRelay.value
            let todo = todoRelay.value
            
            if let item = item {
                item.title = title
                item.todo = todo
            } else {
                guard let interactor = interactor, !title.isEmpty, !todo.isEmpty else { return }
                
                let newItem = interactor.createTask(
                    id: id, title: title, todo: todo,
                    createdDate: createdDate, completed: false
                )
                TaskManager.shared.insert(item: newItem)
            }
            
            interactor?.savePersistentChanges()
        }
    }
}
