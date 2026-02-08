//
//  TaskDetailIntent.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import Foundation

// MARK: - Intent (Actions)
// Represents user actions or events that can change the state
enum TaskDetailIntent {
    case loadTask
    case updateTitle(String)
    case updateDescription(String)
    case saveTask
    case cancel
}
