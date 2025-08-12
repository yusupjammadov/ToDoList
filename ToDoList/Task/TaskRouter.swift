//
//  TaskRouter.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 11.08.2025.
//

import UIKit

protocol TaskRouterProtocol: NSObjectProtocol {
    var view: (any TaskViewProtocol)? { get set }
    
    static func createModule(item: ListItem?) -> TaskViewController
}

class TaskRouter: NSObject, TaskRouterProtocol {
    
    weak var view: (any TaskViewProtocol)?
    
    static func createModule(item: ListItem?) -> TaskViewController {
        
        let view = TaskViewController()
        let presenter = TaskPresenter(item: item)
        let interactor = TaskInteractor()
        let router = TaskRouter()
        
        view.presenter = presenter
        interactor.presenter = presenter
        router.view = view
        
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        
        return view
    }
}
