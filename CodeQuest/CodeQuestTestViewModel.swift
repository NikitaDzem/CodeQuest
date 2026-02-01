import Foundation

struct CodeQuestQuestionResult {
    let codeQuestQuestion: CodeQuestTestQuestion
    let codeQuestUserAnswer: String
    let codeQuestIsCorrect: Bool
    let codeQuestIsSkipped: Bool
}

class CodeQuestTestViewModel {
    private var codeQuestAllQuestions: [CodeQuestTestQuestion] = []
    private var codeQuestCurrentQuestions: [CodeQuestTestQuestion] = []
    private var codeQuestCurrentQuestionIndex: Int = 0
    private var codeQuestUserAnswers: [String] = []
    private var codeQuestQuestionResults: [CodeQuestQuestionResult] = []
    private var codeQuestCorrectAnswers: Int = 0
    private var codeQuestIncorrectAnswers: Int = 0
    private let codeQuestStorage = CodeQuestStorageManager.codeQuestShared
    
    func codeQuestGenerateTest() {
        codeQuestAllQuestions = codeQuestGetAllQuestions()
        codeQuestCurrentQuestions = Array(codeQuestAllQuestions.shuffled().prefix(20))
        codeQuestCurrentQuestionIndex = 0
        codeQuestUserAnswers = []
        codeQuestQuestionResults = []
        codeQuestCorrectAnswers = 0
        codeQuestIncorrectAnswers = 0
    }
    
    func codeQuestGetCurrentQuestion() -> CodeQuestTestQuestion? {
        guard codeQuestCurrentQuestionIndex < codeQuestCurrentQuestions.count else { return nil }
        return codeQuestCurrentQuestions[codeQuestCurrentQuestionIndex]
    }
    
    func codeQuestGetCurrentQuestionNumber() -> Int {
        return codeQuestCurrentQuestionIndex + 1
    }
    
    func codeQuestGetTotalQuestions() -> Int {
        return codeQuestCurrentQuestions.count
    }
    
    func codeQuestSubmitAnswer(_ answer: String) {
        guard let codeQuestQuestion = codeQuestGetCurrentQuestion() else { return }
        codeQuestUserAnswers.append(answer)
        
        var codeQuestIsCorrect = false
        
        if codeQuestQuestion.codeQuestTestQuestionType == .codeQuestCodeInput {
            let codeQuestValidator = CodeQuestCodeValidator.codeQuestShared
            let codeQuestDummyMission = CodeQuestMission(
                codeQuestMissionId: codeQuestQuestion.codeQuestTestQuestionId,
                codeQuestMissionTitle: "",
                codeQuestMissionDescription: "",
                codeQuestMissionGoal: codeQuestQuestion.codeQuestTestQuestionCodeTask ?? "",
                codeQuestMissionTask: codeQuestQuestion.codeQuestTestQuestionCodeTask ?? "",
                codeQuestMissionLevel: 1,
                codeQuestMissionDifficulty: .codeQuestEasy,
                codeQuestMissionRisk: .codeQuestLow,
                codeQuestMissionReward: CodeQuestReward(codeQuestRewardCodePoints: 0, codeQuestRewardExperiencePoints: 0, codeQuestRewardConcepts: []),
                codeQuestMissionStatus: .codeQuestAvailable,
                codeQuestMissionUnlocksConcept: ""
            )
            let codeQuestResult = codeQuestValidator.codeQuestValidateCode(answer, for: codeQuestDummyMission)
            codeQuestIsCorrect = codeQuestResult.isCorrect
            if codeQuestIsCorrect {
                codeQuestCorrectAnswers += 1
            } else {
                codeQuestIncorrectAnswers += 1
            }
        } else {
            codeQuestIsCorrect = answer == codeQuestQuestion.codeQuestTestQuestionCorrectAnswer
            if codeQuestIsCorrect {
                codeQuestCorrectAnswers += 1
            } else {
                codeQuestIncorrectAnswers += 1
            }
        }
        
        let codeQuestResult = CodeQuestQuestionResult(
            codeQuestQuestion: codeQuestQuestion,
            codeQuestUserAnswer: answer,
            codeQuestIsCorrect: codeQuestIsCorrect,
            codeQuestIsSkipped: false
        )
        codeQuestQuestionResults.append(codeQuestResult)
    }
    
    func codeQuestMoveToNextQuestion() {
        codeQuestCurrentQuestionIndex += 1
    }
    
    func codeQuestSkipQuestion() {
        guard let codeQuestQuestion = codeQuestGetCurrentQuestion() else { return }
        codeQuestUserAnswers.append("SKIPPED")
        
        let codeQuestResult = CodeQuestQuestionResult(
            codeQuestQuestion: codeQuestQuestion,
            codeQuestUserAnswer: "SKIPPED",
            codeQuestIsCorrect: false,
            codeQuestIsSkipped: true
        )
        codeQuestQuestionResults.append(codeQuestResult)
        codeQuestCurrentQuestionIndex += 1
    }
    
    func codeQuestIsTestComplete() -> Bool {
        return codeQuestCurrentQuestionIndex >= codeQuestCurrentQuestions.count
    }
    
    func codeQuestGetResults() -> (correct: Int, incorrect: Int, experience: Int, coins: Int) {
        let codeQuestExperience = codeQuestCorrectAnswers * 10
        let codeQuestCoins = codeQuestCorrectAnswers * 5
        return (codeQuestCorrectAnswers, codeQuestIncorrectAnswers, codeQuestExperience, codeQuestCoins)
    }
    
    func codeQuestGetIncorrectQuestions() -> [CodeQuestQuestionResult] {
        return codeQuestQuestionResults.filter { !$0.codeQuestIsCorrect && !$0.codeQuestIsSkipped }
    }
    
    func codeQuestGetSkippedQuestions() -> [CodeQuestQuestionResult] {
        return codeQuestQuestionResults.filter { $0.codeQuestIsSkipped }
    }
    
    private func codeQuestGetAllQuestions() -> [CodeQuestTestQuestion] {
        let codeQuestFacts = codeQuestStorage.codeQuestLoadFacts()
        
        var codeQuestQuestions: [CodeQuestTestQuestion] = []
        
        codeQuestQuestions.append(contentsOf: [
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_001",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое команда в программировании?",
                codeQuestTestQuestionOptions: [
                    "Инструкция, которую выполняет программа",
                    "Имя переменной",
                    "Тип данных",
                    "Функция библиотеки"
                ],
                codeQuestTestQuestionCorrectAnswer: "Инструкция, которую выполняет программа",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: "fact_001",
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_002",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое переменная?",
                codeQuestTestQuestionOptions: [
                    "Именованная область памяти для хранения данных",
                    "Тип данных",
                    "Функция",
                    "Оператор"
                ],
                codeQuestTestQuestionCorrectAnswer: "Именованная область памяти для хранения данных",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: "fact_002",
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_003",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что делает оператор %?",
                codeQuestTestQuestionOptions: [
                    "Возвращает остаток от деления",
                    "Умножает числа",
                    "Делит числа",
                    "Возводит в степень"
                ],
                codeQuestTestQuestionCorrectAnswer: "Возвращает остаток от деления",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: "fact_001",
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_004",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое цикл?",
                codeQuestTestQuestionOptions: [
                    "Конструкция для повторения действий",
                    "Условие выполнения",
                    "Тип данных",
                    "Функция"
                ],
                codeQuestTestQuestionCorrectAnswer: "Конструкция для повторения действий",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_005",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое функция?",
                codeQuestTestQuestionOptions: [
                    "Блок кода, который можно вызывать многократно",
                    "Переменная",
                    "Цикл",
                    "Условие"
                ],
                codeQuestTestQuestionCorrectAnswer: "Блок кода, который можно вызывать многократно",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_006",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое массив?",
                codeQuestTestQuestionOptions: [
                    "Структура данных для хранения нескольких значений",
                    "Одна переменная",
                    "Функция",
                    "Цикл"
                ],
                codeQuestTestQuestionCorrectAnswer: "Структура данных для хранения нескольких значений",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_007",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое рекурсия?",
                codeQuestTestQuestionOptions: [
                    "Когда функция вызывает сама себя",
                    "Тип цикла",
                    "Условие",
                    "Оператор"
                ],
                codeQuestTestQuestionCorrectAnswer: "Когда функция вызывает сама себя",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_008",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое алгоритм?",
                codeQuestTestQuestionOptions: [
                    "Последовательность шагов для решения задачи",
                    "Язык программирования",
                    "Тип данных",
                    "Функция"
                ],
                codeQuestTestQuestionCorrectAnswer: "Последовательность шагов для решения задачи",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_009",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое условие if/else?",
                codeQuestTestQuestionOptions: [
                    "Конструкция для выбора между вариантами",
                    "Цикл",
                    "Функция",
                    "Переменная"
                ],
                codeQuestTestQuestionCorrectAnswer: "Конструкция для выбора между вариантами",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: "fact_001",
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_010",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое словарь (dictionary)?",
                codeQuestTestQuestionOptions: [
                    "Структура данных ключ-значение",
                    "Массив",
                    "Список",
                    "Переменная"
                ],
                codeQuestTestQuestionCorrectAnswer: "Структура данных ключ-значение",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_011",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Выведите текст: Привет, Тест",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "print(\"Привет, Тест\")",
                codeQuestTestQuestionCodeTask: "Вывести текст: Привет, Тест",
                codeQuestTestQuestionFactId: "fact_001",
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_012",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте переменную name типа String со значением \"Иван\" и выведите её",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "var name: String = \"Иван\"\nprint(name)",
                codeQuestTestQuestionCodeTask: "Создать переменную типа String и вывести её",
                codeQuestTestQuestionFactId: "fact_002",
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_013",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Проверьте число 8 и выведите «Чётное» или «Нечётное»",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "if 8 % 2 == 0 { print(\"Чётное\") } else { print(\"Нечётное\") }",
                codeQuestTestQuestionCodeTask: "Проверить число и вывести «Чётное» или «Нечётное»",
                codeQuestTestQuestionFactId: "fact_001",
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_014",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Выведите числа от 1 до 5 с помощью цикла",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "for i in 1...5 { print(i) }",
                codeQuestTestQuestionCodeTask: "Вывести числа от 1 до 5",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_015",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте функцию greet, которая принимает имя и выводит приветствие",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "func greet(name: String) { print(\"Привет, \\(name)!\") }",
                codeQuestTestQuestionCodeTask: "Создать функцию, принимающую имя и выводящую приветствие",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_016",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте массив [1, 2, 3] и выведите сумму элементов",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "let arr = [1, 2, 3]\nlet sum = arr.reduce(0, +)\nprint(sum)",
                codeQuestTestQuestionCodeTask: "Создать массив и вывести сумму",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_017",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте словарь с ключом \"язык\" и значением \"Swift\" и выведите значение",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "let dict = [\"язык\": \"Swift\"]\nprint(dict[\"язык\"] ?? \"\")",
                codeQuestTestQuestionCodeTask: "Создать словарь и вывести значение по ключу",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_018",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Вычислите факториал числа 5 рекурсивно",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "func factorial(n: Int) -> Int { if n <= 1 { return 1 }; return n * factorial(n: n - 1) }\nprint(factorial(n: 5))",
                codeQuestTestQuestionCodeTask: "Реализовать рекурсивную функцию factorial",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_019",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте функцию, которая принимает два числа и возвращает их сумму",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "func add(a: Int, b: Int) -> Int { return a + b }",
                codeQuestTestQuestionCodeTask: "Создать функцию, возвращающую сумму двух чисел",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_020",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Выведите все чётные числа от 2 до 10",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "for i in 2...10 { if i % 2 == 0 { print(i) } }",
                codeQuestTestQuestionCodeTask: "Вывести чётные числа от 2 до 10",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_021",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое оператор присваивания?",
                codeQuestTestQuestionOptions: [
                    "Символ = для сохранения значения в переменную",
                    "Символ + для сложения",
                    "Символ == для сравнения",
                    "Символ * для умножения"
                ],
                codeQuestTestQuestionCorrectAnswer: "Символ = для сохранения значения в переменную",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: "fact_001",
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_022",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое тип данных?",
                codeQuestTestQuestionOptions: [
                    "Определяет, какие значения может хранить переменная",
                    "Имя переменной",
                    "Значение переменной",
                    "Функция"
                ],
                codeQuestTestQuestionCorrectAnswer: "Определяет, какие значения может хранить переменная",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: "fact_002",
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_023",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое комментарий?",
                codeQuestTestQuestionOptions: [
                    "Текст, который игнорируется программой",
                    "Команда программы",
                    "Переменная",
                    "Функция"
                ],
                codeQuestTestQuestionCorrectAnswer: "Текст, который игнорируется программой",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: "fact_001",
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_024",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое оператор сравнения?",
                codeQuestTestQuestionOptions: [
                    "Символы для сравнения значений (==, !=, <, >)",
                    "Символы для арифметики (+, -, *, /)",
                    "Символы для логики (&&, ||, !)",
                    "Символы для присваивания (=)"
                ],
                codeQuestTestQuestionCorrectAnswer: "Символы для сравнения значений (==, !=, <, >)",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: "fact_001",
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_025",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое логический оператор?",
                codeQuestTestQuestionOptions: [
                    "Операторы для работы с булевыми значениями (&&, ||, !)",
                    "Операторы для арифметики",
                    "Операторы для сравнения",
                    "Операторы для присваивания"
                ],
                codeQuestTestQuestionCorrectAnswer: "Операторы для работы с булевыми значениями (&&, ||, !)",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: "fact_001",
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_026",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое стек?",
                codeQuestTestQuestionOptions: [
                    "Структура данных LIFO (последний пришёл - первый ушёл)",
                    "Структура данных FIFO (первый пришёл - первый ушёл)",
                    "Массив",
                    "Словарь"
                ],
                codeQuestTestQuestionCorrectAnswer: "Структура данных LIFO (последний пришёл - первый ушёл)",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_027",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое очередь?",
                codeQuestTestQuestionOptions: [
                    "Структура данных FIFO (первый пришёл - первый ушёл)",
                    "Структура данных LIFO (последний пришёл - первый ушёл)",
                    "Массив",
                    "Словарь"
                ],
                codeQuestTestQuestionCorrectAnswer: "Структура данных FIFO (первый пришёл - первый ушёл)",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_028",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое асинхронность?",
                codeQuestTestQuestionOptions: [
                    "Выполнение операций без блокировки основного потока",
                    "Последовательное выполнение команд",
                    "Синхронное выполнение",
                    "Блокирующее выполнение"
                ],
                codeQuestTestQuestionCorrectAnswer: "Выполнение операций без блокировки основного потока",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_029",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое класс?",
                codeQuestTestQuestionOptions: [
                    "Шаблон для создания объектов с свойствами и методами",
                    "Функция",
                    "Переменная",
                    "Тип данных"
                ],
                codeQuestTestQuestionCorrectAnswer: "Шаблон для создания объектов с свойствами и методами",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_030",
                codeQuestTestQuestionType: .codeQuestMultipleChoice,
                codeQuestTestQuestionText: "Что такое объект?",
                codeQuestTestQuestionOptions: [
                    "Экземпляр класса",
                    "Класс",
                    "Функция",
                    "Переменная"
                ],
                codeQuestTestQuestionCorrectAnswer: "Экземпляр класса",
                codeQuestTestQuestionCodeTask: nil,
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 10
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_031",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте массив из трёх строк и выведите второй элемент",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "let arr = [\"первый\", \"второй\", \"третий\"]\nprint(arr[1])",
                codeQuestTestQuestionCodeTask: "Создать массив и вывести элемент по индексу",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_032",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте функцию, которая принимает два числа и возвращает их произведение",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "func multiply(a: Int, b: Int) -> Int { return a * b }",
                codeQuestTestQuestionCodeTask: "Создать функцию, возвращающую произведение двух чисел",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_033",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Выведите числа от 10 до 1 в обратном порядке",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "for i in (1...10).reversed() { print(i) }",
                codeQuestTestQuestionCodeTask: "Вывести числа от 10 до 1",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_034",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте переменную age со значением 25 и проверьте, больше ли она 18",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "let age = 25\nif age > 18 { print(\"Совершеннолетний\") }",
                codeQuestTestQuestionCodeTask: "Создать переменную и проверить условие",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_035",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте функцию isEven, которая проверяет, является ли число чётным",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "func isEven(n: Int) -> Bool { return n % 2 == 0 }",
                codeQuestTestQuestionCodeTask: "Создать функцию для проверки чётности",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_036",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте массив [5, 2, 8, 1, 9] и найдите максимальное значение",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "let arr = [5, 2, 8, 1, 9]\nprint(arr.max() ?? 0)",
                codeQuestTestQuestionCodeTask: "Найти максимальное значение в массиве",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_037",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте словарь с ключами \"name\" и \"age\" и выведите оба значения",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "let person = [\"name\": \"Иван\", \"age\": \"25\"]\nprint(person[\"name\"] ?? \"\")\nprint(person[\"age\"] ?? \"\")",
                codeQuestTestQuestionCodeTask: "Создать словарь и вывести несколько значений",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_038",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Выведите квадраты чисел от 1 до 5",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "for i in 1...5 { print(i * i) }",
                codeQuestTestQuestionCodeTask: "Вывести квадраты чисел",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_039",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте функцию, которая принимает массив и возвращает его длину",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "func arrayLength(arr: [Int]) -> Int { return arr.count }",
                codeQuestTestQuestionCodeTask: "Создать функцию, возвращающую длину массива",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            ),
            CodeQuestTestQuestion(
                codeQuestTestQuestionId: "test_040",
                codeQuestTestQuestionType: .codeQuestCodeInput,
                codeQuestTestQuestionText: "Создайте цикл, который выводит числа от 0 до 20 с шагом 5",
                codeQuestTestQuestionOptions: [],
                codeQuestTestQuestionCorrectAnswer: "for i in stride(from: 0, through: 20, by: 5) { print(i) }",
                codeQuestTestQuestionCodeTask: "Вывести числа с шагом",
                codeQuestTestQuestionFactId: nil,
                codeQuestTestQuestionPoints: 15
            )
        ])
        
        return codeQuestQuestions
    }
}
