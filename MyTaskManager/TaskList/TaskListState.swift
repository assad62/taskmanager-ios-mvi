//
//  TaskListState.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import Foundation

// MARK: - Model (State)
// Represents the current state of the Task List screen
struct TaskListState {
    var tasks: [Task]
    var isLoading: Bool
    var errorMessage: String?
    
    init(tasks: [Task] = [], isLoading: Bool = false, errorMessage: String? = nil) {
        self.tasks = tasks
        self.isLoading = isLoading
        self.errorMessage = errorMessage
    }
}
