import UIKit

class CodeQuestAchievementCell: UICollectionViewCell {
    
    private let codeQuestEmojiLabel = UILabel()
    private let codeQuestTitleLabel = UILabel()
    private let codeQuestDescriptionLabel = UILabel()
    private let codeQuestLockedOverlay = UIView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        codeQuestSetupCell()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        codeQuestSetupCell()
    }
    
    private func codeQuestSetupCell() {
        backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyCardStyle(to: self)
        
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 50)
        codeQuestEmojiLabel.textAlignment = .center
        
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        
        codeQuestDescriptionLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        codeQuestDescriptionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDescriptionLabel.numberOfLines = 2
        
        codeQuestLockedOverlay.backgroundColor = UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 0.6)
        codeQuestLockedOverlay.layer.cornerRadius = 12
        
        [codeQuestEmojiLabel, codeQuestTitleLabel, codeQuestDescriptionLabel, codeQuestLockedOverlay].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestEmojiLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            codeQuestEmojiLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestEmojiLabel.widthAnchor.constraint(equalToConstant: 60),
            codeQuestEmojiLabel.heightAnchor.constraint(equalToConstant: 60),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestEmojiLabel.trailingAnchor, constant: 12),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            codeQuestDescriptionLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 4),
            codeQuestDescriptionLabel.leadingAnchor.constraint(equalTo: codeQuestEmojiLabel.trailingAnchor, constant: 12),
            codeQuestDescriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            codeQuestDescriptionLabel.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -12),
            
            codeQuestLockedOverlay.topAnchor.constraint(equalTo: contentView.topAnchor),
            codeQuestLockedOverlay.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            codeQuestLockedOverlay.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            codeQuestLockedOverlay.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    func codeQuestConfigure(with codeQuestAchievement: CodeQuestAchievement) {
        codeQuestEmojiLabel.text = codeQuestAchievement.codeQuestAchievementEmoji
        codeQuestTitleLabel.text = codeQuestAchievement.codeQuestAchievementTitle
        codeQuestDescriptionLabel.text = codeQuestAchievement.codeQuestAchievementDescription
        codeQuestLockedOverlay.isHidden = codeQuestAchievement.codeQuestAchievementIsUnlocked
        
        if codeQuestAchievement.codeQuestAchievementIsUnlocked {
            codeQuestAddPulseAnimation()
            codeQuestAddGlowEffect()
        } else {
            layer.removeAnimation(forKey: "pulse")
            layer.shadowOpacity = 0
        }
    }
}
