import UIKit
import SpriteKit

class CodeQuestCircuitLinkVC: UIViewController, UIGestureRecognizerDelegate {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private var codeQuestSkView: SKView!
    private let codeQuestInfoLabel = UILabel()
    private let codeQuestRestartButton = UIButton(type: .system)
    private var codeQuestWasInteractivePopEnabled: Bool?
    private weak var codeQuestOriginalPopGestureDelegate: UIGestureRecognizerDelegate?
    private var codeQuestIsShowingGameOver = false
    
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
            } else if let codeQuestScene = codeQuestSkView.scene as? CodeQuestCircuitLinkScene {
                if abs(codeQuestScene.size.width - codeQuestSkView.bounds.size.width) > 1 || abs(codeQuestScene.size.height - codeQuestSkView.bounds.size.height) > 1 {
                    codeQuestSetupGame()
                }
            }
        }
    }
    
    private func codeQuestSetupUI() {
        title = "⚡ CodeQuestCircuitLink"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestInfoLabel.text = "Проведите провод от источника к лампе!"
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
        let codeQuestScene = CodeQuestCircuitLinkScene(size: codeQuestSceneSize)
        codeQuestScene.codeQuestGameDelegate = self
        codeQuestScene.scaleMode = .resizeFill
        codeQuestSkView.presentScene(codeQuestScene)
        codeQuestSkView.ignoresSiblingOrder = true
    }
    
    @objc private func codeQuestRestartTapped() {
        codeQuestIsShowingGameOver = false
        codeQuestInfoLabel.text = "Проведите провод от источника к лампе!"
        codeQuestSetupGame()
    }
    
    private func codeQuestShowSuccess(difficulty: Int) {
        var codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        let codeQuestXP = 20 + difficulty * 5
        let codeQuestCP = 10 + difficulty * 3
        codeQuestProgress.codeQuestUserTotalExperiencePoints += codeQuestXP
        codeQuestProgress.codeQuestUserTotalCodePoints += codeQuestCP
        CodeQuestStorageManager.codeQuestShared.codeQuestSaveUserProgress(codeQuestProgress)
        
        let codeQuestMiniGamesWon = UserDefaults.standard.integer(forKey: "CodeQuestMiniGamesWon")
        UserDefaults.standard.set(codeQuestMiniGamesWon + 1, forKey: "CodeQuestMiniGamesWon")
        
        let codeQuestAlert = UIAlertController(title: "🎉 Успех!", message: "Цепь собрана правильно!\n+\(codeQuestXP) XP\n+\(codeQuestCP) CP", preferredStyle: .alert)
        codeQuestAlert.addAction(UIAlertAction(title: "Отлично!", style: .default) { [weak self] _ in
            self?.codeQuestRestartTapped()
        })
        present(codeQuestAlert, animated: true)
    }
}

extension CodeQuestCircuitLinkVC: CodeQuestCircuitLinkDelegate {
    func codeQuestCircuitCompleted(difficulty: Int) {
        codeQuestShowSuccess(difficulty: difficulty)
    }
    
    func codeQuestCircuitShortCircuit() {
        codeQuestInfoLabel.text = "⚠️ Короткое замыкание! Избегайте металлических блоков!"
        codeQuestPresentGameOver(
            emoji: "💥",
            title: "Короткое замыкание",
            message: "Провод коснулся опасного блока.\nПопробуйте снова и обходите препятствия."
        )
    }
    
    func codeQuestCircuitNeedsEnergy() {
        codeQuestInfoLabel.text = "⚡ Сначала дотянитесь до электростанции сверху, затем — к лампе!"
        codeQuestPresentNeedsEnergyTip()
    }
    
    func codeQuestCircuitWireCrossed() {
        codeQuestInfoLabel.text = "🚫 Провода не должны пересекаться!"
        codeQuestPresentGameOver(
            emoji: "🚫",
            title: "Провода пересеклись",
            message: "Нельзя проводить провод через уже нарисованный участок.\nПопробуйте снова — ведите линию аккуратнее."
        )
    }
}

extension CodeQuestCircuitLinkVC {
    private func codeQuestPresentGameOver(emoji: String, title: String, message: String) {
        guard !codeQuestIsShowingGameOver else { return }
        codeQuestIsShowingGameOver = true
        
        let codeQuestVC = CodeQuestGameOverVC()
        codeQuestVC.codeQuestEmoji = emoji
        codeQuestVC.codeQuestTitleText = title
        codeQuestVC.codeQuestMessageText = message
        codeQuestVC.codeQuestOnRetry = { [weak self] in
            self?.codeQuestRestartTapped()
        }
        codeQuestVC.codeQuestOnExit = { [weak self] in
            guard let self else { return }
            if self.navigationController?.presentingViewController != nil {
                self.dismiss(animated: true)
            } else {
                self.navigationController?.popViewController(animated: true)
            }
        }
        codeQuestVC.modalPresentationStyle = .overFullScreen
        codeQuestVC.modalTransitionStyle = .crossDissolve
        present(codeQuestVC, animated: true)
    }
    
    private func codeQuestPresentNeedsEnergyTip() {
        // Don’t spam: show only if no other overlay is showing.
        guard !codeQuestIsShowingGameOver else { return }
        
        let codeQuestVC = CodeQuestGameOverVC()
        codeQuestVC.codeQuestEmoji = "⚡"
        codeQuestVC.codeQuestTitleText = "Нужна энергия"
        codeQuestVC.codeQuestMessageText = "Сначала проведите провод до электростанции сверху,\nа потом — к лампе."
        codeQuestVC.codeQuestPrimaryButtonTitle = "⚡ Понял"
        codeQuestVC.codeQuestOnRetry = { }
        codeQuestVC.codeQuestOnExit = nil
        
        codeQuestVC.modalPresentationStyle = .overFullScreen
        codeQuestVC.modalTransitionStyle = .crossDissolve
        present(codeQuestVC, animated: true)
    }
}

protocol CodeQuestCircuitLinkDelegate: AnyObject {
    func codeQuestCircuitCompleted(difficulty: Int)
    func codeQuestCircuitShortCircuit()
    func codeQuestCircuitNeedsEnergy()
    func codeQuestCircuitWireCrossed()
}

extension CodeQuestCircuitLinkDelegate {
    func codeQuestCircuitWireCrossed() {}
}

class CodeQuestCircuitLinkScene: SKScene {
    
    weak var codeQuestGameDelegate: CodeQuestCircuitLinkDelegate?
    
    private var codeQuestWire: SKShapeNode?
    private var codeQuestWirePath: CGMutablePath?
    private var codeQuestWireSegments: [SKShapeNode] = []
    private var codeQuestWirePoints: [CGPoint] = []
    private var codeQuestIsDrawing = false
    private var codeQuestSourceNode: SKShapeNode!
    private var codeQuestLampNode: SKSpriteNode!
    private var codeQuestLampGlow: SKShapeNode!
    private var codeQuestPowerStationNode: SKSpriteNode!
    private var codeQuestPowerStationBackplate: SKShapeNode!
    private var codeQuestPowerStationGlow: SKShapeNode!
    private var codeQuestHasEnergy: Bool = false
    private var codeQuestObstacles: [SKShapeNode] = []
    private var codeQuestMovingObstacles: [SKShapeNode] = []
    private var codeQuestLevelDifficulty: Int = 1
    
    private static let codeQuestWhiteToAlphaShader: SKShader = {
        // Chroma-key: make near-white pixels transparent so the app background shows through.
        // Useful for JPG assets with white background.
        let source = """
        void main() {
            vec4 c = texture2D(u_texture, v_tex_coord);
            float minRGB = min(c.r, min(c.g, c.b));
            // threshold: start removing when pixels are close to white
            float k = smoothstep(0.96, 1.0, minRGB);
            c.a = c.a * (1.0 - k);
            gl_FragColor = c;
        }
        """
        return SKShader(source: source)
    }()
    
    override func didMove(to view: SKView) {
        physicsWorld.gravity = CGVector(dx: 0, dy: 0)
        backgroundColor = UIColor.clear
        
        codeQuestGenerateRandomLevel()
    }
    
    private func codeQuestGenerateRandomLevel() {
        codeQuestLevelDifficulty = Int.random(in: 1...5)
        codeQuestSetupLevel()
    }
    
    func codeQuestSetupLevel() {
        removeAllChildren()
        codeQuestObstacles.removeAll()
        codeQuestMovingObstacles.removeAll()
        codeQuestWireSegments.removeAll()
        codeQuestHasEnergy = false
        
        let codeQuestSourceX = CGFloat.random(in: size.width * 0.15...size.width * 0.25)
        let codeQuestSourceY = CGFloat.random(in: size.height * 0.2...size.height * 0.4)
        codeQuestSourceNode = SKShapeNode(circleOfRadius: 22)
        codeQuestSourceNode.fillColor = .yellow
        codeQuestSourceNode.strokeColor = .orange
        codeQuestSourceNode.lineWidth = 4
        codeQuestSourceNode.position = CGPoint(x: codeQuestSourceX, y: codeQuestSourceY)
        codeQuestSourceNode.physicsBody = SKPhysicsBody(circleOfRadius: 22)
        codeQuestSourceNode.physicsBody?.isDynamic = false
        
        let codeQuestSourceGlow = SKShapeNode(circleOfRadius: 28)
        codeQuestSourceGlow.fillColor = .yellow.withAlphaComponent(0.3)
        codeQuestSourceGlow.strokeColor = .clear
        codeQuestSourceGlow.position = codeQuestSourceNode.position
        addChild(codeQuestSourceGlow)
        addChild(codeQuestSourceNode)
        
        // Power station at the top: must touch it to "charge" the wire.
        // Uses user's asset-catalog image (PNG with transparency).
        let codeQuestStationTexture = SKTexture(imageNamed: "electric")
        codeQuestStationTexture.filteringMode = .linear
        
        let codeQuestStationWidth = max(140, min(220, size.width * 0.48))
        let codeQuestStationAspect = max(0.35, min(1.2, codeQuestStationTexture.size().height / max(codeQuestStationTexture.size().width, 1)))
        let codeQuestStationHeight = max(60, min(140, codeQuestStationWidth * codeQuestStationAspect))
        let codeQuestStationX = CGFloat.random(in: size.width * 0.35...size.width * 0.65)
        let codeQuestStationY = CGFloat.random(in: size.height * 0.78...size.height * 0.90)
        
        codeQuestPowerStationNode = SKSpriteNode(texture: codeQuestStationTexture)
        codeQuestPowerStationNode.size = CGSize(width: codeQuestStationWidth, height: codeQuestStationHeight)
        codeQuestPowerStationNode.position = CGPoint(x: codeQuestStationX, y: codeQuestStationY)
        codeQuestPowerStationNode.zPosition = 2
        // PNG asset already has transparency — no need for chroma-key shader.
        codeQuestPowerStationNode.shader = nil
        codeQuestPowerStationNode.physicsBody = SKPhysicsBody(rectangleOf: CGSize(width: codeQuestStationWidth * 0.9, height: codeQuestStationHeight * 0.9))
        codeQuestPowerStationNode.physicsBody?.isDynamic = false
        
        let codeQuestGlowRect = CGRect(
            x: -codeQuestStationWidth / 2,
            y: -codeQuestStationHeight / 2,
            width: codeQuestStationWidth,
            height: codeQuestStationHeight
        )
        
        // Backplate matches the app's card style (keeps readability).
        codeQuestPowerStationBackplate = SKShapeNode(rect: codeQuestGlowRect.insetBy(dx: -10, dy: -10), cornerRadius: 18)
        codeQuestPowerStationBackplate.fillColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground.withAlphaComponent(0.75)
        codeQuestPowerStationBackplate.strokeColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.45)
        codeQuestPowerStationBackplate.lineWidth = 2
        codeQuestPowerStationBackplate.position = codeQuestPowerStationNode.position
        codeQuestPowerStationBackplate.zPosition = 1
        addChild(codeQuestPowerStationBackplate)
        
        addChild(codeQuestPowerStationNode)
        
        codeQuestPowerStationGlow = SKShapeNode(rect: codeQuestGlowRect.insetBy(dx: -12, dy: -12), cornerRadius: 18)
        codeQuestPowerStationGlow.fillColor = UIColor.systemYellow.withAlphaComponent(0.12)
        codeQuestPowerStationGlow.strokeColor = .clear
        codeQuestPowerStationGlow.alpha = 0.9
        codeQuestPowerStationGlow.position = codeQuestPowerStationNode.position
        codeQuestPowerStationGlow.zPosition = 3
        addChild(codeQuestPowerStationGlow)
        
        // Small overlay label (keeps it clear what this is).
        let codeQuestStationLabel = SKLabelNode(text: "⚡")
        codeQuestStationLabel.fontSize = 22
        codeQuestStationLabel.verticalAlignmentMode = .center
        codeQuestStationLabel.horizontalAlignmentMode = .center
        codeQuestStationLabel.position = CGPoint(x: -codeQuestStationWidth * 0.42, y: codeQuestStationHeight * 0.32)
        codeQuestStationLabel.zPosition = 3
        codeQuestPowerStationNode.addChild(codeQuestStationLabel)
        
        let codeQuestLampX = CGFloat.random(in: size.width * 0.75...size.width * 0.85)
        let codeQuestLampY = CGFloat.random(in: size.height * 0.2...size.height * 0.4)
        
        // Use asset-catalog lamp images (off/on).
        // NOTE: asset name "on " currently contains a trailing space.
        let codeQuestLampTexture = SKTexture(imageNamed: "offing")
        codeQuestLampTexture.filteringMode = .linear
        codeQuestLampNode = SKSpriteNode(texture: codeQuestLampTexture)
        let codeQuestLampSize = max(64, min(96, size.width * 0.14))
        codeQuestLampNode.size = CGSize(width: codeQuestLampSize, height: codeQuestLampSize)
        codeQuestLampNode.position = CGPoint(x: codeQuestLampX, y: codeQuestLampY)
        codeQuestLampNode.physicsBody = SKPhysicsBody(circleOfRadius: codeQuestLampSize * 0.42)
        codeQuestLampNode.physicsBody?.isDynamic = false
        addChild(codeQuestLampNode)
        
        codeQuestLampGlow = SKShapeNode(circleOfRadius: 35)
        codeQuestLampGlow.fillColor = .clear
        codeQuestLampGlow.strokeColor = .clear
        codeQuestLampGlow.alpha = 0
        codeQuestLampGlow.position = codeQuestLampNode.position
        addChild(codeQuestLampGlow)
        
        let codeQuestObstacleCount = 3 + codeQuestLevelDifficulty
        var codeQuestAttempts = 0
        var codeQuestPlacedObstacles: [CGRect] = []
        
        for i in 0..<codeQuestObstacleCount {
            var codeQuestObstacle: SKShapeNode?
            var codeQuestObstacleSize: CGSize = CGSize(width: 45, height: 45)
            var codeQuestObstacleRect: CGRect = CGRect.zero
            var codeQuestIsValidPosition = false
            codeQuestAttempts = 0
            
            while !codeQuestIsValidPosition && codeQuestAttempts < 50 {
                let codeQuestObstacleType = Int.random(in: 0...2)
                
                switch codeQuestObstacleType {
                case 0:
                    codeQuestObstacleSize = CGSize(width: 45, height: 45)
                    codeQuestObstacle = SKShapeNode(rectOf: codeQuestObstacleSize)
                    codeQuestObstacle?.fillColor = .systemBlue
                    codeQuestObstacle?.strokeColor = .blue
                case 1:
                    let codeQuestRadius: CGFloat = 22
                    codeQuestObstacleSize = CGSize(width: codeQuestRadius * 2, height: codeQuestRadius * 2)
                    codeQuestObstacle = SKShapeNode(circleOfRadius: codeQuestRadius)
                    codeQuestObstacle?.fillColor = .systemRed
                    codeQuestObstacle?.strokeColor = .red
                default:
                    codeQuestObstacleSize = CGSize(width: 50, height: 30)
                    codeQuestObstacle = SKShapeNode(rectOf: codeQuestObstacleSize)
                    codeQuestObstacle?.fillColor = .systemPurple
                    codeQuestObstacle?.strokeColor = .purple
                }
                
                codeQuestObstacle?.lineWidth = 3
                let codeQuestX = CGFloat.random(in: size.width * 0.25...size.width * 0.75)
                let codeQuestY = CGFloat.random(in: size.height * 0.35...size.height * 0.75)
                let codeQuestPosition = CGPoint(x: codeQuestX, y: codeQuestY)
                codeQuestObstacle?.position = codeQuestPosition
                
                let codeQuestPadding: CGFloat = 15
                codeQuestObstacleRect = CGRect(
                    x: codeQuestPosition.x - codeQuestObstacleSize.width / 2 - codeQuestPadding,
                    y: codeQuestPosition.y - codeQuestObstacleSize.height / 2 - codeQuestPadding,
                    width: codeQuestObstacleSize.width + codeQuestPadding * 2,
                    height: codeQuestObstacleSize.height + codeQuestPadding * 2
                )
                
                codeQuestIsValidPosition = true
                
                for codeQuestExistingRect in codeQuestPlacedObstacles {
                    if codeQuestObstacleRect.intersects(codeQuestExistingRect) {
                        codeQuestIsValidPosition = false
                        break
                    }
                }
                
                let codeQuestSourceRect = CGRect(
                    x: codeQuestSourceNode.position.x - 30,
                    y: codeQuestSourceNode.position.y - 30,
                    width: 60,
                    height: 60
                )
                let codeQuestLampRect = CGRect(
                    x: codeQuestLampNode.frame.midX - codeQuestLampNode.frame.width / 2,
                    y: codeQuestLampNode.frame.midY - codeQuestLampNode.frame.height / 2,
                    width: codeQuestLampNode.frame.width,
                    height: codeQuestLampNode.frame.height
                )
                let codeQuestStationAvoidRect = codeQuestPowerStationNode.frame.insetBy(dx: -25, dy: -25)
                
                if codeQuestObstacleRect.intersects(codeQuestSourceRect) || codeQuestObstacleRect.intersects(codeQuestLampRect) || codeQuestObstacleRect.intersects(codeQuestStationAvoidRect) {
                    codeQuestIsValidPosition = false
                }
                
                codeQuestAttempts += 1
            }
            
            if codeQuestIsValidPosition, let codeQuestFinalObstacle = codeQuestObstacle {
                codeQuestFinalObstacle.physicsBody = SKPhysicsBody(rectangleOf: codeQuestObstacleSize)
                codeQuestFinalObstacle.physicsBody?.isDynamic = false
                codeQuestFinalObstacle.physicsBody?.categoryBitMask = 2
                
                if codeQuestLevelDifficulty >= 3 && i % 2 == 0 {
                    codeQuestMovingObstacles.append(codeQuestFinalObstacle)
                    let codeQuestMoveAction = SKAction.sequence([
                        SKAction.moveBy(x: 50, y: 0, duration: 2.0),
                        SKAction.moveBy(x: -50, y: 0, duration: 2.0)
                    ])
                    codeQuestFinalObstacle.run(SKAction.repeatForever(codeQuestMoveAction))
                }
                
                addChild(codeQuestFinalObstacle)
                codeQuestObstacles.append(codeQuestFinalObstacle)
                codeQuestPlacedObstacles.append(codeQuestObstacleRect)
            }
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let codeQuestTouch = touches.first else { return }
        let codeQuestLocation = codeQuestTouch.location(in: self)
        
        let codeQuestDistanceToSource = sqrt(pow(codeQuestLocation.x - codeQuestSourceNode.position.x, 2) + pow(codeQuestLocation.y - codeQuestSourceNode.position.y, 2))
        
        if codeQuestDistanceToSource < 35 {
            codeQuestIsDrawing = true
            codeQuestWirePath = CGMutablePath()
            codeQuestWirePath?.move(to: codeQuestSourceNode.position)
            codeQuestLastWirePoint = codeQuestSourceNode.position
            codeQuestLastSegmentPoint = codeQuestSourceNode.position
            codeQuestHasEnergy = false
            codeQuestWirePoints = [codeQuestSourceNode.position]
            
            codeQuestWire = codeQuestCreateWireNode()
            addChild(codeQuestWire!)
        }
    }
    
    private func codeQuestCreateWireNode() -> SKShapeNode {
        let codeQuestWire = SKShapeNode()
        codeQuestWire.strokeColor = UIColor(red: 0.9, green: 0.8, blue: 0.1, alpha: 1.0)
        codeQuestWire.lineWidth = 10
        codeQuestWire.lineCap = .round
        codeQuestWire.lineJoin = .round
        codeQuestWire.glowWidth = 2.0
        
        let codeQuestGradient = CAGradientLayer()
        codeQuestGradient.colors = [
            UIColor(red: 1.0, green: 0.9, blue: 0.2, alpha: 1.0).cgColor,
            UIColor(red: 0.8, green: 0.7, blue: 0.1, alpha: 1.0).cgColor
        ]
        
        return codeQuestWire
    }
    
    private var codeQuestLastWirePoint: CGPoint?
    private var codeQuestLastSegmentPoint: CGPoint?
    
    private func codeQuestUpdateWireTexture(_ currentPoint: CGPoint) {
        guard let codeQuestWire = codeQuestWire, let codeQuestPath = codeQuestWirePath else { return }
        
        codeQuestWire.path = codeQuestPath
        codeQuestWire.strokeColor = UIColor(red: 0.9, green: 0.8, blue: 0.1, alpha: 1.0)
        codeQuestWire.glowWidth = 2.0
        
        if let codeQuestLastSegment = codeQuestLastSegmentPoint {
            let codeQuestDistance = sqrt(pow(currentPoint.x - codeQuestLastSegment.x, 2) + pow(currentPoint.y - codeQuestLastSegment.y, 2))
            if codeQuestDistance > 35 {
                var codeQuestCanPlace = true
                for codeQuestExistingSegment in codeQuestWireSegments {
                    let codeQuestSegmentDistance = sqrt(pow(currentPoint.x - codeQuestExistingSegment.position.x, 2) + pow(currentPoint.y - codeQuestExistingSegment.position.y, 2))
                    if codeQuestSegmentDistance < 30 {
                        codeQuestCanPlace = false
                        break
                    }
                }
                
                if codeQuestCanPlace {
                    let codeQuestSegment = SKShapeNode(circleOfRadius: 4)
                    codeQuestSegment.fillColor = UIColor(red: 1.0, green: 0.95, blue: 0.3, alpha: 0.9)
                    codeQuestSegment.strokeColor = UIColor(red: 0.8, green: 0.7, blue: 0.1, alpha: 1.0)
                    codeQuestSegment.lineWidth = 1
                    codeQuestSegment.position = currentPoint
                    codeQuestSegment.zPosition = 1
                    addChild(codeQuestSegment)
                    codeQuestWireSegments.append(codeQuestSegment)
                    codeQuestLastSegmentPoint = currentPoint
                }
            }
        } else {
            codeQuestLastSegmentPoint = codeQuestSourceNode.position
        }
        
        codeQuestLastWirePoint = currentPoint
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard codeQuestIsDrawing, let codeQuestTouch = touches.first else { return }
        let codeQuestLocation = codeQuestTouch.location(in: self)
        
        if let codeQuestLastPoint = codeQuestLastWirePoint {
            // Prevent self-intersection (wire crossing itself).
            if codeQuestWouldWireSelfIntersect(from: codeQuestLastPoint, to: codeQuestLocation) {
                codeQuestGameDelegate?.codeQuestCircuitWireCrossed()
                codeQuestWire?.strokeColor = .red
                codeQuestWire?.glowWidth = 5.0
                codeQuestCancelCurrentWire(after: 0.45)
                return
            }
            
            for codeQuestObstacle in codeQuestObstacles {
                if codeQuestCheckWireIntersection(
                    from: codeQuestLastPoint,
                    to: codeQuestLocation,
                    obstacle: codeQuestObstacle
                ) {
                    codeQuestGameDelegate?.codeQuestCircuitShortCircuit()
                    codeQuestWire?.strokeColor = .red
                    codeQuestWire?.glowWidth = 5.0
                    codeQuestCancelCurrentWire(after: 0.5)
                    return
                }
            }
        }
        
        codeQuestWirePath?.addLine(to: codeQuestLocation)
        codeQuestUpdateWireTexture(codeQuestLocation)
        codeQuestWirePoints.append(codeQuestLocation)
        
        // Charge when touching power station.
        if !codeQuestHasEnergy, let codeQuestLastPoint = codeQuestLastWirePoint {
            let codeQuestStationFrame = codeQuestPowerStationNode.frame.insetBy(dx: -8, dy: -8)
            if codeQuestStationFrame.contains(codeQuestLocation) || codeQuestStationFrame.contains(codeQuestLastPoint) {
                codeQuestHasEnergy = true
                codeQuestWire?.strokeColor = UIColor(red: 0.2, green: 0.9, blue: 1.0, alpha: 1.0)
                codeQuestWire?.glowWidth = 4.0
                
                let codeQuestPulse = SKAction.sequence([
                    SKAction.fadeAlpha(to: 0.25, duration: 0.12),
                    SKAction.fadeAlpha(to: 0.9, duration: 0.12)
                ])
                codeQuestPowerStationGlow.run(codeQuestPulse)
            }
        }
        
        let codeQuestDistanceToLamp = sqrt(pow(codeQuestLocation.x - codeQuestLampNode.position.x, 2) + pow(codeQuestLocation.y - codeQuestLampNode.position.y, 2))
        let codeQuestLampConnectThreshold = max(35, codeQuestLampNode.size.width * 0.48)
        if codeQuestDistanceToLamp < codeQuestLampConnectThreshold {
            guard codeQuestHasEnergy else {
                codeQuestGameDelegate?.codeQuestCircuitNeedsEnergy()
                let codeQuestShake = SKAction.sequence([
                    SKAction.rotate(byAngle: 0.12, duration: 0.06),
                    SKAction.rotate(byAngle: -0.24, duration: 0.12),
                    SKAction.rotate(byAngle: 0.12, duration: 0.06)
                ])
                codeQuestLampNode.run(codeQuestShake)
                return
            }
            codeQuestWirePath?.addLine(to: codeQuestLampNode.position)
            codeQuestWire?.path = codeQuestWirePath
            codeQuestWire?.strokeColor = .green
            codeQuestWire?.glowWidth = 3.0
            
            codeQuestWireSegments.forEach { codeQuestSegment in
                codeQuestSegment.fillColor = .green
                codeQuestSegment.alpha = 0.6
            }
            
            codeQuestLampGlow.fillColor = .yellow
            codeQuestLampGlow.strokeColor = .yellow
            codeQuestLampGlow.alpha = 0.8
            
            // Switch lamp image to "on".
            codeQuestLampNode.texture = SKTexture(imageNamed: "on ")
            
            let codeQuestGlowAction = SKAction.sequence([
                SKAction.fadeAlpha(to: 0.4, duration: 0.3),
                SKAction.fadeAlpha(to: 0.8, duration: 0.3)
            ])
            codeQuestLampGlow.run(SKAction.repeatForever(codeQuestGlowAction))
            
            codeQuestGameDelegate?.codeQuestCircuitCompleted(difficulty: codeQuestLevelDifficulty)
            codeQuestIsDrawing = false
        }
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        if codeQuestIsDrawing {
            codeQuestWire?.removeFromParent()
            codeQuestWireSegments.forEach { $0.removeFromParent() }
            codeQuestWireSegments.removeAll()
            codeQuestLastWirePoint = nil
            codeQuestLastSegmentPoint = nil
            codeQuestWirePoints.removeAll()
            codeQuestIsDrawing = false
        }
    }

    private func codeQuestCancelCurrentWire(after delay: TimeInterval) {
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
            guard let self else { return }
            self.codeQuestWire?.removeFromParent()
            self.codeQuestWireSegments.forEach { $0.removeFromParent() }
            self.codeQuestWireSegments.removeAll()
            self.codeQuestLastWirePoint = nil
            self.codeQuestLastSegmentPoint = nil
            self.codeQuestWirePoints.removeAll()
            self.codeQuestIsDrawing = false
        }
    }
    
    private func codeQuestWouldWireSelfIntersect(from startPoint: CGPoint, to endPoint: CGPoint) -> Bool {
        // Ignore tiny movements (reduces noise + avoids many points).
        let d = sqrt(pow(endPoint.x - startPoint.x, 2) + pow(endPoint.y - startPoint.y, 2))
        if d < 3 { return false }
        
        // Need at least 3 points to have an earlier segment to cross.
        if codeQuestWirePoints.count < 3 { return false }
        
        // New segment is from the latest point to the new point.
        // We test against all previous segments except the last adjacent one.
        let a = startPoint
        let b = endPoint
        let maxIndex = codeQuestWirePoints.count - 1
        if maxIndex < 2 { return false }
        
        // Check segments [p0-p1, p1-p2, ... p(n-2)-p(n-1)] but exclude the last segment (adjacent).
        for i in 0..<(codeQuestWirePoints.count - 2) {
            let p1 = codeQuestWirePoints[i]
            let p2 = codeQuestWirePoints[i + 1]
            
            // Skip if sharing endpoints with the new segment (adjacent connection).
            if (p1 == a) || (p2 == a) { continue }
            
            if codeQuestSegmentsIntersect(a, b, p1, p2) {
                return true
            }
        }
        return false
    }
    
    private func codeQuestSegmentsIntersect(_ p1: CGPoint, _ p2: CGPoint, _ p3: CGPoint, _ p4: CGPoint) -> Bool {
        // Standard orientation test with bounding-box handling for collinear cases.
        func orientation(_ a: CGPoint, _ b: CGPoint, _ c: CGPoint) -> Int {
            let v = (b.y - a.y) * (c.x - b.x) - (b.x - a.x) * (c.y - b.y)
            if abs(v) < 0.0001 { return 0 }
            return v > 0 ? 1 : 2
        }
        
        func onSegment(_ a: CGPoint, _ b: CGPoint, _ c: CGPoint) -> Bool {
            // c on segment ab
            return min(a.x, b.x) - 0.5 <= c.x && c.x <= max(a.x, b.x) + 0.5 &&
                   min(a.y, b.y) - 0.5 <= c.y && c.y <= max(a.y, b.y) + 0.5
        }
        
        let o1 = orientation(p1, p2, p3)
        let o2 = orientation(p1, p2, p4)
        let o3 = orientation(p3, p4, p1)
        let o4 = orientation(p3, p4, p2)
        
        if o1 != o2 && o3 != o4 { return true }
        
        if o1 == 0 && onSegment(p1, p2, p3) { return true }
        if o2 == 0 && onSegment(p1, p2, p4) { return true }
        if o3 == 0 && onSegment(p3, p4, p1) { return true }
        if o4 == 0 && onSegment(p3, p4, p2) { return true }
        
        return false
    }
    
    private func codeQuestCheckWireIntersection(from startPoint: CGPoint, to endPoint: CGPoint, obstacle: SKShapeNode) -> Bool {
        let codeQuestObstacleFrame = obstacle.frame.insetBy(dx: -5, dy: -5)
        
        if codeQuestObstacleFrame.contains(startPoint) || codeQuestObstacleFrame.contains(endPoint) {
            return true
        }
        
        let codeQuestWireRect = CGRect(
            x: min(startPoint.x, endPoint.x) - 5,
            y: min(startPoint.y, endPoint.y) - 5,
            width: abs(endPoint.x - startPoint.x) + 10,
            height: abs(endPoint.y - startPoint.y) + 10
        )
        
        if !codeQuestWireRect.intersects(codeQuestObstacleFrame) {
            return false
        }
        
        let codeQuestSteps = max(Int(sqrt(pow(endPoint.x - startPoint.x, 2) + pow(endPoint.y - startPoint.y, 2)) / 5), 1)
        for i in 0...codeQuestSteps {
            let codeQuestT = CGFloat(i) / CGFloat(codeQuestSteps)
            let codeQuestCheckPoint = CGPoint(
                x: startPoint.x + (endPoint.x - startPoint.x) * codeQuestT,
                y: startPoint.y + (endPoint.y - startPoint.y) * codeQuestT
            )
            
            if codeQuestObstacleFrame.contains(codeQuestCheckPoint) {
                return true
            }
        }
        
        return false
    }
    
    override func update(_ currentTime: TimeInterval) {
        guard codeQuestIsDrawing, let codeQuestLastPoint = codeQuestLastWirePoint else { return }
        
        for codeQuestObstacle in codeQuestMovingObstacles {
            let codeQuestObstacleFrame = codeQuestObstacle.frame.insetBy(dx: -5, dy: -5)
            
            for codeQuestSegment in codeQuestWireSegments {
                if codeQuestObstacleFrame.contains(codeQuestSegment.position) {
                    codeQuestGameDelegate?.codeQuestCircuitShortCircuit()
                    codeQuestWire?.strokeColor = .red
                    codeQuestCancelCurrentWire(after: 0.5)
                    return
                }
            }
        }
    }
}
