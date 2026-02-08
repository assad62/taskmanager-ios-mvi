//
//  TaskDetailViewModel.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import Foundation
import SwiftUI
import Combine

// MARK: - ViewModel (State Container)
// Holds the state and dispatches intents to the reducer
class TaskDetailViewModel: ObservableObject {
    @Published var state: TaskDetailState
    
    init(initialState: TaskDetailState) {
        self.state = initialState
    }
    
    // Dispatch an intent - this triggers the reducer to create new state
    func dispatch(_ intent: TaskDetailIntent) {
        state = TaskDetailReducer.reduce(state, intent)
    }
}
