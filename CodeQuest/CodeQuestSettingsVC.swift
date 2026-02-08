import UIKit
import SafariServices

class CodeQuestSettingsVC: UIViewController {
    
    private var codeQuestSettingsViewModel: CodeQuestSettingsViewModel!
    private let codeQuestScrollView = UIScrollView()
    private let codeQuestContentView = UIView()
    private var codeQuestGradientLayer: CAGradientLayer!
    private var codeQuestStatsCards: [UIView] = []
    private var codeQuestUserDefaultsCards: [UIView] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestSettingsViewModel = CodeQuestSettingsViewModel()
        codeQuestSetupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if codeQuestSettingsViewModel != nil && codeQuestContentView.superview != nil {
            codeQuestUpdateAllData()
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
        codeQuestScrollView.contentSize = codeQuestContentView.frame.size
    }
    
    private func codeQuestSetupUI() {
        title = "⚙️ Настройки"
        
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
        
        DispatchQueue.main.async { [weak self] in
            self?.codeQuestUpdateAllData()
        }
    }
    
    private func codeQuestUpdateAllData() {
        guard codeQuestSettingsViewModel != nil else { return }
        guard codeQuestContentView.superview != nil else { return }
        
        codeQuestStatsCards.forEach { $0.removeFromSuperview() }
        codeQuestStatsCards.removeAll()
        codeQuestUserDefaultsCards.forEach { $0.removeFromSuperview() }
        codeQuestUserDefaultsCards.removeAll()
        
        var codeQuestLastView: UIView = codeQuestContentView
        
        codeQuestLastView = codeQuestCreateBotModeSection(lastView: codeQuestLastView)
        codeQuestLastView = codeQuestCreateStatsSection(lastView: codeQuestLastView)
        codeQuestLastView = codeQuestCreateUserDefaultsSection(lastView: codeQuestLastView)
        codeQuestLastView = codeQuestCreateDataSection(lastView: codeQuestLastView)
        codeQuestLastView = codeQuestCreateVersionSection(lastView: codeQuestLastView)
        
        codeQuestLastView.bottomAnchor.constraint(equalTo: codeQuestContentView.bottomAnchor, constant: -20).isActive = true
    }
    
    private func codeQuestCreateBotModeSection(lastView: UIView) -> UIView {
        let codeQuestSectionCard = UIView()
        codeQuestSectionCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestSectionCard.layer.cornerRadius = 16
        codeQuestSectionCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestSectionCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestSectionCard.layer.shadowRadius = 8
        codeQuestSectionCard.layer.shadowOpacity = 0.3
        codeQuestSectionCard.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.addSubview(codeQuestSectionCard)
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = "🤖 CodeQuestBot"
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestSectionCard.addSubview(codeQuestTitleLabel)
        
        let codeQuestSegmentedControl = UISegmentedControl(items: ["Обучающий", "Строгий", "Молчаливый"])
        if let codeQuestViewModel = codeQuestSettingsViewModel {
            codeQuestSegmentedControl.selectedSegmentIndex = codeQuestViewModel.codeQuestGetBotModeIndex()
        }
        codeQuestSegmentedControl.addTarget(self, action: #selector(codeQuestBotModeChanged(_:)), for: .valueChanged)
        codeQuestSegmentedControl.backgroundColor = UIColor.white.withAlphaComponent(0.1)
        codeQuestSegmentedControl.selectedSegmentTintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestSegmentedControl.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        codeQuestSegmentedControl.setTitleTextAttributes([.foregroundColor: UIColor.white.withAlphaComponent(0.7)], for: .normal)
        codeQuestSegmentedControl.translatesAutoresizingMaskIntoConstraints = false
        codeQuestSectionCard.addSubview(codeQuestSegmentedControl)
        
        NSLayoutConstraint.activate([
            codeQuestSectionCard.topAnchor.constraint(equalTo: lastView == codeQuestContentView ? codeQuestContentView.topAnchor : lastView.bottomAnchor, constant: lastView == codeQuestContentView ? 20 : 16),
            codeQuestSectionCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestSectionCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestSectionCard.topAnchor, constant: 20),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20),
            
            codeQuestSegmentedControl.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 16),
            codeQuestSegmentedControl.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
            codeQuestSegmentedControl.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20),
            codeQuestSegmentedControl.bottomAnchor.constraint(equalTo: codeQuestSectionCard.bottomAnchor, constant: -20),
            codeQuestSegmentedControl.heightAnchor.constraint(equalToConstant: 36)
        ])
        
        return codeQuestSectionCard
    }
    
    private func codeQuestCreateStatsSection(lastView: UIView) -> UIView {
        let codeQuestSectionCard = UIView()
        codeQuestSectionCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestSectionCard.layer.cornerRadius = 16
        codeQuestSectionCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestSectionCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestSectionCard.layer.shadowRadius = 8
        codeQuestSectionCard.layer.shadowOpacity = 0.3
        codeQuestSectionCard.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.addSubview(codeQuestSectionCard)
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = "📊 Статистика"
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestSectionCard.addSubview(codeQuestTitleLabel)
        
        let codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        
        let codeQuestStats = [
            ("💰", "Монеты (CP)", "\(codeQuestProgress.codeQuestUserTotalCodePoints)"),
            ("⭐", "Опыт (XP)", "\(codeQuestProgress.codeQuestUserTotalExperiencePoints)"),
            ("🎯", "Миссий выполнено", "\(codeQuestProgress.codeQuestUserMissionsCompleted)"),
            ("✅", "Задач решено", "\(codeQuestProgress.codeQuestUserTasksCompleted)"),
            ("📚", "Концепций изучено", "\(codeQuestProgress.codeQuestUserConceptsUnlocked)"),
            ("🏆", "Достижений разблокировано", "\(codeQuestProgress.codeQuestUserAchievementsUnlocked)")
        ]
        
        var codeQuestLastStatView: UIView = codeQuestTitleLabel
        
        for (index, codeQuestStat) in codeQuestStats.enumerated() {
            let codeQuestStatView = codeQuestCreateStatRow(emoji: codeQuestStat.0, title: codeQuestStat.1, value: codeQuestStat.2)
            codeQuestSectionCard.addSubview(codeQuestStatView)
            codeQuestStatsCards.append(codeQuestStatView)
            
            NSLayoutConstraint.activate([
                codeQuestStatView.topAnchor.constraint(equalTo: codeQuestLastStatView.bottomAnchor, constant: index == 0 ? 16 : 12),
                codeQuestStatView.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
                codeQuestStatView.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20)
            ])
            codeQuestLastStatView = codeQuestStatView
        }
        
        NSLayoutConstraint.activate([
            codeQuestSectionCard.topAnchor.constraint(equalTo: lastView.bottomAnchor, constant: 16),
            codeQuestSectionCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestSectionCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestSectionCard.topAnchor, constant: 20),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20),
            
            codeQuestLastStatView.bottomAnchor.constraint(equalTo: codeQuestSectionCard.bottomAnchor, constant: -20)
        ])
        
        return codeQuestSectionCard
    }
    
    private func codeQuestCreateStatRow(emoji: String, title: String, value: String) -> UIView {
        let codeQuestRowView = UIView()
        codeQuestRowView.translatesAutoresizingMaskIntoConstraints = false
        
        let codeQuestEmojiLabel = UILabel()
        codeQuestEmojiLabel.text = emoji
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 24)
        codeQuestEmojiLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestRowView.addSubview(codeQuestEmojiLabel)
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = title
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestRowView.addSubview(codeQuestTitleLabel)
        
        let codeQuestValueLabel = UILabel()
        codeQuestValueLabel.text = value
        codeQuestValueLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestValueLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestValueLabel.textAlignment = .right
        codeQuestValueLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestRowView.addSubview(codeQuestValueLabel)
        
        NSLayoutConstraint.activate([
            codeQuestRowView.heightAnchor.constraint(equalToConstant: 40),
            
            codeQuestEmojiLabel.leadingAnchor.constraint(equalTo: codeQuestRowView.leadingAnchor),
            codeQuestEmojiLabel.centerYAnchor.constraint(equalTo: codeQuestRowView.centerYAnchor),
            codeQuestEmojiLabel.widthAnchor.constraint(equalToConstant: 32),
            
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestEmojiLabel.trailingAnchor, constant: 12),
            codeQuestTitleLabel.centerYAnchor.constraint(equalTo: codeQuestRowView.centerYAnchor),
            
            codeQuestValueLabel.trailingAnchor.constraint(equalTo: codeQuestRowView.trailingAnchor),
            codeQuestValueLabel.centerYAnchor.constraint(equalTo: codeQuestRowView.centerYAnchor),
            codeQuestValueLabel.leadingAnchor.constraint(greaterThanOrEqualTo: codeQuestTitleLabel.trailingAnchor, constant: 12)
        ])
        
        return codeQuestRowView
    }
    
    private func codeQuestCreateUserDefaultsSection(lastView: UIView) -> UIView {
        let codeQuestSectionCard = UIView()
        codeQuestSectionCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestSectionCard.layer.cornerRadius = 16
        codeQuestSectionCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestSectionCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestSectionCard.layer.shadowRadius = 8
        codeQuestSectionCard.layer.shadowOpacity = 0.3
        codeQuestSectionCard.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.addSubview(codeQuestSectionCard)
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = "🔍 Локальное хранилище (5 случайных)"
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestSectionCard.addSubview(codeQuestTitleLabel)
        
        let codeQuestAllKeys = [
            ("CodeQuestTasksCompleted", "Задач выполнено"),
            ("CodeQuestMissionsCompleted", "Миссий выполнено"),
            ("CodeQuestConceptsUnlocked", "Концепций разблокировано"),
            ("CodeQuestTestsCompleted", "Тестов пройдено"),
            ("CodeQuestMiniGamesWon", "Мини-игр выиграно"),
            ("CodeQuestDaysActive", "Дней активности"),
            ("CodeQuestPerfectTests", "Идеальных тестов"),
            ("CodeQuestLastLevel", "Последний уровень"),
            ("CodeQuestLastProgressXP", "Последний прогресс XP"),
            ("CodeQuestProgrammerFood", "Еда программиста")
        ]
        
        let codeQuestRandomKeys = Array(codeQuestAllKeys.shuffled().prefix(5))
        
        var codeQuestLastKeyView: UIView = codeQuestTitleLabel
        
        for (index, codeQuestKey) in codeQuestRandomKeys.enumerated() {
            let codeQuestValue = UserDefaults.standard.object(forKey: codeQuestKey.0)
            let codeQuestValueString: String
            if let codeQuestInt = codeQuestValue as? Int {
                codeQuestValueString = "\(codeQuestInt)"
            } else if let codeQuestString = codeQuestValue as? String {
                codeQuestValueString = codeQuestString
            } else if let codeQuestBool = codeQuestValue as? Bool {
                codeQuestValueString = codeQuestBool ? "Да" : "Нет"
            } else if let codeQuestDate = codeQuestValue as? Date {
                let codeQuestFormatter = DateFormatter()
                codeQuestFormatter.dateStyle = .short
                codeQuestFormatter.timeStyle = .short
                codeQuestValueString = codeQuestFormatter.string(from: codeQuestDate)
            } else {
                codeQuestValueString = "Н/Д"
            }
            
            let codeQuestKeyView = codeQuestCreateStatRow(emoji: "📌", title: codeQuestKey.1, value: codeQuestValueString)
            codeQuestSectionCard.addSubview(codeQuestKeyView)
            codeQuestUserDefaultsCards.append(codeQuestKeyView)
            
            NSLayoutConstraint.activate([
                codeQuestKeyView.topAnchor.constraint(equalTo: codeQuestLastKeyView.bottomAnchor, constant: index == 0 ? 16 : 12),
                codeQuestKeyView.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
                codeQuestKeyView.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20)
            ])
            codeQuestLastKeyView = codeQuestKeyView
        }
        
        NSLayoutConstraint.activate([
            codeQuestSectionCard.topAnchor.constraint(equalTo: lastView.bottomAnchor, constant: 16),
            codeQuestSectionCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestSectionCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestSectionCard.topAnchor, constant: 20),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20),
            
            codeQuestLastKeyView.bottomAnchor.constraint(equalTo: codeQuestSectionCard.bottomAnchor, constant: -20)
        ])
        
        return codeQuestSectionCard
    }
    
    private func codeQuestCreateDataSection(lastView: UIView) -> UIView {
        let codeQuestSectionCard = UIView()
        codeQuestSectionCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestSectionCard.layer.cornerRadius = 16
        codeQuestSectionCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestSectionCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestSectionCard.layer.shadowRadius = 8
        codeQuestSectionCard.layer.shadowOpacity = 0.3
        codeQuestSectionCard.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.addSubview(codeQuestSectionCard)
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = "📁 Данные"
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestSectionCard.addSubview(codeQuestTitleLabel)
        
        let codeQuestPrivacyButton = codeQuestCreateActionButton(title: "🔒 Политика конфиденциальности", color: CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary)
        codeQuestPrivacyButton.addTarget(self, action: #selector(codeQuestShowPrivacyPolicy), for: .touchUpInside)
        
        let codeQuestTermsButton = codeQuestCreateActionButton(title: "📄 Условия использования", color: CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary)
        codeQuestTermsButton.addTarget(self, action: #selector(codeQuestShowTermsOfService), for: .touchUpInside)
        
        let codeQuestResetButton = codeQuestCreateActionButton(title: "🗑️ Сбросить все данные", color: .systemRed)
        codeQuestResetButton.addTarget(self, action: #selector(codeQuestShowResetConfirmation), for: .touchUpInside)
        
        [codeQuestPrivacyButton, codeQuestTermsButton, codeQuestResetButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestSectionCard.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestSectionCard.topAnchor.constraint(equalTo: lastView.bottomAnchor, constant: 16),
            codeQuestSectionCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestSectionCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestSectionCard.topAnchor, constant: 20),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20),
            
            codeQuestPrivacyButton.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 16),
            codeQuestPrivacyButton.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
            codeQuestPrivacyButton.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20),
            codeQuestPrivacyButton.heightAnchor.constraint(equalToConstant: 50),
            
            codeQuestTermsButton.topAnchor.constraint(equalTo: codeQuestPrivacyButton.bottomAnchor, constant: 12),
            codeQuestTermsButton.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
            codeQuestTermsButton.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20),
            codeQuestTermsButton.heightAnchor.constraint(equalToConstant: 50),
            
            codeQuestResetButton.topAnchor.constraint(equalTo: codeQuestTermsButton.bottomAnchor, constant: 12),
            codeQuestResetButton.leadingAnchor.constraint(equalTo: codeQuestSectionCard.leadingAnchor, constant: 20),
            codeQuestResetButton.trailingAnchor.constraint(equalTo: codeQuestSectionCard.trailingAnchor, constant: -20),
            codeQuestResetButton.heightAnchor.constraint(equalToConstant: 50),
            codeQuestResetButton.bottomAnchor.constraint(equalTo: codeQuestSectionCard.bottomAnchor, constant: -20)
        ])
        
        return codeQuestSectionCard
    }
    
    private func codeQuestCreateActionButton(title: String, color: UIColor) -> UIButton {
        let codeQuestButton = UIButton(type: .system)
        codeQuestButton.setTitle(title, for: .normal)
        codeQuestButton.setTitleColor(color, for: .normal)
        codeQuestButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        codeQuestButton.backgroundColor = UIColor.white.withAlphaComponent(0.1)
        codeQuestButton.layer.cornerRadius = 12
        codeQuestButton.layer.borderWidth = 1
        codeQuestButton.layer.borderColor = color.withAlphaComponent(0.3).cgColor
        return codeQuestButton
    }
    
    private func codeQuestCreateVersionSection(lastView: UIView) -> UIView {
        let codeQuestVersionLabel = UILabel()
        codeQuestVersionLabel.text = "Версия 1.0"
        codeQuestVersionLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        codeQuestVersionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestVersionLabel.textAlignment = .center
        codeQuestVersionLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.addSubview(codeQuestVersionLabel)
        
        NSLayoutConstraint.activate([
            codeQuestVersionLabel.topAnchor.constraint(equalTo: lastView.bottomAnchor, constant: 20),
            codeQuestVersionLabel.centerXAnchor.constraint(equalTo: codeQuestContentView.centerXAnchor),
            codeQuestVersionLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 20),
            codeQuestVersionLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -20)
        ])
        
        return codeQuestVersionLabel
    }
    
    @objc private func codeQuestBotModeChanged(_ sender: UISegmentedControl) {
        guard let codeQuestViewModel = codeQuestSettingsViewModel else { return }
        let codeQuestMode: CodeQuestBotMode
        switch sender.selectedSegmentIndex {
        case 0:
            codeQuestMode = .codeQuestSupportive
        case 1:
            codeQuestMode = .codeQuestStrict
        case 2:
            codeQuestMode = .codeQuestSilent
        default:
            codeQuestMode = .codeQuestSupportive
        }
        codeQuestViewModel.codeQuestSaveBotMode(codeQuestMode)
    }
    
    @objc private func codeQuestShowPrivacyPolicy() {
        if let codeQuestURL = URL(string: "https://example.com/privacy") {
            let codeQuestSafariVC = SFSafariViewController(url: codeQuestURL)
            present(codeQuestSafariVC, animated: true)
        }
    }
    
    @objc private func codeQuestShowTermsOfService() {
        if let codeQuestURL = URL(string: "https://example.com/terms") {
            let codeQuestSafariVC = SFSafariViewController(url: codeQuestURL)
            present(codeQuestSafariVC, animated: true)
        }
    }
    
    @objc private func codeQuestShowResetConfirmation() {
        let codeQuestAlert = UIAlertController(
            title: "Сбросить все данные?",
            message: "Это действие нельзя отменить. Все ваши достижения, прогресс и настройки будут удалены.",
            preferredStyle: .alert
        )
        
        codeQuestAlert.addAction(UIAlertAction(title: "Отмена", style: .cancel))
        codeQuestAlert.addAction(UIAlertAction(title: "Сбросить", style: .destructive) { _ in
            guard let codeQuestViewModel = self.codeQuestSettingsViewModel else { return }
            codeQuestViewModel.codeQuestResetAllData()
            self.codeQuestUpdateAllData()
            let codeQuestSuccessAlert = UIAlertController(
                title: "Данные сброшены",
                message: "Все данные были успешно удалены.",
                preferredStyle: .alert
            )
            codeQuestSuccessAlert.addAction(UIAlertAction(title: "ОК", style: .default))
            self.present(codeQuestSuccessAlert, animated: true)
        })
        
        present(codeQuestAlert, animated: true)
    }
}
