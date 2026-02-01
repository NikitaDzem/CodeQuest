import UIKit

class CodeQuestLabVC: UIViewController {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private let codeQuestScrollView = UIScrollView()
    private let codeQuestContentView = UIView()
    
    private let codeQuestCharacterContainer = UIView()
    private let codeQuestCharacterMainLabel = UILabel()
    private let codeQuestCharacterAccessoryLabel = UILabel()
    private let codeQuestCharacterStateLabel = UILabel()
    private let codeQuestCharacterAnimationView = UIView()
    
    private let codeQuestStatsCard = UIView()
    private let codeQuestLevelLabel = UILabel()
    private let codeQuestExperienceLabel = UILabel()
    private let codeQuestCoinsLabel = UILabel()
    private let codeQuestProgressBar = UIProgressView(progressViewStyle: .default)
    private let codeQuestFoodLabel = UILabel()
    private let codeQuestFoodProgressBar = UIProgressView(progressViewStyle: .default)
    
    private let codeQuestActionsCard = UIView()
    private let codeQuestFeedButton = UIButton(type: .system)
    private let codeQuestPlayButton = UIButton(type: .system)
    private let codeQuestTestButton = UIButton(type: .system)
    private let codeQuestAchievementsButton = UIButton(type: .system)
    
    private var codeQuestProgrammerState: CodeQuestProgrammerState = .codeQuestIdle
    private var codeQuestCharacterTimer: Timer?
    private var codeQuestFoodTimer: Timer?
    private let codeQuestFoodKey = "CodeQuestProgrammerFood"
    private let codeQuestFoodUpdateKey = "CodeQuestProgrammerFoodUpdate"
    private let codeQuestMaxFood = 100
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestInitializeFood()
        codeQuestInitializeUserDefaults()
        
        let codeQuestCurrentProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        let codeQuestCurrentLevel = codeQuestCalculateLevel(codeQuestCurrentProgress.codeQuestUserTotalExperiencePoints)
        if UserDefaults.standard.object(forKey: "CodeQuestLastLevel") == nil {
            UserDefaults.standard.set(codeQuestCurrentLevel, forKey: "CodeQuestLastLevel")
        }
        if UserDefaults.standard.object(forKey: "CodeQuestLastProgressXP") == nil {
            UserDefaults.standard.set(codeQuestCurrentProgress.codeQuestUserTotalExperiencePoints, forKey: "CodeQuestLastProgressXP")
        }
        
        codeQuestSetupUI()
        codeQuestUpdateCharacter()
        codeQuestStartCharacterAnimation()
        codeQuestStartFoodTimer()
    }
    
    private func codeQuestInitializeUserDefaults() {
        if UserDefaults.standard.object(forKey: "CodeQuestTasksCompleted") == nil {
            let codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
            UserDefaults.standard.set(codeQuestProgress.codeQuestUserTasksCompleted, forKey: "CodeQuestTasksCompleted")
        }
        if UserDefaults.standard.object(forKey: "CodeQuestMissionsCompleted") == nil {
            let codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
            UserDefaults.standard.set(codeQuestProgress.codeQuestUserMissionsCompleted, forKey: "CodeQuestMissionsCompleted")
        }
        if UserDefaults.standard.object(forKey: "CodeQuestConceptsUnlocked") == nil {
            let codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
            UserDefaults.standard.set(codeQuestProgress.codeQuestUserConceptsUnlocked, forKey: "CodeQuestConceptsUnlocked")
        }
        if UserDefaults.standard.object(forKey: "CodeQuestTestsCompleted") == nil {
            UserDefaults.standard.set(0, forKey: "CodeQuestTestsCompleted")
        }
        if UserDefaults.standard.object(forKey: "CodeQuestMiniGamesWon") == nil {
            UserDefaults.standard.set(0, forKey: "CodeQuestMiniGamesWon")
        }
        if UserDefaults.standard.object(forKey: "CodeQuestDaysActive") == nil {
            UserDefaults.standard.set(0, forKey: "CodeQuestDaysActive")
        }
        if UserDefaults.standard.object(forKey: "CodeQuestPerfectTests") == nil {
            UserDefaults.standard.set(0, forKey: "CodeQuestPerfectTests")
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        codeQuestUpdateFood()
        codeQuestUpdateCharacter()
        codeQuestCheckForCelebration()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        codeQuestCharacterTimer?.invalidate()
        codeQuestFoodTimer?.invalidate()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "👨‍💻 Мой программист"
        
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
        
        codeQuestSetupCharacter()
        codeQuestSetupStats()
        codeQuestSetupActions()
    }
    
    private func codeQuestSetupCharacter() {
        codeQuestCharacterContainer.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestCharacterContainer.layer.cornerRadius = 24
        codeQuestCharacterContainer.layer.shadowColor = UIColor.black.cgColor
        codeQuestCharacterContainer.layer.shadowOffset = CGSize(width: 0, height: 6)
        codeQuestCharacterContainer.layer.shadowRadius = 16
        codeQuestCharacterContainer.layer.shadowOpacity = 0.3
        
        codeQuestCharacterMainLabel.text = "👨‍💻"
        codeQuestCharacterMainLabel.font = UIFont.systemFont(ofSize: 120)
        codeQuestCharacterMainLabel.textAlignment = .center
        
        codeQuestCharacterAccessoryLabel.text = ""
        codeQuestCharacterAccessoryLabel.font = UIFont.systemFont(ofSize: 40)
        codeQuestCharacterAccessoryLabel.textAlignment = .center
        
        codeQuestCharacterStateLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        codeQuestCharacterStateLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestCharacterStateLabel.textAlignment = .center
        codeQuestCharacterStateLabel.numberOfLines = 0
        
        codeQuestCharacterAnimationView.backgroundColor = .clear
        
        [codeQuestCharacterMainLabel, codeQuestCharacterAccessoryLabel, codeQuestCharacterStateLabel, codeQuestCharacterAnimationView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestCharacterContainer.addSubview($0)
        }
        
        codeQuestCharacterContainer.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.addSubview(codeQuestCharacterContainer)
        
        NSLayoutConstraint.activate([
            codeQuestCharacterContainer.topAnchor.constraint(equalTo: codeQuestContentView.topAnchor, constant: 20),
            codeQuestCharacterContainer.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestCharacterContainer.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            codeQuestCharacterContainer.heightAnchor.constraint(equalToConstant: 320),
            
            codeQuestCharacterMainLabel.topAnchor.constraint(equalTo: codeQuestCharacterContainer.topAnchor, constant: 20),
            codeQuestCharacterMainLabel.centerXAnchor.constraint(equalTo: codeQuestCharacterContainer.centerXAnchor),
            
            codeQuestCharacterAccessoryLabel.topAnchor.constraint(equalTo: codeQuestCharacterMainLabel.bottomAnchor, constant: -20),
            codeQuestCharacterAccessoryLabel.centerXAnchor.constraint(equalTo: codeQuestCharacterContainer.centerXAnchor, constant: 30),
            
            codeQuestCharacterStateLabel.topAnchor.constraint(equalTo: codeQuestCharacterMainLabel.bottomAnchor, constant: 20),
            codeQuestCharacterStateLabel.leadingAnchor.constraint(equalTo: codeQuestCharacterContainer.leadingAnchor, constant: 20),
            codeQuestCharacterStateLabel.trailingAnchor.constraint(equalTo: codeQuestCharacterContainer.trailingAnchor, constant: -20),
            
            codeQuestCharacterAnimationView.topAnchor.constraint(equalTo: codeQuestCharacterStateLabel.bottomAnchor, constant: 12),
            codeQuestCharacterAnimationView.leadingAnchor.constraint(equalTo: codeQuestCharacterContainer.leadingAnchor, constant: 20),
            codeQuestCharacterAnimationView.trailingAnchor.constraint(equalTo: codeQuestCharacterContainer.trailingAnchor, constant: -20),
            codeQuestCharacterAnimationView.bottomAnchor.constraint(equalTo: codeQuestCharacterContainer.bottomAnchor, constant: -20),
            codeQuestCharacterAnimationView.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    private func codeQuestSetupStats() {
        codeQuestStatsCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestStatsCard.layer.cornerRadius = 20
        codeQuestStatsCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestStatsCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestStatsCard.layer.shadowRadius = 12
        codeQuestStatsCard.layer.shadowOpacity = 0.3
        
        codeQuestLevelLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        codeQuestLevelLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestLevelLabel.textAlignment = .center
        
        codeQuestExperienceLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        codeQuestExperienceLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        
        codeQuestCoinsLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        codeQuestCoinsLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        
        codeQuestProgressBar.progressTintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestProgressBar.trackTintColor = UIColor.white.withAlphaComponent(0.2)
        codeQuestProgressBar.layer.cornerRadius = 8
        codeQuestProgressBar.clipsToBounds = true
        codeQuestProgressBar.transform = CGAffineTransform(scaleX: 1.0, y: 2.0)
        
        codeQuestFoodLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        codeQuestFoodLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        
        codeQuestFoodProgressBar.progressTintColor = UIColor.orange
        codeQuestFoodProgressBar.trackTintColor = UIColor.white.withAlphaComponent(0.2)
        codeQuestFoodProgressBar.layer.cornerRadius = 8
        codeQuestFoodProgressBar.clipsToBounds = true
        codeQuestFoodProgressBar.transform = CGAffineTransform(scaleX: 1.0, y: 2.0)
        
        [codeQuestLevelLabel, codeQuestExperienceLabel, codeQuestCoinsLabel, codeQuestProgressBar, codeQuestFoodLabel, codeQuestFoodProgressBar].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestStatsCard.addSubview($0)
        }
        
        codeQuestStatsCard.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.addSubview(codeQuestStatsCard)
        
        NSLayoutConstraint.activate([
            codeQuestStatsCard.topAnchor.constraint(equalTo: codeQuestCharacterContainer.bottomAnchor, constant: 24),
            codeQuestStatsCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestStatsCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestLevelLabel.topAnchor.constraint(equalTo: codeQuestStatsCard.topAnchor, constant: 20),
            codeQuestLevelLabel.leadingAnchor.constraint(equalTo: codeQuestStatsCard.leadingAnchor, constant: 20),
            codeQuestLevelLabel.trailingAnchor.constraint(equalTo: codeQuestStatsCard.trailingAnchor, constant: -20),
            
            codeQuestProgressBar.topAnchor.constraint(equalTo: codeQuestLevelLabel.bottomAnchor, constant: 16),
            codeQuestProgressBar.leadingAnchor.constraint(equalTo: codeQuestStatsCard.leadingAnchor, constant: 20),
            codeQuestProgressBar.trailingAnchor.constraint(equalTo: codeQuestStatsCard.trailingAnchor, constant: -20),
            codeQuestProgressBar.heightAnchor.constraint(equalToConstant: 8),
            
            codeQuestExperienceLabel.topAnchor.constraint(equalTo: codeQuestProgressBar.bottomAnchor, constant: 20),
            codeQuestExperienceLabel.leadingAnchor.constraint(equalTo: codeQuestStatsCard.leadingAnchor, constant: 20),
            codeQuestExperienceLabel.trailingAnchor.constraint(equalTo: codeQuestStatsCard.trailingAnchor, constant: -20),
            
            codeQuestCoinsLabel.topAnchor.constraint(equalTo: codeQuestExperienceLabel.bottomAnchor, constant: 12),
            codeQuestCoinsLabel.leadingAnchor.constraint(equalTo: codeQuestStatsCard.leadingAnchor, constant: 20),
            codeQuestCoinsLabel.trailingAnchor.constraint(equalTo: codeQuestStatsCard.trailingAnchor, constant: -20),
            
            codeQuestFoodLabel.topAnchor.constraint(equalTo: codeQuestCoinsLabel.bottomAnchor, constant: 20),
            codeQuestFoodLabel.leadingAnchor.constraint(equalTo: codeQuestStatsCard.leadingAnchor, constant: 20),
            codeQuestFoodLabel.trailingAnchor.constraint(equalTo: codeQuestStatsCard.trailingAnchor, constant: -20),
            
            codeQuestFoodProgressBar.topAnchor.constraint(equalTo: codeQuestFoodLabel.bottomAnchor, constant: 12),
            codeQuestFoodProgressBar.leadingAnchor.constraint(equalTo: codeQuestStatsCard.leadingAnchor, constant: 20),
            codeQuestFoodProgressBar.trailingAnchor.constraint(equalTo: codeQuestStatsCard.trailingAnchor, constant: -20),
            codeQuestFoodProgressBar.heightAnchor.constraint(equalToConstant: 8),
            codeQuestFoodProgressBar.bottomAnchor.constraint(equalTo: codeQuestStatsCard.bottomAnchor, constant: -20)
        ])
    }
    
    private func codeQuestSetupActions() {
        codeQuestActionsCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestActionsCard.layer.cornerRadius = 20
        codeQuestActionsCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestActionsCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestActionsCard.layer.shadowRadius = 12
        codeQuestActionsCard.layer.shadowOpacity = 0.3
        
        codeQuestFeedButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestFeedButton.setTitle("🍕 Покормить", for: .normal)
        codeQuestFeedButton.setTitleColor(.white, for: .normal)
        codeQuestFeedButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestFeedButton.layer.cornerRadius = 16
        codeQuestFeedButton.addTarget(self, action: #selector(codeQuestFeedButtonTapped), for: .touchUpInside)
        
        codeQuestPlayButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestSuccessColor
        codeQuestPlayButton.setTitle("🎮 Поиграть", for: .normal)
        codeQuestPlayButton.setTitleColor(.white, for: .normal)
        codeQuestPlayButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestPlayButton.layer.cornerRadius = 16
        codeQuestPlayButton.addTarget(self, action: #selector(codeQuestPlayButtonTapped), for: .touchUpInside)
        
        codeQuestTestButton.backgroundColor = UIColor.orange.withAlphaComponent(0.8)
        codeQuestTestButton.setTitle("📝 Пройти тест", for: .normal)
        codeQuestTestButton.setTitleColor(.white, for: .normal)
        codeQuestTestButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestTestButton.layer.cornerRadius = 16
        codeQuestTestButton.addTarget(self, action: #selector(codeQuestTestButtonTapped), for: .touchUpInside)
        
        codeQuestAchievementsButton.backgroundColor = UIColor.purple.withAlphaComponent(0.8)
        codeQuestAchievementsButton.setTitle("🏆 Достижения", for: .normal)
        codeQuestAchievementsButton.setTitleColor(.white, for: .normal)
        codeQuestAchievementsButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestAchievementsButton.layer.cornerRadius = 16
        codeQuestAchievementsButton.addTarget(self, action: #selector(codeQuestAchievementsButtonTapped), for: .touchUpInside)
        
        [codeQuestFeedButton, codeQuestPlayButton, codeQuestTestButton, codeQuestAchievementsButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestActionsCard.addSubview($0)
        }
        
        codeQuestActionsCard.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.addSubview(codeQuestActionsCard)
        
        NSLayoutConstraint.activate([
            codeQuestActionsCard.topAnchor.constraint(equalTo: codeQuestStatsCard.bottomAnchor, constant: 24),
            codeQuestActionsCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestActionsCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestFeedButton.topAnchor.constraint(equalTo: codeQuestActionsCard.topAnchor, constant: 20),
            codeQuestFeedButton.leadingAnchor.constraint(equalTo: codeQuestActionsCard.leadingAnchor, constant: 20),
            codeQuestFeedButton.trailingAnchor.constraint(equalTo: codeQuestActionsCard.trailingAnchor, constant: -20),
            codeQuestFeedButton.heightAnchor.constraint(equalToConstant: 50),
            
            codeQuestPlayButton.topAnchor.constraint(equalTo: codeQuestFeedButton.bottomAnchor, constant: 12),
            codeQuestPlayButton.leadingAnchor.constraint(equalTo: codeQuestActionsCard.leadingAnchor, constant: 20),
            codeQuestPlayButton.trailingAnchor.constraint(equalTo: codeQuestActionsCard.trailingAnchor, constant: -20),
            codeQuestPlayButton.heightAnchor.constraint(equalToConstant: 50),
            
            codeQuestTestButton.topAnchor.constraint(equalTo: codeQuestPlayButton.bottomAnchor, constant: 12),
            codeQuestTestButton.leadingAnchor.constraint(equalTo: codeQuestActionsCard.leadingAnchor, constant: 20),
            codeQuestTestButton.trailingAnchor.constraint(equalTo: codeQuestActionsCard.trailingAnchor, constant: -20),
            codeQuestTestButton.heightAnchor.constraint(equalToConstant: 50),
            
            codeQuestAchievementsButton.topAnchor.constraint(equalTo: codeQuestTestButton.bottomAnchor, constant: 12),
            codeQuestAchievementsButton.leadingAnchor.constraint(equalTo: codeQuestActionsCard.leadingAnchor, constant: 20),
            codeQuestAchievementsButton.trailingAnchor.constraint(equalTo: codeQuestActionsCard.trailingAnchor, constant: -20),
            codeQuestAchievementsButton.heightAnchor.constraint(equalToConstant: 50),
            codeQuestAchievementsButton.bottomAnchor.constraint(equalTo: codeQuestActionsCard.bottomAnchor, constant: -20)
        ])
        
        codeQuestContentView.bottomAnchor.constraint(greaterThanOrEqualTo: codeQuestActionsCard.bottomAnchor, constant: 40).isActive = true
    }
    
    private func codeQuestInitializeFood() {
        if UserDefaults.standard.object(forKey: codeQuestFoodKey) == nil {
            UserDefaults.standard.set(codeQuestMaxFood, forKey: codeQuestFoodKey)
            UserDefaults.standard.set(Date(), forKey: codeQuestFoodUpdateKey)
        }
    }
    
    private func codeQuestUpdateFood() {
        let codeQuestLastUpdate = UserDefaults.standard.object(forKey: codeQuestFoodUpdateKey) as? Date ?? Date()
        let codeQuestCurrentFood = UserDefaults.standard.integer(forKey: codeQuestFoodKey)
        let codeQuestTimePassed = Date().timeIntervalSince(codeQuestLastUpdate)
        let codeQuestFoodDecrease = Int(codeQuestTimePassed / 60.0)
        let codeQuestNewFood = max(0, codeQuestCurrentFood - codeQuestFoodDecrease)
        
        UserDefaults.standard.set(codeQuestNewFood, forKey: codeQuestFoodKey)
        UserDefaults.standard.set(Date(), forKey: codeQuestFoodUpdateKey)
        
        codeQuestUpdateFoodUI()
    }
    
    private func codeQuestUpdateFoodUI() {
        let codeQuestCurrentFood = UserDefaults.standard.integer(forKey: codeQuestFoodKey)
        let codeQuestFoodProgress = Float(codeQuestCurrentFood) / Float(codeQuestMaxFood)
        
        codeQuestFoodLabel.text = "🍕 Еда: \(codeQuestCurrentFood)/\(codeQuestMaxFood)"
        codeQuestFoodProgressBar.setProgress(codeQuestFoodProgress, animated: true)
        
        if codeQuestCurrentFood < 20 {
            codeQuestFoodProgressBar.progressTintColor = .red
        } else if codeQuestCurrentFood < 50 {
            codeQuestFoodProgressBar.progressTintColor = .orange
        } else {
            codeQuestFoodProgressBar.progressTintColor = .green
        }
    }
    
    private func codeQuestStartFoodTimer() {
        codeQuestFoodTimer = Timer.scheduledTimer(withTimeInterval: 60.0, repeats: true) { [weak self] _ in
            self?.codeQuestUpdateFood()
            self?.codeQuestUpdateCharacterState()
        }
    }
    
    func codeQuestUpdateCharacter() {
        let codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        let codeQuestLevel = codeQuestCalculateLevel(codeQuestProgress.codeQuestUserTotalExperiencePoints)
        let codeQuestExperienceForCurrentLevel = (codeQuestLevel - 1) * 100
        let codeQuestExperienceForNextLevel = codeQuestLevel * 100
        let codeQuestCurrentExperience = codeQuestProgress.codeQuestUserTotalExperiencePoints - codeQuestExperienceForCurrentLevel
        let codeQuestExperienceNeeded = codeQuestExperienceForNextLevel - codeQuestExperienceForCurrentLevel
        let codeQuestProgressValue = Float(codeQuestCurrentExperience) / Float(codeQuestExperienceNeeded)
        
        codeQuestLevelLabel.text = "Уровень \(codeQuestLevel) 🎯"
        codeQuestExperienceLabel.text = "⭐ Опыт: \(codeQuestProgress.codeQuestUserTotalExperiencePoints) XP"
        codeQuestCoinsLabel.text = "💰 Монеты: \(codeQuestProgress.codeQuestUserTotalCodePoints) CP"
        codeQuestProgressBar.setProgress(codeQuestProgressValue, animated: true)
        
        codeQuestUpdateFoodUI()
        codeQuestUpdateCharacterState()
    }
    
    private func codeQuestCalculateLevel(_ experience: Int) -> Int {
        if experience == 0 {
            return 1
        }
        return experience / 100 + 1
    }
    
    private func codeQuestUpdateCharacterState() {
        let codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        let codeQuestCurrentFood = UserDefaults.standard.integer(forKey: codeQuestFoodKey)
        
        if codeQuestProgrammerState == .codeQuestCelebrating {
            return
        }
        
        if codeQuestCurrentFood == 0 {
            codeQuestProgrammerState = .codeQuestSleeping
        } else if codeQuestCurrentFood < 20 {
            codeQuestProgrammerState = .codeQuestIdle
        } else if codeQuestProgress.codeQuestUserTotalExperiencePoints > 0 {
            codeQuestProgrammerState = .codeQuestHappy
        } else {
            codeQuestProgrammerState = .codeQuestIdle
        }
        
        codeQuestUpdateCharacterAppearance()
    }
    
    private func codeQuestUpdateCharacterAppearance() {
        switch codeQuestProgrammerState {
        case .codeQuestHappy:
            codeQuestCharacterMainLabel.text = "😊"
            codeQuestCharacterAccessoryLabel.text = ""
            codeQuestCharacterStateLabel.text = "Программист доволен!\nПродолжайте учиться!"
        case .codeQuestWorking:
            codeQuestCharacterMainLabel.text = "👨‍💻"
            codeQuestCharacterAccessoryLabel.text = ""
            codeQuestCharacterStateLabel.text = "Программист работает над кодом..."
        case .codeQuestSleeping:
            codeQuestCharacterMainLabel.text = "😴"
            codeQuestCharacterAccessoryLabel.text = ""
            codeQuestCharacterStateLabel.text = "Программист спит...\nZzz..."
        case .codeQuestCelebrating:
            codeQuestCharacterMainLabel.text = "🎉"
            codeQuestCharacterAccessoryLabel.text = ""
            codeQuestCharacterStateLabel.text = "УРА! Программист радуется успеху!"
        case .codeQuestThinking:
            codeQuestCharacterMainLabel.text = "🤔"
            codeQuestCharacterAccessoryLabel.text = ""
            codeQuestCharacterStateLabel.text = "Программист думает над задачей..."
        case .codeQuestIdle:
            codeQuestCharacterMainLabel.text = "👨‍💻"
            codeQuestCharacterAccessoryLabel.text = ""
            codeQuestCharacterStateLabel.text = "Программист готов к работе!"
        }
    }
    
    private func codeQuestStartCharacterAnimation() {
        codeQuestCharacterTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { [weak self] _ in
            self?.codeQuestAnimateCharacter()
        }
    }
    
    private func codeQuestAnimateCharacter() {
        UIView.animate(withDuration: 0.3, animations: {
            self.codeQuestCharacterMainLabel.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
            self.codeQuestCharacterAccessoryLabel.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
        }) { _ in
            UIView.animate(withDuration: 0.3) {
                self.codeQuestCharacterMainLabel.transform = .identity
                self.codeQuestCharacterAccessoryLabel.transform = .identity
            }
        }
    }
    
    func codeQuestCheckForCelebration() {
        let codeQuestLastProgress = UserDefaults.standard.integer(forKey: "CodeQuestLastProgressXP")
        let codeQuestLastLevel = UserDefaults.standard.integer(forKey: "CodeQuestLastLevel")
        let codeQuestCurrentProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        let codeQuestCurrentLevel = codeQuestCalculateLevel(codeQuestCurrentProgress.codeQuestUserTotalExperiencePoints)
        
        if codeQuestCurrentLevel > codeQuestLastLevel {
            codeQuestCelebrate()
            UserDefaults.standard.set(codeQuestCurrentLevel, forKey: "CodeQuestLastLevel")
        } else if codeQuestCurrentProgress.codeQuestUserTotalExperiencePoints > codeQuestLastProgress {
            codeQuestCelebrate()
            UserDefaults.standard.set(codeQuestCurrentProgress.codeQuestUserTotalExperiencePoints, forKey: "CodeQuestLastProgressXP")
        }
    }
    
    private func codeQuestCelebrate() {
        codeQuestProgrammerState = .codeQuestCelebrating
        codeQuestUpdateCharacterAppearance()
        
        UIView.animate(withDuration: 0.5, delay: 0, options: [.repeat, .autoreverse], animations: {
            self.codeQuestCharacterMainLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
            self.codeQuestCharacterAccessoryLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2).rotated(by: 0.1)
        }, completion: nil)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            self.codeQuestCharacterMainLabel.layer.removeAllAnimations()
            self.codeQuestCharacterAccessoryLabel.layer.removeAllAnimations()
            self.codeQuestCharacterMainLabel.transform = .identity
            self.codeQuestCharacterAccessoryLabel.transform = .identity
            self.codeQuestProgrammerState = .codeQuestHappy
            self.codeQuestUpdateCharacterAppearance()
        }
    }
    
    @objc private func codeQuestFeedButtonTapped() {
        var codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        let codeQuestCurrentFood = UserDefaults.standard.integer(forKey: codeQuestFoodKey)
        let codeQuestFeedCost = 10
        
        if codeQuestProgress.codeQuestUserTotalCodePoints < codeQuestFeedCost {
            let codeQuestAlert = UIAlertController(title: "💰", message: "Недостаточно монет! Нужно \(codeQuestFeedCost) CP", preferredStyle: .alert)
            codeQuestAlert.addAction(UIAlertAction(title: "OK", style: .default))
            present(codeQuestAlert, animated: true)
            return
        }
        
        if codeQuestCurrentFood >= codeQuestMaxFood {
            let codeQuestAlert = UIAlertController(title: "🍕", message: "Программист уже сыт!", preferredStyle: .alert)
            codeQuestAlert.addAction(UIAlertAction(title: "OK", style: .default))
            present(codeQuestAlert, animated: true)
            return
        }
        
        codeQuestProgress.codeQuestUserTotalCodePoints -= codeQuestFeedCost
        CodeQuestStorageManager.codeQuestShared.codeQuestSaveUserProgress(codeQuestProgress)
        
        let codeQuestFoodToAdd = min(50, codeQuestMaxFood - codeQuestCurrentFood)
        let codeQuestNewFood = codeQuestCurrentFood + codeQuestFoodToAdd
        UserDefaults.standard.set(codeQuestNewFood, forKey: codeQuestFoodKey)
        UserDefaults.standard.set(Date(), forKey: codeQuestFoodUpdateKey)
        
        codeQuestUpdateCharacter()
        codeQuestProgrammerState = .codeQuestHappy
        codeQuestUpdateCharacterAppearance()
        
        UIView.animate(withDuration: 0.2, animations: {
            self.codeQuestCharacterMainLabel.transform = CGAffineTransform(rotationAngle: 0.1)
            self.codeQuestCharacterAccessoryLabel.transform = CGAffineTransform(rotationAngle: 0.1)
        }) { _ in
            UIView.animate(withDuration: 0.2, animations: {
                self.codeQuestCharacterMainLabel.transform = CGAffineTransform(rotationAngle: -0.1)
                self.codeQuestCharacterAccessoryLabel.transform = CGAffineTransform(rotationAngle: -0.1)
            }) { _ in
                UIView.animate(withDuration: 0.2) {
                    self.codeQuestCharacterMainLabel.transform = .identity
                    self.codeQuestCharacterAccessoryLabel.transform = .identity
                }
            }
        }
        
        let codeQuestAlert = UIAlertController(title: "🍕", message: "Программист сыт и доволен!\nПотрачено: \(codeQuestFeedCost) CP", preferredStyle: .alert)
        codeQuestAlert.addAction(UIAlertAction(title: "Отлично!", style: .default))
        present(codeQuestAlert, animated: true)
    }
    
    @objc private func codeQuestPlayButtonTapped() {
        let codeQuestMiniGamesVC = CodeQuestMiniGamesVC()
        codeQuestMiniGamesVC.hidesBottomBarWhenPushed = true
        navigationController?.pushViewController(codeQuestMiniGamesVC, animated: true)
    }
    
    @objc private func codeQuestTestButtonTapped() {
        if let codeQuestTabBarController = tabBarController {
            codeQuestTabBarController.selectedIndex = 1
        }
    }
    
    @objc private func codeQuestAchievementsButtonTapped() {
        let codeQuestAchievementsVC = CodeQuestAchievementsVC()
        navigationController?.pushViewController(codeQuestAchievementsVC, animated: true)
    }
}
