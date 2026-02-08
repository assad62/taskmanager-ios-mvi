//
//  TaskDetailReducer.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import Foundation

// MARK: - Reducer
// Pure function that takes current state and intent, returns new state
struct TaskDetailReducer {
    static func reduce(_ state: TaskDetailState, _ intent: TaskDetailIntent) -> TaskDetailState {
        var newState = state
        
        switch intent {
        case .loadTask:
            // Initialize state from task (if editing) or empty (if adding)
            if let task = state.task {
                newState.title = task.title
                newState.description = task.description
            } else {
                newState.title = ""
                newState.description = ""
            }
            newState.errorMessage = nil
            
        case .updateTitle(let title):
            newState.title = title
            
        case .updateDescription(let description):
            newState.description = description
            
        case .saveTask:
            // Validation
            if state.title.trimmingCharacters(in: .whitespaces).isEmpty {
                newState.errorMessage = "Title cannot be empty"
            } else {
                newState.isSaving = true
                newState.errorMessage = nil
            }
            
        case .cancel:
            // Reset to initial state
            newState = TaskDetailState(task: state.task)
        }
        
        return newState
    }
}
