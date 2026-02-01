import UIKit

class CodeQuestAchievementsVC: UIViewController {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private let codeQuestScrollView = UIScrollView()
    private let codeQuestContentView = UIView()
    private var codeQuestAchievementCards: [UIView] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestSetupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        codeQuestUpdateAllProgressBars()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
        codeQuestScrollView.contentSize = codeQuestContentView.frame.size
    }
    
    private func codeQuestSetupUI() {
        title = "🏆 Достижения"
        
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
        
        codeQuestSetupAchievements()
    }
    
    private func codeQuestSetupAchievements() {
        let codeQuestAchievements = CodeQuestStorageManager.codeQuestShared.codeQuestLoadAchievements()
        var codeQuestLastView: UIView = codeQuestContentView
        
        for (index, codeQuestAchievement) in codeQuestAchievements.enumerated() {
            let codeQuestCard = codeQuestCreateAchievementCard(achievement: codeQuestAchievement, index: index)
            codeQuestAchievementCards.append(codeQuestCard)
            codeQuestContentView.addSubview(codeQuestCard)
            
            NSLayoutConstraint.activate([
                codeQuestCard.topAnchor.constraint(equalTo: codeQuestLastView == codeQuestContentView ? codeQuestContentView.topAnchor : codeQuestLastView.bottomAnchor, constant: codeQuestLastView == codeQuestContentView ? 20 : 16),
                codeQuestCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor),
                codeQuestCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor),
                codeQuestCard.heightAnchor.constraint(greaterThanOrEqualToConstant: 120)
            ])
            
            codeQuestLastView = codeQuestCard
        }
        
        if codeQuestLastView != codeQuestContentView {
            codeQuestLastView.bottomAnchor.constraint(equalTo: codeQuestContentView.bottomAnchor, constant: -20).isActive = true
        }
    }
    
    private func codeQuestCreateAchievementCard(achievement: CodeQuestAchievement, index: Int) -> UIView {
        let codeQuestCard = UIView()
        codeQuestCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestCard.layer.cornerRadius = 20
        codeQuestCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestCard.layer.shadowRadius = 12
        codeQuestCard.layer.shadowOpacity = 0.3
        codeQuestCard.tag = index
        codeQuestCard.translatesAutoresizingMaskIntoConstraints = false
        
        let codeQuestEmojiLabel = UILabel()
        codeQuestEmojiLabel.text = achievement.codeQuestAchievementEmoji
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 50)
        codeQuestEmojiLabel.textAlignment = .center
        codeQuestEmojiLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestEmojiLabel)
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = achievement.codeQuestAchievementTitle
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.numberOfLines = 0
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestTitleLabel)
        
        let codeQuestDescriptionLabel = UILabel()
        codeQuestDescriptionLabel.text = achievement.codeQuestAchievementDescription
        codeQuestDescriptionLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        codeQuestDescriptionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDescriptionLabel.numberOfLines = 0
        codeQuestDescriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestDescriptionLabel)
        
        let codeQuestProgressBar = UIProgressView(progressViewStyle: .default)
        codeQuestProgressBar.progressTintColor = achievement.codeQuestAchievementIsUnlocked ? .systemGreen : CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestProgressBar.trackTintColor = UIColor.white.withAlphaComponent(0.2)
        codeQuestProgressBar.layer.cornerRadius = 4
        codeQuestProgressBar.clipsToBounds = true
        codeQuestProgressBar.transform = CGAffineTransform(scaleX: 1.0, y: 2.0)
        codeQuestProgressBar.tag = 1000 + index
        codeQuestProgressBar.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestProgressBar)
        
        let codeQuestProgressLabel = UILabel()
        codeQuestProgressLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        codeQuestProgressLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestProgressLabel.tag = 2000 + index
        codeQuestProgressLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestProgressLabel)
        
        let codeQuestStatusLabel = UILabel()
        codeQuestStatusLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        codeQuestStatusLabel.textColor = achievement.codeQuestAchievementIsUnlocked ? .systemGreen : CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestStatusLabel.text = achievement.codeQuestAchievementIsUnlocked ? "✅ Разблокировано" : "🔒 Заблокировано"
        codeQuestStatusLabel.tag = 3000 + index
        codeQuestStatusLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestStatusLabel)
        
        NSLayoutConstraint.activate([
            codeQuestEmojiLabel.topAnchor.constraint(equalTo: codeQuestCard.topAnchor, constant: 16),
            codeQuestEmojiLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 16),
            codeQuestEmojiLabel.widthAnchor.constraint(equalToConstant: 60),
            codeQuestEmojiLabel.heightAnchor.constraint(equalToConstant: 60),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestCard.topAnchor, constant: 16),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestEmojiLabel.trailingAnchor, constant: 12),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -16),
            
            codeQuestDescriptionLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 8),
            codeQuestDescriptionLabel.leadingAnchor.constraint(equalTo: codeQuestEmojiLabel.trailingAnchor, constant: 12),
            codeQuestDescriptionLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -16),
            
            codeQuestProgressBar.topAnchor.constraint(equalTo: codeQuestDescriptionLabel.bottomAnchor, constant: 12),
            codeQuestProgressBar.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 16),
            codeQuestProgressBar.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -16),
            codeQuestProgressBar.heightAnchor.constraint(equalToConstant: 8),
            
            codeQuestProgressLabel.topAnchor.constraint(equalTo: codeQuestProgressBar.bottomAnchor, constant: 8),
            codeQuestProgressLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 16),
            
            codeQuestStatusLabel.topAnchor.constraint(equalTo: codeQuestProgressBar.bottomAnchor, constant: 8),
            codeQuestStatusLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -16),
            
            codeQuestCard.bottomAnchor.constraint(equalTo: codeQuestProgressLabel.bottomAnchor, constant: 16)
        ])
        
        return codeQuestCard
    }
    
    private func codeQuestUpdateAllProgressBars() {
        let codeQuestAchievements = CodeQuestStorageManager.codeQuestShared.codeQuestLoadAchievements()
        
        for (index, codeQuestAchievement) in codeQuestAchievements.enumerated() {
            let codeQuestCurrentProgress = codeQuestGetCurrentProgress(for: codeQuestAchievement.codeQuestAchievementId)
            let codeQuestProgress = Float(codeQuestCurrentProgress) / Float(codeQuestAchievement.codeQuestAchievementMaxProgress)
            
            if let codeQuestProgressBar = view.viewWithTag(1000 + index) as? UIProgressView {
                codeQuestProgressBar.setProgress(min(1.0, codeQuestProgress), animated: true)
            }
            
            if let codeQuestProgressLabel = view.viewWithTag(2000 + index) as? UILabel {
                codeQuestProgressLabel.text = "\(codeQuestCurrentProgress)/\(codeQuestAchievement.codeQuestAchievementMaxProgress)"
            }
            
            if let codeQuestStatusLabel = view.viewWithTag(3000 + index) as? UILabel {
                let codeQuestIsUnlocked = codeQuestCurrentProgress >= codeQuestAchievement.codeQuestAchievementMaxProgress
                codeQuestStatusLabel.text = codeQuestIsUnlocked ? "✅ Разблокировано" : "🔒 Заблокировано"
                codeQuestStatusLabel.textColor = codeQuestIsUnlocked ? .systemGreen : CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
                
                if codeQuestIsUnlocked && !codeQuestAchievement.codeQuestAchievementIsUnlocked {
                    codeQuestUnlockAchievement(codeQuestAchievement.codeQuestAchievementId)
                }
            }
        }
    }
    
    private func codeQuestGetCurrentProgress(for achievementId: String) -> Int {
        switch achievementId {
        case "first_code":
            return UserDefaults.standard.integer(forKey: "CodeQuestTasksCompleted")
        case "loop_master":
            return UserDefaults.standard.integer(forKey: "CodeQuestTasksCompleted")
        case "function_collector":
            return UserDefaults.standard.integer(forKey: "CodeQuestConceptsUnlocked")
        case "mission_completer":
            return UserDefaults.standard.integer(forKey: "CodeQuestMissionsCompleted")
        case "test_master":
            return UserDefaults.standard.integer(forKey: "CodeQuestTestsCompleted")
        case "xp_collector":
            let codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
            return codeQuestProgress.codeQuestUserTotalExperiencePoints
        case "coin_collector":
            let codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
            return codeQuestProgress.codeQuestUserTotalCodePoints
        case "mini_game_winner":
            return UserDefaults.standard.integer(forKey: "CodeQuestMiniGamesWon")
        case "daily_learner":
            return UserDefaults.standard.integer(forKey: "CodeQuestDaysActive")
        case "perfect_test":
            return UserDefaults.standard.integer(forKey: "CodeQuestPerfectTests")
        default:
            return 0
        }
    }
    
    private func codeQuestUnlockAchievement(_ achievementId: String) {
        var codeQuestAchievements = CodeQuestStorageManager.codeQuestShared.codeQuestLoadAchievements()
        
        if let codeQuestIndex = codeQuestAchievements.firstIndex(where: { $0.codeQuestAchievementId == achievementId && !$0.codeQuestAchievementIsUnlocked }) {
            let codeQuestAchievement = codeQuestAchievements[codeQuestIndex]
            let codeQuestUpdatedAchievement = CodeQuestAchievement(
                codeQuestAchievementId: codeQuestAchievement.codeQuestAchievementId,
                codeQuestAchievementTitle: codeQuestAchievement.codeQuestAchievementTitle,
                codeQuestAchievementDescription: codeQuestAchievement.codeQuestAchievementDescription,
                codeQuestAchievementEmoji: codeQuestAchievement.codeQuestAchievementEmoji,
                codeQuestAchievementIsUnlocked: true,
                codeQuestAchievementUnlockDate: Date(),
                codeQuestAchievementBotMessage: codeQuestAchievement.codeQuestAchievementBotMessage,
                codeQuestAchievementMaxProgress: codeQuestAchievement.codeQuestAchievementMaxProgress,
                codeQuestAchievementCurrentProgress: codeQuestAchievement.codeQuestAchievementMaxProgress
            )
            codeQuestAchievements[codeQuestIndex] = codeQuestUpdatedAchievement
            CodeQuestStorageManager.codeQuestShared.codeQuestSaveAchievements(codeQuestAchievements)
            
            var codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
            codeQuestProgress.codeQuestUserAchievementsUnlocked += 1
            CodeQuestStorageManager.codeQuestShared.codeQuestSaveUserProgress(codeQuestProgress)
        }
    }
}
