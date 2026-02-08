import UIKit

class CodeQuestTestVC: UIViewController {
    
    private var codeQuestTestViewModel: CodeQuestTestViewModel!
    private var codeQuestGradientLayer: CAGradientLayer!
    
    private let codeQuestProgressView = UIProgressView(progressViewStyle: .default)
    private let codeQuestQuestionCard = UIView()
    private let codeQuestQuestionNumberLabel = UILabel()
    private let codeQuestQuestionTextLabel = UILabel()
    private let codeQuestOptionsStackView = UIStackView()
    private let codeQuestCodeEditorContainer = UIView()
    private let codeQuestCodeTextView = UITextView()
    private let codeQuestOutputTextView = UITextView()
    private let codeQuestRunButton = UIButton(type: .system)
    private let codeQuestSubmitButton = UIButton(type: .system)
    private let codeQuestNextButton = UIButton(type: .system)
    private let codeQuestSkipButton = UIButton(type: .system)
    
    private var codeQuestSelectedOptionButton: UIButton?
    private var codeQuestCurrentQuestion: CodeQuestTestQuestion?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestTestViewModel = CodeQuestTestViewModel()
        codeQuestSetupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if codeQuestTestViewModel.codeQuestGetTotalQuestions() == 0 {
            codeQuestStartTest()
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "📝 Тест"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestProgressView.progressTintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestProgressView.trackTintColor = UIColor.white.withAlphaComponent(0.2)
        codeQuestProgressView.layer.cornerRadius = 4
        codeQuestProgressView.clipsToBounds = true
        codeQuestProgressView.transform = CGAffineTransform(scaleX: 1.0, y: 2.0)
        
        codeQuestQuestionCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestQuestionCard.layer.cornerRadius = 20
        codeQuestQuestionCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestQuestionCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestQuestionCard.layer.shadowRadius = 12
        codeQuestQuestionCard.layer.shadowOpacity = 0.3
        
        codeQuestQuestionNumberLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        codeQuestQuestionNumberLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestQuestionNumberLabel.textAlignment = .center
        codeQuestQuestionNumberLabel.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.15)
        codeQuestQuestionNumberLabel.layer.cornerRadius = 12
        codeQuestQuestionNumberLabel.clipsToBounds = true
        
        codeQuestQuestionTextLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        codeQuestQuestionTextLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestQuestionTextLabel.numberOfLines = 0
        codeQuestQuestionTextLabel.textAlignment = .left
        
        codeQuestOptionsStackView.axis = .vertical
        codeQuestOptionsStackView.spacing = 12
        codeQuestOptionsStackView.distribution = .fillEqually
        
        codeQuestCodeTextView.font = UIFont.monospacedSystemFont(ofSize: 15, weight: .regular)
        codeQuestCodeTextView.backgroundColor = UIColor(red: 0.05, green: 0.1, blue: 0.15, alpha: 0.9)
        codeQuestCodeTextView.textColor = UIColor(red: 0.2, green: 0.8, blue: 0.4, alpha: 1.0)
        codeQuestCodeTextView.layer.cornerRadius = 12
        codeQuestCodeTextView.layer.borderWidth = 1
        codeQuestCodeTextView.layer.borderColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.3).cgColor
        codeQuestCodeTextView.textContainerInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        
        codeQuestOutputTextView.font = UIFont.monospacedSystemFont(ofSize: 13, weight: .regular)
        codeQuestOutputTextView.backgroundColor = UIColor(red: 0.05, green: 0.1, blue: 0.15, alpha: 0.95)
        codeQuestOutputTextView.textColor = UIColor(red: 0.4, green: 0.9, blue: 0.5, alpha: 1.0)
        codeQuestOutputTextView.isEditable = false
        codeQuestOutputTextView.layer.cornerRadius = 12
        codeQuestOutputTextView.layer.borderWidth = 1
        codeQuestOutputTextView.layer.borderColor = UIColor.green.withAlphaComponent(0.3).cgColor
        codeQuestOutputTextView.textContainerInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        
        codeQuestRunButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestRunButton.setTitle("▶️ Запустить код", for: .normal)
        codeQuestRunButton.setTitleColor(.white, for: .normal)
        codeQuestRunButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestRunButton.layer.cornerRadius = 12
        codeQuestRunButton.layer.shadowColor = UIColor.black.cgColor
        codeQuestRunButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        codeQuestRunButton.layer.shadowRadius = 4
        codeQuestRunButton.layer.shadowOpacity = 0.3
        codeQuestRunButton.addTarget(self, action: #selector(codeQuestRunButtonTapped), for: .touchUpInside)
        
        codeQuestSubmitButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestSubmitButton.setTitle("✅ Ответить", for: .normal)
        codeQuestSubmitButton.setTitleColor(.white, for: .normal)
        codeQuestSubmitButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestSubmitButton.layer.cornerRadius = 16
        codeQuestSubmitButton.layer.shadowColor = UIColor.black.cgColor
        codeQuestSubmitButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestSubmitButton.layer.shadowRadius = 8
        codeQuestSubmitButton.layer.shadowOpacity = 0.3
        codeQuestSubmitButton.addTarget(self, action: #selector(codeQuestSubmitButtonTapped), for: .touchUpInside)
        codeQuestSubmitButton.isEnabled = false
        codeQuestSubmitButton.alpha = 0.5
        
        codeQuestNextButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestSuccessColor
        codeQuestNextButton.setTitle("➡️ Следующий вопрос", for: .normal)
        codeQuestNextButton.setTitleColor(.white, for: .normal)
        codeQuestNextButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestNextButton.layer.cornerRadius = 16
        codeQuestNextButton.layer.shadowColor = UIColor.black.cgColor
        codeQuestNextButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestNextButton.layer.shadowRadius = 8
        codeQuestNextButton.layer.shadowOpacity = 0.3
        codeQuestNextButton.addTarget(self, action: #selector(codeQuestNextButtonTapped), for: .touchUpInside)
        codeQuestNextButton.isHidden = true
        
        codeQuestSkipButton.backgroundColor = UIColor.orange.withAlphaComponent(0.8)
        codeQuestSkipButton.setTitle("⏭️ Пропустить вопрос", for: .normal)
        codeQuestSkipButton.setTitleColor(.white, for: .normal)
        codeQuestSkipButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        codeQuestSkipButton.layer.cornerRadius = 12
        codeQuestSkipButton.layer.shadowColor = UIColor.black.cgColor
        codeQuestSkipButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        codeQuestSkipButton.layer.shadowRadius = 4
        codeQuestSkipButton.layer.shadowOpacity = 0.3
        codeQuestSkipButton.addTarget(self, action: #selector(codeQuestSkipButtonTapped), for: .touchUpInside)
        
        codeQuestCodeEditorContainer.isHidden = true
        
        [codeQuestProgressView, codeQuestQuestionCard, codeQuestOptionsStackView, codeQuestCodeEditorContainer, codeQuestSubmitButton, codeQuestNextButton, codeQuestSkipButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        
        codeQuestQuestionCard.addSubview(codeQuestQuestionNumberLabel)
        codeQuestQuestionCard.addSubview(codeQuestQuestionTextLabel)
        codeQuestQuestionNumberLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestQuestionTextLabel.translatesAutoresizingMaskIntoConstraints = false
        
        codeQuestCodeEditorContainer.addSubview(codeQuestCodeTextView)
        codeQuestCodeEditorContainer.addSubview(codeQuestOutputTextView)
        codeQuestCodeEditorContainer.addSubview(codeQuestRunButton)
        codeQuestCodeTextView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestOutputTextView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestRunButton.translatesAutoresizingMaskIntoConstraints = false
        
        codeQuestSubmitButton.isHidden = false
        
        NSLayoutConstraint.activate([
            codeQuestProgressView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            codeQuestProgressView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            codeQuestProgressView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            codeQuestProgressView.heightAnchor.constraint(equalToConstant: 4),
            
            codeQuestQuestionCard.topAnchor.constraint(equalTo: codeQuestProgressView.bottomAnchor, constant: 24),
            codeQuestQuestionCard.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestQuestionCard.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestQuestionNumberLabel.topAnchor.constraint(equalTo: codeQuestQuestionCard.topAnchor, constant: 16),
            codeQuestQuestionNumberLabel.leadingAnchor.constraint(equalTo: codeQuestQuestionCard.leadingAnchor, constant: 16),
            codeQuestQuestionNumberLabel.trailingAnchor.constraint(equalTo: codeQuestQuestionCard.trailingAnchor, constant: -16),
            codeQuestQuestionNumberLabel.heightAnchor.constraint(equalToConstant: 32),
            
            codeQuestQuestionTextLabel.topAnchor.constraint(equalTo: codeQuestQuestionNumberLabel.bottomAnchor, constant: 16),
            codeQuestQuestionTextLabel.leadingAnchor.constraint(equalTo: codeQuestQuestionCard.leadingAnchor, constant: 20),
            codeQuestQuestionTextLabel.trailingAnchor.constraint(equalTo: codeQuestQuestionCard.trailingAnchor, constant: -20),
            codeQuestQuestionTextLabel.bottomAnchor.constraint(equalTo: codeQuestQuestionCard.bottomAnchor, constant: -20),
            
            codeQuestOptionsStackView.topAnchor.constraint(equalTo: codeQuestQuestionCard.bottomAnchor, constant: 24),
            codeQuestOptionsStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestOptionsStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            codeQuestOptionsStackView.heightAnchor.constraint(equalToConstant: 300),
            
            codeQuestCodeEditorContainer.topAnchor.constraint(equalTo: codeQuestQuestionCard.bottomAnchor, constant: 24),
            codeQuestCodeEditorContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestCodeEditorContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestCodeTextView.topAnchor.constraint(equalTo: codeQuestCodeEditorContainer.topAnchor),
            codeQuestCodeTextView.leadingAnchor.constraint(equalTo: codeQuestCodeEditorContainer.leadingAnchor),
            codeQuestCodeTextView.trailingAnchor.constraint(equalTo: codeQuestCodeEditorContainer.trailingAnchor),
            codeQuestCodeTextView.heightAnchor.constraint(equalToConstant: 120),
            
            codeQuestRunButton.topAnchor.constraint(equalTo: codeQuestCodeTextView.bottomAnchor, constant: 12),
            codeQuestRunButton.leadingAnchor.constraint(equalTo: codeQuestCodeEditorContainer.leadingAnchor),
            codeQuestRunButton.trailingAnchor.constraint(equalTo: codeQuestCodeEditorContainer.trailingAnchor),
            
            codeQuestOutputTextView.topAnchor.constraint(equalTo: codeQuestRunButton.bottomAnchor, constant: 12),
            codeQuestOutputTextView.leadingAnchor.constraint(equalTo: codeQuestCodeEditorContainer.leadingAnchor),
            codeQuestOutputTextView.trailingAnchor.constraint(equalTo: codeQuestCodeEditorContainer.trailingAnchor),
            codeQuestOutputTextView.heightAnchor.constraint(equalToConstant: 80),
            codeQuestOutputTextView.bottomAnchor.constraint(equalTo: codeQuestCodeEditorContainer.bottomAnchor),
            
            codeQuestSubmitButton.topAnchor.constraint(greaterThanOrEqualTo: codeQuestOptionsStackView.bottomAnchor, constant: 24),
            codeQuestSubmitButton.topAnchor.constraint(greaterThanOrEqualTo: codeQuestCodeEditorContainer.bottomAnchor, constant: 24),
            codeQuestSubmitButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestSubmitButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            codeQuestSubmitButton.heightAnchor.constraint(equalToConstant: 50),
            
            codeQuestNextButton.topAnchor.constraint(equalTo: codeQuestSubmitButton.topAnchor),
            codeQuestNextButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestNextButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            codeQuestNextButton.heightAnchor.constraint(equalToConstant: 50),
            
            codeQuestSkipButton.topAnchor.constraint(equalTo: codeQuestSubmitButton.bottomAnchor, constant: 12),
            codeQuestSkipButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestSkipButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            codeQuestSkipButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    private func codeQuestStartTest() {
        codeQuestTestViewModel.codeQuestGenerateTest()
        codeQuestShowCurrentQuestion()
    }
    
    func codeQuestStartNewTest() {
        if codeQuestTestViewModel == nil {
            codeQuestTestViewModel = CodeQuestTestViewModel()
        }
        codeQuestTestViewModel.codeQuestGenerateTest()
        
        if isViewLoaded {
            codeQuestShowCurrentQuestion()
        } else {
            DispatchQueue.main.async { [weak self] in
                self?.codeQuestShowCurrentQuestion()
            }
        }
    }
    
    private func codeQuestShowCurrentQuestion() {
        guard let codeQuestQuestion = codeQuestTestViewModel.codeQuestGetCurrentQuestion() else {
            codeQuestShowResults()
            return
        }
        
        codeQuestCurrentQuestion = codeQuestQuestion
        
        let codeQuestQuestionNumber = codeQuestTestViewModel.codeQuestGetCurrentQuestionNumber()
        let codeQuestTotalQuestions = codeQuestTestViewModel.codeQuestGetTotalQuestions()
        let codeQuestProgress = Float(codeQuestQuestionNumber) / Float(codeQuestTotalQuestions)
        codeQuestProgressView.setProgress(codeQuestProgress, animated: true)
        codeQuestQuestionNumberLabel.text = "Вопрос \(codeQuestQuestionNumber) из \(codeQuestTotalQuestions)"
        codeQuestQuestionTextLabel.text = codeQuestQuestion.codeQuestTestQuestionText
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyReadableLabelStyle(
            to: codeQuestQuestionTextLabel,
            font: UIFont.systemFont(ofSize: 22, weight: .bold),
            color: CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary,
            lineSpacing: 3
        )
        
        codeQuestSubmitButton.isEnabled = false
        codeQuestSubmitButton.alpha = 0.5
        codeQuestSubmitButton.isHidden = false
        codeQuestNextButton.isHidden = true
        codeQuestSelectedOptionButton = nil
        
        for codeQuestButton in codeQuestOptionsStackView.arrangedSubviews.compactMap({ $0 as? UIButton }) {
            codeQuestButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
            codeQuestButton.layer.borderColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.3).cgColor
            codeQuestButton.layer.borderWidth = 2.5
        }
        
        if codeQuestQuestion.codeQuestTestQuestionType == .codeQuestMultipleChoice {
            codeQuestOptionsStackView.isHidden = false
            codeQuestCodeEditorContainer.isHidden = true
            codeQuestSetupOptions(codeQuestQuestion.codeQuestTestQuestionOptions)
        } else {
            codeQuestOptionsStackView.isHidden = true
            codeQuestCodeEditorContainer.isHidden = false
            codeQuestCodeTextView.text = ""
            codeQuestOutputTextView.text = ""
            codeQuestSubmitButton.isEnabled = false
            codeQuestSubmitButton.alpha = 0.5
        }
    }
    
    private func codeQuestSetupOptions(_ options: [String]) {
        codeQuestOptionsStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        for (index, codeQuestOption) in options.enumerated() {
            let codeQuestButton = UIButton(type: .system)
            let codeQuestOptionLabel = "\(index + 1). \(codeQuestOption)"
            codeQuestButton.setTitle(codeQuestOptionLabel, for: .normal)
            codeQuestButton.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
            codeQuestButton.titleLabel?.numberOfLines = 0
            codeQuestButton.titleLabel?.textAlignment = .left
            codeQuestButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
            codeQuestButton.setTitleColor(CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary, for: .normal)
            codeQuestButton.layer.cornerRadius = 16
            codeQuestButton.layer.borderWidth = 2.5
            codeQuestButton.layer.borderColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.3).cgColor
            codeQuestButton.contentEdgeInsets = UIEdgeInsets(top: 18, left: 20, bottom: 18, right: 20)
            codeQuestButton.contentHorizontalAlignment = .left
            codeQuestButton.addTarget(self, action: #selector(codeQuestOptionSelected(_:)), for: .touchUpInside)
            codeQuestOptionsStackView.addArrangedSubview(codeQuestButton)
        }
    }
    
    @objc private func codeQuestOptionSelected(_ sender: UIButton) {
        codeQuestSelectedOptionButton?.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestSelectedOptionButton?.layer.borderColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.3).cgColor
        codeQuestSelectedOptionButton?.layer.borderWidth = 2.5
        codeQuestSelectedOptionButton = sender
        sender.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.25)
        sender.layer.borderColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.cgColor
        sender.layer.borderWidth = 3
        codeQuestSubmitButton.isEnabled = true
        codeQuestSubmitButton.alpha = 1.0
    }
    
    @objc private func codeQuestRunButtonTapped() {
        guard let codeQuestQuestion = codeQuestCurrentQuestion,
              codeQuestQuestion.codeQuestTestQuestionType == .codeQuestCodeInput else { return }
        
        let codeQuestCode = codeQuestCodeTextView.text ?? ""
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
        
        let codeQuestResult = codeQuestValidator.codeQuestValidateCode(codeQuestCode, for: codeQuestDummyMission)
        codeQuestOutputTextView.text = codeQuestResult.message + "\n\nВывод:\n" + codeQuestResult.output
        
        if codeQuestResult.isCorrect {
            codeQuestSubmitButton.isEnabled = true
            codeQuestSubmitButton.alpha = 1.0
        }
    }
    
    @objc private func codeQuestSubmitButtonTapped() {
        guard let codeQuestQuestion = codeQuestCurrentQuestion else { return }
        
        var codeQuestAnswer = ""
        if codeQuestQuestion.codeQuestTestQuestionType == .codeQuestMultipleChoice {
            let codeQuestButtonText = codeQuestSelectedOptionButton?.titleLabel?.text ?? ""
            if let codeQuestDotIndex = codeQuestButtonText.firstIndex(of: ".") {
                let codeQuestAnswerText = String(codeQuestButtonText[codeQuestButtonText.index(after: codeQuestDotIndex)...]).trimmingCharacters(in: .whitespaces)
                codeQuestAnswer = codeQuestAnswerText
            } else {
                codeQuestAnswer = codeQuestButtonText
            }
        } else {
            codeQuestAnswer = codeQuestCodeTextView.text ?? ""
        }
        
        codeQuestTestViewModel.codeQuestSubmitAnswer(codeQuestAnswer)
        
        let codeQuestIsCorrect: Bool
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
            let codeQuestResult = codeQuestValidator.codeQuestValidateCode(codeQuestAnswer, for: codeQuestDummyMission)
            codeQuestIsCorrect = codeQuestResult.isCorrect
        } else {
            codeQuestIsCorrect = codeQuestAnswer == codeQuestQuestion.codeQuestTestQuestionCorrectAnswer
        }
        
        var codeQuestMessage = ""
        if codeQuestIsCorrect {
            codeQuestMessage = "✅ Правильно!"
        } else {
            if codeQuestQuestion.codeQuestTestQuestionType == .codeQuestCodeInput {
                codeQuestMessage = "❌ Неправильно. Попробуйте ещё раз."
            } else {
                codeQuestMessage = "❌ Неправильно. Правильный ответ: \(codeQuestQuestion.codeQuestTestQuestionCorrectAnswer)"
            }
        }
        
        if codeQuestQuestion.codeQuestTestQuestionType == .codeQuestMultipleChoice {
            for codeQuestButton in codeQuestOptionsStackView.arrangedSubviews.compactMap({ $0 as? UIButton }) {
                let codeQuestButtonText = codeQuestButton.titleLabel?.text ?? ""
                let codeQuestCorrectAnswer = codeQuestQuestion.codeQuestTestQuestionCorrectAnswer
                let codeQuestButtonTextWithoutNumber = codeQuestButtonText.components(separatedBy: ". ").dropFirst().joined(separator: ". ")
                
                if codeQuestButtonTextWithoutNumber == codeQuestCorrectAnswer || codeQuestButtonText.contains(codeQuestCorrectAnswer) {
                    codeQuestButton.backgroundColor = UIColor(red: 0.2, green: 0.8, blue: 0.4, alpha: 0.3)
                    codeQuestButton.layer.borderColor = UIColor(red: 0.2, green: 0.8, blue: 0.4, alpha: 1.0).cgColor
                    codeQuestButton.layer.borderWidth = 3
                    codeQuestButton.setTitleColor(UIColor(red: 0.2, green: 0.8, blue: 0.4, alpha: 1.0), for: .normal)
                } else if codeQuestButton == codeQuestSelectedOptionButton && !codeQuestIsCorrect {
                    codeQuestButton.backgroundColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 0.3)
                    codeQuestButton.layer.borderColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0).cgColor
                    codeQuestButton.layer.borderWidth = 3
                    codeQuestButton.setTitleColor(UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0), for: .normal)
                }
            }
        }
        
        let codeQuestAlert = UIAlertController(title: codeQuestIsCorrect ? "Верно!" : "Неверно", message: codeQuestMessage, preferredStyle: .alert)
        codeQuestAlert.addAction(UIAlertAction(title: "ОК", style: .default) { [weak self] _ in
            self?.codeQuestNextButton.isHidden = false
            self?.codeQuestSubmitButton.isHidden = true
        })
        present(codeQuestAlert, animated: true)
    }
    
    @objc private func codeQuestSkipButtonTapped() {
        codeQuestTestViewModel.codeQuestSkipQuestion()
        
        if codeQuestTestViewModel.codeQuestIsTestComplete() {
            codeQuestShowResults()
        } else {
            codeQuestShowCurrentQuestion()
        }
    }
    
    @objc private func codeQuestNextButtonTapped() {
        codeQuestTestViewModel.codeQuestMoveToNextQuestion()
        
        if codeQuestTestViewModel.codeQuestIsTestComplete() {
            codeQuestShowResults()
        } else {
            codeQuestShowCurrentQuestion()
            codeQuestSubmitButton.isHidden = false
        }
    }
    
    private func codeQuestShowResults() {
        let codeQuestResults = codeQuestTestViewModel.codeQuestGetResults()
        let codeQuestIncorrectQuestions = codeQuestTestViewModel.codeQuestGetIncorrectQuestions()
        let codeQuestSkippedQuestions = codeQuestTestViewModel.codeQuestGetSkippedQuestions()
        
        let codeQuestResultsVC = CodeQuestTestResultsVC()
        codeQuestResultsVC.codeQuestCorrectAnswers = codeQuestResults.correct
        codeQuestResultsVC.codeQuestIncorrectAnswers = codeQuestResults.incorrect
        codeQuestResultsVC.codeQuestExperiencePoints = codeQuestResults.experience
        codeQuestResultsVC.codeQuestCoins = codeQuestResults.coins
        codeQuestResultsVC.codeQuestIncorrectQuestions = codeQuestIncorrectQuestions
        codeQuestResultsVC.codeQuestSkippedQuestions = codeQuestSkippedQuestions
        
        var codeQuestUserProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        codeQuestUserProgress.codeQuestUserTotalExperiencePoints += codeQuestResults.experience
        codeQuestUserProgress.codeQuestUserTotalCodePoints += codeQuestResults.coins
        CodeQuestStorageManager.codeQuestShared.codeQuestSaveUserProgress(codeQuestUserProgress)
        
        navigationController?.pushViewController(codeQuestResultsVC, animated: true)
    }
}
