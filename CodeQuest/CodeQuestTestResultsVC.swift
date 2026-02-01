import UIKit

class CodeQuestTestResultsVC: UIViewController {
    
    var codeQuestCorrectAnswers: Int = 0
    var codeQuestIncorrectAnswers: Int = 0
    var codeQuestExperiencePoints: Int = 0
    var codeQuestCoins: Int = 0
    var codeQuestIncorrectQuestions: [CodeQuestQuestionResult] = []
    var codeQuestSkippedQuestions: [CodeQuestQuestionResult] = []
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private let codeQuestScrollView = UIScrollView()
    private let codeQuestContentView = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestSetupUI()
        codeQuestUpdateUI()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "🎉 Результаты"
        navigationItem.hidesBackButton = true
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestScrollView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(codeQuestScrollView)
        codeQuestScrollView.addSubview(codeQuestContentView)
        
        NSLayoutConstraint.activate([
            codeQuestScrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            codeQuestScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestScrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            codeQuestContentView.topAnchor.constraint(equalTo: codeQuestScrollView.topAnchor),
            codeQuestContentView.leadingAnchor.constraint(equalTo: codeQuestScrollView.leadingAnchor),
            codeQuestContentView.trailingAnchor.constraint(equalTo: codeQuestScrollView.trailingAnchor),
            codeQuestContentView.bottomAnchor.constraint(equalTo: codeQuestScrollView.bottomAnchor),
            codeQuestContentView.widthAnchor.constraint(equalTo: codeQuestScrollView.widthAnchor)
        ])
    }
    
    private func codeQuestUpdateUI() {
        codeQuestContentView.subviews.forEach { $0.removeFromSuperview() }
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = "Тест завершён!"
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.textAlignment = .center
        codeQuestTitleLabel.numberOfLines = 0
        
        let codeQuestEmojiLabel = UILabel()
        let codeQuestTotal = codeQuestCorrectAnswers + codeQuestIncorrectAnswers
        let codeQuestPercentage = codeQuestTotal > 0 ? codeQuestCorrectAnswers * 100 / codeQuestTotal : 0
        if codeQuestPercentage >= 90 {
            codeQuestEmojiLabel.text = "🏆"
        } else if codeQuestPercentage >= 70 {
            codeQuestEmojiLabel.text = "⭐"
        } else if codeQuestPercentage >= 50 {
            codeQuestEmojiLabel.text = "👍"
        } else {
            codeQuestEmojiLabel.text = "📚"
        }
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 80)
        codeQuestEmojiLabel.textAlignment = .center
        
        let codeQuestResultsCard = UIView()
        codeQuestResultsCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestResultsCard.layer.cornerRadius = 16
        codeQuestResultsCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestResultsCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestResultsCard.layer.shadowRadius = 8
        codeQuestResultsCard.layer.shadowOpacity = 0.3
        
        let codeQuestCorrectLabel = UILabel()
        codeQuestCorrectLabel.text = "✅ Правильных ответов: \(codeQuestCorrectAnswers)"
        codeQuestCorrectLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        codeQuestCorrectLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestSuccessColor
        codeQuestCorrectLabel.numberOfLines = 0
        
        let codeQuestIncorrectLabel = UILabel()
        codeQuestIncorrectLabel.text = "❌ Неправильных ответов: \(codeQuestIncorrectAnswers)"
        codeQuestIncorrectLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        codeQuestIncorrectLabel.textColor = .red
        codeQuestIncorrectLabel.numberOfLines = 0
        
        let codeQuestExperienceLabel = UILabel()
        codeQuestExperienceLabel.text = "⭐ Опыт: +\(codeQuestExperiencePoints) XP"
        codeQuestExperienceLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        codeQuestExperienceLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestExperienceLabel.numberOfLines = 0
        
        let codeQuestCoinsLabel = UILabel()
        codeQuestCoinsLabel.text = "💰 Монеты: +\(codeQuestCoins) CP"
        codeQuestCoinsLabel.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        codeQuestCoinsLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestSuccessColor
        codeQuestCoinsLabel.numberOfLines = 0
        
        let codeQuestNewQuizButton = UIButton(type: .system)
        codeQuestNewQuizButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestNewQuizButton.setTitle("🔄 Начать новый квиз", for: .normal)
        codeQuestNewQuizButton.setTitleColor(.white, for: .normal)
        codeQuestNewQuizButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestNewQuizButton.layer.cornerRadius = 16
        codeQuestNewQuizButton.layer.shadowColor = UIColor.black.cgColor
        codeQuestNewQuizButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestNewQuizButton.layer.shadowRadius = 8
        codeQuestNewQuizButton.layer.shadowOpacity = 0.3
        codeQuestNewQuizButton.addTarget(self, action: #selector(codeQuestNewQuizButtonTapped), for: .touchUpInside)
        
        let codeQuestFinishButton = UIButton(type: .system)
        codeQuestFinishButton.backgroundColor = UIColor.gray.withAlphaComponent(0.6)
        codeQuestFinishButton.setTitle("Завершить", for: .normal)
        codeQuestFinishButton.setTitleColor(.white, for: .normal)
        codeQuestFinishButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        codeQuestFinishButton.layer.cornerRadius = 16
        codeQuestFinishButton.layer.shadowColor = UIColor.black.cgColor
        codeQuestFinishButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        codeQuestFinishButton.layer.shadowRadius = 4
        codeQuestFinishButton.layer.shadowOpacity = 0.2
        codeQuestFinishButton.addTarget(self, action: #selector(codeQuestFinishButtonTapped), for: .touchUpInside)
        
        [codeQuestTitleLabel, codeQuestEmojiLabel, codeQuestResultsCard, codeQuestNewQuizButton, codeQuestFinishButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestContentView.addSubview($0)
        }
        
        var codeQuestLastView: UIView = codeQuestResultsCard
        
        if !codeQuestIncorrectQuestions.isEmpty || !codeQuestSkippedQuestions.isEmpty {
            let codeQuestTipsTitleLabel = UILabel()
            codeQuestTipsTitleLabel.text = "💡 Советы для улучшения"
            codeQuestTipsTitleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
            codeQuestTipsTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
            codeQuestTipsTitleLabel.textAlignment = .center
            codeQuestTipsTitleLabel.numberOfLines = 0
            
            codeQuestTipsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
            codeQuestContentView.addSubview(codeQuestTipsTitleLabel)
            
            NSLayoutConstraint.activate([
                codeQuestTipsTitleLabel.topAnchor.constraint(equalTo: codeQuestResultsCard.bottomAnchor, constant: 40),
                codeQuestTipsTitleLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
                codeQuestTipsTitleLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16)
            ])
            
            codeQuestLastView = codeQuestTipsTitleLabel
            
            if !codeQuestIncorrectQuestions.isEmpty {
                let codeQuestIncorrectCard = codeQuestCreateTipsCard(
                    title: "❌ Неправильные ответы",
                    questions: codeQuestIncorrectQuestions,
                    isSkipped: false
                )
                codeQuestIncorrectCard.translatesAutoresizingMaskIntoConstraints = false
                codeQuestContentView.addSubview(codeQuestIncorrectCard)
                
                NSLayoutConstraint.activate([
                    codeQuestIncorrectCard.topAnchor.constraint(equalTo: codeQuestLastView.bottomAnchor, constant: 20),
                    codeQuestIncorrectCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
                    codeQuestIncorrectCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16)
                ])
                
                codeQuestLastView = codeQuestIncorrectCard
            }
            
            if !codeQuestSkippedQuestions.isEmpty {
                let codeQuestSkippedCard = codeQuestCreateTipsCard(
                    title: "⏭️ Пропущенные вопросы",
                    questions: codeQuestSkippedQuestions,
                    isSkipped: true
                )
                codeQuestSkippedCard.translatesAutoresizingMaskIntoConstraints = false
                codeQuestContentView.addSubview(codeQuestSkippedCard)
                
                NSLayoutConstraint.activate([
                    codeQuestSkippedCard.topAnchor.constraint(equalTo: codeQuestLastView.bottomAnchor, constant: 20),
                    codeQuestSkippedCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
                    codeQuestSkippedCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16)
                ])
                
                codeQuestLastView = codeQuestSkippedCard
            }
            
            codeQuestNewQuizButton.topAnchor.constraint(equalTo: codeQuestLastView.bottomAnchor, constant: 40).isActive = true
        } else {
            codeQuestNewQuizButton.topAnchor.constraint(equalTo: codeQuestResultsCard.bottomAnchor, constant: 40).isActive = true
        }
        
        [codeQuestCorrectLabel, codeQuestIncorrectLabel, codeQuestExperienceLabel, codeQuestCoinsLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestResultsCard.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestContentView.topAnchor, constant: 40),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestEmojiLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 20),
            codeQuestEmojiLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestEmojiLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestResultsCard.topAnchor.constraint(equalTo: codeQuestEmojiLabel.bottomAnchor, constant: 40),
            codeQuestResultsCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestResultsCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestCorrectLabel.topAnchor.constraint(equalTo: codeQuestResultsCard.topAnchor, constant: 24),
            codeQuestCorrectLabel.leadingAnchor.constraint(equalTo: codeQuestResultsCard.leadingAnchor, constant: 20),
            codeQuestCorrectLabel.trailingAnchor.constraint(equalTo: codeQuestResultsCard.trailingAnchor, constant: -20),
            
            codeQuestIncorrectLabel.topAnchor.constraint(equalTo: codeQuestCorrectLabel.bottomAnchor, constant: 16),
            codeQuestIncorrectLabel.leadingAnchor.constraint(equalTo: codeQuestResultsCard.leadingAnchor, constant: 20),
            codeQuestIncorrectLabel.trailingAnchor.constraint(equalTo: codeQuestResultsCard.trailingAnchor, constant: -20),
            
            codeQuestExperienceLabel.topAnchor.constraint(equalTo: codeQuestIncorrectLabel.bottomAnchor, constant: 24),
            codeQuestExperienceLabel.leadingAnchor.constraint(equalTo: codeQuestResultsCard.leadingAnchor, constant: 20),
            codeQuestExperienceLabel.trailingAnchor.constraint(equalTo: codeQuestResultsCard.trailingAnchor, constant: -20),
            
            codeQuestCoinsLabel.topAnchor.constraint(equalTo: codeQuestExperienceLabel.bottomAnchor, constant: 16),
            codeQuestCoinsLabel.leadingAnchor.constraint(equalTo: codeQuestResultsCard.leadingAnchor, constant: 20),
            codeQuestCoinsLabel.trailingAnchor.constraint(equalTo: codeQuestResultsCard.trailingAnchor, constant: -20),
            codeQuestCoinsLabel.bottomAnchor.constraint(equalTo: codeQuestResultsCard.bottomAnchor, constant: -24),
            
            codeQuestNewQuizButton.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestNewQuizButton.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            codeQuestNewQuizButton.heightAnchor.constraint(equalToConstant: 50),
            
            codeQuestFinishButton.topAnchor.constraint(equalTo: codeQuestNewQuizButton.bottomAnchor, constant: 16),
            codeQuestFinishButton.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestFinishButton.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            codeQuestFinishButton.heightAnchor.constraint(equalToConstant: 44),
            codeQuestFinishButton.bottomAnchor.constraint(equalTo: codeQuestContentView.bottomAnchor, constant: -40)
        ])
    }
    
    private func codeQuestCreateTipsCard(title: String, questions: [CodeQuestQuestionResult], isSkipped: Bool) -> UIView {
        let codeQuestCard = UIView()
        codeQuestCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestCard.layer.cornerRadius = 16
        codeQuestCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestCard.layer.shadowRadius = 8
        codeQuestCard.layer.shadowOpacity = 0.3
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = title
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.numberOfLines = 0
        
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestTitleLabel)
        
        NSLayoutConstraint.activate([
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestCard.topAnchor, constant: 20),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 20),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -20)
        ])
        
        var codeQuestLastLabel: UIView = codeQuestTitleLabel
        
        for (index, codeQuestResult) in questions.enumerated() {
            let codeQuestQuestionLabel = UILabel()
            codeQuestQuestionLabel.text = "\(index + 1). \(codeQuestResult.codeQuestQuestion.codeQuestTestQuestionText)"
            codeQuestQuestionLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
            codeQuestQuestionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
            codeQuestQuestionLabel.numberOfLines = 0
            
            let codeQuestAnswerLabel = UILabel()
            if isSkipped {
                codeQuestAnswerLabel.text = "Правильный ответ: \(codeQuestResult.codeQuestQuestion.codeQuestTestQuestionCorrectAnswer)"
            } else {
                codeQuestAnswerLabel.text = "Ваш ответ: \(codeQuestResult.codeQuestUserAnswer)\nПравильный ответ: \(codeQuestResult.codeQuestQuestion.codeQuestTestQuestionCorrectAnswer)"
            }
            codeQuestAnswerLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
            codeQuestAnswerLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
            codeQuestAnswerLabel.numberOfLines = 0
            
            let codeQuestTipLabel = UILabel()
            if let codeQuestFactId = codeQuestResult.codeQuestQuestion.codeQuestTestQuestionFactId {
                let codeQuestFacts = CodeQuestStorageManager.codeQuestShared.codeQuestLoadFacts()
                if let codeQuestFact = codeQuestFacts.first(where: { $0.codeQuestFactId == codeQuestFactId }) {
                    codeQuestTipLabel.text = "💡 Совет: Изучите факт «\(codeQuestFact.codeQuestFactTitle)» в разделе «Факты» для лучшего понимания"
                } else {
                    codeQuestTipLabel.text = "💡 Совет: Повторите материал по этой теме"
                }
            } else {
                codeQuestTipLabel.text = "💡 Совет: Повторите материал по этой теме"
            }
            codeQuestTipLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
            codeQuestTipLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
            codeQuestTipLabel.numberOfLines = 0
            
            [codeQuestQuestionLabel, codeQuestAnswerLabel, codeQuestTipLabel].forEach {
                $0.translatesAutoresizingMaskIntoConstraints = false
                codeQuestCard.addSubview($0)
            }
            
            NSLayoutConstraint.activate([
                codeQuestQuestionLabel.topAnchor.constraint(equalTo: codeQuestLastLabel.bottomAnchor, constant: index == 0 ? 20 : 24),
                codeQuestQuestionLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 20),
                codeQuestQuestionLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -20),
                
                codeQuestAnswerLabel.topAnchor.constraint(equalTo: codeQuestQuestionLabel.bottomAnchor, constant: 8),
                codeQuestAnswerLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 20),
                codeQuestAnswerLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -20),
                
                codeQuestTipLabel.topAnchor.constraint(equalTo: codeQuestAnswerLabel.bottomAnchor, constant: 8),
                codeQuestTipLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 20),
                codeQuestTipLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -20)
            ])
            
            codeQuestLastLabel = codeQuestTipLabel
        }
        
        NSLayoutConstraint.activate([
            codeQuestLastLabel.bottomAnchor.constraint(equalTo: codeQuestCard.bottomAnchor, constant: -20)
        ])
        
        return codeQuestCard
    }
    
    @objc private func codeQuestNewQuizButtonTapped() {
        if let codeQuestTestVC = navigationController?.viewControllers.first(where: { $0 is CodeQuestTestVC }) as? CodeQuestTestVC {
            navigationController?.popToViewController(codeQuestTestVC, animated: true)
            codeQuestTestVC.codeQuestStartNewTest()
        } else {
            let codeQuestTestVC = CodeQuestTestVC()
            navigationController?.setViewControllers([codeQuestTestVC], animated: true)
        }
    }
    
    @objc private func codeQuestFinishButtonTapped() {
        let codeQuestTotal = codeQuestCorrectAnswers + codeQuestIncorrectAnswers
        let codeQuestTestsCompleted = UserDefaults.standard.integer(forKey: "CodeQuestTestsCompleted")
        UserDefaults.standard.set(codeQuestTestsCompleted + 1, forKey: "CodeQuestTestsCompleted")
        
        if codeQuestTotal > 0 && codeQuestCorrectAnswers == codeQuestTotal {
            let codeQuestPerfectTests = UserDefaults.standard.integer(forKey: "CodeQuestPerfectTests")
            UserDefaults.standard.set(codeQuestPerfectTests + 1, forKey: "CodeQuestPerfectTests")
        }
        
        if let codeQuestTabBarController = tabBarController {
            codeQuestTabBarController.selectedIndex = 0
            if let codeQuestLabNav = codeQuestTabBarController.viewControllers?[0] as? UINavigationController,
               let codeQuestLabVC = codeQuestLabNav.viewControllers.first as? CodeQuestLabVC {
                codeQuestLabVC.codeQuestUpdateCharacter()
                codeQuestLabVC.codeQuestCheckForCelebration()
            }
        }
        navigationController?.popToRootViewController(animated: true)
    }
}
