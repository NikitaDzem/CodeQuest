import Foundation

class CodeQuestSettingsViewModel {
    private let codeQuestStorage = CodeQuestStorageManager.codeQuestShared
    
    func codeQuestGetBotModeIndex() -> Int {
        let codeQuestMode = codeQuestStorage.codeQuestLoadBotMode()
        switch codeQuestMode {
        case .codeQuestSupportive:
            return 0
        case .codeQuestStrict:
            return 1
        case .codeQuestSilent:
            return 2
        }
    }
    
    func codeQuestSaveBotMode(_ codeQuestMode: CodeQuestBotMode) {
        codeQuestStorage.codeQuestSaveBotMode(codeQuestMode)
    }
    
    func codeQuestGetStatisticsText() -> String {
        let codeQuestProgress = codeQuestStorage.codeQuestLoadUserProgress()
        return """
        Миссий выполнено: \(codeQuestProgress.codeQuestUserMissionsCompleted)
        Задач решено: \(codeQuestProgress.codeQuestUserTasksCompleted)
        Концепций изучено: \(codeQuestProgress.codeQuestUserConceptsUnlocked)
        """
    }
    
    func codeQuestResetAllData() {
        codeQuestStorage.codeQuestResetAllData()
    }
}
