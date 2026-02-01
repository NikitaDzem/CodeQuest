import Foundation

class CodeQuestCatalogViewModel {
    private var codeQuestConcepts: [CodeQuestConcept] = []
    private let codeQuestStorage = CodeQuestStorageManager.codeQuestShared
    
    func codeQuestLoadConcepts() {
        codeQuestConcepts = codeQuestStorage.codeQuestLoadConcepts()
    }
    
    func codeQuestGetConceptsCount() -> Int {
        return codeQuestConcepts.count
    }
    
    func codeQuestGetConcept(at index: Int) -> CodeQuestConcept {
        return codeQuestConcepts[index]
    }
}
