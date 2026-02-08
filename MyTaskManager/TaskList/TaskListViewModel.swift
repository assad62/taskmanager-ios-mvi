//
//  TaskListViewModel.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import Foundation
import SwiftUI
import Combine

// MARK: - ViewModel (State Container)
// Holds the state and dispatches intents to the reducer
class TaskListViewModel: ObservableObject {
    @Published var state: TaskListState
    
    init(initialState: TaskListState = TaskListState()) {
        self.state = initialState
    }
    
    // Dispatch an intent - this triggers the reducer to create new state
    func dispatch(_ intent: TaskListIntent) {
        state = TaskListReducer.reduce(state, intent)
    }
}
