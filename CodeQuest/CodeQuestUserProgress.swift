import Foundation

struct CodeQuestUserProgress: Codable {
    var codeQuestUserTotalCodePoints: Int
    var codeQuestUserTotalExperiencePoints: Int
    var codeQuestUserMissionsCompleted: Int
    var codeQuestUserTasksCompleted: Int
    var codeQuestUserConceptsUnlocked: Int
    var codeQuestUserAchievementsUnlocked: Int
}
