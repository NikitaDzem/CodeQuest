import Foundation

class CodeQuestLabViewModel {
    private var codeQuestTasks: [CodeQuestTask] = []
    private let codeQuestStorage = CodeQuestStorageManager.codeQuestShared
    
    func codeQuestLoadTasks() {
        codeQuestTasks = codeQuestStorage.codeQuestLoadTasks()
    }
    
    func codeQuestGetTasksCount() -> Int {
        return codeQuestTasks.count
    }
    
    func codeQuestGetTask(at index: Int) -> CodeQuestTask {
        return codeQuestTasks[index]
    }
    
    func codeQuestStartTask(_ codeQuestTask: CodeQuestTask) {
        let codeQuestUpdatedTask = CodeQuestTask(
            codeQuestTaskId: codeQuestTask.codeQuestTaskId,
            codeQuestTaskTitle: codeQuestTask.codeQuestTaskTitle,
            codeQuestTaskDescription: codeQuestTask.codeQuestTaskDescription,
            codeQuestTaskDifficulty: codeQuestTask.codeQuestTaskDifficulty,
            codeQuestTaskCodePoints: codeQuestTask.codeQuestTaskCodePoints,
            codeQuestTaskExperiencePoints: codeQuestTask.codeQuestTaskExperiencePoints,
            codeQuestTaskStatus: .codeQuestInProgress,
            codeQuestTaskConcepts: codeQuestTask.codeQuestTaskConcepts
        )
        
        if let codeQuestIndex = codeQuestTasks.firstIndex(where: { $0.codeQuestTaskId == codeQuestTask.codeQuestTaskId }) {
            codeQuestTasks[codeQuestIndex] = codeQuestUpdatedTask
            codeQuestStorage.codeQuestSaveTasks(codeQuestTasks)
        }
    }
    
    func codeQuestCompleteTask(_ codeQuestTask: CodeQuestTask) {
        let codeQuestUpdatedTask = CodeQuestTask(
            codeQuestTaskId: codeQuestTask.codeQuestTaskId,
            codeQuestTaskTitle: codeQuestTask.codeQuestTaskTitle,
            codeQuestTaskDescription: codeQuestTask.codeQuestTaskDescription,
            codeQuestTaskDifficulty: codeQuestTask.codeQuestTaskDifficulty,
            codeQuestTaskCodePoints: codeQuestTask.codeQuestTaskCodePoints,
            codeQuestTaskExperiencePoints: codeQuestTask.codeQuestTaskExperiencePoints,
            codeQuestTaskStatus: .codeQuestCompleted,
            codeQuestTaskConcepts: codeQuestTask.codeQuestTaskConcepts
        )
        
        if let codeQuestIndex = codeQuestTasks.firstIndex(where: { $0.codeQuestTaskId == codeQuestTask.codeQuestTaskId }) {
            codeQuestTasks[codeQuestIndex] = codeQuestUpdatedTask
            codeQuestStorage.codeQuestSaveTasks(codeQuestTasks)
            
            var codeQuestProgress = codeQuestStorage.codeQuestLoadUserProgress()
            codeQuestProgress.codeQuestUserTotalCodePoints += codeQuestTask.codeQuestTaskCodePoints
            codeQuestProgress.codeQuestUserTotalExperiencePoints += codeQuestTask.codeQuestTaskExperiencePoints
            codeQuestProgress.codeQuestUserTasksCompleted += 1
            codeQuestStorage.codeQuestSaveUserProgress(codeQuestProgress)
            
            let codeQuestTasksCompleted = UserDefaults.standard.integer(forKey: "CodeQuestTasksCompleted")
            UserDefaults.standard.set(codeQuestTasksCompleted + 1, forKey: "CodeQuestTasksCompleted")
            
            codeQuestUnlockConcepts(codeQuestTask.codeQuestTaskConcepts)
            codeQuestCheckAchievements()
            codeQuestCheckMissions()
        }
    }
    
    private func codeQuestUnlockConcepts(_ codeQuestConceptIds: [String]) {
        var codeQuestConcepts = codeQuestStorage.codeQuestLoadConcepts()
        var codeQuestUnlockedCount = 0
        
        for codeQuestConceptId in codeQuestConceptIds {
            if let codeQuestIndex = codeQuestConcepts.firstIndex(where: { $0.codeQuestConceptId == codeQuestConceptId && !$0.codeQuestConceptIsUnlocked }) {
                let codeQuestConcept = codeQuestConcepts[codeQuestIndex]
                let codeQuestUpdatedConcept = CodeQuestConcept(
                    codeQuestConceptId: codeQuestConcept.codeQuestConceptId,
                    codeQuestConceptTitle: codeQuestConcept.codeQuestConceptTitle,
                    codeQuestConceptDescription: codeQuestConcept.codeQuestConceptDescription,
                    codeQuestConceptEmoji: codeQuestConcept.codeQuestConceptEmoji,
                    codeQuestConceptCategory: codeQuestConcept.codeQuestConceptCategory,
                    codeQuestConceptIsUnlocked: true,
                    codeQuestConceptNotes: codeQuestConcept.codeQuestConceptNotes
                )
                codeQuestConcepts[codeQuestIndex] = codeQuestUpdatedConcept
                codeQuestUnlockedCount += 1
            }
        }
        
        if codeQuestUnlockedCount > 0 {
            codeQuestStorage.codeQuestSaveConcepts(codeQuestConcepts)
            var codeQuestProgress = codeQuestStorage.codeQuestLoadUserProgress()
            codeQuestProgress.codeQuestUserConceptsUnlocked += codeQuestUnlockedCount
            codeQuestStorage.codeQuestSaveUserProgress(codeQuestProgress)
        }
    }
    
    private func codeQuestCheckAchievements() {
        let codeQuestProgress = codeQuestStorage.codeQuestLoadUserProgress()
        var codeQuestAchievements = codeQuestStorage.codeQuestLoadAchievements()
        
        if codeQuestProgress.codeQuestUserTasksCompleted >= 1 {
            codeQuestUnlockAchievement("first_code", in: &codeQuestAchievements)
        }
        
        if codeQuestProgress.codeQuestUserTasksCompleted >= 10 {
            codeQuestUnlockAchievement("loop_master", in: &codeQuestAchievements)
        }
        
        if codeQuestProgress.codeQuestUserConceptsUnlocked >= 20 {
            codeQuestUnlockAchievement("function_collector", in: &codeQuestAchievements)
        }
        
        codeQuestStorage.codeQuestSaveAchievements(codeQuestAchievements)
    }
    
    private func codeQuestUnlockAchievement(_ codeQuestAchievementId: String, in codeQuestAchievements: inout [CodeQuestAchievement]) {
        if let codeQuestIndex = codeQuestAchievements.firstIndex(where: { $0.codeQuestAchievementId == codeQuestAchievementId && !$0.codeQuestAchievementIsUnlocked }) {
            let codeQuestAchievement = codeQuestAchievements[codeQuestIndex]
            let codeQuestUpdatedAchievement = CodeQuestAchievement(
                codeQuestAchievementId: codeQuestAchievement.codeQuestAchievementId,
                codeQuestAchievementTitle: codeQuestAchievement.codeQuestAchievementTitle,
                codeQuestAchievementDescription: codeQuestAchievement.codeQuestAchievementDescription,
                codeQuestAchievementEmoji: codeQuestAchievement.codeQuestAchievementEmoji,
                codeQuestAchievementIsUnlocked: true,
                codeQuestAchievementUnlockDate: Date(),
                codeQuestAchievementBotMessage: codeQuestAchievement.codeQuestAchievementBotMessage,
                codeQuestAchievementMaxProgress: codeQuestAchievement.codeQuestAchievementMaxProgress,
                codeQuestAchievementCurrentProgress: codeQuestAchievement.codeQuestAchievementMaxProgress
            )
            codeQuestAchievements[codeQuestIndex] = codeQuestUpdatedAchievement
            
            var codeQuestProgress = codeQuestStorage.codeQuestLoadUserProgress()
            codeQuestProgress.codeQuestUserAchievementsUnlocked += 1
            codeQuestStorage.codeQuestSaveUserProgress(codeQuestProgress)
        }
    }
    
    private func codeQuestCheckMissions() {
        var codeQuestMissions = codeQuestStorage.codeQuestLoadMissions()
        let codeQuestConcepts = codeQuestStorage.codeQuestLoadConcepts()
        let codeQuestUnlockedConceptIds = Set(codeQuestConcepts.filter { $0.codeQuestConceptIsUnlocked }.map { $0.codeQuestConceptId })
        
        let codeQuestMissionsByLevel = Dictionary(grouping: codeQuestMissions) { $0.codeQuestMissionLevel }
        
        for codeQuestLevel in codeQuestMissionsByLevel.keys.sorted() {
            let codeQuestLevelMissions = codeQuestMissionsByLevel[codeQuestLevel]!.sorted { $0.codeQuestMissionId < $1.codeQuestMissionId }
            
            for codeQuestMissionIndex in codeQuestMissions.indices {
                let codeQuestMission = codeQuestMissions[codeQuestMissionIndex]
                
                if codeQuestMission.codeQuestMissionStatus == .codeQuestLocked {
                    let codeQuestPreviousMissionCompleted = codeQuestLevelMissions.firstIndex(where: { $0.codeQuestMissionId == codeQuestMission.codeQuestMissionId }) == 0 || codeQuestLevelMissions.prefix(while: { $0.codeQuestMissionId != codeQuestMission.codeQuestMissionId }).allSatisfy { codeQuestPrevMission in
                        codeQuestMissions.first(where: { $0.codeQuestMissionId == codeQuestPrevMission.codeQuestMissionId })?.codeQuestMissionStatus == .codeQuestCompleted
                    }
                    
                    if codeQuestPreviousMissionCompleted {
                        let codeQuestUpdatedMission = CodeQuestMission(
                            codeQuestMissionId: codeQuestMission.codeQuestMissionId,
                            codeQuestMissionTitle: codeQuestMission.codeQuestMissionTitle,
                            codeQuestMissionDescription: codeQuestMission.codeQuestMissionDescription,
                            codeQuestMissionGoal: codeQuestMission.codeQuestMissionGoal,
                            codeQuestMissionTask: codeQuestMission.codeQuestMissionTask,
                            codeQuestMissionLevel: codeQuestMission.codeQuestMissionLevel,
                            codeQuestMissionDifficulty: codeQuestMission.codeQuestMissionDifficulty,
                            codeQuestMissionRisk: codeQuestMission.codeQuestMissionRisk,
                            codeQuestMissionReward: codeQuestMission.codeQuestMissionReward,
                            codeQuestMissionStatus: .codeQuestAvailable,
                            codeQuestMissionUnlocksConcept: codeQuestMission.codeQuestMissionUnlocksConcept
                        )
                        codeQuestMissions[codeQuestMissionIndex] = codeQuestUpdatedMission
                    }
                }
            }
        }
        
        codeQuestStorage.codeQuestSaveMissions(codeQuestMissions)
    }
    
    func codeQuestGetUserProgress() -> CodeQuestUserProgress {
        return codeQuestStorage.codeQuestLoadUserProgress()
    }
}
