import Foundation

struct CodeQuestConcept: Codable {
    let codeQuestConceptId: String
    let codeQuestConceptTitle: String
    let codeQuestConceptDescription: String
    let codeQuestConceptEmoji: String
    let codeQuestConceptCategory: CodeQuestConceptCategory
    let codeQuestConceptIsUnlocked: Bool
    let codeQuestConceptNotes: String
}

enum CodeQuestConceptCategory: String, Codable {
    case codeQuestBasics = "Основы"
    case codeQuestLoops = "Циклы"
    case codeQuestFunctions = "Функции"
    case codeQuestDataStructures = "Структуры данных"
    case codeQuestAlgorithms = "Алгоритмы"
    case codeQuestAdvanced = "Продвинутое"
}
