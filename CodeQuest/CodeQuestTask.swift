import Foundation

struct CodeQuestTask: Codable {
    let codeQuestTaskId: String
    let codeQuestTaskTitle: String
    let codeQuestTaskDescription: String
    let codeQuestTaskDifficulty: CodeQuestDifficulty
    let codeQuestTaskCodePoints: Int
    let codeQuestTaskExperiencePoints: Int
    let codeQuestTaskStatus: CodeQuestTaskStatus
    let codeQuestTaskConcepts: [String]
}

enum CodeQuestDifficulty: String, Codable {
    case codeQuestEasy = "Легко"
    case codeQuestMedium = "Средне"
    case codeQuestHard = "Сложно"
    case codeQuestExpert = "Эксперт"
}

enum CodeQuestTaskStatus: String, Codable {
    case codeQuestPending = "Ожидает"
    case codeQuestInProgress = "В работе"
    case codeQuestCompleted = "Завершена"
    case codeQuestFailed = "Провалена"
}
