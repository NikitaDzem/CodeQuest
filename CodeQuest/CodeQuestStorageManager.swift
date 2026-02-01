import Foundation

class CodeQuestStorageManager {
    static let codeQuestShared = CodeQuestStorageManager()
    
    private let codeQuestUserDefaults = UserDefaults.standard
    
    private let codeQuestTasksKey = "CodeQuestTasks"
    private let codeQuestMissionsKey = "CodeQuestMissions"
    private let codeQuestConceptsKey = "CodeQuestConcepts"
    private let codeQuestAchievementsKey = "CodeQuestAchievements"
    private let codeQuestUserProgressKey = "CodeQuestUserProgress"
    private let codeQuestBotModeKey = "CodeQuestBotMode"
    private let codeQuestFactsKey = "CodeQuestFacts"
    
    private init() {}
    
    func codeQuestSaveTasks(_ codeQuestTasks: [CodeQuestTask]) {
        if let codeQuestEncoded = try? JSONEncoder().encode(codeQuestTasks) {
            codeQuestUserDefaults.set(codeQuestEncoded, forKey: codeQuestTasksKey)
        }
    }
    
    func codeQuestLoadTasks() -> [CodeQuestTask] {
        guard let codeQuestData = codeQuestUserDefaults.data(forKey: codeQuestTasksKey),
              let codeQuestTasks = try? JSONDecoder().decode([CodeQuestTask].self, from: codeQuestData) else {
            return codeQuestGetDefaultTasks()
        }
        return codeQuestTasks
    }
    
    func codeQuestSaveMissions(_ codeQuestMissions: [CodeQuestMission]) {
        if let codeQuestEncoded = try? JSONEncoder().encode(codeQuestMissions) {
            codeQuestUserDefaults.set(codeQuestEncoded, forKey: codeQuestMissionsKey)
        }
    }
    
    func codeQuestLoadMissions() -> [CodeQuestMission] {
        guard let codeQuestData = codeQuestUserDefaults.data(forKey: codeQuestMissionsKey),
              let codeQuestMissions = try? JSONDecoder().decode([CodeQuestMission].self, from: codeQuestData) else {
            return codeQuestGetDefaultMissions()
        }
        return codeQuestMissions
    }
    
    func codeQuestSaveConcepts(_ codeQuestConcepts: [CodeQuestConcept]) {
        if let codeQuestEncoded = try? JSONEncoder().encode(codeQuestConcepts) {
            codeQuestUserDefaults.set(codeQuestEncoded, forKey: codeQuestConceptsKey)
        }
    }
    
    func codeQuestLoadConcepts() -> [CodeQuestConcept] {
        guard let codeQuestData = codeQuestUserDefaults.data(forKey: codeQuestConceptsKey),
              let codeQuestConcepts = try? JSONDecoder().decode([CodeQuestConcept].self, from: codeQuestData) else {
            return codeQuestGetDefaultConcepts()
        }
        return codeQuestConcepts
    }
    
    func codeQuestSaveAchievements(_ codeQuestAchievements: [CodeQuestAchievement]) {
        if let codeQuestEncoded = try? JSONEncoder().encode(codeQuestAchievements) {
            codeQuestUserDefaults.set(codeQuestEncoded, forKey: codeQuestAchievementsKey)
        }
    }
    
    func codeQuestLoadAchievements() -> [CodeQuestAchievement] {
        guard let codeQuestData = codeQuestUserDefaults.data(forKey: codeQuestAchievementsKey),
              let codeQuestAchievements = try? JSONDecoder().decode([CodeQuestAchievement].self, from: codeQuestData) else {
            return codeQuestGetDefaultAchievements()
        }
        return codeQuestAchievements
    }
    
    func codeQuestSaveUserProgress(_ codeQuestProgress: CodeQuestUserProgress) {
        if let codeQuestEncoded = try? JSONEncoder().encode(codeQuestProgress) {
            codeQuestUserDefaults.set(codeQuestEncoded, forKey: codeQuestUserProgressKey)
        }
    }
    
    func codeQuestLoadUserProgress() -> CodeQuestUserProgress {
        guard let codeQuestData = codeQuestUserDefaults.data(forKey: codeQuestUserProgressKey),
              let codeQuestProgress = try? JSONDecoder().decode(CodeQuestUserProgress.self, from: codeQuestData) else {
            return CodeQuestUserProgress(
                codeQuestUserTotalCodePoints: 0,
                codeQuestUserTotalExperiencePoints: 0,
                codeQuestUserMissionsCompleted: 0,
                codeQuestUserTasksCompleted: 0,
                codeQuestUserConceptsUnlocked: 0,
                codeQuestUserAchievementsUnlocked: 0
            )
        }
        codeQuestInitializeAchievementDefaults()
        return codeQuestProgress
    }
    
    private func codeQuestInitializeAchievementDefaults() {
        if codeQuestUserDefaults.object(forKey: "CodeQuestTasksCompleted") == nil {
            if let codeQuestData = codeQuestUserDefaults.data(forKey: codeQuestUserProgressKey),
               let codeQuestProgress = try? JSONDecoder().decode(CodeQuestUserProgress.self, from: codeQuestData) {
                codeQuestUserDefaults.set(codeQuestProgress.codeQuestUserTasksCompleted, forKey: "CodeQuestTasksCompleted")
            } else {
                codeQuestUserDefaults.set(0, forKey: "CodeQuestTasksCompleted")
            }
        }
        if codeQuestUserDefaults.object(forKey: "CodeQuestMissionsCompleted") == nil {
            if let codeQuestData = codeQuestUserDefaults.data(forKey: codeQuestUserProgressKey),
               let codeQuestProgress = try? JSONDecoder().decode(CodeQuestUserProgress.self, from: codeQuestData) {
                codeQuestUserDefaults.set(codeQuestProgress.codeQuestUserMissionsCompleted, forKey: "CodeQuestMissionsCompleted")
            } else {
                codeQuestUserDefaults.set(0, forKey: "CodeQuestMissionsCompleted")
            }
        }
        if codeQuestUserDefaults.object(forKey: "CodeQuestConceptsUnlocked") == nil {
            if let codeQuestData = codeQuestUserDefaults.data(forKey: codeQuestUserProgressKey),
               let codeQuestProgress = try? JSONDecoder().decode(CodeQuestUserProgress.self, from: codeQuestData) {
                codeQuestUserDefaults.set(codeQuestProgress.codeQuestUserConceptsUnlocked, forKey: "CodeQuestConceptsUnlocked")
            } else {
                codeQuestUserDefaults.set(0, forKey: "CodeQuestConceptsUnlocked")
            }
        }
        if codeQuestUserDefaults.object(forKey: "CodeQuestTestsCompleted") == nil {
            codeQuestUserDefaults.set(0, forKey: "CodeQuestTestsCompleted")
        }
        if codeQuestUserDefaults.object(forKey: "CodeQuestMiniGamesWon") == nil {
            codeQuestUserDefaults.set(0, forKey: "CodeQuestMiniGamesWon")
        }
        if codeQuestUserDefaults.object(forKey: "CodeQuestDaysActive") == nil {
            codeQuestUserDefaults.set(0, forKey: "CodeQuestDaysActive")
        }
        if codeQuestUserDefaults.object(forKey: "CodeQuestPerfectTests") == nil {
            codeQuestUserDefaults.set(0, forKey: "CodeQuestPerfectTests")
        }
    }
    
    func codeQuestSaveBotMode(_ codeQuestMode: CodeQuestBotMode) {
        codeQuestUserDefaults.set(codeQuestMode.rawValue, forKey: codeQuestBotModeKey)
    }
    
    func codeQuestLoadBotMode() -> CodeQuestBotMode {
        if let codeQuestRawValue = codeQuestUserDefaults.string(forKey: codeQuestBotModeKey),
           let codeQuestMode = CodeQuestBotMode(rawValue: codeQuestRawValue) {
            return codeQuestMode
        }
        return .codeQuestSupportive
    }
    
    func codeQuestSaveFacts(_ codeQuestFacts: [CodeQuestFact]) {
        if let codeQuestEncoded = try? JSONEncoder().encode(codeQuestFacts) {
            codeQuestUserDefaults.set(codeQuestEncoded, forKey: codeQuestFactsKey)
        }
    }
    
    func codeQuestLoadFacts() -> [CodeQuestFact] {
        guard let codeQuestData = codeQuestUserDefaults.data(forKey: codeQuestFactsKey),
              let codeQuestFacts = try? JSONDecoder().decode([CodeQuestFact].self, from: codeQuestData) else {
            return codeQuestGetDefaultFacts()
        }
        return codeQuestFacts
    }
    
    func codeQuestResetAllData() {
        codeQuestUserDefaults.removeObject(forKey: codeQuestTasksKey)
        codeQuestUserDefaults.removeObject(forKey: codeQuestMissionsKey)
        codeQuestUserDefaults.removeObject(forKey: codeQuestConceptsKey)
        codeQuestUserDefaults.removeObject(forKey: codeQuestAchievementsKey)
        codeQuestUserDefaults.removeObject(forKey: codeQuestUserProgressKey)
        codeQuestUserDefaults.removeObject(forKey: codeQuestBotModeKey)
        codeQuestUserDefaults.removeObject(forKey: codeQuestFactsKey)
    }
    
    private func codeQuestGetDefaultTasks() -> [CodeQuestTask] {
        return [
            CodeQuestTask(
                codeQuestTaskId: "task_001",
                codeQuestTaskTitle: "Первый код",
                codeQuestTaskDescription: "Напишите простую программу Hello World",
                codeQuestTaskDifficulty: .codeQuestEasy,
                codeQuestTaskCodePoints: 10,
                codeQuestTaskExperiencePoints: 5,
                codeQuestTaskStatus: .codeQuestPending,
                codeQuestTaskConcepts: ["basics"]
            ),
            CodeQuestTask(
                codeQuestTaskId: "task_002",
                codeQuestTaskTitle: "Переменные и типы",
                codeQuestTaskDescription: "Создайте переменные разных типов данных",
                codeQuestTaskDifficulty: .codeQuestEasy,
                codeQuestTaskCodePoints: 15,
                codeQuestTaskExperiencePoints: 8,
                codeQuestTaskStatus: .codeQuestPending,
                codeQuestTaskConcepts: ["basics", "variables"]
            ),
            CodeQuestTask(
                codeQuestTaskId: "task_003",
                codeQuestTaskTitle: "Цикл for",
                codeQuestTaskDescription: "Используйте цикл for для вывода чисел от 1 до 10",
                codeQuestTaskDifficulty: .codeQuestMedium,
                codeQuestTaskCodePoints: 25,
                codeQuestTaskExperiencePoints: 15,
                codeQuestTaskStatus: .codeQuestPending,
                codeQuestTaskConcepts: ["loops"]
            ),
            CodeQuestTask(
                codeQuestTaskId: "task_004",
                codeQuestTaskTitle: "Условия if-else",
                codeQuestTaskDescription: "Напишите программу с условными операторами",
                codeQuestTaskDifficulty: .codeQuestMedium,
                codeQuestTaskCodePoints: 20,
                codeQuestTaskExperiencePoints: 12,
                codeQuestTaskStatus: .codeQuestPending,
                codeQuestTaskConcepts: ["basics", "conditions"]
            ),
            CodeQuestTask(
                codeQuestTaskId: "task_005",
                codeQuestTaskTitle: "Функция суммы",
                codeQuestTaskDescription: "Создайте функцию, которая вычисляет сумму двух чисел",
                codeQuestTaskDifficulty: .codeQuestMedium,
                codeQuestTaskCodePoints: 30,
                codeQuestTaskExperiencePoints: 18,
                codeQuestTaskStatus: .codeQuestPending,
                codeQuestTaskConcepts: ["functions"]
            ),
            CodeQuestTask(
                codeQuestTaskId: "task_006",
                codeQuestTaskTitle: "Массив и цикл",
                codeQuestTaskDescription: "Создайте массив и пройдитесь по нему циклом",
                codeQuestTaskDifficulty: .codeQuestMedium,
                codeQuestTaskCodePoints: 35,
                codeQuestTaskExperiencePoints: 20,
                codeQuestTaskStatus: .codeQuestPending,
                codeQuestTaskConcepts: ["loops", "arrays"]
            ),
            CodeQuestTask(
                codeQuestTaskId: "task_007",
                codeQuestTaskTitle: "Рекурсия",
                codeQuestTaskDescription: "Реализуйте вычисление факториала через рекурсию",
                codeQuestTaskDifficulty: .codeQuestHard,
                codeQuestTaskCodePoints: 50,
                codeQuestTaskExperiencePoints: 30,
                codeQuestTaskStatus: .codeQuestPending,
                codeQuestTaskConcepts: ["functions", "recursion"]
            ),
            CodeQuestTask(
                codeQuestTaskId: "task_008",
                codeQuestTaskTitle: "Сортировка массива",
                codeQuestTaskDescription: "Отсортируйте массив чисел по возрастанию",
                codeQuestTaskDifficulty: .codeQuestHard,
                codeQuestTaskCodePoints: 45,
                codeQuestTaskExperiencePoints: 25,
                codeQuestTaskStatus: .codeQuestPending,
                codeQuestTaskConcepts: ["algorithms", "arrays"]
            )
        ]
    }
    
    private func codeQuestGetDefaultMissions() -> [CodeQuestMission] {
        return [
            CodeQuestMission(
                codeQuestMissionId: "mission_001",
                codeQuestMissionTitle: "Первый вывод",
                codeQuestMissionDescription: "Твой терминал активирован. Проверь, работает ли система вывода.",
                codeQuestMissionGoal: "Вывести строку в консоль",
                codeQuestMissionTask: "Вывести текст: Привет, CodeQuest",
                codeQuestMissionLevel: 1,
                codeQuestMissionDifficulty: .codeQuestEasy,
                codeQuestMissionRisk: .codeQuestLow,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 5,
                    codeQuestRewardExperiencePoints: 10,
                    codeQuestRewardConcepts: ["print"]
                ),
                codeQuestMissionStatus: .codeQuestAvailable,
                codeQuestMissionUnlocksConcept: "print"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_002",
                codeQuestMissionTitle: "Переменные в деле",
                codeQuestMissionDescription: "Лаборатория кода требует инициализации данных.",
                codeQuestMissionGoal: "Создать переменную и присвоить ей значение",
                codeQuestMissionTask: "Создать переменную типа String и вывести её",
                codeQuestMissionLevel: 1,
                codeQuestMissionDifficulty: .codeQuestEasy,
                codeQuestMissionRisk: .codeQuestLow,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 15,
                    codeQuestRewardConcepts: ["variables"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "variables"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_003",
                codeQuestMissionTitle: "Условный путь",
                codeQuestMissionDescription: "Система обнаружила два возможных пути выполнения.",
                codeQuestMissionGoal: "Использовать if/else",
                codeQuestMissionTask: "Проверить число и вывести «Чётное» или «Нечётное»",
                codeQuestMissionLevel: 1,
                codeQuestMissionDifficulty: .codeQuestEasy,
                codeQuestMissionRisk: .codeQuestLow,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 20,
                    codeQuestRewardConcepts: ["conditions"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "conditions"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_010",
                codeQuestMissionTitle: "Циклическая проверка",
                codeQuestMissionDescription: "Тебе нужно протестировать повторяющиеся операции.",
                codeQuestMissionGoal: "Написать цикл for",
                codeQuestMissionTask: "Вывести числа от 1 до 10",
                codeQuestMissionLevel: 2,
                codeQuestMissionDifficulty: .codeQuestMedium,
                codeQuestMissionRisk: .codeQuestMedium,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 30,
                    codeQuestRewardConcepts: ["loops"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "loops"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_011",
                codeQuestMissionTitle: "Функция-помощник",
                codeQuestMissionDescription: "Лаборатории нужен инструмент для повторного использования кода.",
                codeQuestMissionGoal: "Создать функцию",
                codeQuestMissionTask: "Написать функцию, принимающую имя и выводящую приветствие",
                codeQuestMissionLevel: 2,
                codeQuestMissionDifficulty: .codeQuestMedium,
                codeQuestMissionRisk: .codeQuestMedium,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 40,
                    codeQuestRewardConcepts: ["functions"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "functions"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_012",
                codeQuestMissionTitle: "Факториальная экспедиция",
                codeQuestMissionDescription: "Система моделирования просит вычислить факториал числа.",
                codeQuestMissionGoal: "Рекурсивная функция",
                codeQuestMissionTask: "Реализовать рекурсивную функцию factorial(n)",
                codeQuestMissionLevel: 2,
                codeQuestMissionDifficulty: .codeQuestMedium,
                codeQuestMissionRisk: .codeQuestMedium,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 10,
                    codeQuestRewardExperiencePoints: 50,
                    codeQuestRewardConcepts: ["recursion"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "recursion"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_020",
                codeQuestMissionTitle: "Коллекция образцов",
                codeQuestMissionDescription: "Тебе нужно собрать набор данных для анализа.",
                codeQuestMissionGoal: "Массивы",
                codeQuestMissionTask: "Создать массив чисел и вывести сумму",
                codeQuestMissionLevel: 3,
                codeQuestMissionDifficulty: .codeQuestMedium,
                codeQuestMissionRisk: .codeQuestMedium,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 60,
                    codeQuestRewardConcepts: ["arrays"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "arrays"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_021",
                codeQuestMissionTitle: "Словарь терминов",
                codeQuestMissionDescription: "Каталог знаний требует структурирования.",
                codeQuestMissionGoal: "Словари",
                codeQuestMissionTask: "Создать словарь терминов и вывести значение по ключу",
                codeQuestMissionLevel: 3,
                codeQuestMissionDifficulty: .codeQuestMedium,
                codeQuestMissionRisk: .codeQuestMedium,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 70,
                    codeQuestRewardConcepts: ["dictionaries"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "dictionaries"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_022",
                codeQuestMissionTitle: "Очередь задач",
                codeQuestMissionDescription: "Система планирования миссий нуждается в очереди.",
                codeQuestMissionGoal: "Работа со структурами данных",
                codeQuestMissionTask: "Реализовать простую очередь (enqueue/dequeue)",
                codeQuestMissionLevel: 3,
                codeQuestMissionDifficulty: .codeQuestHard,
                codeQuestMissionRisk: .codeQuestHigh,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 20,
                    codeQuestRewardExperiencePoints: 80,
                    codeQuestRewardConcepts: ["data_structures"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "data_structures"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_030",
                codeQuestMissionTitle: "Пузырьковая очистка",
                codeQuestMissionDescription: "Лаборатория обнаружила хаос в данных.",
                codeQuestMissionGoal: "Сортировка пузырьком",
                codeQuestMissionTask: "Отсортировать массив вручную, без встроенных функций",
                codeQuestMissionLevel: 4,
                codeQuestMissionDifficulty: .codeQuestHard,
                codeQuestMissionRisk: .codeQuestHigh,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 100,
                    codeQuestRewardConcepts: ["sorting"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "sorting"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_031",
                codeQuestMissionTitle: "Поиск в глубину",
                codeQuestMissionDescription: "Система моделирования создала граф.",
                codeQuestMissionGoal: "DFS",
                codeQuestMissionTask: "Реализовать обход графа в глубину",
                codeQuestMissionLevel: 4,
                codeQuestMissionDifficulty: .codeQuestHard,
                codeQuestMissionRisk: .codeQuestHigh,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 120,
                    codeQuestRewardConcepts: ["graphs"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "graphs"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_032",
                codeQuestMissionTitle: "Оптимизация маршрута",
                codeQuestMissionDescription: "Тебе нужно найти кратчайший путь между узлами.",
                codeQuestMissionGoal: "Алгоритм Дейкстры",
                codeQuestMissionTask: "Реализовать алгоритм Дейкстры",
                codeQuestMissionLevel: 4,
                codeQuestMissionDifficulty: .codeQuestExpert,
                codeQuestMissionRisk: .codeQuestHigh,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 50,
                    codeQuestRewardExperiencePoints: 150,
                    codeQuestRewardConcepts: ["pathfinding"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "pathfinding"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_040",
                codeQuestMissionTitle: "Асинхронная симуляция",
                codeQuestMissionDescription: "Лаборатория запускает параллельные процессы.",
                codeQuestMissionGoal: "async/await",
                codeQuestMissionTask: "Написать асинхронную функцию, имитирующую загрузку данных",
                codeQuestMissionLevel: 5,
                codeQuestMissionDifficulty: .codeQuestHard,
                codeQuestMissionRisk: .codeQuestHigh,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 200,
                    codeQuestRewardConcepts: ["async"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "async"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_041",
                codeQuestMissionTitle: "Мини-компилятор",
                codeQuestMissionDescription: "Система просит разобрать простое выражение.",
                codeQuestMissionGoal: "Парсинг строк",
                codeQuestMissionTask: "Распарсить строку вида 2+3*4 и вычислить результат",
                codeQuestMissionLevel: 5,
                codeQuestMissionDifficulty: .codeQuestExpert,
                codeQuestMissionRisk: .codeQuestHigh,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 0,
                    codeQuestRewardExperiencePoints: 250,
                    codeQuestRewardConcepts: ["parsing"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "parsing"
            ),
            CodeQuestMission(
                codeQuestMissionId: "mission_042",
                codeQuestMissionTitle: "AI-модуль",
                codeQuestMissionDescription: "Лаборатория хочет обучить модель на примере.",
                codeQuestMissionGoal: "Простая нейросеть",
                codeQuestMissionTask: "Реализовать однослойный перцептрон",
                codeQuestMissionLevel: 5,
                codeQuestMissionDifficulty: .codeQuestExpert,
                codeQuestMissionRisk: .codeQuestHigh,
                codeQuestMissionReward: CodeQuestReward(
                    codeQuestRewardCodePoints: 100,
                    codeQuestRewardExperiencePoints: 300,
                    codeQuestRewardConcepts: ["ml_basics"]
                ),
                codeQuestMissionStatus: .codeQuestLocked,
                codeQuestMissionUnlocksConcept: "ml_basics"
            )
        ]
    }
    
    private func codeQuestGetDefaultConcepts() -> [CodeQuestConcept] {
        return [
            CodeQuestConcept(
                codeQuestConceptId: "basics",
                codeQuestConceptTitle: "Основы программирования",
                codeQuestConceptDescription: "Изучите базовые концепции программирования: синтаксис, структура программы, основные команды",
                codeQuestConceptEmoji: "📚",
                codeQuestConceptCategory: .codeQuestBasics,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "variables",
                codeQuestConceptTitle: "Переменные",
                codeQuestConceptDescription: "Переменные хранят данные в программе. Изучите типы данных и правила именования",
                codeQuestConceptEmoji: "📦",
                codeQuestConceptCategory: .codeQuestBasics,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "conditions",
                codeQuestConceptTitle: "Условные операторы",
                codeQuestConceptDescription: "Используйте if, else, switch для принятия решений в программе",
                codeQuestConceptEmoji: "🔀",
                codeQuestConceptCategory: .codeQuestBasics,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "loops",
                codeQuestConceptTitle: "Циклы",
                codeQuestConceptDescription: "Циклы позволяют повторять код многократно. Изучите for, while, do-while",
                codeQuestConceptEmoji: "🔄",
                codeQuestConceptCategory: .codeQuestLoops,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "arrays",
                codeQuestConceptTitle: "Массивы",
                codeQuestConceptDescription: "Массивы хранят коллекции элементов одного типа. Изучите создание и работу с массивами",
                codeQuestConceptEmoji: "📊",
                codeQuestConceptCategory: .codeQuestDataStructures,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "functions",
                codeQuestConceptTitle: "Функции",
                codeQuestConceptDescription: "Функции позволяют группировать код для повторного использования. Изучите создание и вызов функций",
                codeQuestConceptEmoji: "⚙️",
                codeQuestConceptCategory: .codeQuestFunctions,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "recursion",
                codeQuestConceptTitle: "Рекурсия",
                codeQuestConceptDescription: "Рекурсия - это когда функция вызывает сама себя. Мощный инструмент для решения сложных задач",
                codeQuestConceptEmoji: "🌀",
                codeQuestConceptCategory: .codeQuestAdvanced,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "algorithms",
                codeQuestConceptTitle: "Алгоритмы",
                codeQuestConceptDescription: "Алгоритмы - это пошаговые инструкции для решения задач. Изучите сортировку, поиск и другие алгоритмы",
                codeQuestConceptEmoji: "🔬",
                codeQuestConceptCategory: .codeQuestAlgorithms,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "print",
                codeQuestConceptTitle: "Вывод в консоль",
                codeQuestConceptDescription: "Функция print() выводит текст в консоль. Это базовая команда для отображения информации",
                codeQuestConceptEmoji: "💬",
                codeQuestConceptCategory: .codeQuestBasics,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "dictionaries",
                codeQuestConceptTitle: "Словари",
                codeQuestConceptDescription: "Словари хранят пары ключ-значение. Позволяют быстро находить данные по ключу",
                codeQuestConceptEmoji: "📖",
                codeQuestConceptCategory: .codeQuestDataStructures,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "data_structures",
                codeQuestConceptTitle: "Структуры данных",
                codeQuestConceptDescription: "Структуры данных - это способы организации и хранения данных. Очереди, стеки, списки и другие",
                codeQuestConceptEmoji: "🗂️",
                codeQuestConceptCategory: .codeQuestDataStructures,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "sorting",
                codeQuestConceptTitle: "Сортировка",
                codeQuestConceptDescription: "Алгоритмы сортировки упорядочивают элементы. Пузырьковая, быстрая, слиянием и другие методы",
                codeQuestConceptEmoji: "🔄",
                codeQuestConceptCategory: .codeQuestAlgorithms,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "graphs",
                codeQuestConceptTitle: "Графы",
                codeQuestConceptDescription: "Графы представляют связи между объектами. Обход в глубину и ширину - основные алгоритмы",
                codeQuestConceptEmoji: "🕸️",
                codeQuestConceptCategory: .codeQuestAlgorithms,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "pathfinding",
                codeQuestConceptTitle: "Поиск пути",
                codeQuestConceptDescription: "Алгоритмы поиска пути находят кратчайший маршрут. Дейкстра, A* и другие методы",
                codeQuestConceptEmoji: "🗺️",
                codeQuestConceptCategory: .codeQuestAlgorithms,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "async",
                codeQuestConceptTitle: "Асинхронность",
                codeQuestConceptDescription: "Асинхронное программирование позволяет выполнять операции параллельно. async/await, промисы",
                codeQuestConceptEmoji: "⚡",
                codeQuestConceptCategory: .codeQuestAdvanced,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "parsing",
                codeQuestConceptTitle: "Парсинг",
                codeQuestConceptDescription: "Парсинг - это разбор текста или данных. Используется в компиляторах, интерпретаторах, обработке JSON",
                codeQuestConceptEmoji: "🔍",
                codeQuestConceptCategory: .codeQuestAdvanced,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            ),
            CodeQuestConcept(
                codeQuestConceptId: "ml_basics",
                codeQuestConceptTitle: "Основы машинного обучения",
                codeQuestConceptDescription: "Машинное обучение - создание моделей, которые обучаются на данных. Нейросети, перцептроны, обучение",
                codeQuestConceptEmoji: "🤖",
                codeQuestConceptCategory: .codeQuestAdvanced,
                codeQuestConceptIsUnlocked: false,
                codeQuestConceptNotes: ""
            )
        ]
    }
    
    func codeQuestGetDefaultAchievements() -> [CodeQuestAchievement] {
        return [
            CodeQuestAchievement(
                codeQuestAchievementId: "first_code",
                codeQuestAchievementTitle: "Первый код",
                codeQuestAchievementDescription: "Выполните первую задачу",
                codeQuestAchievementEmoji: "🏅",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Поздравляю! Вы сделали первый шаг в программировании!",
                codeQuestAchievementMaxProgress: 1,
                codeQuestAchievementCurrentProgress: 0
            ),
            CodeQuestAchievement(
                codeQuestAchievementId: "loop_master",
                codeQuestAchievementTitle: "Мастер циклов",
                codeQuestAchievementDescription: "Успешно решите 10 задач",
                codeQuestAchievementEmoji: "🔄",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Отлично! Вы стали мастером циклов!",
                codeQuestAchievementMaxProgress: 10,
                codeQuestAchievementCurrentProgress: 0
            ),
            CodeQuestAchievement(
                codeQuestAchievementId: "function_collector",
                codeQuestAchievementTitle: "Собиратель концепций",
                codeQuestAchievementDescription: "Изучите 20 концепций",
                codeQuestAchievementEmoji: "⚙️",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Превосходно! Вы собрали коллекцию концепций!",
                codeQuestAchievementMaxProgress: 20,
                codeQuestAchievementCurrentProgress: 0
            ),
            CodeQuestAchievement(
                codeQuestAchievementId: "mission_completer",
                codeQuestAchievementTitle: "Завершитель миссий",
                codeQuestAchievementDescription: "Завершите 5 миссий",
                codeQuestAchievementEmoji: "🎯",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Отлично! Вы настоящий завершитель миссий!",
                codeQuestAchievementMaxProgress: 5,
                codeQuestAchievementCurrentProgress: 0
            ),
            CodeQuestAchievement(
                codeQuestAchievementId: "test_master",
                codeQuestAchievementTitle: "Мастер тестов",
                codeQuestAchievementDescription: "Пройдите 10 тестов",
                codeQuestAchievementEmoji: "📝",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Превосходно! Вы мастер тестов!",
                codeQuestAchievementMaxProgress: 10,
                codeQuestAchievementCurrentProgress: 0
            ),
            CodeQuestAchievement(
                codeQuestAchievementId: "xp_collector",
                codeQuestAchievementTitle: "Собиратель опыта",
                codeQuestAchievementDescription: "Соберите 1000 XP",
                codeQuestAchievementEmoji: "⭐",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Невероятно! Вы собрали огромное количество опыта!",
                codeQuestAchievementMaxProgress: 1000,
                codeQuestAchievementCurrentProgress: 0
            ),
            CodeQuestAchievement(
                codeQuestAchievementId: "coin_collector",
                codeQuestAchievementTitle: "Собиратель монет",
                codeQuestAchievementDescription: "Соберите 500 монет",
                codeQuestAchievementEmoji: "💰",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Отлично! Вы настоящий собиратель монет!",
                codeQuestAchievementMaxProgress: 500,
                codeQuestAchievementCurrentProgress: 0
            ),
            CodeQuestAchievement(
                codeQuestAchievementId: "mini_game_winner",
                codeQuestAchievementTitle: "Победитель мини-игр",
                codeQuestAchievementDescription: "Выиграйте 15 мини-игр",
                codeQuestAchievementEmoji: "🎮",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Превосходно! Вы победитель мини-игр!",
                codeQuestAchievementMaxProgress: 15,
                codeQuestAchievementCurrentProgress: 0
            ),
            CodeQuestAchievement(
                codeQuestAchievementId: "daily_learner",
                codeQuestAchievementTitle: "Ежедневный ученик",
                codeQuestAchievementDescription: "Активны 7 дней подряд",
                codeQuestAchievementEmoji: "📅",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Отлично! Вы настоящий ежедневный ученик!",
                codeQuestAchievementMaxProgress: 7,
                codeQuestAchievementCurrentProgress: 0
            ),
            CodeQuestAchievement(
                codeQuestAchievementId: "perfect_test",
                codeQuestAchievementTitle: "Идеальный тест",
                codeQuestAchievementDescription: "Пройдите тест на 100%",
                codeQuestAchievementEmoji: "💯",
                codeQuestAchievementIsUnlocked: false,
                codeQuestAchievementUnlockDate: nil,
                codeQuestAchievementBotMessage: "Невероятно! Вы прошли тест идеально!",
                codeQuestAchievementMaxProgress: 1,
                codeQuestAchievementCurrentProgress: 0
            )
        ]
    }
    
    private func codeQuestGetDefaultFacts() -> [CodeQuestFact] {
        return [
            CodeQuestFact(
                codeQuestFactId: "fact_001",
                codeQuestFactTitle: "Команды и операторы",
                codeQuestFactShortDescription: "Команды - инструкции программы. Операторы выполняют действия с данными",
                codeQuestFactEmoji: "⚙️",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Команды (statements) - это базовые единицы программы, которые говорят компьютеру, что делать. Каждая команда выполняется последовательно, сверху вниз. Операторы - это символы или ключевые слова, которые выполняют операции над данными. Арифметические операторы (+, -, *, /) выполняют математические вычисления. Операторы сравнения (==, !=, <, >) сравнивают значения и возвращают true или false. Логические операторы (&&, ||, !) работают с булевыми значениями. Понимание команд и операторов - основа программирования. Каждая программа состоит из последовательности команд, которые выполняются одна за другой.",
                codeQuestFactInterestingDetails: [
                    "В большинстве языков команды заканчиваются точкой с запятой (;)",
                    "Оператор присваивания (=) сохраняет значение в переменную",
                    "Операторы имеют приоритет выполнения (сначала умножение, потом сложение)",
                    "Комментарии (// или /* */) не являются командами и игнорируются программой"
                ],
                codeQuestFactExamples: [
                    "x = 5 + 3; // команда присваивания с арифметическим оператором",
                    "if (x > 10) { } // команда условия с оператором сравнения",
                    "result = a && b; // логический оператор И"
                ]
            ),
            CodeQuestFact(
                codeQuestFactId: "fact_002",
                codeQuestFactTitle: "Переменные и типы данных",
                codeQuestFactShortDescription: "Переменные хранят данные. Тип определяет, какие значения можно хранить",
                codeQuestFactEmoji: "📦",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Переменная - это именованная область памяти, где хранятся данные. Перед использованием переменную нужно объявить, указав её имя и тип. Тип данных определяет, какие значения может хранить переменная и какие операции с ней можно выполнять. Основные типы: целые числа (int), числа с плавающей точкой (float, double), символы (char), строки (string) и логические значения (bool). Имя переменной должно быть понятным и описывать, что в ней хранится. Переменные можно изменять в процессе выполнения программы. Правильный выбор типа данных важен для эффективности и корректности программы.",
                codeQuestFactInterestingDetails: [
                    "Имена переменных обычно начинаются с маленькой буквы (camelCase)",
                    "Константы - это переменные, которые нельзя изменить после объявления",
                    "Тип переменной определяет, сколько памяти она занимает",
                    "Некоторые языки требуют явного указания типа, другие определяют его автоматически"
                ],
                codeQuestFactExamples: [
                    "int age = 25; // целое число",
                    "string name = \"Иван\"; // строка",
                    "bool isActive = true; // логическое значение",
                    "double price = 99.99; // число с плавающей точкой"
                ]
            ),
            CodeQuestFact(
                codeQuestFactId: "fact_003",
                codeQuestFactTitle: "Условные операторы if-else",
                codeQuestFactShortDescription: "Условные операторы if-else позволяют программе принимать решения",
                codeQuestFactEmoji: "🔀",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Условные операторы - это команды, которые позволяют программе выполнять разные действия в зависимости от того, истинно или ложно некоторое условие. Базовый оператор if проверяет условие и выполняет код, если условие истинно. Оператор else добавляет альтернативный путь выполнения, если условие ложно. Можно использовать else if для проверки нескольких условий подряд. Условия обычно содержат операторы сравнения (==, !=, <, >, <=, >=) или логические операторы (&&, ||, !). Вложенные условия позволяют создавать сложную логику принятия решений. Понимание условных операторов критично для создания интерактивных программ.",
                codeQuestFactInterestingDetails: [
                    "Условие в if всегда должно возвращать true или false",
                    "Фигурные скобки {} определяют блок кода, который выполняется при истинном условии",
                    "Можно использовать тернарный оператор (условие ? значение1 : значение2) для коротких условий",
                    "Switch-case - альтернатива множественным if-else для проверки одного значения"
                ],
                codeQuestFactExamples: [
                    "if (age >= 18) { console.log(\"Взрослый\"); }",
                    "if (score > 90) { grade = 'A'; } else if (score > 80) { grade = 'B'; } else { grade = 'C'; }",
                    "result = (x > 0) ? \"положительное\" : \"отрицательное\";"
                ]
            ),
            CodeQuestFact(
                codeQuestFactId: "fact_004",
                codeQuestFactTitle: "Циклы for, while, do-while",
                codeQuestFactShortDescription: "Циклы for, while повторяют выполнение кода многократно",
                codeQuestFactEmoji: "🔄",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Циклы - это конструкции, которые позволяют выполнять один и тот же блок кода несколько раз. Цикл for используется, когда известно количество итераций. Он состоит из инициализации, условия продолжения и шага. Цикл while выполняет код, пока условие истинно, проверяя условие перед каждой итерацией. Цикл do-while похож на while, но проверяет условие после выполнения кода, гарантируя минимум одну итерацию. Вложенные циклы позволяют обрабатывать многомерные структуры данных. Важно следить за условиями выхода из цикла, чтобы избежать бесконечных циклов. Break прерывает выполнение цикла, continue переходит к следующей итерации.",
                codeQuestFactInterestingDetails: [
                    "Цикл for идеален для перебора массивов и списков",
                    "Бесконечный цикл while(true) можно прервать с помощью break",
                    "Счётчик цикла обычно называется i, j, k (сокращение от index)",
                    "Циклы можно вкладывать друг в друга для обработки матриц и многомерных массивов"
                ],
                codeQuestFactExamples: [
                    "for (int i = 0; i < 10; i++) { console.log(i); }",
                    "while (x > 0) { x--; }",
                    "do { action(); } while (condition);",
                    "for (let item of array) { process(item); }"
                ]
            ),
            CodeQuestFact(
                codeQuestFactId: "fact_005",
                codeQuestFactTitle: "Функции и методы",
                codeQuestFactShortDescription: "Функции группируют код в переиспользуемые блоки",
                codeQuestFactEmoji: "⚙️",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Функция - это именованный блок кода, который выполняет определённую задачу и может быть вызван из других частей программы. Функции принимают параметры (аргументы) и могут возвращать результат. Объявление функции включает имя, параметры и тело функции. Вызов функции передаёт управление в функцию, выполняет её код и возвращает результат. Функции помогают избежать дублирования кода, делают программу более читаемой и позволяют разбить сложную задачу на более простые части. Методы - это функции, принадлежащие объектам или классам. Рекурсивные функции вызывают сами себя. Анонимные функции (лямбды) не имеют имени и часто используются как аргументы других функций.",
                codeQuestFactInterestingDetails: [
                    "Функция должна иметь одно чётко определённое назначение",
                    "Параметры функции - это локальные переменные, доступные только внутри функции",
                    "Return завершает выполнение функции и возвращает значение",
                    "Функции можно передавать как аргументы другим функциям (функции высшего порядка)"
                ],
                codeQuestFactExamples: [
                    "function add(a, b) { return a + b; }",
                    "const multiply = (x, y) => x * y;",
                    "function factorial(n) { if (n <= 1) return 1; return n * factorial(n-1); }",
                    "array.map(item => item * 2);"
                ]
            ),
            CodeQuestFact(
                codeQuestFactId: "fact_006",
                codeQuestFactTitle: "Массивы и списки",
                codeQuestFactShortDescription: "Массивы хранят коллекции элементов одного типа",
                codeQuestFactEmoji: "📊",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Массив - это структура данных, которая хранит элементы одного типа в последовательном порядке. Каждый элемент имеет индекс (номер позиции), начинающийся обычно с 0. Доступ к элементу осуществляется по индексу: array[0] - первый элемент. Массивы имеют фиксированный размер в некоторых языках, в других могут динамически изменяться. Основные операции: добавление, удаление, поиск, сортировка элементов. Циклы for идеально подходят для перебора всех элементов массива. Многомерные массивы (матрицы) представляют таблицы данных. Списки похожи на массивы, но более гибкие и поддерживают динамическое изменение размера. Понимание массивов критично для работы с данными.",
                codeQuestFactInterestingDetails: [
                    "Индексация массивов обычно начинается с 0 (первый элемент - array[0])",
                    "Длина массива определяется количеством элементов, а не последним индексом",
                    "Выход за границы массива вызывает ошибку (IndexOutOfBoundsException)",
                    "Массивы могут быть одномерными, двумерными (матрицы) или многомерными"
                ],
                codeQuestFactExamples: [
                    "let numbers = [1, 2, 3, 4, 5];",
                    "for (let i = 0; i < array.length; i++) { console.log(array[i]); }",
                    "array.push(6); // добавить элемент",
                    "let matrix = [[1,2], [3,4]]; // двумерный массив"
                ]
            ),
            CodeQuestFact(
                codeQuestFactId: "fact_007",
                codeQuestFactTitle: "Обработка ошибок и исключений",
                codeQuestFactShortDescription: "Обработка ошибок позволяет корректно реагировать на неожиданные ситуации",
                codeQuestFactEmoji: "⚠️",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Ошибки в программах неизбежны - пользователь может ввести неверные данные, файл может не существовать, сеть может быть недоступна. Обработка ошибок позволяет программе корректно реагировать на такие ситуации. Try-catch блоки перехватывают исключения (exceptions) и обрабатывают их, не прерывая выполнение программы. Блок try содержит код, который может вызвать ошибку. Блок catch обрабатывает возникшее исключение. Блок finally выполняется всегда, независимо от того, произошла ошибка или нет. Проверка условий перед выполнением операций (валидация) помогает предотвратить ошибки. Правильная обработка ошибок делает программу надёжной и удобной для пользователя.",
                codeQuestFactInterestingDetails: [
                    "Всегда обрабатывайте ошибки, связанные с вводом пользователя",
                    "Логируйте ошибки для отладки, но не показывайте технические детали пользователю",
                    "Разные типы ошибок требуют разной обработки",
                    "Предотвращение ошибок лучше, чем их обработка (валидация входных данных)"
                ],
                codeQuestFactExamples: [
                    "try { riskyOperation(); } catch (error) { handleError(error); }",
                    "if (file.exists()) { readFile(); } else { showError(); }",
                    "try { data = parseJSON(input); } catch { return defaultData; }"
                ]
            ),
            CodeQuestFact(
                codeQuestFactId: "fact_008",
                codeQuestFactTitle: "Отладка и тестирование",
                codeQuestFactShortDescription: "Отладка - поиск ошибок. Тестирование проверяет корректность программы",
                codeQuestFactEmoji: "🔍",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Отладка (debugging) - это процесс поиска и исправления ошибок в программе. Отладчик позволяет выполнять программу пошагово, останавливаться в определённых точках (breakpoints) и проверять значения переменных. Логирование (вывод отладочной информации) помогает понять, что происходит в программе. Тестирование проверяет, что программа работает корректно. Unit-тесты проверяют отдельные функции, интеграционные тесты проверяют взаимодействие компонентов. Тестирование граничных случаев (boundary testing) проверяет поведение на краях допустимых значений. Автоматизированное тестирование позволяет быстро находить ошибки при изменении кода. Хорошие тесты покрывают различные сценарии использования.",
                codeQuestFactInterestingDetails: [
                    "Используйте отладчик вместо множества console.log()",
                    "Тестируйте граничные случаи: пустые массивы, нулевые значения, максимальные значения",
                    "Пишите тесты до написания кода (TDD - Test-Driven Development)",
                    "Логируйте важные события, но не перегружайте вывод информацией"
                ],
                codeQuestFactExamples: [
                    "console.log('Debug:', variable); // простое логирование",
                    "debugger; // точка останова в отладчике",
                    "assert(add(2, 3) == 5); // unit-тест",
                    "test('should handle empty array', () => { expect(sum([])).toBe(0); });"
                ]
            ),
            CodeQuestFact(
                codeQuestFactId: "fact_009",
                codeQuestFactTitle: "Оптимизация и производительность",
                codeQuestFactShortDescription: "Оптимизация улучшает скорость выполнения и использование ресурсов",
                codeQuestFactEmoji: "⚡",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Оптимизация кода направлена на улучшение производительности программы. Преждевременная оптимизация может усложнить код без реальной пользы. Сначала пишите читаемый и работающий код, затем оптимизируйте узкие места (bottlenecks). Профилирование помогает найти, какие части кода выполняются медленнее всего. Алгоритмическая оптимизация (выбор правильного алгоритма) важнее микрооптимизаций. Кэширование результатов вычислений избегает повторных вычислений. Избегайте ненужных циклов и операций внутри циклов. Использование правильных структур данных (хеш-таблицы вместо массивов для поиска) значительно ускоряет выполнение. Читаемость кода важнее небольших оптимизаций.",
                codeQuestFactInterestingDetails: [
                    "Измеряйте производительность перед оптимизацией - не угадывайте узкие места",
                    "Правильный алгоритм важнее оптимизации кода",
                    "Кэширование результатов дорогих вычислений может значительно ускорить программу",
                    "Избегайте преждевременной оптимизации - сначала убедитесь, что код работает правильно"
                ],
                codeQuestFactExamples: [
                    "// Медленно: O(n²)\nfor (let i = 0; i < array.length; i++) {\n  for (let j = 0; j < array.length; j++) { ... }\n}",
                    "// Быстро: O(n)\nconst map = new Map();\nfor (let item of array) { map.set(item.id, item); }",
                    "// Кэширование\nconst cache = {};\nfunction expensive(n) {\n  if (cache[n]) return cache[n];\n  return cache[n] = compute(n);\n}"
                ]
            ),
            CodeQuestFact(
                codeQuestFactId: "fact_010",
                codeQuestFactTitle: "Стиль кода и лучшие практики",
                codeQuestFactShortDescription: "Хороший стиль кода делает программу читаемой и поддерживаемой",
                codeQuestFactEmoji: "✨",
                codeQuestFactCategory: .codeQuestConcepts,
                codeQuestFactFullContent: "Стиль кода - это набор соглашений о том, как писать код. Хороший стиль делает код читаемым и понятным для других разработчиков. Именование переменных и функций должно быть понятным и описывать их назначение. Используйте единообразное форматирование (отступы, пробелы, скобки). Комментарии объясняют 'почему', а не 'что' - код должен быть самодокументируемым. Функции должны быть короткими и делать одну вещь. Избегайте магических чисел - используйте именованные константы. Группируйте связанный код вместе. Следуйте принципам SOLID и DRY (Don't Repeat Yourself). Код читается чаще, чем пишется, поэтому читаемость важнее краткости.",
                codeQuestFactInterestingDetails: [
                    "Используйте осмысленные имена: calculateTotal() лучше, чем calc()",
                    "Одна функция должна делать одну вещь (Single Responsibility Principle)",
                    "Избегайте глубокой вложенности - рефакторите код в функции",
                    "Комментарии должны объяснять сложную логику, а не очевидные вещи"
                ],
                codeQuestFactExamples: [
                    "// Плохо\nlet x = 5;\nlet y = calc(x);",
                    "// Хорошо\nconst MAX_RETRIES = 5;\nconst result = calculateTotal(items);",
                    "// Плохо\nif (a > 0 && b > 0 && c > 0) { ... }",
                    "// Хорошо\nconst allPositive = a > 0 && b > 0 && c > 0;\nif (allPositive) { ... }"
                ]
            )
        ]
    }
}
