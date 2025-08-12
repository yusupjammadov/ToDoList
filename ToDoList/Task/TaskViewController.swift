//
//  TaskViewController.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 07.08.2025.
//

import UIKit
import RxCocoa
import RxSwift

protocol TaskViewProtocol: NSObjectProtocol {
    var presenter: (any TaskPresenterProtocol)? { get set }
    
    func show(title: String, todo: String, createdDate: String)
}

class TaskViewController: UIViewController {
    
    var presenter: (any TaskPresenterProtocol)?
    private let disposeBag = DisposeBag()
    
    private var mainView: TaskMainView {
        guard let view = view as? TaskMainView else { fatalError() }
        return view
    }
    override func loadView() {
        view = TaskMainView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationController?.isToolbarHidden = true
        navigationController?.navigationBar.prefersLargeTitles = false
        
        presenter?.viewDidLoad()
        
        if let presenter = presenter as? TaskPresenter {
            mainView.titleTextView.rx.text.orEmpty.bind(to: presenter.titleRelay).disposed(by: disposeBag)
            mainView.todoTextView.rx.text.orEmpty.bind(to: presenter.todoRelay).disposed(by: disposeBag)
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        presenter?.viewWillDisappear()
    }
}

extension TaskViewController: TaskViewProtocol {
    
    func show(title: String, todo: String, createdDate: String) {
        mainView.titleTextView.text = title
        mainView.dateLabel.attributedText = NSAttributedString(string: createdDate, attributes: mainView.dateLabelAttribute)
        mainView.todoTextView.text = todo
    }
}
