import Foundation

enum CodeQuestTestQuestionType: String, Codable {
    case codeQuestMultipleChoice = "multiple_choice"
    case codeQuestCodeInput = "code_input"
}

struct CodeQuestTestQuestion: Codable {
    let codeQuestTestQuestionId: String
    let codeQuestTestQuestionType: CodeQuestTestQuestionType
    let codeQuestTestQuestionText: String
    let codeQuestTestQuestionOptions: [String]
    let codeQuestTestQuestionCorrectAnswer: String
    let codeQuestTestQuestionCodeTask: String?
    let codeQuestTestQuestionFactId: String?
    let codeQuestTestQuestionPoints: Int
}
