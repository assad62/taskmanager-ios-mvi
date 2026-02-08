//
//  TaskDetailState.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import Foundation

// MARK: - Model (State)
// Represents the current state of the Task Detail screen
struct TaskDetailState {
    var task: Task?
    var title: String
    var description: String
    var isSaving: Bool
    var errorMessage: String?
    
    init(task: Task? = nil, title: String = "", description: String = "", isSaving: Bool = false, errorMessage: String? = nil) {
        self.task = task
        self.title = title
        self.description = description
        self.isSaving = isSaving
        self.errorMessage = errorMessage
    }
}
