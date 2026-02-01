import UIKit

class CodeQuestMissionDetailVC: UIViewController {
    
    var codeQuestMission: CodeQuestMission?
    private var codeQuestGradientLayer: CAGradientLayer!
    
    private let codeQuestLevelBadge = UILabel()
    private let codeQuestTitleLabel = UILabel()
    private let codeQuestDescriptionLabel = UILabel()
    private let codeQuestGoalLabel = UILabel()
    private let codeQuestTaskLabel = UILabel()
    private let codeQuestDetailsLabel = UILabel()
    private let codeQuestStartButton = UIButton(type: .system)
    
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
        title = "Детали миссии"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestLevelBadge.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        codeQuestLevelBadge.textColor = .white
        codeQuestLevelBadge.textAlignment = .center
        codeQuestLevelBadge.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestLevelBadge.layer.cornerRadius = 12
        codeQuestLevelBadge.clipsToBounds = true
        
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.numberOfLines = 0
        
        codeQuestDescriptionLabel.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        codeQuestDescriptionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDescriptionLabel.numberOfLines = 0
        
        codeQuestGoalLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        codeQuestGoalLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestGoalLabel.numberOfLines = 0
        
        codeQuestTaskLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        codeQuestTaskLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTaskLabel.numberOfLines = 0
        
        let codeQuestTaskContainer = UIView()
        codeQuestTaskContainer.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestTaskContainer.layer.cornerRadius = 8
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyCardStyle(to: codeQuestTaskContainer)
        codeQuestTaskContainer.translatesAutoresizingMaskIntoConstraints = false
        codeQuestTaskContainer.addSubview(codeQuestTaskLabel)
        
        codeQuestTaskLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            codeQuestTaskLabel.topAnchor.constraint(equalTo: codeQuestTaskContainer.topAnchor, constant: 12),
            codeQuestTaskLabel.leadingAnchor.constraint(equalTo: codeQuestTaskContainer.leadingAnchor, constant: 12),
            codeQuestTaskLabel.trailingAnchor.constraint(equalTo: codeQuestTaskContainer.trailingAnchor, constant: -12),
            codeQuestTaskLabel.bottomAnchor.constraint(equalTo: codeQuestTaskContainer.bottomAnchor, constant: -12)
        ])
        
        codeQuestDetailsLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        codeQuestDetailsLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDetailsLabel.numberOfLines = 0
        
        codeQuestStartButton.setTitle("💻 Открыть редактор", for: .normal)
        codeQuestStartButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestPrimaryColor
        codeQuestStartButton.setTitleColor(.white, for: .normal)
        codeQuestStartButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyButtonStyle(to: codeQuestStartButton)
        codeQuestStartButton.addTarget(self, action: #selector(codeQuestStartButtonTapped), for: .touchUpInside)
        
        [codeQuestLevelBadge, codeQuestTitleLabel, codeQuestDescriptionLabel, codeQuestGoalLabel, codeQuestTaskContainer, codeQuestDetailsLabel, codeQuestStartButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestLevelBadge.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            codeQuestLevelBadge.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestLevelBadge.widthAnchor.constraint(equalToConstant: 100),
            codeQuestLevelBadge.heightAnchor.constraint(equalToConstant: 28),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestLevelBadge.trailingAnchor, constant: 12),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestDescriptionLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 16),
            codeQuestDescriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestDescriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestGoalLabel.topAnchor.constraint(equalTo: codeQuestDescriptionLabel.bottomAnchor, constant: 20),
            codeQuestGoalLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestGoalLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestTaskContainer.topAnchor.constraint(equalTo: codeQuestGoalLabel.bottomAnchor, constant: 12),
            codeQuestTaskContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestTaskContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestDetailsLabel.topAnchor.constraint(equalTo: codeQuestTaskContainer.bottomAnchor, constant: 20),
            codeQuestDetailsLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestDetailsLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestStartButton.topAnchor.constraint(equalTo: codeQuestDetailsLabel.bottomAnchor, constant: 40),
            codeQuestStartButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestStartButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            codeQuestStartButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func codeQuestUpdateUI() {
        guard let codeQuestMission = codeQuestMission else { return }
        
        codeQuestLevelBadge.text = "Уровень \(codeQuestMission.codeQuestMissionLevel)"
        codeQuestTitleLabel.text = codeQuestMission.codeQuestMissionTitle
        codeQuestDescriptionLabel.text = codeQuestMission.codeQuestMissionDescription
        codeQuestGoalLabel.text = "🎯 Цель: \(codeQuestMission.codeQuestMissionGoal)"
        
        let codeQuestTaskText = "📝 Задача:\n\(codeQuestMission.codeQuestMissionTask)"
        let codeQuestTaskAttributed = NSMutableAttributedString(string: codeQuestTaskText)
        let codeQuestTaskRange = (codeQuestTaskText as NSString).range(of: "📝 Задача:")
        codeQuestTaskAttributed.addAttribute(.font, value: UIFont.systemFont(ofSize: 16, weight: .bold), range: codeQuestTaskRange)
        codeQuestTaskAttributed.addAttribute(.foregroundColor, value: CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor, range: codeQuestTaskRange)
        codeQuestTaskLabel.attributedText = codeQuestTaskAttributed
        
        var codeQuestDetailsText = "📊 Сложность: \(codeQuestMission.codeQuestMissionDifficulty.rawValue)\n"
        codeQuestDetailsText += "⚠️ Риск: \(codeQuestMission.codeQuestMissionRisk.rawValue)\n"
        
        var codeQuestRewardText = "⭐ Опыт: \(codeQuestMission.codeQuestMissionReward.codeQuestRewardExperiencePoints) XP"
        if codeQuestMission.codeQuestMissionReward.codeQuestRewardCodePoints > 0 {
            codeQuestRewardText += "\n💰 Очки: \(codeQuestMission.codeQuestMissionReward.codeQuestRewardCodePoints) CP"
        }
        codeQuestDetailsText += codeQuestRewardText
        
        if !codeQuestMission.codeQuestMissionUnlocksConcept.isEmpty {
            codeQuestDetailsText += "\n🔓 Открывает: \(codeQuestMission.codeQuestMissionUnlocksConcept)"
        }
        
        codeQuestDetailsLabel.text = codeQuestDetailsText
        
        codeQuestStartButton.isEnabled = codeQuestMission.codeQuestMissionStatus == .codeQuestAvailable || codeQuestMission.codeQuestMissionStatus == .codeQuestInProgress
    }
    
    @objc private func codeQuestStartButtonTapped() {
        guard let codeQuestMission = codeQuestMission else { return }
        
        let codeQuestEditorVC = CodeQuestCodeEditorVC()
        codeQuestEditorVC.codeQuestMission = codeQuestMission
        let codeQuestNavController = UINavigationController(rootViewController: codeQuestEditorVC)
        codeQuestNavController.modalPresentationStyle = .fullScreen
        present(codeQuestNavController, animated: true)
    }
}
