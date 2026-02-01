import Foundation

struct CodeQuestFact: Codable {
    let codeQuestFactId: String
    let codeQuestFactTitle: String
    let codeQuestFactShortDescription: String
    let codeQuestFactEmoji: String
    let codeQuestFactCategory: CodeQuestFactCategory
    let codeQuestFactFullContent: String
    let codeQuestFactInterestingDetails: [String]
    let codeQuestFactExamples: [String]
}

enum CodeQuestFactCategory: String, Codable {
    case codeQuestHistory = "История"
    case codeQuestLanguages = "Языки"
    case codeQuestConcepts = "Концепции"
    case codeQuestFun = "Интересное"
}
