import UIKit

class CodeQuestConceptCell: UICollectionViewCell {
    
    private let codeQuestEmojiLabel = UILabel()
    private let codeQuestTitleLabel = UILabel()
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
        
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 60)
        codeQuestEmojiLabel.textAlignment = .center
        
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.textAlignment = .center
        codeQuestTitleLabel.numberOfLines = 2
        
        codeQuestLockedOverlay.backgroundColor = UIColor(red: 0.0, green: 0.0, blue: 0.0, alpha: 0.7)
        codeQuestLockedOverlay.layer.cornerRadius = 12
        
        [codeQuestEmojiLabel, codeQuestTitleLabel, codeQuestLockedOverlay].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestEmojiLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            codeQuestEmojiLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            codeQuestEmojiLabel.widthAnchor.constraint(equalToConstant: 60),
            codeQuestEmojiLabel.heightAnchor.constraint(equalToConstant: 60),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestEmojiLabel.bottomAnchor, constant: 8),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            codeQuestTitleLabel.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -12),
            
            codeQuestLockedOverlay.topAnchor.constraint(equalTo: contentView.topAnchor),
            codeQuestLockedOverlay.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            codeQuestLockedOverlay.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            codeQuestLockedOverlay.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    func codeQuestConfigure(with codeQuestConcept: CodeQuestConcept) {
        codeQuestEmojiLabel.text = codeQuestConcept.codeQuestConceptEmoji
        codeQuestTitleLabel.text = codeQuestConcept.codeQuestConceptTitle
        codeQuestLockedOverlay.isHidden = codeQuestConcept.codeQuestConceptIsUnlocked
        
        if codeQuestConcept.codeQuestConceptIsUnlocked {
            codeQuestAddGlowEffect()
        } else {
            layer.shadowOpacity = 0
        }
    }
}
