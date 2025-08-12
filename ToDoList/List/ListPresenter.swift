//
//  ListPresenter.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 10.08.2025.
//

import Foundation

protocol ListPresenterProtocol: NSObjectProtocol {
    
    var router: (any ListRouterProtocol)? { get set }
    var interactor: (any ListInteractorProtocol)? { get set }
    var view: (any ListViewProtocol)? { get set }
    
    func viewDidLoad()
    func viewDidTapAddButton()
    
    func updateSearchResults(for searchText: String)
    func itemsCount() -> Int
    func configure(cell: ListItemCell, at index: Int, forContextMenu: Bool)
    func configure(cell: ListItemCell, with checkTapHandler: (() -> Void)?)
    func didSelect(at index: Int)
    func deleteItem(at index: Int)
    func savePersistentChanges()
    
    func interactorDidFetchList(with result: Result<[ListItem], Error>)
}

class ListPresenter: NSObject {
    
    var router: (any ListRouterProtocol)?
    var interactor: (any ListInteractorProtocol)?
    weak var view: (any ListViewProtocol)?
}

extension ListPresenter: ListPresenterProtocol {
    
    func viewDidLoad() {
        interactor?.fetchList()
    }
    func viewDidTapAddButton() {
        router?.openTask(item: nil)
    }
    
    func updateSearchResults(for searchText: String) {
        DispatchQueue.global(qos: .background).async { [weak self] in
            var items = [ListItem]()
            if searchText.isEmpty {
                items = TaskManager.shared.spareItems
            } else {
                items = TaskManager.shared.spareItems.filter {
                    $0.title.lowercased().contains(searchText.lowercased())
                    ||
                    $0.todo.lowercased().contains(searchText.lowercased())
                }
            }
            TaskManager.shared.set(items: items)
            
            self?.view?.updateList(runFromMain: true)
        }
    }
    func itemsCount() -> Int {
        return TaskManager.shared.items.count
    }
    func configure(cell: ListItemCell, at index: Int, forContextMenu: Bool) {
        let item = TaskManager.shared.items[index]
        cell.set(item: item, forContextMenu: forContextMenu)
    }
    func configure(cell: ListItemCell, with checkTapHandler: (() -> Void)?) {
        cell.set(checkTapHandler: checkTapHandler)
    }
    func didSelect(at index: Int) {
        let item = TaskManager.shared.items[index]
        router?.openTask(item: item)
    }
    func deleteItem(at index: Int) {
        DispatchQueue.global(qos: .background).async { [weak self] in
            let item = TaskManager.shared.items[index]
            TaskManager.shared.delete(item: item)
            self?.interactor?.deleteCoreDataItem(item)
        }
    }
    func savePersistentChanges() {
        interactor?.savePersistentChanges()
    }
    
    func interactorDidFetchList(with result: Result<[ListItem], Error>) {
        switch result {
        case .success(let listItems):
            TaskManager.shared.set(items: listItems)
            TaskManager.shared.set(spareItems: listItems)
        case .failure(_):
            break
        }
        view?.updateList(runFromMain: true)
    }
}
