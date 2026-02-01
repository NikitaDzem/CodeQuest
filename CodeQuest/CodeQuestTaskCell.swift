import UIKit

class CodeQuestTaskCell: UITableViewCell {
    
    private let codeQuestTitleLabel = UILabel()
    private let codeQuestDescriptionLabel = UILabel()
    private let codeQuestDifficultyLabel = UILabel()
    private let codeQuestStatusLabel = UILabel()
    private let codeQuestPointsLabel = UILabel()
    private let codeQuestRunButton = UIButton(type: .system)
    private let codeQuestCompareButton = UIButton(type: .system)
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        codeQuestSetupCell()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        codeQuestSetupCell()
    }
    
    private func codeQuestSetupCell() {
        backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyCardStyle(to: self)
        selectionStyle = .none
        
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        
        codeQuestDescriptionLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        codeQuestDescriptionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDescriptionLabel.numberOfLines = 2
        
        codeQuestDifficultyLabel.font = UIFont.systemFont(ofSize: 12, weight: .semibold)
        codeQuestDifficultyLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestStatusLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        codeQuestStatusLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        
        codeQuestPointsLabel.font = UIFont.systemFont(ofSize: 11, weight: .medium)
        codeQuestPointsLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestRunButton.setTitle("▶️ Запустить", for: .normal)
        codeQuestRunButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestPrimaryColor
        codeQuestRunButton.setTitleColor(.white, for: .normal)
        codeQuestRunButton.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyButtonStyle(to: codeQuestRunButton)
        codeQuestRunButton.addTarget(self, action: #selector(codeQuestRunButtonAction), for: .touchUpInside)
        
        codeQuestCompareButton.setTitle("✓ Сравнить", for: .normal)
        codeQuestCompareButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestSuccessColor
        codeQuestCompareButton.setTitleColor(.white, for: .normal)
        codeQuestCompareButton.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyButtonStyle(to: codeQuestCompareButton)
        codeQuestCompareButton.addTarget(self, action: #selector(codeQuestCompareButtonAction), for: .touchUpInside)
        
        [codeQuestTitleLabel, codeQuestDescriptionLabel, codeQuestDifficultyLabel, codeQuestStatusLabel, codeQuestPointsLabel, codeQuestRunButton, codeQuestCompareButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestTitleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            codeQuestDescriptionLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 4),
            codeQuestDescriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestDescriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            codeQuestPointsLabel.topAnchor.constraint(equalTo: codeQuestDescriptionLabel.bottomAnchor, constant: 4),
            codeQuestPointsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestPointsLabel.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -16),
            
            codeQuestDifficultyLabel.topAnchor.constraint(equalTo: codeQuestPointsLabel.bottomAnchor, constant: 8),
            codeQuestDifficultyLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            
            codeQuestStatusLabel.topAnchor.constraint(equalTo: codeQuestPointsLabel.bottomAnchor, constant: 8),
            codeQuestStatusLabel.leadingAnchor.constraint(equalTo: codeQuestDifficultyLabel.trailingAnchor, constant: 16),
            
            codeQuestRunButton.topAnchor.constraint(equalTo: codeQuestDifficultyLabel.bottomAnchor, constant: 8),
            codeQuestRunButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestRunButton.widthAnchor.constraint(equalToConstant: 100),
            codeQuestRunButton.heightAnchor.constraint(equalToConstant: 32),
            codeQuestRunButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            
            codeQuestCompareButton.topAnchor.constraint(equalTo: codeQuestDifficultyLabel.bottomAnchor, constant: 8),
            codeQuestCompareButton.leadingAnchor.constraint(equalTo: codeQuestRunButton.trailingAnchor, constant: 12),
            codeQuestCompareButton.widthAnchor.constraint(equalToConstant: 100),
            codeQuestCompareButton.heightAnchor.constraint(equalToConstant: 32),
            codeQuestCompareButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }
    
    func codeQuestConfigure(with codeQuestTask: CodeQuestTask) {
        codeQuestTitleLabel.text = codeQuestTask.codeQuestTaskTitle
        codeQuestDescriptionLabel.text = codeQuestTask.codeQuestTaskDescription
        codeQuestPointsLabel.text = "💰 \(codeQuestTask.codeQuestTaskCodePoints) CP • ⭐ \(codeQuestTask.codeQuestTaskExperiencePoints) XP"
        codeQuestDifficultyLabel.text = "📊 \(codeQuestTask.codeQuestTaskDifficulty.rawValue)"
        codeQuestStatusLabel.text = "📌 \(codeQuestTask.codeQuestTaskStatus.rawValue)"
        
        if codeQuestTask.codeQuestTaskStatus == .codeQuestCompleted {
            backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground.withAlphaComponent(0.5)
            codeQuestCompareButton.isEnabled = false
            codeQuestCompareButton.alpha = 0.6
        } else {
            backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
            codeQuestCompareButton.isEnabled = true
            codeQuestCompareButton.alpha = 1.0
        }
    }
    
    @objc private func codeQuestRunButtonAction() {
    }
    
    @objc private func codeQuestCompareButtonAction() {
    }
    
    private func codeQuestFindViewController() -> UIViewController? {
        var codeQuestResponder: UIResponder? = self
        while codeQuestResponder != nil {
            codeQuestResponder = codeQuestResponder?.next
            if let codeQuestVC = codeQuestResponder as? UIViewController {
                return codeQuestVC
            }
        }
        return nil
    }
}
