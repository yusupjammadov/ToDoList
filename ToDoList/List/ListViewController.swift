//
//  ListViewController.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 10.08.2025.
//

import UIKit
import RxCocoa
import RxSwift

protocol ListViewProtocol: NSObjectProtocol {
    
    var presenter: (any ListPresenterProtocol)? { get set }
    
    func updateList(runFromMain: Bool)
}

class ListViewController: UIViewController {
    
    var presenter: (any ListPresenterProtocol)?
    private let disposeBag = DisposeBag()
    private var countLabelItem: UIBarButtonItem?
    
    private var mainView: ListMainView {
        guard let view = view as? ListMainView else { fatalError() }
        return view
    }
    override func loadView() {
        view = ListMainView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureNavBar()
        configureToolbar()
        
        mainView.tableView.delegate = self
        mainView.tableView.dataSource = self
        
        presenter?.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationController?.isToolbarHidden = false
        
        updateList(runFromMain: false)
    }
    
    private func configureNavBar() {
        
        let searchVC = UISearchController(searchResultsController: nil)
        searchVC.searchResultsUpdater = self
        navigationItem.searchController = searchVC
        
        navigationItem.title = "Tasks"
        navigationItem.backButtonTitle = "Back"
        navigationItem.hidesSearchBarWhenScrolling = false
    }
    private func configureToolbar() {
        
        if #available(iOS 15.0, *) {
            navigationController?.toolbar.scrollEdgeAppearance = navigationController?.toolbar.standardAppearance
        }
        
        let countLabelItem: UIBarButtonItem = {
            let item = UIBarButtonItem()
            item.title = "-"
            item.tintColor = .label
            let font = UIFont.systemFont(ofSize: 11, weight: .regular)
            item.setTitleTextAttributes([.font: font], for: [.normal])
            item.setTitleTextAttributes([.font: font], for: [.highlighted])
            return item
        }()
        self.countLabelItem = countLabelItem
        
        let createButtonItem: UIBarButtonItem = {
            let item = UIBarButtonItem()
            item.image = .add22X23
            return item
        }()
        createButtonItem.rx.tap.subscribe { [weak self] _ in
            self?.presenter?.viewDidTapAddButton()
        }.disposed(by: disposeBag)
        
        let spaceItem1 = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let spaceItem2 = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        
        toolbarItems = [spaceItem1, countLabelItem, spaceItem2, createButtonItem]
    }
}

extension ListViewController: ListViewProtocol {
    
    func updateList(runFromMain: Bool) {
        let actionBlock = { [weak self] in
            self?.mainView.tableView.reloadData()
            
            if let presenter = self?.presenter,
               self?.countLabelItem == self?.toolbarItems?[1] {
                let title = "Tasks: \(presenter.itemsCount())"
                self?.countLabelItem?.title = title
            }
        }
        if runFromMain {
            DispatchQueue.main.async {
                actionBlock()
            }
        } else {
            actionBlock()
        }
    }
}

extension ListViewController: UISearchResultsUpdating {
    
    func updateSearchResults(for searchController: UISearchController) {
        let searchText = searchController.searchBar.text ?? ""
        presenter?.updateSearchResults(for: searchText)
    }
}

extension ListViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        guard let presenter = presenter else { fatalError() }
        
        return presenter.itemsCount()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: ListItemCell.identifier, for: indexPath) as? ListItemCell
        else { fatalError() }
        
        presenter?.configure(cell: cell, at: indexPath.row, forContextMenu: false)
        presenter?.configure(cell: cell, with: { [weak self] in
            self?.presenter?.savePersistentChanges()
        })
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        presenter?.didSelect(at: indexPath.row)
    }
    
    func tableView(_ tableView: UITableView, contextMenuConfigurationForRowAt indexPath: IndexPath, point: CGPoint) -> UIContextMenuConfiguration? {
        
        return UIContextMenuConfiguration(identifier: indexPath as NSCopying, previewProvider: nil) { _ in
            let edit = UIAction(title: "Edit", image: .edit16X16.withTintColor(.label)) { [weak self] _ in
                self?.presenter?.didSelect(at: indexPath.row)
            }
            let share = UIAction(title: "Share", image: .export16X16.withTintColor(.label)) { _ in }
            let delete = UIAction(title: "Delete", image: .trash16X16.withTintColor(.systemRed), attributes: .destructive) { [weak self] _ in
                self?.presenter?.deleteItem(at: indexPath.row)
                self?.updateList(runFromMain: false)
            }
            return UIMenu(children: [edit, share, delete])
        }
    }
    
    func tableView(_ tableView: UITableView, willDisplayContextMenu configuration: UIContextMenuConfiguration, animator: (any UIContextMenuInteractionAnimating)?) {
        
        guard let indexPath = configuration.identifier as? IndexPath,
              let cell = tableView.cellForRow(at: indexPath) as? ListItemCell
        else { return }
        
        presenter?.configure(cell: cell, at: indexPath.row, forContextMenu: true)
    }
    func tableView(_ tableView: UITableView, willEndContextMenuInteraction configuration: UIContextMenuConfiguration, animator: (any UIContextMenuInteractionAnimating)?) {
        
        guard let indexPath = configuration.identifier as? IndexPath,
              let cell = tableView.cellForRow(at: indexPath) as? ListItemCell
        else { return }
        
        presenter?.configure(cell: cell, at: indexPath.row, forContextMenu: false)
    }
}
