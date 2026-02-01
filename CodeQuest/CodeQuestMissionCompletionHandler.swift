import Foundation

class CodeQuestMissionCompletionHandler {
    static let codeQuestShared = CodeQuestMissionCompletionHandler()
    private let codeQuestStorage = CodeQuestStorageManager.codeQuestShared
    
    private init() {}
    
    func codeQuestCompleteMission(_ codeQuestMission: CodeQuestMission) {
        var codeQuestMissions = codeQuestStorage.codeQuestLoadMissions()
        
        guard let codeQuestIndex = codeQuestMissions.firstIndex(where: { $0.codeQuestMissionId == codeQuestMission.codeQuestMissionId }) else {
            return
        }
        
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
            codeQuestMissionStatus: .codeQuestCompleted,
            codeQuestMissionUnlocksConcept: codeQuestMission.codeQuestMissionUnlocksConcept
        )
        
        codeQuestMissions[codeQuestIndex] = codeQuestUpdatedMission
        codeQuestStorage.codeQuestSaveMissions(codeQuestMissions)
        
        var codeQuestProgress = codeQuestStorage.codeQuestLoadUserProgress()
        codeQuestProgress.codeQuestUserTotalCodePoints += codeQuestMission.codeQuestMissionReward.codeQuestRewardCodePoints
        codeQuestProgress.codeQuestUserTotalExperiencePoints += codeQuestMission.codeQuestMissionReward.codeQuestRewardExperiencePoints
        codeQuestProgress.codeQuestUserMissionsCompleted += 1
        codeQuestStorage.codeQuestSaveUserProgress(codeQuestProgress)
        
        let codeQuestMissionsCompleted = UserDefaults.standard.integer(forKey: "CodeQuestMissionsCompleted")
        UserDefaults.standard.set(codeQuestMissionsCompleted + 1, forKey: "CodeQuestMissionsCompleted")
        codeQuestUpdateDailyActivity()
        
        codeQuestUnlockConcept(codeQuestMission.codeQuestMissionUnlocksConcept)
        codeQuestUnlockNextMissions(codeQuestMission.codeQuestMissionLevel)
    }
    
    private func codeQuestUnlockConcept(_ codeQuestConceptId: String) {
        if codeQuestConceptId.isEmpty { return }
        
        var codeQuestConcepts = codeQuestStorage.codeQuestLoadConcepts()
        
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
            codeQuestStorage.codeQuestSaveConcepts(codeQuestConcepts)
            
            var codeQuestProgress = codeQuestStorage.codeQuestLoadUserProgress()
            codeQuestProgress.codeQuestUserConceptsUnlocked += 1
            codeQuestStorage.codeQuestSaveUserProgress(codeQuestProgress)
            
            let codeQuestConceptsUnlocked = UserDefaults.standard.integer(forKey: "CodeQuestConceptsUnlocked")
            UserDefaults.standard.set(codeQuestConceptsUnlocked + 1, forKey: "CodeQuestConceptsUnlocked")
        }
    }
    
    private func codeQuestUpdateDailyActivity() {
        let codeQuestLastActiveDate = UserDefaults.standard.object(forKey: "CodeQuestLastActiveDate") as? Date
        let codeQuestCurrentDate = Date()
        let codeQuestCalendar = Calendar.current
        
        if let codeQuestLastDate = codeQuestLastActiveDate {
            if codeQuestCalendar.isDate(codeQuestLastDate, inSameDayAs: codeQuestCurrentDate) {
                return
            }
            
            if let codeQuestDaysBetween = codeQuestCalendar.dateComponents([.day], from: codeQuestLastDate, to: codeQuestCurrentDate).day, codeQuestDaysBetween == 1 {
                let codeQuestDaysActive = UserDefaults.standard.integer(forKey: "CodeQuestDaysActive")
                UserDefaults.standard.set(codeQuestDaysActive + 1, forKey: "CodeQuestDaysActive")
            } else {
                UserDefaults.standard.set(1, forKey: "CodeQuestDaysActive")
            }
        } else {
            UserDefaults.standard.set(1, forKey: "CodeQuestDaysActive")
        }
        
        UserDefaults.standard.set(codeQuestCurrentDate, forKey: "CodeQuestLastActiveDate")
    }
    
    private func codeQuestUnlockNextMissions(_ codeQuestCompletedLevel: Int) {
        var codeQuestMissions = codeQuestStorage.codeQuestLoadMissions()
        let codeQuestMissionsByLevel = Dictionary(grouping: codeQuestMissions) { $0.codeQuestMissionLevel }
        
        for codeQuestLevel in codeQuestMissionsByLevel.keys.sorted() {
            if codeQuestLevel <= codeQuestCompletedLevel {
                let codeQuestLevelMissions = codeQuestMissionsByLevel[codeQuestLevel]!.sorted { $0.codeQuestMissionId < $1.codeQuestMissionId }
                
                for codeQuestMissionIndex in codeQuestMissions.indices {
                    let codeQuestMission = codeQuestMissions[codeQuestMissionIndex]
                    
                    if codeQuestMission.codeQuestMissionLevel == codeQuestLevel && codeQuestMission.codeQuestMissionStatus == .codeQuestLocked {
                        let codeQuestIsFirstInLevel = codeQuestLevelMissions.first?.codeQuestMissionId == codeQuestMission.codeQuestMissionId
                        let codeQuestPreviousCompleted = codeQuestLevelMissions.prefix(while: { $0.codeQuestMissionId != codeQuestMission.codeQuestMissionId }).allSatisfy { codeQuestPrevMission in
                            codeQuestMissions.first(where: { $0.codeQuestMissionId == codeQuestPrevMission.codeQuestMissionId })?.codeQuestMissionStatus == .codeQuestCompleted
                        }
                        
                        if codeQuestIsFirstInLevel || codeQuestPreviousCompleted {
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
        }
        
        codeQuestStorage.codeQuestSaveMissions(codeQuestMissions)
    }
}
