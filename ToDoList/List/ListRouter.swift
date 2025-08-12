//
//  ListRouter.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 10.08.2025.
//

import UIKit

protocol ListRouterProtocol: NSObjectProtocol {
    
    var view: (any ListViewProtocol)? { get set }
    
    static func createModule() -> ListViewController
    func openTask(item: ListItem?)
}

class ListRouter: NSObject, ListRouterProtocol {
    
    weak var view: (any ListViewProtocol)?
    
    static func createModule() -> ListViewController {
        
        let view = ListViewController()
        let presenter = ListPresenter()
        let interactor = ListInteractor()
        let router = ListRouter()
        
        view.presenter = presenter
        interactor.presenter = presenter
        router.view = view
        
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        
        return view
    }
    
    func openTask(item: ListItem?) {
        let vc = TaskRouter.createModule(item: item)
        (view as? ListViewController)?.navigationController?.pushViewController(vc, animated: true)
    }
}
