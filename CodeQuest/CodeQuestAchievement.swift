import Foundation

struct CodeQuestAchievement: Codable {
    let codeQuestAchievementId: String
    let codeQuestAchievementTitle: String
    let codeQuestAchievementDescription: String
    let codeQuestAchievementEmoji: String
    let codeQuestAchievementIsUnlocked: Bool
    let codeQuestAchievementUnlockDate: Date?
    let codeQuestAchievementBotMessage: String
    let codeQuestAchievementMaxProgress: Int
    var codeQuestAchievementCurrentProgress: Int
}
