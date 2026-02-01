import UIKit

class CodeQuestMiniGamesVC: UIViewController {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private let codeQuestScrollView = UIScrollView()
    private let codeQuestContentView = UIView()
    private var codeQuestWasInteractivePopEnabled: Bool?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        isModalInPresentation = true
        codeQuestSetupUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if codeQuestWasInteractivePopEnabled == nil {
            codeQuestWasInteractivePopEnabled = navigationController?.interactivePopGestureRecognizer?.isEnabled
        }
        navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if let codeQuestWasInteractivePopEnabled {
            navigationController?.interactivePopGestureRecognizer?.isEnabled = codeQuestWasInteractivePopEnabled
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "🎮 Мини-игры"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.prefersLargeTitles = true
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
        
        codeQuestSetupGames()
    }
    
    private func codeQuestSetupGames() {
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = "Выберите мини-игру"
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        codeQuestTitleLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestTitleLabel.textAlignment = .center
        codeQuestTitleLabel.numberOfLines = 0
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestContentView.addSubview(codeQuestTitleLabel)
        
        NSLayoutConstraint.activate([
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestContentView.topAnchor, constant: 16),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16)
        ])
        
        var codeQuestLastView: UIView = codeQuestTitleLabel
        
        let codeQuestGames = [
            ("⚡", "Проведи провод к лампе", "Соедините источник питания и лампу проводниками. Учитесь логике цепей!", UIColor.systemBlue),
            ("🧠", "Логические вентили", "Поставьте !, &&, || в правильные вентили — иначе вода не пойдёт. Учимся булевой логике!", UIColor.systemGreen),
            ("🚰", "Водопровод", "Правильно разместите трубы и доведите воду до дома! Развивайте логику и планирование!", UIColor.systemCyan)
        ]
        
        for (index, codeQuestGame) in codeQuestGames.enumerated() {
            let codeQuestCard = UIView()
            codeQuestCard.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground
            codeQuestCard.layer.cornerRadius = 20
            codeQuestCard.layer.shadowColor = UIColor.black.cgColor
            codeQuestCard.layer.shadowOffset = CGSize(width: 0, height: 4)
            codeQuestCard.layer.shadowRadius = 12
            codeQuestCard.layer.shadowOpacity = 0.3
            codeQuestCard.translatesAutoresizingMaskIntoConstraints = false
            codeQuestContentView.addSubview(codeQuestCard)
            
            let codeQuestEmojiLabel = UILabel()
            codeQuestEmojiLabel.text = codeQuestGame.0
            codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 50)
            codeQuestEmojiLabel.textAlignment = .center
            
            let codeQuestNameLabel = UILabel()
            codeQuestNameLabel.text = codeQuestGame.1
            codeQuestNameLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
            codeQuestNameLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
            codeQuestNameLabel.textAlignment = .center
            codeQuestNameLabel.numberOfLines = 0
            codeQuestNameLabel.adjustsFontSizeToFitWidth = true
            codeQuestNameLabel.minimumScaleFactor = 0.8
            
            let codeQuestDescriptionLabel = UILabel()
            codeQuestDescriptionLabel.text = codeQuestGame.2
            codeQuestDescriptionLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
            codeQuestDescriptionLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
            codeQuestDescriptionLabel.textAlignment = .center
            codeQuestDescriptionLabel.numberOfLines = 0
            codeQuestDescriptionLabel.adjustsFontSizeToFitWidth = true
            codeQuestDescriptionLabel.minimumScaleFactor = 0.85
            
            let codeQuestPlayButton = UIButton(type: .system)
            codeQuestPlayButton.backgroundColor = codeQuestGame.3
            codeQuestPlayButton.setTitle("▶️ Играть", for: .normal)
            codeQuestPlayButton.setTitleColor(.white, for: .normal)
            codeQuestPlayButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
            codeQuestPlayButton.layer.cornerRadius = 16
            codeQuestPlayButton.layer.shadowColor = UIColor.black.cgColor
            codeQuestPlayButton.layer.shadowOffset = CGSize(width: 0, height: 2)
            codeQuestPlayButton.layer.shadowRadius = 4
            codeQuestPlayButton.layer.shadowOpacity = 0.3
            codeQuestPlayButton.tag = index
            codeQuestPlayButton.addTarget(self, action: #selector(codeQuestGameButtonTapped(_:)), for: .touchUpInside)
            
            [codeQuestEmojiLabel, codeQuestNameLabel, codeQuestDescriptionLabel, codeQuestPlayButton].forEach {
                $0.translatesAutoresizingMaskIntoConstraints = false
                codeQuestCard.addSubview($0)
            }
            
            NSLayoutConstraint.activate([
                codeQuestCard.topAnchor.constraint(equalTo: codeQuestLastView.bottomAnchor, constant: 20),
                codeQuestCard.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: 16),
                codeQuestCard.trailingAnchor.constraint(equalTo: codeQuestContentView.trailingAnchor, constant: -16),
                
                codeQuestEmojiLabel.topAnchor.constraint(equalTo: codeQuestCard.topAnchor, constant: 20),
                codeQuestEmojiLabel.centerXAnchor.constraint(equalTo: codeQuestCard.centerXAnchor),
                
                codeQuestNameLabel.topAnchor.constraint(equalTo: codeQuestEmojiLabel.bottomAnchor, constant: 12),
                codeQuestNameLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 16),
                codeQuestNameLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -16),
                
                codeQuestDescriptionLabel.topAnchor.constraint(equalTo: codeQuestNameLabel.bottomAnchor, constant: 10),
                codeQuestDescriptionLabel.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 16),
                codeQuestDescriptionLabel.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -16),
                
                codeQuestPlayButton.topAnchor.constraint(equalTo: codeQuestDescriptionLabel.bottomAnchor, constant: 16),
                codeQuestPlayButton.leadingAnchor.constraint(equalTo: codeQuestCard.leadingAnchor, constant: 20),
                codeQuestPlayButton.trailingAnchor.constraint(equalTo: codeQuestCard.trailingAnchor, constant: -20),
                codeQuestPlayButton.heightAnchor.constraint(equalToConstant: 48),
                codeQuestPlayButton.bottomAnchor.constraint(equalTo: codeQuestCard.bottomAnchor, constant: -20)
            ])
            
            codeQuestLastView = codeQuestCard
        }
        
        codeQuestLastView.bottomAnchor.constraint(equalTo: codeQuestContentView.bottomAnchor, constant: -20).isActive = true
    }
    
    @objc private func codeQuestGameButtonTapped(_ sender: UIButton) {
        let codeQuestGameVC: UIViewController
        switch sender.tag {
        case 0:
            codeQuestGameVC = CodeQuestCircuitLinkVC()
        case 1:
            codeQuestGameVC = CodeQuestLogicValvesVC()
        case 2:
            codeQuestGameVC = CodeQuestPlumbingVC()
        default:
            return
        }

        // Force full-screen and disable swipe-to-dismiss.
        let codeQuestNav = UINavigationController(rootViewController: codeQuestGameVC)
        codeQuestNav.modalPresentationStyle = .fullScreen
        codeQuestNav.isModalInPresentation = true
        present(codeQuestNav, animated: true)
    }
}
