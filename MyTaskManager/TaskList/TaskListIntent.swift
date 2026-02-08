//
//  TaskListIntent.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import Foundation

// MARK: - Intent (Actions)
// Represents user actions or events that can change the state
enum TaskListIntent {
    case loadTasks
    case deleteTask(id: UUID)
    case toggleTaskCompletion(id: UUID)
    case addTask(Task)
    case updateTask(Task)
    case navigateToDetail(task: Task?)
}
