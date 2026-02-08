//
//  TaskListReducer.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import Foundation

// MARK: - Reducer
// Pure function that takes current state and intent, returns new state
// This is the core of MVI - all state changes happen here
struct TaskListReducer {
    static func reduce(_ state: TaskListState, _ intent: TaskListIntent) -> TaskListState {
        var newState = state
        
        switch intent {
        case .loadTasks:
            // For simplicity, we'll just return current state
            // In a real app, this would trigger async loading
            newState.isLoading = false
            newState.errorMessage = nil
            
        case .deleteTask(let id):
            newState.tasks = state.tasks.filter { $0.id != id }
            
        case .toggleTaskCompletion(let id):
            newState.tasks = state.tasks.map { task in
                if task.id == id {
                    var updatedTask = task
                    updatedTask.isCompleted.toggle()
                    return updatedTask
                }
                return task
            }
            
        case .addTask(let task):
            newState.tasks.append(task)
            
        case .updateTask(let updatedTask):
            if let index = state.tasks.firstIndex(where: { $0.id == updatedTask.id }) {
                newState.tasks[index] = updatedTask
            }
            
        case .navigateToDetail:
            // Navigation is handled by the View, not state
            // This intent is just for signaling
            break
        }
        
        return newState
    }
}
