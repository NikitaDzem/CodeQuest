import UIKit

final class CodeQuestGameOverVC: UIViewController {
    
    var codeQuestEmoji: String = "💥"
    var codeQuestTitleText: String = "Проигрыш"
    var codeQuestMessageText: String = ""
    
    var codeQuestPrimaryButtonTitle: String = "🔄 Играть снова"
    var codeQuestSecondaryButtonTitle: String = "✕ Выйти"
    
    var codeQuestOnRetry: (() -> Void)?
    var codeQuestOnExit: (() -> Void)?
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private let codeQuestCard = UIView()
    private let codeQuestEmojiLabel = UILabel()
    private let codeQuestTitleLabel = UILabel()
    private let codeQuestMessageLabel = UILabel()
    private let codeQuestRetryButton = UIButton(type: .system)
    private let codeQuestExitButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        isModalInPresentation = true
        codeQuestSetupUI()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        let codeQuestDim = UIView()
        codeQuestDim.backgroundColor = UIColor.black.withAlphaComponent(0.25)
        codeQuestDim.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(codeQuestDim)
        
        codeQuestCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestCard.layer.cornerRadius = 22
        codeQuestCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestCard.layer.shadowOpacity = 0.35
        codeQuestCard.layer.shadowRadius = 18
        codeQuestCard.layer.shadowOffset = CGSize(width: 0, height: 10)
        codeQuestCard.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(codeQuestCard)
        
        codeQuestEmojiLabel.text = codeQuestEmoji
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 64)
        codeQuestEmojiLabel.textAlignment = .center
        codeQuestEmojiLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestEmojiLabel)
        
        codeQuestTitleLabel.text = codeQuestTitleText
        codeQuestTitleLabel.textAlignment = .center
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyReadableLabelStyle(
            to: codeQuestTitleLabel,
            font: UIFont.systemFont(ofSize: 28, weight: .bold),
            color: CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary,
            lineSpacing: 2
        )
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestTitleLabel)
        
        codeQuestMessageLabel.text = codeQuestMessageText
        codeQuestMessageLabel.textAlignment = .center
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyReadableLabelStyle(
            to: codeQuestMessageLabel,
            font: UIFont.systemFont(ofSize: 16, weight: .medium),
            color: CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary,
            lineSpacing: 3
        )
        codeQuestMessageLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestMessageLabel)
        
        codeQuestRetryButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestRetryButton.setTitle(codeQuestPrimaryButtonTitle, for: .normal)
        codeQuestRetryButton.setTitleColor(.white, for: .normal)
        codeQuestRetryButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestRetryButton.layer.cornerRadius = 16
        codeQuestRetryButton.addTarget(self, action: #selector(codeQuestRetryTapped), for: .touchUpInside)
        codeQuestRetryButton.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestRetryButton)
        
        codeQuestExitButton.backgroundColor = UIColor.white.withAlphaComponent(0.10)
        codeQuestExitButton.setTitle(codeQuestSecondaryButtonTitle, for: .normal)
        codeQuestExitButton.setTitleColor(CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary, for: .normal)
        codeQuestExitButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        codeQuestExitButton.layer.cornerRadius = 16
        codeQuestExitButton.layer.borderWidth = 1
        codeQuestExitButton.layer.borderColor = UIColor.white.withAlphaComponent(0.18).cgColor
        codeQuestExitButton.addTarget(self, action: #selector(codeQuestExitTapped), for: .touchUpInside)
        codeQuestExitButton.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCard.addSubview(codeQuestExitButton)
        
        // If no exit action is provided, this screen acts like an info overlay.
        let codeQuestShowExit = (codeQuestOnExit != nil)
        codeQuestExitButton.isHidden = !codeQuestShowExit
        
        let codeQuestExitTopAnchor = codeQuestShowExit
            ? codeQuestExitButton.topAnchor.constraint(equalTo: codeQuestRetryButton.bottomAnchor, constant: 12)
            : codeQuestRetryButton.bottomAnchor.constraint(equalTo: codeQuestCard.bottomAnchor, constant: -18)
        
        let codeQuestExitBottomAnchor = codeQuestShowExit
            ? codeQuestExitButton.bottomAnchor.constraint(equalTo: codeQuestCard.bottomAnchor, constant: -18)
            : nil
        
        var codeQuestConstraints: [NSLayoutConstraint] = [
            codeQuestDim.topAnchor.constraint(equalTo: view.topAnchor),
            codeQuestDim.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestDim.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestDim.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            codeQuestCard.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            codeQuestCard.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 18),
            codeQuestCard.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -18),
            
            codeQuestEmojiLabel.topAnchor.constraint(equalTo: codeQuestCard.topAnchor, constant: 22),
            codeQuestEmojiLabel.centerXAnchor.constraint(equalTo: codeQuestCard.centerXAnchor),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestEmojiLabel.bottomAnchor, constant: 10),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 18),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -18),
            
            codeQuestMessageLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 10),
            codeQuestMessageLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 18),
            codeQuestMessageLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -18),
            
            codeQuestRetryButton.topAnchor.constraint(equalTo: codeQuestMessageLabel.bottomAnchor, constant: 18),
            codeQuestRetryButton.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 18),
            codeQuestRetryButton.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -18),
            codeQuestRetryButton.heightAnchor.constraint(equalToConstant: 52),
            codeQuestExitTopAnchor
        ]
        
        if codeQuestShowExit {
            codeQuestConstraints.append(contentsOf: [
                codeQuestExitButton.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 18),
                codeQuestExitButton.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -18),
                codeQuestExitButton.heightAnchor.constraint(equalToConstant: 48)
            ])
            if let codeQuestExitBottomAnchor {
                codeQuestConstraints.append(codeQuestExitBottomAnchor)
            }
        }
        
        NSLayoutConstraint.activate(codeQuestConstraints)
    }
    
    @objc private func codeQuestRetryTapped() {
        dismiss(animated: true) { [weak self] in
            // If no retry action is provided, this acts like an "OK" button.
            self?.codeQuestOnRetry?()
        }
    }
    
    @objc private func codeQuestExitTapped() {
        dismiss(animated: true) { [weak self] in
            self?.codeQuestOnExit?()
        }
    }
}

