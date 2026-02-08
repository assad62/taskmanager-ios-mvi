//
//  TaskListView.swift
//  MyTaskManager
//
//  Created by Mohammad Assad on 2026-02-07.
//

import SwiftUI

// MARK: - View
// Stateless view that renders based on state
// All user interactions dispatch intents
struct TaskListView: View {
    @StateObject private var viewModel = TaskListViewModel()
    @State private var navigationPath = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack {
                // Task List
                if viewModel.state.tasks.isEmpty {
                    VStack {
                        Image(systemName: "list.bullet.clipboard")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("No tasks yet")
                            .font(.title2)
                            .foregroundColor(.gray)
                        Text("Tap + to add your first task")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                } else {
                    List {
                        ForEach(viewModel.state.tasks) { task in
                            TaskRowView(task: task) {
                                // Toggle completion on tap
                                viewModel.dispatch(.toggleTaskCompletion(id: task.id))
                            }
                            .contentShape(Rectangle())
                            .onTapGesture {
                                // Navigate to detail
                                viewModel.dispatch(.navigateToDetail(task: task))
                                navigationPath.append(task)
                            }
                        }
                        .onDelete { indexSet in
                            for index in indexSet {
                                let task = viewModel.state.tasks[index]
                                viewModel.dispatch(.deleteTask(id: task.id))
                            }
                        }
                    }
                }
                
                // Floating Action Button (FAB)
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: {
                            // Navigate to add task (nil = add mode)
                            viewModel.dispatch(.navigateToDetail(task: nil))
                            navigationPath.append("add")
                        }) {
                            Image(systemName: "plus")
                                .font(.title2)
                                .foregroundColor(.white)
                                .frame(width: 56, height: 56)
                                .background(Color.blue)
                                .clipShape(Circle())
                                .shadow(radius: 4)
                        }
                        .padding(.trailing, 20)
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationTitle("Tasks")
            .navigationDestination(for: Task.self) { task in
                TaskDetailView(task: task) { savedTask in
                    // Handle task update - dispatch intent to ViewModel
                    if let savedTask = savedTask {
                        viewModel.dispatch(.updateTask(savedTask))
                    }
                }
            }
            .navigationDestination(for: String.self) { _ in
                TaskDetailView(task: nil) { savedTask in
                    // Handle new task - dispatch intent to ViewModel
                    if let savedTask = savedTask {
                        viewModel.dispatch(.addTask(savedTask))
                    }
                }
            }
            .onAppear {
                viewModel.dispatch(.loadTasks)
            }
        }
    }
}

// Helper view for task row
struct TaskRowView: View {
    let task: Task
    let onToggle: () -> Void
    
    var body: some View {
        HStack {
            Button(action: onToggle) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isCompleted ? .green : .gray)
            }
            .buttonStyle(PlainButtonStyle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.headline)
                    .strikethrough(task.isCompleted)
                if !task.description.isEmpty {
                    Text(task.description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    TaskListView()
}
