//
//  ListItem+CoreDataProperties.swift
//  
//
//  Created by Yusup Jammadov on 05.08.2025.
//
//

import Foundation
import CoreData


extension ListItem {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ListItem> {
        return NSFetchRequest<ListItem>(entityName: "ListItem")
    }

    @NSManaged public var id: Int32
    @NSManaged public var title: String
    @NSManaged public var todo: String
    @NSManaged public var createdDate: String
    @NSManaged public var completed: Bool

}
