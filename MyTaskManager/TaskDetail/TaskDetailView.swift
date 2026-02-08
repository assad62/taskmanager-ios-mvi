//
//  TaskDetailView.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import SwiftUI

// MARK: - View
// Stateless view that renders based on state
// All user interactions dispatch intents
struct TaskDetailView: View {
    let task: Task?
    let onSave: (Task?) -> Void  // Callback: nil = add, Task = update
    @StateObject private var viewModel: TaskDetailViewModel
    @Environment(\.dismiss) private var dismiss
    
    init(task: Task?, onSave: @escaping (Task?) -> Void) {
        self.task = task
        self.onSave = onSave
        // Initialize detail view model with task (nil = add mode)
        _viewModel = StateObject(wrappedValue: TaskDetailViewModel(initialState: TaskDetailState(task: task)))
    }
    
    var body: some View {
        Form {
            Section(header: Text("Task Details")) {
                TextField("Title", text: Binding(
                    get: { viewModel.state.title },
                    set: { viewModel.dispatch(.updateTitle($0)) }
                ))
                
                TextField("Description", text: Binding(
                    get: { viewModel.state.description },
                    set: { viewModel.dispatch(.updateDescription($0)) }
                ), axis: .vertical)
                .lineLimit(5...10)
            }
            
            if let errorMessage = viewModel.state.errorMessage {
                Section {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }
            }
        }
        .navigationTitle(task == nil ? "New Task" : "Edit Task")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Cancel") {
                    viewModel.dispatch(.cancel)
                    dismiss()
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    viewModel.dispatch(.saveTask)
                    
                    // If validation passed, create/update task
                    if viewModel.state.errorMessage == nil && viewModel.state.isSaving {
                        let title = viewModel.state.title.trimmingCharacters(in: .whitespaces)
                        let description = viewModel.state.description.trimmingCharacters(in: .whitespaces)
                        
                        if let existingTask = task {
                            // Update existing task
                            var updatedTask = existingTask
                            updatedTask.title = title
                            updatedTask.description = description
                            
                            // Call callback with updated task
                            onSave(updatedTask)
                        } else {
                            // Create new task
                            let newTask = Task(title: title, description: description)
                            
                            // Call callback with new task
                            onSave(newTask)
                        }
                        
                        dismiss()
                    }
                }
            }
        }
        .onAppear {
            viewModel.dispatch(.loadTask)
        }
    }
}

#Preview {
    NavigationStack {
        TaskDetailView(task: nil, onSave: { _ in })
    }
}
