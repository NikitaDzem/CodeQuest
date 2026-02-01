import Foundation

class CodeQuestAchievementsViewModel {
    private var codeQuestAchievements: [CodeQuestAchievement] = []
    private let codeQuestStorage = CodeQuestStorageManager.codeQuestShared
    
    func codeQuestLoadAchievements() {
        codeQuestAchievements = codeQuestStorage.codeQuestLoadAchievements()
    }
    
    func codeQuestGetAchievementsCount() -> Int {
        return codeQuestAchievements.count
    }
    
    func codeQuestGetAchievement(at index: Int) -> CodeQuestAchievement {
        return codeQuestAchievements[index]
    }
}
