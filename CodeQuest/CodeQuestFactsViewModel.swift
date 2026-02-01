import Foundation

class CodeQuestFactsViewModel {
    private var codeQuestFacts: [CodeQuestFact] = []
    private let codeQuestStorage = CodeQuestStorageManager.codeQuestShared
    
    func codeQuestLoadFacts() {
        codeQuestFacts = codeQuestStorage.codeQuestLoadFacts()
    }
    
    func codeQuestGetFactsCount() -> Int {
        return codeQuestFacts.count
    }
    
    func codeQuestGetFact(at index: Int) -> CodeQuestFact {
        return codeQuestFacts[index]
    }
}
