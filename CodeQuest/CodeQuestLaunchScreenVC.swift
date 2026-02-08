import UIKit

class CodeQuestLaunchScreenVC: UIViewController {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private let codeQuestLogoLabel = UILabel()
    private let codeQuestLoadingLabel = UILabel()
    private var codeQuestEmojiBackground: [UILabel] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestSetupUI()
        codeQuestStartAnimation()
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
        
        let codeQuestAnimatedGradient = CABasicAnimation(keyPath: "colors")
        codeQuestAnimatedGradient.duration = 3.0
        codeQuestAnimatedGradient.repeatCount = .infinity
        codeQuestAnimatedGradient.autoreverses = true
        codeQuestAnimatedGradient.fromValue = [
            UIColor(red: 0.08, green: 0.25, blue: 0.35, alpha: 1.0).cgColor,
            UIColor(red: 0.12, green: 0.35, blue: 0.5, alpha: 1.0).cgColor,
            UIColor(red: 0.15, green: 0.4, blue: 0.6, alpha: 1.0).cgColor,
            UIColor(red: 0.1, green: 0.3, blue: 0.45, alpha: 1.0).cgColor
        ]
        codeQuestAnimatedGradient.toValue = [
            UIColor(red: 0.1, green: 0.3, blue: 0.45, alpha: 1.0).cgColor,
            UIColor(red: 0.15, green: 0.4, blue: 0.6, alpha: 1.0).cgColor,
            UIColor(red: 0.12, green: 0.35, blue: 0.5, alpha: 1.0).cgColor,
            UIColor(red: 0.08, green: 0.25, blue: 0.35, alpha: 1.0).cgColor
        ]
        codeQuestGradientLayer.add(codeQuestAnimatedGradient, forKey: "colorAnimation")
        
        codeQuestLogoLabel.text = "CodeQuest"
        codeQuestLogoLabel.font = UIFont.systemFont(ofSize: 52, weight: .bold)
        codeQuestLogoLabel.textColor = .white
        codeQuestLogoLabel.textAlignment = .center
        codeQuestLogoLabel.layer.shadowColor = UIColor.white.withAlphaComponent(0.5).cgColor
        codeQuestLogoLabel.layer.shadowRadius = 15
        codeQuestLogoLabel.layer.shadowOpacity = 0.8
        codeQuestLogoLabel.layer.shadowOffset = .zero
        codeQuestLogoLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(codeQuestLogoLabel)
        
        codeQuestLoadingLabel.text = "Загрузка"
        codeQuestLoadingLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        codeQuestLoadingLabel.textColor = UIColor.white.withAlphaComponent(0.8)
        codeQuestLoadingLabel.textAlignment = .center
        codeQuestLoadingLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(codeQuestLoadingLabel)
        
        NSLayoutConstraint.activate([
            codeQuestLogoLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            codeQuestLogoLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),
            
            codeQuestLoadingLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            codeQuestLoadingLabel.topAnchor.constraint(equalTo: codeQuestLogoLabel.bottomAnchor, constant: 40)
        ])
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
        
        if codeQuestEmojiBackground.isEmpty {
            codeQuestSetupEmojis()
        }
    }
    
    private func codeQuestSetupEmojis() {
        let codeQuestEmojis = ["💻", "⚡", "🔧", "🎯", "🚀", "💡", "🎨", "⚙️", "🔮", "🌟", "📱", "🎮", "💾", "🔐", "🌐", "📊", "🎓", "🏆", "💎", "🔥"]
        
        for _ in 0..<30 {
            let codeQuestEmojiLabel = UILabel()
            codeQuestEmojiLabel.text = codeQuestEmojis.randomElement()
            codeQuestEmojiLabel.font = UIFont.systemFont(ofSize: CGFloat.random(in: 30...60))
            codeQuestEmojiLabel.alpha = CGFloat.random(in: 0.2...0.5)
            codeQuestEmojiLabel.textAlignment = .center
            codeQuestEmojiLabel.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(codeQuestEmojiLabel)
            codeQuestEmojiBackground.append(codeQuestEmojiLabel)
            
            let codeQuestRandomX = CGFloat.random(in: 0...view.bounds.width)
            let codeQuestRandomY = CGFloat.random(in: 0...view.bounds.height)
            
            NSLayoutConstraint.activate([
                codeQuestEmojiLabel.centerXAnchor.constraint(equalTo: view.leadingAnchor, constant: codeQuestRandomX),
                codeQuestEmojiLabel.centerYAnchor.constraint(equalTo: view.topAnchor, constant: codeQuestRandomY)
            ])
        }
    }
    
    private func codeQuestStartAnimation() {
        codeQuestLogoLabel.alpha = 0
        codeQuestLogoLabel.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        
        UIView.animate(withDuration: 0.8, delay: 0.2, options: .curveEaseOut, animations: {
            self.codeQuestLogoLabel.alpha = 1
            self.codeQuestLogoLabel.transform = .identity
        })
        
        codeQuestAnimateLoading()
        codeQuestAnimateEmojis()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            self.codeQuestNavigateToNextScreen()
        }
    }
    
    private var codeQuestLoadingTimer: Timer?
    
    private func codeQuestAnimateLoading() {
        var codeQuestDots = 0
        codeQuestLoadingTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] timer in
            guard let self = self else {
                timer.invalidate()
                return
            }
            codeQuestDots = (codeQuestDots + 1) % 4
            let codeQuestDotsString = String(repeating: ".", count: codeQuestDots)
            self.codeQuestLoadingLabel.text = "Загрузка\(codeQuestDotsString)"
            
            UIView.animate(withDuration: 0.3, animations: {
                self.codeQuestLoadingLabel.alpha = 0.6
            }) { _ in
                UIView.animate(withDuration: 0.3) {
                    self.codeQuestLoadingLabel.alpha = 0.8
                }
            }
        }
    }
    
    deinit {
        codeQuestLoadingTimer?.invalidate()
    }
    
    private func codeQuestAnimateEmojis() {
        for codeQuestEmojiLabel in codeQuestEmojiBackground {
            let codeQuestDelay = Double.random(in: 0...1.0)
            let codeQuestDuration = Double.random(in: 2.0...4.0)
            
            UIView.animate(withDuration: codeQuestDuration, delay: codeQuestDelay, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
                codeQuestEmojiLabel.transform = CGAffineTransform(rotationAngle: .pi / 4).scaledBy(x: 1.2, y: 1.2)
                codeQuestEmojiLabel.alpha = CGFloat.random(in: 0.3...0.6)
            })
        }
    }
    
    private func codeQuestNavigateToNextScreen() {
        codeQuestLoadingTimer?.invalidate()
        
        let codeQuestIsFirstLaunch = UserDefaults.standard.object(forKey: "CodeQuestHasCompletedOnboarding") == nil
        
        if codeQuestIsFirstLaunch {
            let codeQuestOnboardingVC = CodeQuestOnboardingVC()
            codeQuestOnboardingVC.modalPresentationStyle = .fullScreen
            if let codeQuestWindow = view.window {
                codeQuestWindow.rootViewController = codeQuestOnboardingVC
            } else {
                present(codeQuestOnboardingVC, animated: true)
            }
        } else {
            let codeQuestTabBarController = CodeQuestTabBarController()
            codeQuestTabBarController.modalPresentationStyle = .fullScreen
            if let codeQuestWindow = view.window {
                codeQuestWindow.rootViewController = codeQuestTabBarController
            } else {
                present(codeQuestTabBarController, animated: true)
            }
        }
    }
}
