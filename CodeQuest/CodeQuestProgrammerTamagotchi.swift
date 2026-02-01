import Foundation

enum CodeQuestProgrammerState: String, Codable {
    case codeQuestHappy = "happy"
    case codeQuestWorking = "working"
    case codeQuestSleeping = "sleeping"
    case codeQuestCelebrating = "celebrating"
    case codeQuestThinking = "thinking"
    case codeQuestIdle = "idle"
}

struct CodeQuestProgrammerTamagotchi: Codable {
    var codeQuestProgrammerLevel: Int
    var codeQuestProgrammerExperience: Int
    var codeQuestProgrammerCoins: Int
    var codeQuestProgrammerState: CodeQuestProgrammerState
    var codeQuestProgrammerLastFed: Date?
    var codeQuestProgrammerLastActivity: Date?
    var codeQuestProgrammerFood: Int
    var codeQuestProgrammerLastFoodUpdate: Date?
}
