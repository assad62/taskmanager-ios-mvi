//
//  Task.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import Foundation

struct Task: Identifiable, Codable, Hashable {
    let id: UUID
    var title: String
    var description: String
    var isCompleted: Bool
    let createdDate: Date
    
    init(id: UUID = UUID(), title: String, description: String, isCompleted: Bool = false, createdDate: Date = Date()) {
        self.id = id
        self.title = title
        self.description = description
        self.isCompleted = isCompleted
        self.createdDate = createdDate
    }
}
