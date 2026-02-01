import UIKit
import SpriteKit

class CodeQuestAssemblerDropVC: UIViewController, UIGestureRecognizerDelegate {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private var codeQuestSkView: SKView!
    private let codeQuestInfoLabel = UILabel()
    private let codeQuestRestartButton = UIButton(type: .system)
    private var codeQuestWasInteractivePopEnabled: Bool?
    private weak var codeQuestOriginalPopGestureDelegate: UIGestureRecognizerDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        isModalInPresentation = true
        codeQuestSetupCloseButtonIfPresented()
        codeQuestSetupUI()
        codeQuestSetupGame()
    }

    private func codeQuestSetupCloseButtonIfPresented() {
        guard navigationController?.presentingViewController != nil else { return }
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "✕",
            style: .done,
            target: self,
            action: #selector(codeQuestCloseTapped)
        )
        navigationItem.leftBarButtonItem?.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
    }

    @objc private func codeQuestCloseTapped() {
        dismiss(animated: true)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if codeQuestWasInteractivePopEnabled == nil {
            codeQuestWasInteractivePopEnabled = navigationController?.interactivePopGestureRecognizer?.isEnabled
        }
        if codeQuestOriginalPopGestureDelegate == nil {
            codeQuestOriginalPopGestureDelegate = navigationController?.interactivePopGestureRecognizer?.delegate
        }
        navigationController?.interactivePopGestureRecognizer?.delegate = self
        navigationController?.interactivePopGestureRecognizer?.isEnabled = true
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if let codeQuestWasInteractivePopEnabled {
            navigationController?.interactivePopGestureRecognizer?.isEnabled = codeQuestWasInteractivePopEnabled
        }
        if let codeQuestOriginalPopGestureDelegate {
            navigationController?.interactivePopGestureRecognizer?.delegate = codeQuestOriginalPopGestureDelegate
        }
    }

    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if gestureRecognizer === navigationController?.interactivePopGestureRecognizer {
            return false
        }
        return true
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
        
        if codeQuestSkView.bounds.size.width > 0 && codeQuestSkView.bounds.size.height > 0 {
            if codeQuestSkView.scene == nil {
                codeQuestSetupGame()
            } else if let codeQuestScene = codeQuestSkView.scene as? CodeQuestAssemblerDropScene {
                if abs(codeQuestScene.size.width - codeQuestSkView.bounds.size.width) > 1 || abs(codeQuestScene.size.height - codeQuestSkView.bounds.size.height) > 1 {
                    codeQuestSetupGame()
                }
            }
        }
    }
    
    private func codeQuestSetupUI() {
        title = "🔩 CodeQuestAssemblerDrop"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestInfoLabel.text = "Соберите механизм! Перетащите детали на платформу."
        codeQuestInfoLabel.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        codeQuestInfoLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestInfoLabel.textAlignment = .center
        codeQuestInfoLabel.numberOfLines = 0
        codeQuestInfoLabel.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground.withAlphaComponent(0.8)
        codeQuestInfoLabel.layer.cornerRadius = 12
        codeQuestInfoLabel.clipsToBounds = true
        
        codeQuestRestartButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestRestartButton.setTitle("🔄 Начать заново", for: .normal)
        codeQuestRestartButton.setTitleColor(.white, for: .normal)
        codeQuestRestartButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        codeQuestRestartButton.layer.cornerRadius = 12
        codeQuestRestartButton.addTarget(self, action: #selector(codeQuestRestartTapped), for: .touchUpInside)
        
        codeQuestSkView = SKView()
        codeQuestSkView.backgroundColor = .clear
        
        [codeQuestInfoLabel, codeQuestRestartButton, codeQuestSkView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestInfoLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            codeQuestInfoLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestInfoLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestRestartButton.topAnchor.constraint(equalTo: codeQuestInfoLabel.bottomAnchor, constant: 10),
            codeQuestRestartButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            codeQuestRestartButton.widthAnchor.constraint(equalToConstant: 180),
            codeQuestRestartButton.heightAnchor.constraint(equalToConstant: 40),
            
            codeQuestSkView.topAnchor.constraint(equalTo: codeQuestRestartButton.bottomAnchor, constant: 10),
            codeQuestSkView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestSkView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestSkView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    private func codeQuestSetupGame() {
        let codeQuestSceneSize = codeQuestSkView.bounds.size.width > 0 && codeQuestSkView.bounds.size.height > 0 ? codeQuestSkView.bounds.size : view.bounds.size
        let codeQuestScene = CodeQuestAssemblerDropScene(size: codeQuestSceneSize)
        codeQuestScene.codeQuestGameDelegate = self
        codeQuestScene.scaleMode = .resizeFill
        codeQuestSkView.presentScene(codeQuestScene)
        codeQuestSkView.ignoresSiblingOrder = true
    }
    
    @objc private func codeQuestRestartTapped() {
        codeQuestSetupGame()
    }
    
    private func codeQuestShowSuccess() {
        var codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        codeQuestProgress.codeQuestUserTotalExperiencePoints += 25
        codeQuestProgress.codeQuestUserTotalCodePoints += 15
        CodeQuestStorageManager.codeQuestShared.codeQuestSaveUserProgress(codeQuestProgress)
        
        let codeQuestMiniGamesWon = UserDefaults.standard.integer(forKey: "CodeQuestMiniGamesWon")
        UserDefaults.standard.set(codeQuestMiniGamesWon + 1, forKey: "CodeQuestMiniGamesWon")
        
        let codeQuestAlert = UIAlertController(title: "🎉 Успех!", message: "Механизм собран правильно!\n+25 XP\n+15 CP", preferredStyle: .alert)
        codeQuestAlert.addAction(UIAlertAction(title: "Отлично!", style: .default) { [weak self] _ in
            self?.codeQuestRestartTapped()
        })
        present(codeQuestAlert, animated: true)
    }
}

extension CodeQuestAssemblerDropVC: CodeQuestAssemblerDropDelegate {
    func codeQuestAssemblerCompleted() {
        codeQuestShowSuccess()
    }
    
    func codeQuestAssemblerFailed() {
        codeQuestInfoLabel.text = "⚠️ Конструкция неустойчива! Попробуйте другой порядок!"
    }
}

protocol CodeQuestAssemblerDropDelegate: AnyObject {
    func codeQuestAssemblerCompleted()
    func codeQuestAssemblerFailed()
}

class CodeQuestAssemblerDropScene: SKScene {
    
    weak var codeQuestGameDelegate: CodeQuestAssemblerDropDelegate?
    
    private var codeQuestPlatform: SKShapeNode!
    private var codeQuestParts: [SKShapeNode] = []
    private var codeQuestSelectedPart: SKShapeNode?
    private var codeQuestTargetPositions: [CGPoint] = []
    private var codeQuestPlacedParts: [SKShapeNode] = []
    private var codeQuestInitialPositions: [CGPoint] = []
    
    override func didMove(to view: SKView) {
        physicsWorld.gravity = CGVector(dx: 0, dy: -9.8)
        backgroundColor = UIColor.clear
        
        codeQuestSetupLevel()
    }
    
    func codeQuestSetupLevel() {
        removeAllChildren()
        codeQuestParts.removeAll()
        codeQuestPlacedParts.removeAll()
        codeQuestTargetPositions.removeAll()
        codeQuestInitialPositions.removeAll()
        
        codeQuestPlatform = SKShapeNode(rectOf: CGSize(width: size.width * 0.6, height: 20))
        codeQuestPlatform.fillColor = .brown
        codeQuestPlatform.strokeColor = .darkGray
        codeQuestPlatform.lineWidth = 2
        codeQuestPlatform.position = CGPoint(x: size.width * 0.5, y: size.height * 0.2)
        codeQuestPlatform.physicsBody = SKPhysicsBody(rectangleOf: CGSize(width: size.width * 0.6, height: 20))
        codeQuestPlatform.physicsBody?.isDynamic = false
        addChild(codeQuestPlatform)
        
        let codeQuestPartColors: [UIColor] = [.systemBlue, .systemGreen, .systemOrange, .systemPurple]
        let codeQuestPartSize = CGSize(width: 50, height: 50)
        
        for i in 0..<4 {
            let codeQuestInitialPos = CGPoint(x: size.width * 0.2 + CGFloat(i) * size.width * 0.2, y: size.height * 0.85)
            codeQuestInitialPositions.append(codeQuestInitialPos)
            
            let codeQuestPart = SKShapeNode(rectOf: codeQuestPartSize)
            codeQuestPart.fillColor = codeQuestPartColors[i]
            codeQuestPart.strokeColor = .black
            codeQuestPart.lineWidth = 2
            codeQuestPart.position = codeQuestInitialPos
            codeQuestPart.physicsBody = SKPhysicsBody(rectangleOf: codeQuestPartSize)
            codeQuestPart.physicsBody?.isDynamic = false
            codeQuestPart.physicsBody?.restitution = 0.3
            codeQuestPart.name = "part\(i)"
            addChild(codeQuestPart)
            codeQuestParts.append(codeQuestPart)
            
            let codeQuestTargetY = codeQuestPlatform.position.y + CGFloat(i + 1) * 60
            codeQuestTargetPositions.append(CGPoint(x: codeQuestPlatform.position.x, y: codeQuestTargetY))
            
            let codeQuestTargetIndicator = SKShapeNode(circleOfRadius: 5)
            codeQuestTargetIndicator.fillColor = .yellow.withAlphaComponent(0.5)
            codeQuestTargetIndicator.strokeColor = .yellow
            codeQuestTargetIndicator.position = codeQuestTargetPositions[i]
            codeQuestTargetIndicator.name = "target\(i)"
            addChild(codeQuestTargetIndicator)
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let codeQuestTouch = touches.first else { return }
        let codeQuestLocation = codeQuestTouch.location(in: self)
        
        for codeQuestPart in codeQuestParts {
            if codeQuestPart.contains(codeQuestLocation) {
                codeQuestSelectedPart = codeQuestPart
                codeQuestPart.physicsBody?.isDynamic = false
                break
            }
        }
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let codeQuestSelectedPart = codeQuestSelectedPart,
              let codeQuestTouch = touches.first else { return }
        let codeQuestLocation = codeQuestTouch.location(in: self)
        codeQuestSelectedPart.position = codeQuestLocation
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let codeQuestSelectedPart = codeQuestSelectedPart else { return }
        
        var codeQuestPlaced = false
        for (index, codeQuestTargetPos) in codeQuestTargetPositions.enumerated() {
            let codeQuestDistance = sqrt(pow(codeQuestSelectedPart.position.x - codeQuestTargetPos.x, 2) + pow(codeQuestSelectedPart.position.y - codeQuestTargetPos.y, 2))
            if codeQuestDistance < 40 {
                codeQuestSelectedPart.position = codeQuestTargetPos
                codeQuestSelectedPart.physicsBody?.isDynamic = true
                codeQuestPlacedParts.append(codeQuestSelectedPart)
                
                if let codeQuestTargetIndicator = childNode(withName: "target\(index)") {
                    codeQuestTargetIndicator.removeFromParent()
                }
                
                codeQuestPlaced = true
                break
            }
        }
        
        if !codeQuestPlaced {
            if let codeQuestIndex = codeQuestParts.firstIndex(of: codeQuestSelectedPart) {
                let codeQuestReturnAction = SKAction.move(to: codeQuestInitialPositions[codeQuestIndex], duration: 0.3)
                codeQuestSelectedPart.run(codeQuestReturnAction)
            }
            codeQuestSelectedPart.physicsBody?.isDynamic = false
        }
        
        if codeQuestPlacedParts.count == 4 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                var codeQuestAllStable = true
                for codeQuestPart in self.codeQuestPlacedParts {
                    if abs(codeQuestPart.physicsBody!.velocity.dx) > 0.1 || abs(codeQuestPart.physicsBody!.velocity.dy) > 0.1 {
                        codeQuestAllStable = false
                        break
                    }
                }
                
                if codeQuestAllStable {
                    self.codeQuestGameDelegate?.codeQuestAssemblerCompleted()
                } else {
                    self.codeQuestGameDelegate?.codeQuestAssemblerFailed()
                }
            }
        }
        
        self.codeQuestSelectedPart = nil
    }
}
