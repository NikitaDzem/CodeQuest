import Foundation

class CodeQuestMissionsViewModel {
    private var codeQuestMissions: [CodeQuestMission] = []
    private var codeQuestMissionsByLevel: [Int: [CodeQuestMission]] = [:]
    private let codeQuestStorage = CodeQuestStorageManager.codeQuestShared
    
    func codeQuestLoadMissions() {
        codeQuestMissions = codeQuestStorage.codeQuestLoadMissions()
        codeQuestMissionsByLevel = Dictionary(grouping: codeQuestMissions) { $0.codeQuestMissionLevel }
    }
    
    func codeQuestGetLevelsCount() -> Int {
        return codeQuestMissionsByLevel.keys.count
    }
    
    func codeQuestGetLevel(at section: Int) -> Int {
        return codeQuestMissionsByLevel.keys.sorted()[section]
    }
    
    func codeQuestGetMissionsCount(for section: Int) -> Int {
        let codeQuestLevel = codeQuestGetLevel(at: section)
        return codeQuestMissionsByLevel[codeQuestLevel]?.count ?? 0
    }
    
    func codeQuestGetMission(at index: Int, in section: Int) -> CodeQuestMission {
        let codeQuestLevel = codeQuestGetLevel(at: section)
        let codeQuestLevelMissions = codeQuestMissionsByLevel[codeQuestLevel]?.sorted { $0.codeQuestMissionId < $1.codeQuestMissionId } ?? []
        return codeQuestLevelMissions[index]
    }
    
    func codeQuestGetLevelName(_ level: Int) -> String {
        switch level {
        case 1:
            return "Базовые конструкции"
        case 2:
            return "Циклы и функции"
        case 3:
            return "Структуры данных"
        case 4:
            return "Алгоритмы"
        case 5:
            return "Продвинутые темы"
        default:
            return "Уровень \(level)"
        }
    }
}
