//
//  ListItem+CoreDataClass.swift
//  
//
//  Created by Yusup Jammadov on 05.08.2025.
//
//

import Foundation
import CoreData

@objc(ListItem)
public class ListItem: NSManagedObject {
    
    convenience init(context: NSManagedObjectContext, taskItem: TaskItemModel) {
        self.init(context: context)
        
        self.id = Int32(taskItem.id)
        self.title = "#\(taskItem.id) item from API"
        self.todo = taskItem.todo
        self.createdDate = dayOfYearToDate(day: taskItem.userId)
        self.completed = taskItem.completed
    }
    
    private func dayOfYearToDate(day: Int) -> String {
        if day < 1 || day > 366 { return "" }
        
        var dateComponents = DateComponents()
        dateComponents.year = 2024
        dateComponents.month = 1
        dateComponents.day = 1
        
        let calendar = Calendar.current
        if let startOfYear = calendar.date(from: dateComponents),
           let targetDate = calendar.date(byAdding: .day, value: Int(day-1), to: startOfYear) {
            let formatter = DateFormatter()
            formatter.dateFormat = "dd/MM/yy"
            return formatter.string(from: targetDate)
        }
        return ""
    }
}
