import Foundation

struct CodeQuestMission: Codable {
    let codeQuestMissionId: String
    let codeQuestMissionTitle: String
    let codeQuestMissionDescription: String
    let codeQuestMissionGoal: String
    let codeQuestMissionTask: String
    let codeQuestMissionLevel: Int
    let codeQuestMissionDifficulty: CodeQuestDifficulty
    let codeQuestMissionRisk: CodeQuestRisk
    let codeQuestMissionReward: CodeQuestReward
    let codeQuestMissionStatus: CodeQuestMissionStatus
    let codeQuestMissionUnlocksConcept: String
}

enum CodeQuestRisk: String, Codable {
    case codeQuestLow = "Низкий"
    case codeQuestMedium = "Средний"
    case codeQuestHigh = "Высокий"
}

enum CodeQuestMissionStatus: String, Codable {
    case codeQuestAvailable = "Доступна"
    case codeQuestInProgress = "В процессе"
    case codeQuestCompleted = "Завершена"
    case codeQuestLocked = "Заблокирована"
}

struct CodeQuestReward: Codable {
    let codeQuestRewardCodePoints: Int
    let codeQuestRewardExperiencePoints: Int
    let codeQuestRewardConcepts: [String]
}
