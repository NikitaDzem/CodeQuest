import UIKit

class CodeQuestFactDetailVC: UIViewController {
    
    var codeQuestFact: CodeQuestFact?
    private var codeQuestGradientLayer: CAGradientLayer!
    private var codeQuestScrollView: UIScrollView!
    private var codeQuestContentView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestSetupUI()
        codeQuestSetupScrollView()
        codeQuestUpdateUI()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "Факт"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
    }
    
    private func codeQuestSetupScrollView() {
        codeQuestScrollView = UIScrollView()
        codeQuestScrollView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestScrollView.backgroundColor = .clear
        view.addSubview(codeQuestScrollView)
        
        codeQuestContentView = UIView()
        codeQuestContentView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.backgroundColor = .clear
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
        guard let codeQuestFact = codeQuestFact else { return }
        
        codeQuestContentView.subviews.forEach { $0.removeFromSuperview() }
        
        let codeQuestEmojiLabel = UILabel()
        codeQuestEmojiLabel.text = codeQuestFact.codeQuestFactEmoji
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 100)
        codeQuestEmojiLabel.textAlignment = .center
        
        let codeQuestCategoryLabel = UILabel()
        codeQuestCategoryLabel.text = codeQuestFact.codeQuestFactCategory.rawValue
        codeQuestCategoryLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        codeQuestCategoryLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestCategoryLabel.textAlignment = .center
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = codeQuestFact.codeQuestFactTitle
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.textAlignment = .center
        codeQuestTitleLabel.numberOfLines = 0
        
        let codeQuestContentLabel = UILabel()
        codeQuestContentLabel.text = codeQuestFact.codeQuestFactFullContent
        codeQuestContentLabel.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        codeQuestContentLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestContentLabel.numberOfLines = 0
        codeQuestContentLabel.lineBreakMode = .byWordWrapping
        
        [codeQuestEmojiLabel, codeQuestCategoryLabel, codeQuestTitleLabel, codeQuestContentLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestContentView.addSubview($0)
        }
        
        var codeQuestLastView: UIView = codeQuestEmojiLabel
        
        NSLayoutConstraint.activate([
            codeQuestEmojiLabel.topAnchor.constraint(equalTo: codeQuestContentView.topAnchor, constant: 20),
            codeQuestEmojiLabel.centerXAnchor.constraint(equalTo: codeQuestContentView.centerXAnchor),
            codeQuestEmojiLabel.widthAnchor.constraint(equalToConstant: 120),
            codeQuestEmojiLabel.heightAnchor.constraint(equalToConstant: 120),
            
            codeQuestCategoryLabel.topAnchor.constraint(equalTo: codeQuestEmojiLabel.bottomAnchor, constant: 16),
            codeQuestCategoryLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 20),
            codeQuestCategoryLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -20),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestCategoryLabel.bottomAnchor, constant: 12),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 20),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -20),
            
            codeQuestContentLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 24),
            codeQuestContentLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 20),
            codeQuestContentLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -20)
        ])
        
        codeQuestLastView = codeQuestContentLabel
        
        if !codeQuestFact.codeQuestFactInterestingDetails.isEmpty {
            let codeQuestDetailsTitleLabel = UILabel()
            codeQuestDetailsTitleLabel.text = "🔍 Интересные детали"
            codeQuestDetailsTitleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
            codeQuestDetailsTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
            codeQuestDetailsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
            codeQuestContentView.addSubview(codeQuestDetailsTitleLabel)
            
            NSLayoutConstraint.activate([
                codeQuestDetailsTitleLabel.topAnchor.constraint(equalTo: codeQuestLastView.bottomAnchor, constant: 32),
                codeQuestDetailsTitleLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 20),
                codeQuestDetailsTitleLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -20)
            ])
            
            codeQuestLastView = codeQuestDetailsTitleLabel
            
            for (codeQuestIndex, codeQuestDetail) in codeQuestFact.codeQuestFactInterestingDetails.enumerated() {
                let codeQuestDetailView = codeQuestCreateDetailCard(text: codeQuestDetail, index: codeQuestIndex)
                codeQuestContentView.addSubview(codeQuestDetailView)
                
                NSLayoutConstraint.activate([
                    codeQuestDetailView.topAnchor.constraint(equalTo: codeQuestLastView.bottomAnchor, constant: 12),
                    codeQuestDetailView.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 20),
                    codeQuestDetailView.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -20)
                ])
                
                codeQuestLastView = codeQuestDetailView
            }
        }
        
        if !codeQuestFact.codeQuestFactExamples.isEmpty {
            let codeQuestExamplesTitleLabel = UILabel()
            codeQuestExamplesTitleLabel.text = "💡 Примеры"
            codeQuestExamplesTitleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
            codeQuestExamplesTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
            codeQuestExamplesTitleLabel.translatesAutoresizingMaskIntoConstraints = false
            codeQuestContentView.addSubview(codeQuestExamplesTitleLabel)
            
            NSLayoutConstraint.activate([
                codeQuestExamplesTitleLabel.topAnchor.constraint(equalTo: codeQuestLastView.bottomAnchor, constant: 32),
                codeQuestExamplesTitleLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 20),
                codeQuestExamplesTitleLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -20)
            ])
            
            codeQuestLastView = codeQuestExamplesTitleLabel
            
            for (codeQuestIndex, codeQuestExample) in codeQuestFact.codeQuestFactExamples.enumerated() {
                let codeQuestExampleView = codeQuestCreateExampleCard(text: codeQuestExample, index: codeQuestIndex)
                codeQuestContentView.addSubview(codeQuestExampleView)
                
                NSLayoutConstraint.activate([
                    codeQuestExampleView.topAnchor.constraint(equalTo: codeQuestLastView.bottomAnchor, constant: 12),
                    codeQuestExampleView.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 20),
                    codeQuestExampleView.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -20)
                ])
                
                codeQuestLastView = codeQuestExampleView
            }
        }
        
        codeQuestLastView.bottomAnchor.constraint(equalTo: codeQuestContentView.bottomAnchor, constant: -40).isActive = true
    }
    
    private func codeQuestCreateDetailCard(text: String, index: Int) -> UIView {
        let codeQuestCard = UIView()
        codeQuestCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyCardStyle(to: codeQuestCard)
        codeQuestCard.translatesAutoresizingMaskIntoConstraints = false
        
        let codeQuestNumberLabel = UILabel()
        codeQuestNumberLabel.text = "\(index + 1)"
        codeQuestNumberLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        codeQuestNumberLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestNumberLabel.textAlignment = .center
        codeQuestNumberLabel.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.2)
        codeQuestNumberLabel.layer.cornerRadius = 20
        codeQuestNumberLabel.clipsToBounds = true
        
        let codeQuestTextLabel = UILabel()
        codeQuestTextLabel.text = text
        codeQuestTextLabel.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        codeQuestTextLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestTextLabel.numberOfLines = 0
        
        [codeQuestNumberLabel, codeQuestTextLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestCard.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestNumberLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 16),
            codeQuestNumberLabel.topAnchor.constraint(equalTo: codeQuestCard.topAnchor, constant: 16),
            codeQuestNumberLabel.widthAnchor.constraint(equalToConstant: 40),
            codeQuestNumberLabel.heightAnchor.constraint(equalToConstant: 40),
            
            codeQuestTextLabel.leadingAnchor.constraint(equalTo: codeQuestNumberLabel.trailingAnchor, constant: 12),
            codeQuestTextLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -16),
            codeQuestTextLabel.topAnchor.constraint(equalTo: codeQuestCard.topAnchor, constant: 16),
            codeQuestTextLabel.bottomAnchor.constraint(equalTo: codeQuestCard.bottomAnchor, constant: -16)
        ])
        
        return codeQuestCard
    }
    
    private func codeQuestCreateExampleCard(text: String, index: Int) -> UIView {
        let codeQuestCard = UIView()
        codeQuestCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyCardStyle(to: codeQuestCard)
        codeQuestCard.translatesAutoresizingMaskIntoConstraints = false
        
        let codeQuestCodeContainer = UIView()
        codeQuestCodeContainer.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        codeQuestCodeContainer.layer.cornerRadius = 8
        codeQuestCodeContainer.translatesAutoresizingMaskIntoConstraints = false
        
        let codeQuestCodeLabel = UILabel()
        codeQuestCodeLabel.text = text
        codeQuestCodeLabel.font = UIFont.monospacedSystemFont(ofSize: 14, weight: .regular)
        codeQuestCodeLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestCodeLabel.numberOfLines = 0
        
        codeQuestCodeLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCodeContainer.addSubview(codeQuestCodeLabel)
        codeQuestCard.addSubview(codeQuestCodeContainer)
        
        NSLayoutConstraint.activate([
            codeQuestCodeContainer.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 16),
            codeQuestCodeContainer.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -16),
            codeQuestCodeContainer.topAnchor.constraint(equalTo: codeQuestCard.topAnchor, constant: 16),
            codeQuestCodeContainer.bottomAnchor.constraint(equalTo: codeQuestCard.bottomAnchor, constant: -16),
            
            codeQuestCodeLabel.leadingAnchor.constraint(equalTo: codeQuestCodeContainer.leadingAnchor, constant: 12),
            codeQuestCodeLabel.trailingAnchor.constraint(equalTo: codeQuestCodeContainer.trailingAnchor, constant: -12),
            codeQuestCodeLabel.topAnchor.constraint(equalTo: codeQuestCodeContainer.topAnchor, constant: 12),
            codeQuestCodeLabel.bottomAnchor.constraint(equalTo: codeQuestCodeContainer.bottomAnchor, constant: -12)
        ])
        
        return codeQuestCard
    }
}
