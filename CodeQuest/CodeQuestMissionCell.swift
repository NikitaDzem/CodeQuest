import UIKit

class CodeQuestMissionCell: UITableViewCell {
    
    private let codeQuestLevelBadge = UILabel()
    private let codeQuestTitleLabel = UILabel()
    private let codeQuestDescriptionLabel = UILabel()
    private let codeQuestGoalLabel = UILabel()
    private let codeQuestDifficultyLabel = UILabel()
    private let codeQuestRewardLabel = UILabel()
    private let codeQuestStatusLabel = UILabel()
    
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
        
        codeQuestLevelBadge.font = UIFont.systemFont(ofSize: 11, weight: .bold)
        codeQuestLevelBadge.textColor = .white
        codeQuestLevelBadge.textAlignment = .center
        codeQuestLevelBadge.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestLevelBadge.layer.cornerRadius = 10
        codeQuestLevelBadge.clipsToBounds = true
        
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 17, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.numberOfLines = 2
        codeQuestTitleLabel.lineBreakMode = .byTruncatingTail
        
        codeQuestDescriptionLabel.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        codeQuestDescriptionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDescriptionLabel.numberOfLines = 0
        codeQuestDescriptionLabel.lineBreakMode = .byWordWrapping
        
        codeQuestGoalLabel.font = UIFont.systemFont(ofSize: 12, weight: .semibold)
        codeQuestGoalLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestGoalLabel.numberOfLines = 2
        codeQuestGoalLabel.lineBreakMode = .byWordWrapping
        
        codeQuestDifficultyLabel.font = UIFont.systemFont(ofSize: 11, weight: .medium)
        codeQuestDifficultyLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDifficultyLabel.numberOfLines = 1
        codeQuestDifficultyLabel.adjustsFontSizeToFitWidth = true
        codeQuestDifficultyLabel.minimumScaleFactor = 0.7
        
        codeQuestRewardLabel.font = UIFont.systemFont(ofSize: 11, weight: .semibold)
        codeQuestRewardLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestSuccessColor
        codeQuestRewardLabel.numberOfLines = 1
        codeQuestRewardLabel.adjustsFontSizeToFitWidth = true
        codeQuestRewardLabel.minimumScaleFactor = 0.7
        
        codeQuestStatusLabel.font = UIFont.systemFont(ofSize: 11, weight: .medium)
        codeQuestStatusLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestStatusLabel.numberOfLines = 1
        codeQuestStatusLabel.adjustsFontSizeToFitWidth = true
        codeQuestStatusLabel.minimumScaleFactor = 0.7
        
        [codeQuestLevelBadge, codeQuestTitleLabel, codeQuestDescriptionLabel, codeQuestGoalLabel, codeQuestDifficultyLabel, codeQuestRewardLabel, codeQuestStatusLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestLevelBadge.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            codeQuestLevelBadge.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestLevelBadge.widthAnchor.constraint(equalToConstant: 50),
            codeQuestLevelBadge.heightAnchor.constraint(equalToConstant: 20),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestLevelBadge.trailingAnchor, constant: 12),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            codeQuestDescriptionLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 6),
            codeQuestDescriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestDescriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            codeQuestGoalLabel.topAnchor.constraint(equalTo: codeQuestDescriptionLabel.bottomAnchor, constant: 8),
            codeQuestGoalLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestGoalLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            codeQuestDifficultyLabel.topAnchor.constraint(equalTo: codeQuestGoalLabel.bottomAnchor, constant: 10),
            codeQuestDifficultyLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestDifficultyLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 90),
            
            codeQuestRewardLabel.topAnchor.constraint(equalTo: codeQuestGoalLabel.bottomAnchor, constant: 10),
            codeQuestRewardLabel.leadingAnchor.constraint(equalTo: codeQuestDifficultyLabel.trailingAnchor, constant: 10),
            codeQuestRewardLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 110),
            
            codeQuestStatusLabel.topAnchor.constraint(equalTo: codeQuestGoalLabel.bottomAnchor, constant: 10),
            codeQuestStatusLabel.leadingAnchor.constraint(greaterThanOrEqualTo: codeQuestRewardLabel.trailingAnchor, constant: 8),
            codeQuestStatusLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            codeQuestStatusLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            codeQuestStatusLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 80)
        ])
    }
    
    func codeQuestConfigure(with codeQuestMission: CodeQuestMission) {
        codeQuestLevelBadge.text = "Уровень \(codeQuestMission.codeQuestMissionLevel)"
        codeQuestTitleLabel.text = codeQuestMission.codeQuestMissionTitle
        codeQuestDescriptionLabel.text = codeQuestMission.codeQuestMissionDescription
        codeQuestGoalLabel.text = "🎯 \(codeQuestMission.codeQuestMissionGoal)"
        codeQuestDifficultyLabel.text = "📊 \(codeQuestMission.codeQuestMissionDifficulty.rawValue)"
        
        var codeQuestRewardText = "⭐ \(codeQuestMission.codeQuestMissionReward.codeQuestRewardExperiencePoints) XP"
        if codeQuestMission.codeQuestMissionReward.codeQuestRewardCodePoints > 0 {
            codeQuestRewardText += " • 💰 \(codeQuestMission.codeQuestMissionReward.codeQuestRewardCodePoints) CP"
        }
        codeQuestRewardLabel.text = codeQuestRewardText
        
        codeQuestStatusLabel.text = "📌 \(codeQuestMission.codeQuestMissionStatus.rawValue)"
        
        if codeQuestMission.codeQuestMissionStatus == .codeQuestLocked {
            alpha = 0.6
        } else {
            alpha = 1.0
        }
    }
}
