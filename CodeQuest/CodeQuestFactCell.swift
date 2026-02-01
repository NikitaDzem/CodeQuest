import UIKit

class CodeQuestFactCell: UICollectionViewCell {
    
    var codeQuestOnTap: (() -> Void)?
    
    private let codeQuestContainerView = UIView()
    private let codeQuestEmojiLabel = UILabel()
    private let codeQuestCategoryLabel = UILabel()
    private let codeQuestTitleLabel = UILabel()
    private let codeQuestDescriptionLabel = UILabel()
    private let codeQuestTapHintLabel = UILabel()
    private let codeQuestTapButton = UIButton(type: .system)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        codeQuestSetupCell()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        codeQuestSetupCell()
    }
    
    private func codeQuestSetupCell() {
        contentView.backgroundColor = .clear
        
        codeQuestContainerView.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyCardStyle(to: codeQuestContainerView)
        codeQuestContainerView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(codeQuestContainerView)
        
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 120)
        codeQuestEmojiLabel.textAlignment = .center
        
        codeQuestCategoryLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        codeQuestCategoryLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestCategoryLabel.textAlignment = .center
        
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 26, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.textAlignment = .center
        codeQuestTitleLabel.numberOfLines = 3
        codeQuestTitleLabel.adjustsFontSizeToFitWidth = true
        codeQuestTitleLabel.minimumScaleFactor = 0.7
        
        codeQuestDescriptionLabel.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        codeQuestDescriptionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDescriptionLabel.textAlignment = .center
        codeQuestDescriptionLabel.numberOfLines = 4
        codeQuestDescriptionLabel.adjustsFontSizeToFitWidth = true
        codeQuestDescriptionLabel.minimumScaleFactor = 0.8
        
        codeQuestTapHintLabel.text = "Нажмите, чтобы узнать больше"
        codeQuestTapHintLabel.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        codeQuestTapHintLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestTapHintLabel.textAlignment = .center
        
        codeQuestTapButton.setTitle("📖 Читать подробнее", for: .normal)
        codeQuestTapButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestPrimaryColor
        codeQuestTapButton.setTitleColor(.white, for: .normal)
        codeQuestTapButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyButtonStyle(to: codeQuestTapButton)
        codeQuestTapButton.addTarget(self, action: #selector(codeQuestTapButtonTapped), for: .touchUpInside)
        
        [codeQuestEmojiLabel, codeQuestCategoryLabel, codeQuestTitleLabel, codeQuestDescriptionLabel, codeQuestTapHintLabel, codeQuestTapButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestContainerView.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestContainerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            codeQuestContainerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            codeQuestContainerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            codeQuestContainerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -100),
            
            codeQuestEmojiLabel.topAnchor.constraint(equalTo: codeQuestContainerView.topAnchor, constant: 30),
            codeQuestEmojiLabel.centerXAnchor.constraint(equalTo: codeQuestContainerView.centerXAnchor),
            codeQuestEmojiLabel.widthAnchor.constraint(equalToConstant: 120),
            codeQuestEmojiLabel.heightAnchor.constraint(equalToConstant: 120),
            
            codeQuestCategoryLabel.topAnchor.constraint(equalTo: codeQuestEmojiLabel.bottomAnchor, constant: 16),
            codeQuestCategoryLabel.leadingAnchor.constraint(equalTo: codeQuestContainerView.leadingAnchor, constant: 20),
            codeQuestCategoryLabel.trailingAnchor.constraint(equalTo: codeQuestContainerView.trailingAnchor, constant: -20),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestCategoryLabel.bottomAnchor, constant: 10),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestContainerView.leadingAnchor, constant: 20),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestContainerView.trailingAnchor, constant: -20),
            
            codeQuestDescriptionLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 16),
            codeQuestDescriptionLabel.leadingAnchor.constraint(equalTo: codeQuestContainerView.leadingAnchor, constant: 20),
            codeQuestDescriptionLabel.trailingAnchor.constraint(equalTo: codeQuestContainerView.trailingAnchor, constant: -20),
            
            codeQuestTapHintLabel.topAnchor.constraint(equalTo: codeQuestDescriptionLabel.bottomAnchor, constant: 24),
            codeQuestTapHintLabel.leadingAnchor.constraint(equalTo: codeQuestContainerView.leadingAnchor, constant: 20),
            codeQuestTapHintLabel.trailingAnchor.constraint(equalTo: codeQuestContainerView.trailingAnchor, constant: -20),
            
            codeQuestTapButton.topAnchor.constraint(equalTo: codeQuestTapHintLabel.bottomAnchor, constant: 12),
            codeQuestTapButton.leadingAnchor.constraint(equalTo: codeQuestContainerView.leadingAnchor, constant: 40),
            codeQuestTapButton.trailingAnchor.constraint(equalTo: codeQuestContainerView.trailingAnchor, constant: -40),
            codeQuestTapButton.heightAnchor.constraint(equalToConstant: 50),
            codeQuestTapButton.bottomAnchor.constraint(lessThanOrEqualTo: codeQuestContainerView.bottomAnchor, constant: -30)
        ])
        
        let codeQuestTapGesture = UITapGestureRecognizer(target: self, action: #selector(codeQuestCellTapped))
        codeQuestContainerView.addGestureRecognizer(codeQuestTapGesture)
        codeQuestContainerView.isUserInteractionEnabled = true
    }
    
    func codeQuestConfigure(with codeQuestFact: CodeQuestFact) {
        codeQuestEmojiLabel.text = codeQuestFact.codeQuestFactEmoji
        codeQuestCategoryLabel.text = codeQuestFact.codeQuestFactCategory.rawValue
        codeQuestTitleLabel.text = codeQuestFact.codeQuestFactTitle
        codeQuestDescriptionLabel.text = codeQuestFact.codeQuestFactShortDescription
    }
    
    @objc private func codeQuestTapButtonTapped() {
        codeQuestOnTap?()
    }
    
    @objc private func codeQuestCellTapped() {
        codeQuestOnTap?()
    }
}
