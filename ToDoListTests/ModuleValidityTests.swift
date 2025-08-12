//
//  ModuleValidityTests.swift
//  ToDoListTests
//
//  Created by Yusup Jammadov on 12.08.2025.
//

import XCTest
@testable import ToDoList

final class ModuleValidityTests: XCTestCase {
    
    func testIsListModuleValid() {
        
        let vc = ListRouter.createModule()
        let mainView = vc.view as? ListMainView
        XCTAssertNotNil(mainView)
        
        XCTAssertNotNil(vc.presenter)
        let presenter = vc.presenter
        XCTAssertNotNil(presenter?.view)
        XCTAssertNotNil(presenter?.interactor)
        XCTAssertNotNil(presenter?.router)
        
        let interactor = presenter?.interactor
        XCTAssertNotNil(interactor?.presenter)
        
        let router = presenter?.router
        XCTAssertNotNil(router?.view)
    }
    
    func testIsTaskModuleValid() {
        
        let vc = TaskRouter.createModule(item: nil)
        let mainView = vc.view as? TaskMainView
        XCTAssertNotNil(mainView)
        
        XCTAssertNotNil(vc.presenter)
        let presenter = vc.presenter
        XCTAssertNotNil(presenter?.view)
        XCTAssertNotNil(presenter?.interactor)
        XCTAssertNotNil(presenter?.router)
        
        let interactor = presenter?.interactor
        XCTAssertNotNil(interactor?.presenter)
        
        let router = presenter?.router
        XCTAssertNotNil(router?.view)
    }
}
