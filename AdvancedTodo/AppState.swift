// Holds all tasks and task types. Add persistence here later if needed.

import SwiftUI

final class AppState: ObservableObject {
    @Published var tasks: [TaskItem] = []
    @Published var taskTypes: [TaskType] = []

    init() {
        taskTypes = [
            TaskType(name: "Important", colorHex: "FF3B30"),
            TaskType(name: "General", colorHex: "007AFF"),
            TaskType(name: "Overdue", colorHex: "FF9500")
        ]
    }

    func taskType(for id: UUID) -> TaskType? {
        taskTypes.first { $0.id == id }
    }

    func addTask(_ task: TaskItem) {
        tasks.append(task)
    }

    func updateTask(_ task: TaskItem) {
        if let i = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[i] = task
        }
    }

    func deleteTask(_ task: TaskItem) {
        tasks.removeAll { $0.id == task.id }
    }

    func toggleComplete(_ task: TaskItem) {
        if let i = tasks.firstIndex(where: { $0.id == task.id }) {
            var updated = tasks[i]
            updated.isCompleted.toggle()
            tasks[i] = updated
        }
    }

    func addTaskType(_ type: TaskType) {
        taskTypes.append(type)
    }

    func updateTaskType(_ type: TaskType) {
        if let i = taskTypes.firstIndex(where: { $0.id == type.id }) {
            taskTypes[i] = type
        }
    }

    func deleteTaskType(_ type: TaskType) {
        taskTypes.removeAll { $0.id == type.id }
    }
}
