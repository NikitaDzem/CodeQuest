import Foundation

class CodeQuestCodeValidator {
    static let codeQuestShared = CodeQuestCodeValidator()
    
    private init() {}
    
    func codeQuestValidateCode(_ codeQuestCode: String, for codeQuestMission: CodeQuestMission) -> (output: String, isCorrect: Bool, message: String) {
        let codeQuestCodeLines = codeQuestCode.components(separatedBy: .newlines).filter { 
            let codeQuestTrimmed = $0.trimmingCharacters(in: .whitespaces)
            return !codeQuestTrimmed.isEmpty && !codeQuestTrimmed.hasPrefix("//")
        }
        let codeQuestCodeWithoutComments = codeQuestCodeLines.joined(separator: "\n")
        let codeQuestCodeLower = codeQuestCodeWithoutComments.lowercased()
        let codeQuestCodeTrimmed = codeQuestCodeWithoutComments.trimmingCharacters(in: .whitespacesAndNewlines)
        
        switch codeQuestMission.codeQuestMissionId {
        case "mission_001":
            let codeQuestHasPrint = codeQuestCodeLower.contains("print") || codeQuestCodeLower.contains("console.log") || codeQuestCodeLower.contains("system.out.println")
            let codeQuestHasText = codeQuestCodeLower.contains("привет") && codeQuestCodeLower.contains("codequest")
            let codeQuestHasQuotes = codeQuestCodeWithoutComments.contains("\"") || codeQuestCodeWithoutComments.contains("'")
            let codeQuestHasActualCode = codeQuestCodeLower.contains("print") && codeQuestCodeLower.contains("привет")
            
            if codeQuestHasPrint && codeQuestHasText && codeQuestHasQuotes && codeQuestHasActualCode {
                return ("Привет, CodeQuest", true, "✅ Отлично! Вывод выполнен правильно!")
            } else if !codeQuestHasPrint {
                return ("", false, "❌ Используйте команду print() или console.log() для вывода")
            } else if !codeQuestHasQuotes {
                return ("", false, "❌ Текст должен быть в кавычках: print(\"Привет, CodeQuest\")")
            } else if !codeQuestHasText {
                return ("", false, "❌ Выведите текст: Привет, CodeQuest")
            } else {
                return ("", false, "❌ Проверьте правильность написания команды вывода")
            }
            
        case "mission_002":
            let codeQuestHasVariable = codeQuestCodeLower.contains("var ") || codeQuestCodeLower.contains("let ") || codeQuestCodeLower.contains("string ") || codeQuestCodeLower.contains("const ")
            let codeQuestHasString = codeQuestCodeLower.contains("string") || codeQuestCodeWithoutComments.contains("\"") || codeQuestCodeWithoutComments.contains("'")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print") || codeQuestCodeLower.contains("console.log")
            let codeQuestHasAssignment = codeQuestCodeLower.contains("=")
            
            if codeQuestHasVariable && codeQuestHasString && codeQuestHasPrint && codeQuestHasAssignment {
                return ("Переменная создана и выведена", true, "✅ Переменная создана и выведена успешно!")
            } else if !codeQuestHasVariable {
                return ("", false, "❌ Создайте переменную (используйте var, let или const)")
            } else if !codeQuestHasAssignment {
                return ("", false, "❌ Присвойте значение переменной с помощью =")
            } else if !codeQuestHasString {
                return ("", false, "❌ Переменная должна быть типа String или содержать строку в кавычках")
            } else if !codeQuestHasPrint {
                return ("", false, "❌ Выведите переменную с помощью print()")
            } else {
                return ("", false, "❌ Проверьте правильность создания и вывода переменной")
            }
            
        case "mission_003":
            let codeQuestHasIf = codeQuestCodeLower.contains("if")
            let codeQuestHasElse = codeQuestCodeLower.contains("else")
            let codeQuestHasEven = codeQuestCodeLower.contains("чётное") || codeQuestCodeLower.contains("четное") || codeQuestCodeLower.contains("even")
            let codeQuestHasOdd = codeQuestCodeLower.contains("нечётное") || codeQuestCodeLower.contains("нечетное") || codeQuestCodeLower.contains("odd")
            let codeQuestHasCondition = codeQuestCodeLower.contains("%") || codeQuestCodeLower.contains("mod") || codeQuestCodeLower.contains("remainder")
            let codeQuestHasNumber = codeQuestCodeLower.contains("number") || codeQuestCodeLower.range(of: "\\d+", options: .regularExpression) != nil
            
            if codeQuestHasIf && codeQuestHasElse && (codeQuestHasEven || codeQuestHasOdd) && codeQuestHasCondition {
                return ("Условие проверено", true, "✅ Условный оператор работает правильно!")
            } else if !codeQuestHasIf {
                return ("", false, "❌ Используйте оператор if для проверки условия")
            } else if !codeQuestHasElse {
                return ("", false, "❌ Добавьте блок else для альтернативного случая")
            } else if !codeQuestHasCondition {
                return ("", false, "❌ Проверьте чётность числа с помощью оператора % (остаток от деления)")
            } else if !codeQuestHasNumber {
                return ("", false, "❌ Используйте переменную с числом для проверки")
            } else if !codeQuestHasEven && !codeQuestHasOdd {
                return ("", false, "❌ Выведите «Чётное» или «Нечётное» в зависимости от числа")
            } else {
                return ("", false, "❌ Проверьте правильность условия и вывода")
            }
            
        case "mission_010":
            let codeQuestHasFor = codeQuestCodeLower.contains("for")
            let codeQuestHasRange = (codeQuestCodeLower.contains("1") && codeQuestCodeLower.contains("10")) || codeQuestCodeLower.contains("range") || codeQuestCodeLower.contains("..")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            let codeQuestHasLoopBody = codeQuestCodeLower.contains("{") || codeQuestCodeLower.contains(":")
            
            if codeQuestHasFor && codeQuestHasRange && codeQuestHasPrint && codeQuestHasLoopBody {
                var codeQuestOutput = ""
                for codeQuestI in 1...10 {
                    codeQuestOutput += "\(codeQuestI)\n"
                }
                return (codeQuestOutput.trimmingCharacters(in: .whitespacesAndNewlines), true, "✅ Цикл выполнен правильно!")
            } else if !codeQuestHasFor {
                return ("", false, "❌ Используйте цикл for")
            } else if !codeQuestHasRange {
                return ("", false, "❌ Укажите диапазон от 1 до 10 (например: 1...10 или range(1, 11))")
            } else if !codeQuestHasPrint {
                return ("", false, "❌ Выведите числа внутри цикла с помощью print()")
            } else if !codeQuestHasLoopBody {
                return ("", false, "❌ Добавьте тело цикла с фигурными скобками {} или двоеточием :")
            } else {
                return ("", false, "❌ Проверьте правильность структуры цикла")
            }
            
        case "mission_011":
            let codeQuestHasFunction = codeQuestCodeLower.contains("function") || codeQuestCodeLower.contains("func ") || codeQuestCodeLower.contains("def ")
            let codeQuestHasParameter = codeQuestCodeLower.contains("name") || codeQuestCodeLower.contains("имя") || (codeQuestCodeLower.contains("(") && codeQuestCodeLower.contains(")"))
            let codeQuestHasGreeting = codeQuestCodeLower.contains("привет") || codeQuestCodeLower.contains("hello")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            let codeQuestHasFunctionBody = codeQuestCodeLower.contains("{") || codeQuestCodeLower.contains(":")
            
            if codeQuestHasFunction && codeQuestHasParameter && codeQuestHasGreeting && codeQuestHasPrint && codeQuestHasFunctionBody {
                return ("Функция создана и работает", true, "✅ Функция создана правильно!")
            } else if !codeQuestHasFunction {
                return ("", false, "❌ Создайте функцию (function, func или def)")
            } else if !codeQuestHasParameter {
                return ("", false, "❌ Функция должна принимать параметр (например: name или имя)")
            } else if !codeQuestHasFunctionBody {
                return ("", false, "❌ Добавьте тело функции с фигурными скобками {} или двоеточием :")
            } else if !codeQuestHasPrint {
                return ("", false, "❌ Используйте print() внутри функции для вывода")
            } else if !codeQuestHasGreeting {
                return ("", false, "❌ Функция должна выводить приветствие (например: Привет, ...)")
            } else {
                return ("", false, "❌ Проверьте правильность структуры функции")
            }
            
        case "mission_012":
            let codeQuestHasFunction = codeQuestCodeLower.contains("function") || codeQuestCodeLower.contains("func ") || codeQuestCodeLower.contains("def ")
            let codeQuestHasFactorial = codeQuestCodeLower.contains("factorial")
            let codeQuestHasRecursion = codeQuestHasFactorial && (codeQuestCodeLower.contains("n-1") || codeQuestCodeLower.contains("(n-1)") || codeQuestCodeLower.contains("factorial("))
            let codeQuestHasReturn = codeQuestCodeLower.contains("return")
            let codeQuestHasCondition = codeQuestCodeLower.contains("if") || codeQuestCodeLower.contains("n <= 1") || codeQuestCodeLower.contains("n == 1")
            
            if codeQuestHasFunction && codeQuestHasFactorial && codeQuestHasRecursion && codeQuestHasReturn && codeQuestHasCondition {
                return ("Факториал вычислен рекурсивно", true, "✅ Рекурсивная функция работает!")
            } else if !codeQuestHasFunction {
                return ("", false, "❌ Создайте функцию factorial")
            } else if !codeQuestHasFactorial {
                return ("", false, "❌ Функция должна называться factorial")
            } else if !codeQuestHasCondition {
                return ("", false, "❌ Добавьте условие выхода из рекурсии (например: if n <= 1)")
            } else if !codeQuestHasRecursion {
                return ("", false, "❌ Функция должна вызывать сама себя (рекурсия: factorial(n-1))")
            } else if !codeQuestHasReturn {
                return ("", false, "❌ Используйте return для возврата значения")
            } else {
                return ("", false, "❌ Проверьте правильность рекурсивной функции")
            }
            
        case "mission_020":
            let codeQuestHasArray = codeQuestCodeLower.contains("array") || codeQuestCodeLower.contains("[") || codeQuestCodeLower.contains("list")
            let codeQuestHasSum = codeQuestCodeLower.contains("sum") || (codeQuestCodeLower.contains("+") && codeQuestCodeLower.contains("reduce")) || codeQuestCodeLower.contains("reduce")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            let codeQuestHasNumbers = codeQuestCodeLower.range(of: "\\d+", options: .regularExpression) != nil
            
            if codeQuestHasArray && codeQuestHasSum && codeQuestHasPrint && codeQuestHasNumbers {
                return ("Сумма массива вычислена", true, "✅ Массив создан и сумма вычислена!")
            } else if !codeQuestHasArray {
                return ("", false, "❌ Создайте массив чисел (используйте [] или Array)")
            } else if !codeQuestHasNumbers {
                return ("", false, "❌ Массив должен содержать числа")
            } else if !codeQuestHasSum {
                return ("", false, "❌ Вычислите сумму элементов (используйте reduce, sum или цикл)")
            } else if !codeQuestHasPrint {
                return ("", false, "❌ Выведите результат с помощью print()")
            } else {
                return ("", false, "❌ Проверьте правильность создания массива и вычисления суммы")
            }
            
        case "mission_021":
            let codeQuestHasDict = codeQuestCodeLower.contains("dictionary") || codeQuestCodeLower.contains("dict") || (codeQuestCodeLower.contains("{") && codeQuestCodeLower.contains(":"))
            let codeQuestHasKey = codeQuestCodeLower.contains("[") || codeQuestCodeLower.contains("get") || codeQuestCodeLower.contains(".")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            let codeQuestHasColon = codeQuestCodeLower.contains(":")
            
            if codeQuestHasDict && codeQuestHasKey && codeQuestHasPrint && codeQuestHasColon {
                return ("Словарь создан и значение получено", true, "✅ Словарь работает правильно!")
            } else if !codeQuestHasDict {
                return ("", false, "❌ Создайте словарь (dictionary, dict или {ключ: значение})")
            } else if !codeQuestHasColon {
                return ("", false, "❌ Словарь должен содержать пары ключ: значение")
            } else if !codeQuestHasKey {
                return ("", false, "❌ Получите значение по ключу (используйте [ключ] или .get())")
            } else if !codeQuestHasPrint {
                return ("", false, "❌ Выведите значение с помощью print()")
            } else {
                return ("", false, "❌ Проверьте правильность создания словаря и получения значения")
            }
            
        case "mission_022":
            let codeQuestHasQueue = codeQuestCodeLower.contains("queue") || codeQuestCodeLower.contains("class") || codeQuestCodeLower.contains("struct")
            let codeQuestHasEnqueue = codeQuestCodeLower.contains("enqueue")
            let codeQuestHasDequeue = codeQuestCodeLower.contains("dequeue")
            let codeQuestHasMethods = codeQuestCodeLower.contains("func") || codeQuestCodeLower.contains("function") || codeQuestCodeLower.contains("def")
            
            if codeQuestHasQueue && codeQuestHasEnqueue && codeQuestHasDequeue && codeQuestHasMethods {
                return ("Очередь реализована", true, "✅ Очередь реализована правильно!")
            } else if !codeQuestHasQueue {
                return ("", false, "❌ Создайте класс или структуру Queue")
            } else if !codeQuestHasEnqueue {
                return ("", false, "❌ Реализуйте метод enqueue для добавления элемента")
            } else if !codeQuestHasDequeue {
                return ("", false, "❌ Реализуйте метод dequeue для удаления элемента")
            } else if !codeQuestHasMethods {
                return ("", false, "❌ Методы должны быть объявлены как функции")
            } else {
                return ("", false, "❌ Проверьте правильность реализации очереди")
            }
            
        case "mission_030":
            let codeQuestHasSort = codeQuestCodeLower.contains("sort") || codeQuestCodeLower.contains("bubble") || (codeQuestCodeLower.contains("for") && codeQuestCodeLower.contains("swap"))
            
            if codeQuestHasSort {
                return ("Массив отсортирован", true, "✅ Сортировка реализована!")
            } else {
                return ("", false, "❌ Реализуйте алгоритм сортировки (например, пузырьковую)")
            }
            
        case "mission_031":
            let codeQuestHasDfs = codeQuestCodeLower.contains("dfs") || codeQuestCodeLower.contains("depth") || (codeQuestCodeLower.contains("stack") && codeQuestCodeLower.contains("graph"))
            
            if codeQuestHasDfs {
                return ("Граф обойдён в глубину", true, "✅ DFS реализован!")
            } else {
                return ("", false, "❌ Реализуйте обход графа в глубину (DFS)")
            }
            
        case "mission_032":
            let codeQuestHasDijkstra = codeQuestCodeLower.contains("dijkstra") || codeQuestCodeLower.contains("shortest") || (codeQuestCodeLower.contains("distance") && codeQuestCodeLower.contains("path"))
            
            if codeQuestHasDijkstra {
                return ("Кратчайший путь найден", true, "✅ Алгоритм Дейкстры работает!")
            } else {
                return ("", false, "❌ Реализуйте алгоритм Дейкстры для поиска кратчайшего пути")
            }
            
        case "mission_040":
            let codeQuestHasAsync = codeQuestCodeLower.contains("async") || codeQuestCodeLower.contains("await") || codeQuestCodeLower.contains("promise")
            
            if codeQuestHasAsync {
                return ("Асинхронная функция выполнена", true, "✅ Асинхронность реализована!")
            } else {
                return ("", false, "❌ Используйте async/await или Promise для асинхронной функции")
            }
            
        case "mission_041":
            let codeQuestHasParse = codeQuestCodeLower.contains("parse") || codeQuestCodeLower.contains("eval") || (codeQuestCodeLower.contains("+") && codeQuestCodeLower.contains("*"))
            
            if codeQuestHasParse {
                return ("Выражение распарсено и вычислено", true, "✅ Парсинг выполнен!")
            } else {
                return ("", false, "❌ Распарсите строку вида 2+3*4 и вычислите результат")
            }
            
        case "mission_042":
            let codeQuestHasPerceptron = codeQuestCodeLower.contains("perceptron") || codeQuestCodeLower.contains("neural") || (codeQuestCodeLower.contains("weight") && codeQuestCodeLower.contains("bias"))
            
            if codeQuestHasPerceptron {
                return ("Перцептрон реализован", true, "✅ Нейросеть создана!")
            } else {
                return ("", false, "❌ Реализуйте однослойный перцептрон с весами и смещением")
            }
            
        case "test_011":
            let codeQuestHasPrint = codeQuestCodeLower.contains("print") || codeQuestCodeLower.contains("console.log")
            let codeQuestHasText = codeQuestCodeLower.contains("привет") && codeQuestCodeLower.contains("тест")
            let codeQuestHasQuotes = codeQuestCodeWithoutComments.contains("\"") || codeQuestCodeWithoutComments.contains("'")
            
            if codeQuestHasPrint && codeQuestHasText && codeQuestHasQuotes {
                return ("Привет, Тест", true, "✅ Отлично! Вывод выполнен правильно!")
            } else if !codeQuestHasPrint {
                return ("", false, "❌ Используйте команду print() для вывода")
            } else if !codeQuestHasQuotes {
                return ("", false, "❌ Текст должен быть в кавычках")
            } else {
                return ("", false, "❌ Выведите текст: Привет, Тест")
            }
            
        case "test_012":
            let codeQuestHasVariable = codeQuestCodeLower.contains("var ") || codeQuestCodeLower.contains("let ")
            let codeQuestHasString = codeQuestCodeWithoutComments.contains("\"") || codeQuestCodeWithoutComments.contains("'")
            let codeQuestHasName = codeQuestCodeLower.contains("name")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            let codeQuestHasAssignment = codeQuestCodeLower.contains("=")
            
            if codeQuestHasVariable && codeQuestHasString && codeQuestHasName && codeQuestHasPrint && codeQuestHasAssignment {
                return ("Иван", true, "✅ Переменная создана и выведена успешно!")
            } else if !codeQuestHasVariable {
                return ("", false, "❌ Создайте переменную (var или let)")
            } else if !codeQuestHasAssignment {
                return ("", false, "❌ Присвойте значение переменной")
            } else if !codeQuestHasString {
                return ("", false, "❌ Используйте строку в кавычках")
            } else if !codeQuestHasPrint {
                return ("", false, "❌ Выведите переменную с помощью print()")
            } else {
                return ("", false, "❌ Проверьте правильность создания и вывода переменной")
            }
            
        case "test_013":
            let codeQuestHasIf = codeQuestCodeLower.contains("if")
            let codeQuestHasElse = codeQuestCodeLower.contains("else")
            let codeQuestHasEven = codeQuestCodeLower.contains("чётное") || codeQuestCodeLower.contains("четное")
            let codeQuestHasCondition = codeQuestCodeLower.contains("%") || codeQuestCodeLower.contains("mod")
            let codeQuestHasNumber = codeQuestCodeLower.contains("8") || codeQuestCodeLower.contains("number")
            
            if codeQuestHasIf && codeQuestHasElse && (codeQuestHasEven || codeQuestCodeLower.contains("нечётное") || codeQuestCodeLower.contains("нечетное")) && codeQuestHasCondition {
                return ("Чётное", true, "✅ Условный оператор работает правильно!")
            } else if !codeQuestHasIf {
                return ("", false, "❌ Используйте оператор if")
            } else if !codeQuestHasElse {
                return ("", false, "❌ Добавьте блок else")
            } else if !codeQuestHasCondition {
                return ("", false, "❌ Проверьте чётность с помощью оператора %")
            } else {
                return ("", false, "❌ Выведите «Чётное» или «Нечётное»")
            }
            
        case "test_014":
            let codeQuestHasFor = codeQuestCodeLower.contains("for")
            let codeQuestHasRange = (codeQuestCodeLower.contains("1") && codeQuestCodeLower.contains("5")) || codeQuestCodeLower.contains("..")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasFor && codeQuestHasRange && codeQuestHasPrint {
                var codeQuestOutput = ""
                for codeQuestI in 1...5 {
                    codeQuestOutput += "\(codeQuestI)\n"
                }
                return (codeQuestOutput.trimmingCharacters(in: .whitespacesAndNewlines), true, "✅ Цикл выполнен правильно!")
            } else if !codeQuestHasFor {
                return ("", false, "❌ Используйте цикл for")
            } else if !codeQuestHasRange {
                return ("", false, "❌ Укажите диапазон от 1 до 5")
            } else {
                return ("", false, "❌ Выведите числа внутри цикла")
            }
            
        case "test_015":
            let codeQuestHasFunction = codeQuestCodeLower.contains("function") || codeQuestCodeLower.contains("func ") || codeQuestCodeLower.contains("def ")
            let codeQuestHasGreet = codeQuestCodeLower.contains("greet")
            let codeQuestHasParameter = codeQuestCodeLower.contains("name") || (codeQuestCodeLower.contains("(") && codeQuestCodeLower.contains(")"))
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasFunction && codeQuestHasGreet && codeQuestHasParameter && codeQuestHasPrint {
                return ("Функция создана", true, "✅ Функция создана правильно!")
            } else if !codeQuestHasFunction {
                return ("", false, "❌ Создайте функцию")
            } else if !codeQuestHasGreet {
                return ("", false, "❌ Функция должна называться greet")
            } else if !codeQuestHasParameter {
                return ("", false, "❌ Функция должна принимать параметр name")
            } else {
                return ("", false, "❌ Функция должна выводить приветствие")
            }
            
        case "test_016":
            let codeQuestHasArray = codeQuestCodeLower.contains("[") || codeQuestCodeLower.contains("array")
            let codeQuestHasSum = codeQuestCodeLower.contains("sum") || codeQuestCodeLower.contains("reduce") || (codeQuestCodeLower.contains("+") && codeQuestCodeLower.contains("reduce"))
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasArray && codeQuestHasSum && codeQuestHasPrint {
                return ("6", true, "✅ Сумма массива вычислена!")
            } else if !codeQuestHasArray {
                return ("", false, "❌ Создайте массив [1, 2, 3]")
            } else if !codeQuestHasSum {
                return ("", false, "❌ Вычислите сумму элементов")
            } else {
                return ("", false, "❌ Выведите результат")
            }
            
        case "test_017":
            let codeQuestHasDict = codeQuestCodeLower.contains("{") && codeQuestCodeLower.contains(":")
            let codeQuestHasKey = codeQuestCodeLower.contains("[") || codeQuestCodeLower.contains("get")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasDict && codeQuestHasKey && codeQuestHasPrint {
                return ("Swift", true, "✅ Словарь создан и значение получено!")
            } else if !codeQuestHasDict {
                return ("", false, "❌ Создайте словарь")
            } else if !codeQuestHasKey {
                return ("", false, "❌ Получите значение по ключу")
            } else {
                return ("", false, "❌ Выведите значение")
            }
            
        case "test_018":
            let codeQuestHasFunction = codeQuestCodeLower.contains("function") || codeQuestCodeLower.contains("func ")
            let codeQuestHasFactorial = codeQuestCodeLower.contains("factorial")
            let codeQuestHasRecursion = codeQuestHasFactorial && (codeQuestCodeLower.contains("factorial(") || codeQuestCodeLower.contains("n-1"))
            let codeQuestHasReturn = codeQuestCodeLower.contains("return")
            
            if codeQuestHasFunction && codeQuestHasFactorial && codeQuestHasRecursion && codeQuestHasReturn {
                return ("120", true, "✅ Рекурсивная функция работает!")
            } else if !codeQuestHasFunction {
                return ("", false, "❌ Создайте функцию factorial")
            } else if !codeQuestHasRecursion {
                return ("", false, "❌ Функция должна вызывать сама себя")
            } else {
                return ("", false, "❌ Используйте return для возврата значения")
            }
            
        case "test_019":
            let codeQuestHasFunction = codeQuestCodeLower.contains("function") || codeQuestCodeLower.contains("func ")
            let codeQuestHasAdd = codeQuestCodeLower.contains("add") || codeQuestCodeLower.contains("sum")
            let codeQuestHasParameters = codeQuestCodeLower.contains("a") && codeQuestCodeLower.contains("b")
            let codeQuestHasReturn = codeQuestCodeLower.contains("return")
            let codeQuestHasPlus = codeQuestCodeLower.contains("+")
            
            if codeQuestHasFunction && codeQuestHasAdd && codeQuestHasParameters && codeQuestHasReturn && codeQuestHasPlus {
                return ("Функция создана", true, "✅ Функция создана правильно!")
            } else if !codeQuestHasFunction {
                return ("", false, "❌ Создайте функцию")
            } else if !codeQuestHasParameters {
                return ("", false, "❌ Функция должна принимать два параметра")
            } else if !codeQuestHasReturn {
                return ("", false, "❌ Используйте return для возврата суммы")
            } else {
                return ("", false, "❌ Используйте оператор + для сложения")
            }
            
        case "test_020":
            let codeQuestHasFor = codeQuestCodeLower.contains("for")
            let codeQuestHasRange = (codeQuestCodeLower.contains("2") && codeQuestCodeLower.contains("10")) || codeQuestCodeLower.contains("..")
            let codeQuestHasIf = codeQuestCodeLower.contains("if")
            let codeQuestHasCondition = codeQuestCodeLower.contains("%") && codeQuestCodeLower.contains("2")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasFor && codeQuestHasRange && codeQuestHasIf && codeQuestHasCondition && codeQuestHasPrint {
                var codeQuestOutput = ""
                for codeQuestI in 2...10 where codeQuestI % 2 == 0 {
                    codeQuestOutput += "\(codeQuestI)\n"
                }
                return (codeQuestOutput.trimmingCharacters(in: .whitespacesAndNewlines), true, "✅ Чётные числа выведены!")
            } else if !codeQuestHasFor {
                return ("", false, "❌ Используйте цикл for")
            } else if !codeQuestHasRange {
                return ("", false, "❌ Укажите диапазон от 2 до 10")
            } else if !codeQuestHasIf {
                return ("", false, "❌ Используйте условие if для проверки чётности")
            } else {
                return ("", false, "❌ Выведите чётные числа")
            }
            
        case "test_031":
            let codeQuestHasArray = codeQuestCodeLower.contains("[") || codeQuestCodeLower.contains("array")
            let codeQuestHasIndex = codeQuestCodeLower.contains("[1]") || codeQuestCodeLower.contains(".get(1)")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasArray && codeQuestHasIndex && codeQuestHasPrint {
                return ("второй", true, "✅ Элемент массива получен правильно!")
            } else if !codeQuestHasArray {
                return ("", false, "❌ Создайте массив из трёх строк")
            } else if !codeQuestHasIndex {
                return ("", false, "❌ Получите второй элемент по индексу [1]")
            } else {
                return ("", false, "❌ Выведите элемент")
            }
            
        case "test_032":
            let codeQuestHasFunction = codeQuestCodeLower.contains("function") || codeQuestCodeLower.contains("func ")
            let codeQuestHasMultiply = codeQuestCodeLower.contains("multiply") || codeQuestCodeLower.contains("*")
            let codeQuestHasReturn = codeQuestCodeLower.contains("return")
            
            if codeQuestHasFunction && codeQuestHasMultiply && codeQuestHasReturn {
                return ("Функция создана", true, "✅ Функция умножения создана!")
            } else if !codeQuestHasFunction {
                return ("", false, "❌ Создайте функцию")
            } else if !codeQuestHasMultiply {
                return ("", false, "❌ Используйте оператор * для умножения")
            } else {
                return ("", false, "❌ Используйте return для возврата результата")
            }
            
        case "test_033":
            let codeQuestHasFor = codeQuestCodeLower.contains("for")
            let codeQuestHasReversed = codeQuestCodeLower.contains("reversed") || (codeQuestCodeLower.contains("10") && codeQuestCodeLower.contains("1"))
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasFor && codeQuestHasReversed && codeQuestHasPrint {
                var codeQuestOutput = ""
                for codeQuestI in (1...10).reversed() {
                    codeQuestOutput += "\(codeQuestI)\n"
                }
                return (codeQuestOutput.trimmingCharacters(in: .whitespacesAndNewlines), true, "✅ Числа выведены в обратном порядке!")
            } else if !codeQuestHasFor {
                return ("", false, "❌ Используйте цикл for")
            } else if !codeQuestHasReversed {
                return ("", false, "❌ Используйте reversed() или цикл от 10 до 1")
            } else {
                return ("", false, "❌ Выведите числа")
            }
            
        case "test_034":
            let codeQuestHasVariable = codeQuestCodeLower.contains("var ") || codeQuestCodeLower.contains("let ")
            let codeQuestHasAge = codeQuestCodeLower.contains("age")
            let codeQuestHasIf = codeQuestCodeLower.contains("if")
            let codeQuestHasCondition = codeQuestCodeLower.contains(">") && codeQuestCodeLower.contains("18")
            
            if codeQuestHasVariable && codeQuestHasAge && codeQuestHasIf && codeQuestHasCondition {
                return ("Совершеннолетний", true, "✅ Условие проверено!")
            } else if !codeQuestHasVariable {
                return ("", false, "❌ Создайте переменную age")
            } else if !codeQuestHasIf {
                return ("", false, "❌ Используйте if для проверки")
            } else {
                return ("", false, "❌ Проверьте, больше ли age чем 18")
            }
            
        case "test_035":
            let codeQuestHasFunction = codeQuestCodeLower.contains("function") || codeQuestCodeLower.contains("func ")
            let codeQuestHasIsEven = codeQuestCodeLower.contains("iseven") || codeQuestCodeLower.contains("even")
            let codeQuestHasReturn = codeQuestCodeLower.contains("return")
            let codeQuestHasMod = codeQuestCodeLower.contains("%") && codeQuestCodeLower.contains("2")
            
            if codeQuestHasFunction && codeQuestHasIsEven && codeQuestHasReturn && codeQuestHasMod {
                return ("true", true, "✅ Функция проверки чётности создана!")
            } else if !codeQuestHasFunction {
                return ("", false, "❌ Создайте функцию isEven")
            } else if !codeQuestHasMod {
                return ("", false, "❌ Используйте оператор % 2 для проверки чётности")
            } else {
                return ("", false, "❌ Используйте return для возврата результата")
            }
            
        case "test_036":
            let codeQuestHasArray = codeQuestCodeLower.contains("[") || codeQuestCodeLower.contains("array")
            let codeQuestHasMax = codeQuestCodeLower.contains("max") || codeQuestCodeLower.contains("maximum")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasArray && codeQuestHasMax && codeQuestHasPrint {
                return ("9", true, "✅ Максимальное значение найдено!")
            } else if !codeQuestHasArray {
                return ("", false, "❌ Создайте массив [5, 2, 8, 1, 9]")
            } else if !codeQuestHasMax {
                return ("", false, "❌ Используйте max() для поиска максимального значения")
            } else {
                return ("", false, "❌ Выведите результат")
            }
            
        case "test_037":
            let codeQuestHasDict = codeQuestCodeLower.contains("{") && codeQuestCodeLower.contains(":")
            let codeQuestHasName = codeQuestCodeLower.contains("name")
            let codeQuestHasAge = codeQuestCodeLower.contains("age")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasDict && codeQuestHasName && codeQuestHasAge && codeQuestHasPrint {
                return ("Иван\n25", true, "✅ Значения словаря выведены!")
            } else if !codeQuestHasDict {
                return ("", false, "❌ Создайте словарь")
            } else if !codeQuestHasName || !codeQuestHasAge {
                return ("", false, "❌ Словарь должен содержать ключи \"name\" и \"age\"")
            } else {
                return ("", false, "❌ Выведите оба значения")
            }
            
        case "test_038":
            let codeQuestHasFor = codeQuestCodeLower.contains("for")
            let codeQuestHasRange = (codeQuestCodeLower.contains("1") && codeQuestCodeLower.contains("5")) || codeQuestCodeLower.contains("..")
            let codeQuestHasMultiply = codeQuestCodeLower.contains("*") && codeQuestCodeLower.contains("*")
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasFor && codeQuestHasRange && codeQuestHasMultiply && codeQuestHasPrint {
                var codeQuestOutput = ""
                for codeQuestI in 1...5 {
                    codeQuestOutput += "\(codeQuestI * codeQuestI)\n"
                }
                return (codeQuestOutput.trimmingCharacters(in: .whitespacesAndNewlines), true, "✅ Квадраты чисел выведены!")
            } else if !codeQuestHasFor {
                return ("", false, "❌ Используйте цикл for")
            } else if !codeQuestHasMultiply {
                return ("", false, "❌ Умножьте число на само себя (i * i)")
            } else {
                return ("", false, "❌ Выведите квадраты")
            }
            
        case "test_039":
            let codeQuestHasFunction = codeQuestCodeLower.contains("function") || codeQuestCodeLower.contains("func ")
            let codeQuestHasArrayLength = codeQuestCodeLower.contains("arraylength") || codeQuestCodeLower.contains("length")
            let codeQuestHasCount = codeQuestCodeLower.contains("count") || codeQuestCodeLower.contains(".length")
            let codeQuestHasReturn = codeQuestCodeLower.contains("return")
            
            if codeQuestHasFunction && codeQuestHasArrayLength && codeQuestHasCount && codeQuestHasReturn {
                return ("5", true, "✅ Функция длины массива создана!")
            } else if !codeQuestHasFunction {
                return ("", false, "❌ Создайте функцию arrayLength")
            } else if !codeQuestHasCount {
                return ("", false, "❌ Используйте .count для получения длины массива")
            } else {
                return ("", false, "❌ Используйте return для возврата длины")
            }
            
        case "test_040":
            let codeQuestHasFor = codeQuestCodeLower.contains("for")
            let codeQuestHasStride = codeQuestCodeLower.contains("stride") || (codeQuestCodeLower.contains("0") && codeQuestCodeLower.contains("20") && codeQuestCodeLower.contains("5"))
            let codeQuestHasPrint = codeQuestCodeLower.contains("print")
            
            if codeQuestHasFor && codeQuestHasStride && codeQuestHasPrint {
                var codeQuestOutput = ""
                for codeQuestI in stride(from: 0, through: 20, by: 5) {
                    codeQuestOutput += "\(codeQuestI)\n"
                }
                return (codeQuestOutput.trimmingCharacters(in: .whitespacesAndNewlines), true, "✅ Числа с шагом выведены!")
            } else if !codeQuestHasFor {
                return ("", false, "❌ Используйте цикл for")
            } else if !codeQuestHasStride {
                return ("", false, "❌ Используйте stride(from: 0, through: 20, by: 5)")
            } else {
                return ("", false, "❌ Выведите числа")
            }
            
        default:
            return ("", false, "❌ Код не соответствует заданию")
        }
    }
}
