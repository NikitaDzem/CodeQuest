import UIKit

class CodeQuestOnboardingVC: UIViewController {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private let codeQuestScrollView = UIScrollView()
    private let codeQuestContentView = UIView()
    private let codeQuestPageControl = UIPageControl()
    private let codeQuestNextButton = UIButton(type: .system)
    private var codeQuestCurrentPage = 0
    
    private let codeQuestPages: [(emoji: String, title: String, description: String)] = [
        ("👨‍💻", "Добро пожаловать в CodeQuest", "Ваше путешествие в мир программирования начинается здесь. Учитесь, практикуйтесь и осваивайте навыки кодинга через интерактивные задания и миссии."),
        ("🎯", "Выполняйте миссии", "Решайте задачи по программированию, проходите миссии и открывайте новые концепции. Каждая миссия приближает вас к уровню опытного программиста."),
        ("📚", "Изучайте концепции", "Исследуйте концепции программирования, факты и лучшие практики. Пошагово формируйте базу знаний с нашими материалами."),
        ("🎮", "Играйте в мини-игры", "Учитесь с удовольствием! Мини-игры на физике учат логике программирования, решению задач и алгоритмическому мышлению."),
        ("🏆", "Получайте достижения", "Отслеживайте прогресс с помощью достижений и прокачивайте персонажа-программиста. Собирайте XP, монеты и открывайте новые возможности!")
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestSetupUI()
        codeQuestSetupPages()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
        codeQuestScrollView.contentSize = CGSize(width: view.bounds.width * CGFloat(codeQuestPages.count), height: codeQuestScrollView.bounds.height)
    }
    
    private func codeQuestSetupUI() {
        codeQuestGradientLayer = CAGradientLayer()
        codeQuestGradientLayer.colors = [
            UIColor(red: 0.08, green: 0.25, blue: 0.35, alpha: 1.0).cgColor,
            UIColor(red: 0.12, green: 0.35, blue: 0.5, alpha: 1.0).cgColor,
            UIColor(red: 0.15, green: 0.4, blue: 0.6, alpha: 1.0).cgColor,
            UIColor(red: 0.1, green: 0.3, blue: 0.45, alpha: 1.0).cgColor
        ]
        codeQuestGradientLayer.locations = [0.0, 0.33, 0.66, 1.0]
        codeQuestGradientLayer.startPoint = CGPoint(x: 0, y: 0)
        codeQuestGradientLayer.endPoint = CGPoint(x: 1, y: 1)
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        codeQuestScrollView.isPagingEnabled = true
        codeQuestScrollView.showsHorizontalScrollIndicator = false
        codeQuestScrollView.delegate = self
        codeQuestScrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(codeQuestScrollView)
        
        codeQuestContentView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestScrollView.addSubview(codeQuestContentView)
        
        codeQuestPageControl.numberOfPages = codeQuestPages.count
        codeQuestPageControl.currentPage = 0
        codeQuestPageControl.pageIndicatorTintColor = UIColor.white.withAlphaComponent(0.3)
        codeQuestPageControl.currentPageIndicatorTintColor = .white
        codeQuestPageControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(codeQuestPageControl)
        
        codeQuestNextButton.backgroundColor = UIColor.white
        codeQuestNextButton.setTitle("Далее", for: .normal)
        codeQuestNextButton.setTitleColor(UIColor(red: 0.08, green: 0.25, blue: 0.35, alpha: 1.0), for: .normal)
        codeQuestNextButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        codeQuestNextButton.layer.cornerRadius = 25
        codeQuestNextButton.layer.shadowColor = UIColor.black.cgColor
        codeQuestNextButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        codeQuestNextButton.layer.shadowRadius = 12
        codeQuestNextButton.layer.shadowOpacity = 0.4
        codeQuestNextButton.addTarget(self, action: #selector(codeQuestNextButtonTapped), for: .touchUpInside)
        codeQuestNextButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(codeQuestNextButton)
        
        NSLayoutConstraint.activate([
            codeQuestScrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            codeQuestScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestScrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -100),
            
            codeQuestContentView.topAnchor.constraint(equalTo: codeQuestScrollView.topAnchor),
            codeQuestContentView.leadingAnchor.constraint(equalTo: codeQuestScrollView.leadingAnchor),
            codeQuestContentView.trailingAnchor.constraint(equalTo: codeQuestScrollView.trailingAnchor),
            codeQuestContentView.bottomAnchor.constraint(equalTo: codeQuestScrollView.bottomAnchor),
            codeQuestContentView.heightAnchor.constraint(equalTo: codeQuestScrollView.heightAnchor),
            
            codeQuestPageControl.bottomAnchor.constraint(equalTo: codeQuestNextButton.topAnchor, constant: -20),
            codeQuestPageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            codeQuestNextButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -30),
            codeQuestNextButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            codeQuestNextButton.widthAnchor.constraint(equalToConstant: 200),
            codeQuestNextButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func codeQuestSetupPages() {
        for (index, codeQuestPage) in codeQuestPages.enumerated() {
            let codeQuestPageView = codeQuestCreatePageView(page: codeQuestPage, index: index)
            codeQuestContentView.addSubview(codeQuestPageView)
            
            NSLayoutConstraint.activate([
                codeQuestPageView.topAnchor.constraint(equalTo: codeQuestContentView.topAnchor),
                codeQuestPageView.leadingAnchor.constraint(equalTo: codeQuestContentView.leadingAnchor, constant: CGFloat(index) * view.bounds.width),
                codeQuestPageView.widthAnchor.constraint(equalTo: view.widthAnchor),
                codeQuestPageView.heightAnchor.constraint(equalTo: codeQuestContentView.heightAnchor)
            ])
        }
    }
    
    private func codeQuestCreatePageView(page: (emoji: String, title: String, description: String), index: Int) -> UIView {
        let codeQuestPageView = UIView()
        codeQuestPageView.translatesAutoresizingMaskIntoConstraints = false
        
        let codeQuestEmojiLabel = UILabel()
        codeQuestEmojiLabel.text = page.emoji
        codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: 140)
        codeQuestEmojiLabel.textAlignment = .center
        codeQuestEmojiLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestEmojiLabel.layer.shadowColor = UIColor.white.withAlphaComponent(0.3).cgColor
        codeQuestEmojiLabel.layer.shadowRadius = 20
        codeQuestEmojiLabel.layer.shadowOpacity = 0.8
        codeQuestEmojiLabel.layer.shadowOffset = .zero
        codeQuestPageView.addSubview(codeQuestEmojiLabel)
        
        UIView.animate(withDuration: 2.0, delay: 0, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
            codeQuestEmojiLabel.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
        })
        
        let codeQuestTitleLabel = UILabel()
        codeQuestTitleLabel.text = page.title
        codeQuestTitleLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        codeQuestTitleLabel.textColor = .white
        codeQuestTitleLabel.textAlignment = .center
        codeQuestTitleLabel.numberOfLines = 0
        codeQuestTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestPageView.addSubview(codeQuestTitleLabel)
        
        let codeQuestDescriptionLabel = UILabel()
        codeQuestDescriptionLabel.text = page.description
        codeQuestDescriptionLabel.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        codeQuestDescriptionLabel.textColor = UIColor.white.withAlphaComponent(0.9)
        codeQuestDescriptionLabel.textAlignment = .center
        codeQuestDescriptionLabel.numberOfLines = 0
        codeQuestDescriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        codeQuestPageView.addSubview(codeQuestDescriptionLabel)
        
        let codeQuestBackgroundEmojis = ["💻", "⚡", "🔧", "🎯", "🚀", "💡", "🎨", "⚙️", "🔮", "🌟", "📱", "🎮", "💾", "🔐", "🌐", "📊", "🎓", "🏆", "💎", "🔥", "✨", "🎪", "🎭", "🎬", "🎤", "🎧", "📡", "🔋", "💿", "📀"]
        for _ in 0..<25 {
            let codeQuestBgEmoji = UILabel()
            codeQuestBgEmoji.text = codeQuestBackgroundEmojis.randomElement()
            codeQuestBgEmoji.font = UIFont.systemFont(ofSize: CGFloat.random(in: 35...90))
            codeQuestBgEmoji.alpha = CGFloat.random(in: 0.08...0.25)
            codeQuestBgEmoji.textAlignment = .center
            codeQuestBgEmoji.translatesAutoresizingMaskIntoConstraints = false
            codeQuestPageView.addSubview(codeQuestBgEmoji)
            codeQuestPageView.sendSubviewToBack(codeQuestBgEmoji)
            
            let codeQuestRandomX = CGFloat.random(in: 0...view.bounds.width)
            let codeQuestRandomY = CGFloat.random(in: 0...view.bounds.height)
            
            NSLayoutConstraint.activate([
                codeQuestBgEmoji.centerXAnchor.constraint(equalTo: codeQuestPageView.leadingAnchor, constant: codeQuestRandomX),
                codeQuestBgEmoji.centerYAnchor.constraint(equalTo: codeQuestPageView.topAnchor, constant: codeQuestRandomY)
            ])
            
            let codeQuestDelay = Double.random(in: 0...2.0)
            let codeQuestDuration = Double.random(in: 3.0...6.0)
            
            UIView.animate(withDuration: codeQuestDuration, delay: codeQuestDelay, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
                codeQuestBgEmoji.transform = CGAffineTransform(rotationAngle: .pi / 6).scaledBy(x: 1.15, y: 1.15)
                codeQuestBgEmoji.alpha = CGFloat.random(in: 0.12...0.3)
            })
        }
        
        NSLayoutConstraint.activate([
            codeQuestEmojiLabel.centerXAnchor.constraint(equalTo: codeQuestPageView.centerXAnchor),
            codeQuestEmojiLabel.centerYAnchor.constraint(equalTo: codeQuestPageView.centerYAnchor, constant: -80),
            
            codeQuestTitleLabel.topAnchor.constraint(equalTo: codeQuestEmojiLabel.bottomAnchor, constant: 40),
            codeQuestTitleLabel.leadingAnchor.constraint(equalTo: codeQuestPageView.leadingAnchor, constant: 40),
            codeQuestTitleLabel.trailingAnchor.constraint(equalTo: codeQuestPageView.trailingAnchor, constant: -40),
            
            codeQuestDescriptionLabel.topAnchor.constraint(equalTo: codeQuestTitleLabel.bottomAnchor, constant: 24),
            codeQuestDescriptionLabel.leadingAnchor.constraint(equalTo: codeQuestPageView.leadingAnchor, constant: 40),
            codeQuestDescriptionLabel.trailingAnchor.constraint(equalTo: codeQuestPageView.trailingAnchor, constant: -40)
        ])
        
        return codeQuestPageView
    }
    
    @objc private func codeQuestNextButtonTapped() {
        if codeQuestCurrentPage < codeQuestPages.count - 1 {
            codeQuestCurrentPage += 1
            let codeQuestOffset = CGPoint(x: CGFloat(codeQuestCurrentPage) * view.bounds.width, y: 0)
            codeQuestScrollView.setContentOffset(codeQuestOffset, animated: true)
            codeQuestUpdateButton()
        } else {
            codeQuestCompleteOnboarding()
        }
    }
    
    private func codeQuestUpdateButton() {
        if codeQuestCurrentPage == codeQuestPages.count - 1 {
            codeQuestNextButton.setTitle("Начать", for: .normal)
        } else {
            codeQuestNextButton.setTitle("Далее", for: .normal)
        }
    }
    
    private func codeQuestCompleteOnboarding() {
        UserDefaults.standard.set(true, forKey: "CodeQuestHasCompletedOnboarding")
        
        let codeQuestTabBarController = CodeQuestTabBarController()
        codeQuestTabBarController.modalPresentationStyle = .fullScreen
        if let codeQuestWindow = view.window {
            codeQuestWindow.rootViewController = codeQuestTabBarController
        } else {
            present(codeQuestTabBarController, animated: true)
        }
    }
}

extension CodeQuestOnboardingVC: UIScrollViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let codeQuestPageWidth = scrollView.bounds.width
        let codeQuestCurrentPageIndex = Int(round(scrollView.contentOffset.x / codeQuestPageWidth))
        
        if codeQuestCurrentPageIndex != codeQuestCurrentPage {
            codeQuestCurrentPage = codeQuestCurrentPageIndex
            codeQuestPageControl.currentPage = codeQuestCurrentPage
            codeQuestUpdateButton()
        }
    }
}
