import UIKit

class CodeQuestCodeEditorVC: UIViewController {
    
    var codeQuestMission: CodeQuestMission?
    private var codeQuestGradientLayer: CAGradientLayer!
    private var codeQuestScrollView: UIScrollView!
    private var codeQuestContentView: UIView!
    private var codeQuestCodeTextView: UITextView!
    private var codeQuestRunButton: UIButton!
    private var codeQuestOutputLabel: UILabel!
    private var codeQuestOutputContainer: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestSetupUI()
        codeQuestSetupEditor()
        codeQuestUpdateUI()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "💻 Редактор кода"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        let codeQuestCloseButton = UIBarButtonItem(barButtonSystemItem: .close, target: self, action: #selector(codeQuestCloseTapped))
        navigationItem.rightBarButtonItem = codeQuestCloseButton
    }
    
    private func codeQuestSetupEditor() {
        codeQuestScrollView = UIScrollView()
        codeQuestScrollView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestScrollView.backgroundColor = .clear
        view.addSubview(codeQuestScrollView)
        
        codeQuestContentView = UIView()
        codeQuestContentView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.backgroundColor = .clear
        codeQuestScrollView.addSubview(codeQuestContentView)
        
        let codeQuestTaskLabel = UILabel()
        codeQuestTaskLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestTaskLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTaskLabel.numberOfLines = 0
        
        let codeQuestHintLabel = UILabel()
        codeQuestHintLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        codeQuestHintLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestHintLabel.numberOfLines = 0
        codeQuestHintLabel.text = "💡 Подсказка: Напишите код в редакторе и нажмите «Запустить код» для проверки"
        
        codeQuestCodeTextView = UITextView()
        codeQuestCodeTextView.font = UIFont.monospacedSystemFont(ofSize: 16, weight: .regular)
        codeQuestCodeTextView.textColor = UIColor(red: 0.2, green: 0.8, blue: 0.4, alpha: 1.0)
        codeQuestCodeTextView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        codeQuestCodeTextView.layer.cornerRadius = 8
        codeQuestCodeTextView.layer.borderColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.3).cgColor
        codeQuestCodeTextView.layer.borderWidth = 1
        codeQuestCodeTextView.text = ""
        codeQuestCodeTextView.keyboardDismissMode = .interactive
        codeQuestCodeTextView.autocapitalizationType = .none
        codeQuestCodeTextView.autocorrectionType = .no
        
        codeQuestOutputContainer = UIView()
        codeQuestOutputContainer.backgroundColor = UIColor.black.withAlphaComponent(0.8)
        codeQuestOutputContainer.layer.cornerRadius = 8
        codeQuestOutputContainer.layer.borderColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.3).cgColor
        codeQuestOutputContainer.layer.borderWidth = 1
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyCardStyle(to: codeQuestOutputContainer)
        
        let codeQuestOutputTitleLabel = UILabel()
        codeQuestOutputTitleLabel.text = "📺 Вывод:"
        codeQuestOutputTitleLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        codeQuestOutputTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestOutputLabel = UILabel()
        codeQuestOutputLabel.font = UIFont.monospacedSystemFont(ofSize: 14, weight: .regular)
        codeQuestOutputLabel.textColor = .white
        codeQuestOutputLabel.numberOfLines = 0
        codeQuestOutputLabel.text = "Ожидание выполнения..."
        
        codeQuestRunButton = UIButton(type: .system)
        codeQuestRunButton.setTitle("▶️ Запустить код", for: .normal)
        codeQuestRunButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestSuccessColor
        codeQuestRunButton.setTitleColor(.white, for: .normal)
        codeQuestRunButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyButtonStyle(to: codeQuestRunButton)
        codeQuestRunButton.addTarget(self, action: #selector(codeQuestRunCode), for: .touchUpInside)
        
        let codeQuestCompleteButton = UIButton(type: .system)
        codeQuestCompleteButton.setTitle("✅ Завершить миссию", for: .normal)
        codeQuestCompleteButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestPrimaryColor
        codeQuestCompleteButton.setTitleColor(.white, for: .normal)
        codeQuestCompleteButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyButtonStyle(to: codeQuestCompleteButton)
        codeQuestCompleteButton.addTarget(self, action: #selector(codeQuestCompleteMission), for: .touchUpInside)
        codeQuestCompleteButton.isEnabled = false
        codeQuestCompleteButton.alpha = 0.6
        
        [codeQuestTaskLabel, codeQuestHintLabel, codeQuestCodeTextView, codeQuestOutputContainer, codeQuestRunButton, codeQuestCompleteButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestContentView.addSubview($0)
        }
        
        [codeQuestOutputTitleLabel, codeQuestOutputLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestOutputContainer.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestScrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            codeQuestScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestScrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            codeQuestContentView.topAnchor.constraint(equalTo: codeQuestScrollView.topAnchor),
            codeQuestContentView.leadingAnchor.constraint(equalTo: codeQuestScrollView.leadingAnchor),
            codeQuestContentView.trailingAnchor.constraint(equalTo: codeQuestScrollView.trailingAnchor),
            codeQuestContentView.bottomAnchor.constraint(equalTo: codeQuestScrollView.bottomAnchor),
            codeQuestContentView.widthAnchor.constraint(equalTo: codeQuestScrollView.widthAnchor),
            
            codeQuestTaskLabel.topAnchor.constraint(equalTo: codeQuestContentView.topAnchor, constant: 20),
            codeQuestTaskLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestTaskLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestHintLabel.topAnchor.constraint(equalTo: codeQuestTaskLabel.bottomAnchor, constant: 8),
            codeQuestHintLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestHintLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestCodeTextView.topAnchor.constraint(equalTo: codeQuestHintLabel.bottomAnchor, constant: 16),
            codeQuestCodeTextView.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestCodeTextView.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            codeQuestCodeTextView.heightAnchor.constraint(equalToConstant: 250),
            
            codeQuestRunButton.topAnchor.constraint(equalTo: codeQuestCodeTextView.bottomAnchor, constant: 16),
            codeQuestRunButton.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestRunButton.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            codeQuestRunButton.heightAnchor.constraint(equalToConstant: 50),
            
            codeQuestOutputContainer.topAnchor.constraint(equalTo: codeQuestRunButton.bottomAnchor, constant: 16),
            codeQuestOutputContainer.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestOutputContainer.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestOutputTitleLabel.topAnchor.constraint(equalTo: codeQuestOutputContainer.topAnchor, constant: 12),
            codeQuestOutputTitleLabel.leadingAnchor.constraint(equalTo: codeQuestOutputContainer.leadingAnchor, constant: 12),
            codeQuestOutputTitleLabel.trailingAnchor.constraint(equalTo: codeQuestOutputContainer.trailingAnchor, constant: -12),
            
            codeQuestOutputLabel.topAnchor.constraint(equalTo: codeQuestOutputTitleLabel.bottomAnchor, constant: 8),
            codeQuestOutputLabel.leadingAnchor.constraint(equalTo: codeQuestOutputContainer.leadingAnchor, constant: 12),
            codeQuestOutputLabel.trailingAnchor.constraint(equalTo: codeQuestOutputContainer.trailingAnchor, constant: -12),
            codeQuestOutputLabel.bottomAnchor.constraint(equalTo: codeQuestOutputContainer.bottomAnchor, constant: -12),
            
            codeQuestCompleteButton.topAnchor.constraint(equalTo: codeQuestOutputContainer.bottomAnchor, constant: 20),
            codeQuestCompleteButton.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestCompleteButton.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            codeQuestCompleteButton.heightAnchor.constraint(equalToConstant: 50),
            codeQuestCompleteButton.bottomAnchor.constraint(equalTo: codeQuestContentView.bottomAnchor, constant: -20)
        ])
        
        codeQuestTaskLabel.tag = 100
        codeQuestCompleteButton.tag = 200
    }
    
    private func codeQuestUpdateUI() {
        guard let codeQuestMission = codeQuestMission else { return }
        
        if let codeQuestTaskLabel = codeQuestContentView.viewWithTag(100) as? UILabel {
            codeQuestTaskLabel.text = "📝 Задача: \(codeQuestMission.codeQuestMissionTask)"
        }
        
        codeQuestCodeTextView.text = codeQuestGetInitialCode(for: codeQuestMission)
    }
    
    private func codeQuestGetInitialCode(for codeQuestMission: CodeQuestMission) -> String {
        switch codeQuestMission.codeQuestMissionId {
        case "mission_001":
            return "// Пример: print(\"Привет, CodeQuest\")\n// Напишите свой код ниже:\n\n"
        case "mission_002":
            return "// Пример: var name: String = \"Иван\"\n// Пример: print(name)\n// Напишите свой код ниже:\n\n"
        case "mission_003":
            return "// Пример: if number % 2 == 0 { print(\"Чётное\") } else { print(\"Нечётное\") }\n// Напишите свой код ниже:\n\n"
        case "mission_010":
            return "// Пример: for i in 1...10 { print(i) }\n// Напишите свой код ниже:\n\n"
        case "mission_011":
            return "// Пример: func greet(name: String) { print(\"Привет, \\(name)!\") }\n// Напишите свой код ниже:\n\n"
        case "mission_012":
            return "// Пример: func factorial(n: Int) -> Int { if n <= 1 { return 1 }; return n * factorial(n: n - 1) }\n// Напишите свой код ниже:\n\n"
        case "mission_020":
            return "// Пример: let numbers = [1, 2, 3, 4, 5]\n// Пример: let sum = numbers.reduce(0, +)\n// Напишите свой код ниже:\n\n"
        case "mission_021":
            return "// Пример: let dictionary = [\"ключ\": \"значение\"]\n// Пример: print(dictionary[\"ключ\"] ?? \"не найдено\")\n// Напишите свой код ниже:\n\n"
        case "mission_022":
            return "// Пример: struct Queue<T> { mutating func enqueue(_ item: T) { ... } }\n// Напишите свой код ниже:\n\n"
        case "mission_030":
            return "// Пример: for i in 0..<array.count { for j in 0..<array.count-i-1 { if array[j] > array[j+1] { swap } } }\n// Напишите свой код ниже:\n\n"
        case "mission_031":
            return "// Пример: func dfs(graph: Graph, start: Node) { visited.add(start); for neighbor in graph.neighbors(start) { if !visited.contains(neighbor) { dfs(graph, neighbor) } } }\n// Напишите свой код ниже:\n\n"
        case "mission_032":
            return "// Пример: Алгоритм Дейкстры для поиска кратчайшего пути в графе\n// Напишите свой код ниже:\n\n"
        case "mission_040":
            return "// Пример: async func loadData() async { let data = await fetchData(); return data }\n// Напишите свой код ниже:\n\n"
        case "mission_041":
            return "// Пример: Распарсить строку \"2+3*4\" и вычислить результат с учётом приоритета операций\n// Напишите свой код ниже:\n\n"
        case "mission_042":
            return "// Пример: class Perceptron { var weights: [Double]; var bias: Double; func predict(input: [Double]) -> Double { ... } }\n// Напишите свой код ниже:\n\n"
        default:
            return "// Введите ваш код здесь\n\n"
        }
    }
    
    @objc private func codeQuestRunCode() {
        guard let codeQuestCode = codeQuestCodeTextView.text,
              let codeQuestMission = codeQuestMission else { return }
        
        view.endEditing(true)
        
        let codeQuestValidator = CodeQuestCodeValidator.codeQuestShared
        let codeQuestResult = codeQuestValidator.codeQuestValidateCode(codeQuestCode, for: codeQuestMission)
        
        if codeQuestResult.output.isEmpty {
            codeQuestOutputLabel.text = codeQuestResult.message
            codeQuestOutputLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestErrorColor
        } else {
            codeQuestOutputLabel.text = "\(codeQuestResult.message)\n\n📺 Вывод:\n\(codeQuestResult.output)"
            codeQuestOutputLabel.textColor = .white
        }
        
        if codeQuestResult.isCorrect {
            if let codeQuestCompleteButton = codeQuestContentView.viewWithTag(200) as? UIButton {
                codeQuestCompleteButton.isEnabled = true
                codeQuestCompleteButton.alpha = 1.0
                
                UIView.animate(withDuration: 0.3) {
                    codeQuestCompleteButton.transform = CGAffineTransform(scaleX: 1.05, y: 1.05)
                } completion: { _ in
                    UIView.animate(withDuration: 0.3) {
                        codeQuestCompleteButton.transform = .identity
                    }
                }
            }
        } else {
            if let codeQuestCompleteButton = codeQuestContentView.viewWithTag(200) as? UIButton {
                codeQuestCompleteButton.isEnabled = false
                codeQuestCompleteButton.alpha = 0.6
            }
        }
    }
    
    @objc private func codeQuestCompleteMission() {
        guard let codeQuestMission = codeQuestMission else { return }
        
        let codeQuestCompletionHandler = CodeQuestMissionCompletionHandler.codeQuestShared
        codeQuestCompletionHandler.codeQuestCompleteMission(codeQuestMission)
        
        let codeQuestAlert = UIAlertController(
            title: "🎉 Миссия завершена!",
            message: "Вы получили \(codeQuestMission.codeQuestMissionReward.codeQuestRewardExperiencePoints) XP\(codeQuestMission.codeQuestMissionReward.codeQuestRewardCodePoints > 0 ? " и \(codeQuestMission.codeQuestMissionReward.codeQuestRewardCodePoints) CP" : "")",
            preferredStyle: .alert
        )
        codeQuestAlert.addAction(UIAlertAction(title: "Отлично!", style: .default) { _ in
            self.navigationController?.dismiss(animated: true)
        })
        present(codeQuestAlert, animated: true)
    }
    
    @objc private func codeQuestCloseTapped() {
        dismiss(animated: true)
    }
    
}
