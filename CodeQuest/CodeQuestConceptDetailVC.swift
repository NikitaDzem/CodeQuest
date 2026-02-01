import UIKit

class CodeQuestConceptDetailVC: UIViewController {
    
    var codeQuestConcept: CodeQuestConcept?
    private var codeQuestGradientLayer: CAGradientLayer!
    
    private let codeQuestEmojiLabel = UILabel()
    private let codeQuestTitleLabel = UILabel()
    private let codeQuestDescriptionLabel = UILabel()
    private let codeQuestNotesLabel = UILabel()
    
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
        title = "Концепция"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 100)
        codeQuestEmojiLabel.textAlignment = .center
        
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.textAlignment = .center
        codeQuestTitleLabel.numberOfLines = 0
        
        codeQuestDescriptionLabel.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        codeQuestDescriptionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDescriptionLabel.numberOfLines = 0
        
        codeQuestNotesLabel.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        codeQuestNotesLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestNotesLabel.numberOfLines = 0
        
        [codeQuestEmojiLabel, codeQuestTitleLabel, codeQuestDescriptionLabel, codeQuestNotesLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestEmojiLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            codeQuestEmojiLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            codeQuestEmojiLabel.widthAnchor.constraint(equalToConstant: 100),
            codeQuestEmojiLabel.heightAnchor.constraint(equalToConstant: 100),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestEmojiLabel.bottomAnchor, constant: 20),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestDescriptionLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 20),
            codeQuestDescriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestDescriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestNotesLabel.topAnchor.constraint(equalTo: codeQuestDescriptionLabel.bottomAnchor, constant: 20),
            codeQuestNotesLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestNotesLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }
    
    private func codeQuestUpdateUI() {
        guard let codeQuestConcept = codeQuestConcept else { return }
        
        codeQuestEmojiLabel.text = codeQuestConcept.codeQuestConceptEmoji
        codeQuestTitleLabel.text = codeQuestConcept.codeQuestConceptTitle
        codeQuestDescriptionLabel.text = codeQuestConcept.codeQuestConceptDescription
        codeQuestNotesLabel.text = codeQuestConcept.codeQuestConceptNotes.isEmpty ? "Заметок пока нет" : codeQuestConcept.codeQuestConceptNotes
    }
}
