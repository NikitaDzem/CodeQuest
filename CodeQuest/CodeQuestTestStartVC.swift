import UIKit

class CodeQuestTestStartVC: UIViewController {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private let codeQuestScrollView = UIScrollView()
    private let codeQuestContentView = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestSetupUI()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "📝 Тест"
        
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
        
        codeQuestCreateStartScreen()
    }
    
    private func codeQuestCreateStartScreen() {
        let codeQuestIconLabel = UILabel()
        codeQuestIconLabel.text = "📝"
        codeQuestIconLabel.font = UIFont.systemFont(ofSize: 100)
        codeQuestIconLabel.textAlignment = .center
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = "Добро пожаловать в тест!"
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.textAlignment = .center
        codeQuestTitleLabel.numberOfLines = 0
        
        let codeQuestDescriptionCard = UIView()
        codeQuestDescriptionCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
        codeQuestDescriptionCard.layer.cornerRadius = 20
        codeQuestDescriptionCard.layer.shadowColor = UIColor.black.cgColor
        codeQuestDescriptionCard.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestDescriptionCard.layer.shadowRadius = 12
        codeQuestDescriptionCard.layer.shadowOpacity = 0.3
        
        let codeQuestDescriptionTitle = UILabel()
        codeQuestDescriptionTitle.text = "📚 О тесте"
        codeQuestDescriptionTitle.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        codeQuestDescriptionTitle.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestDescriptionTitle.numberOfLines = 0
        
        let codeQuestDescriptionText = UILabel()
        codeQuestDescriptionText.text = """
        • В тесте 20 случайных вопросов из 40 возможных
        • 10 вопросов с вариантами ответа
        • 10 вопросов с вводом кода
        • За каждый правильный ответ: +10 XP и +5 CP
        • Можно пропускать вопросы
        • Время не ограничено
        """
        codeQuestDescriptionText.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        codeQuestDescriptionText.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        codeQuestDescriptionText.numberOfLines = 0
        
        let codeQuestStartButton = UIButton(type: .system)
        codeQuestStartButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestStartButton.setTitle("🚀 Начать тест", for: .normal)
        codeQuestStartButton.setTitleColor(.white, for: .normal)
        codeQuestStartButton.titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        codeQuestStartButton.layer.cornerRadius = 20
        codeQuestStartButton.layer.shadowColor = UIColor.black.cgColor
        codeQuestStartButton.layer.shadowOffset = CGSize(width: 0, height: 6)
        codeQuestStartButton.layer.shadowRadius = 12
        codeQuestStartButton.layer.shadowOpacity = 0.4
        codeQuestStartButton.addTarget(self, action: #selector(codeQuestStartButtonTapped), for: .touchUpInside)
        
        [codeQuestIconLabel, codeQuestTitleLabel, codeQuestDescriptionCard, codeQuestStartButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestContentView.addSubview($0)
        }
        
        [codeQuestDescriptionTitle, codeQuestDescriptionText].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            codeQuestDescriptionCard.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestIconLabel.topAnchor.constraint(equalTo: codeQuestContentView.topAnchor, constant: 60),
            codeQuestIconLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestIconLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestIconLabel.bottomAnchor, constant: 24),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestDescriptionCard.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 40),
            codeQuestDescriptionCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestDescriptionCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            
            codeQuestDescriptionTitle.topAnchor.constraint(equalTo: codeQuestDescriptionCard.topAnchor, constant: 24),
            codeQuestDescriptionTitle.leadingAnchor.constraint(equalTo: codeQuestDescriptionCard.leadingAnchor, constant: 20),
            codeQuestDescriptionTitle.trailingAnchor.constraint(equalTo: codeQuestDescriptionCard.trailingAnchor, constant: -20),
            
            codeQuestDescriptionText.topAnchor.constraint(equalTo: codeQuestDescriptionTitle.bottomAnchor, constant: 16),
            codeQuestDescriptionText.leadingAnchor.constraint(equalTo: codeQuestDescriptionCard.leadingAnchor, constant: 20),
            codeQuestDescriptionText.trailingAnchor.constraint(equalTo: codeQuestDescriptionCard.trailingAnchor, constant: -20),
            codeQuestDescriptionText.bottomAnchor.constraint(equalTo: codeQuestDescriptionCard.bottomAnchor, constant: -24),
            
            codeQuestStartButton.topAnchor.constraint(equalTo: codeQuestDescriptionCard.bottomAnchor, constant: 40),
            codeQuestStartButton.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestStartButton.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
            codeQuestStartButton.heightAnchor.constraint(equalToConstant: 60),
            codeQuestStartButton.bottomAnchor.constraint(equalTo: codeQuestContentView.bottomAnchor, constant: -40)
        ])
    }
    
    @objc private func codeQuestStartButtonTapped() {
        let codeQuestTestVC = CodeQuestTestVC()
        navigationController?.pushViewController(codeQuestTestVC, animated: true)
    }
}
