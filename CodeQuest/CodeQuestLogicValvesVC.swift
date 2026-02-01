import UIKit
import SpriteKit

final class CodeQuestLogicValvesVC: UIViewController, UIGestureRecognizerDelegate {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private var codeQuestSkView: SKView!
    
    private let codeQuestInfoLabel = UILabel()
    private let codeQuestRunButton = UIButton(type: .system)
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
        if gestureRecognizer === navigationController?.interactivePopGestureRecognizer { return false }
        return true
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
        
        if codeQuestSkView.bounds.size.width > 0 && codeQuestSkView.bounds.size.height > 0 {
            if codeQuestSkView.scene == nil {
                codeQuestSetupGame()
            } else if let codeQuestScene = codeQuestSkView.scene as? CodeQuestLogicValvesScene {
                if abs(codeQuestScene.size.width - codeQuestSkView.bounds.size.width) > 1 || abs(codeQuestScene.size.height - codeQuestSkView.bounds.size.height) > 1 {
                    codeQuestSetupGame()
                }
            }
        }
    }
    
    private func codeQuestSetupUI() {
        title = "🚰 Логические вентили"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestInfoLabel.text = "Поставьте вентили (!, &&, ||), чтобы вода пошла к дому."
        codeQuestInfoLabel.textAlignment = .center
        codeQuestInfoLabel.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground.withAlphaComponent(0.9)
        codeQuestInfoLabel.layer.cornerRadius = 12
        codeQuestInfoLabel.clipsToBounds = true
        CodeQuestDesignSystem.codeQuestShared.codeQuestApplyReadableLabelStyle(
            to: codeQuestInfoLabel,
            font: UIFont.systemFont(ofSize: 16, weight: .semibold),
            color: CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary,
            lineSpacing: 2
        )
        
        codeQuestRunButton.backgroundColor = .systemBlue
        codeQuestRunButton.setTitle("💧 Запустить воду", for: .normal)
        codeQuestRunButton.setTitleColor(.white, for: .normal)
        codeQuestRunButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        codeQuestRunButton.layer.cornerRadius = 12
        codeQuestRunButton.addTarget(self, action: #selector(codeQuestRunTapped), for: .touchUpInside)
        
        codeQuestRestartButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestRestartButton.setTitle("🔄 Начать заново", for: .normal)
        codeQuestRestartButton.setTitleColor(.white, for: .normal)
        codeQuestRestartButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        codeQuestRestartButton.layer.cornerRadius = 12
        codeQuestRestartButton.addTarget(self, action: #selector(codeQuestRestartTapped), for: .touchUpInside)
        
        codeQuestSkView = SKView()
        codeQuestSkView.backgroundColor = .clear
        
        [codeQuestInfoLabel, codeQuestRunButton, codeQuestRestartButton, codeQuestSkView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestInfoLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            codeQuestInfoLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestInfoLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestRunButton.topAnchor.constraint(equalTo: codeQuestInfoLabel.bottomAnchor, constant: 10),
            codeQuestRunButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestRunButton.heightAnchor.constraint(equalToConstant: 40),
            
            codeQuestRestartButton.topAnchor.constraint(equalTo: codeQuestInfoLabel.bottomAnchor, constant: 10),
            codeQuestRestartButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            codeQuestRestartButton.heightAnchor.constraint(equalToConstant: 40),
            
            codeQuestRunButton.trailingAnchor.constraint(equalTo: codeQuestRestartButton.leadingAnchor, constant: -12),
            codeQuestRunButton.widthAnchor.constraint(equalTo: codeQuestRestartButton.widthAnchor),
            
            codeQuestSkView.topAnchor.constraint(equalTo: codeQuestRunButton.bottomAnchor, constant: 10),
            codeQuestSkView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestSkView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestSkView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    private func codeQuestSetupGame() {
        let size = (codeQuestSkView.bounds.size.width > 0 && codeQuestSkView.bounds.size.height > 0) ? codeQuestSkView.bounds.size : view.bounds.size
        let scene = CodeQuestLogicValvesScene(size: size)
        scene.codeQuestGameDelegate = self
        scene.scaleMode = .resizeFill
        codeQuestSkView.presentScene(scene)
        codeQuestSkView.ignoresSiblingOrder = true
    }
    
    @objc private func codeQuestRestartTapped() {
        codeQuestSetupGame()
    }
    
    @objc private func codeQuestRunTapped() {
        (codeQuestSkView.scene as? CodeQuestLogicValvesScene)?.codeQuestStartWater()
    }
    
    private func codeQuestShowSuccess(xp: Int, cp: Int) {
        var progress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        progress.codeQuestUserTotalExperiencePoints += xp
        progress.codeQuestUserTotalCodePoints += cp
        CodeQuestStorageManager.codeQuestShared.codeQuestSaveUserProgress(progress)
        
        let won = UserDefaults.standard.integer(forKey: "CodeQuestMiniGamesWon")
        UserDefaults.standard.set(won + 1, forKey: "CodeQuestMiniGamesWon")
        
        let alert = UIAlertController(
            title: "🎉 Успех!",
            message: "Вода дошла до дома!\n+\(xp) XP\n+\(cp) CP",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Отлично!", style: .default) { [weak self] _ in
            self?.codeQuestRestartTapped()
        })
        present(alert, animated: true)
    }
    
    private func codeQuestShowFail(message: String) {
        let vc = CodeQuestGameOverVC()
        vc.codeQuestEmoji = "🚱"
        vc.codeQuestTitleText = "Вода не пошла"
        vc.codeQuestMessageText = message
        vc.codeQuestPrimaryButtonTitle = "🔄 Попробовать снова"
        vc.codeQuestSecondaryButtonTitle = "✕ Выйти"
        vc.codeQuestOnRetry = { [weak self] in self?.codeQuestRestartTapped() }
        vc.codeQuestOnExit = { [weak self] in
            guard let self else { return }
            if self.navigationController?.presentingViewController != nil {
                self.dismiss(animated: true)
            } else {
                self.navigationController?.popViewController(animated: true)
            }
        }
        vc.modalPresentationStyle = .overFullScreen
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true)
    }
}

extension CodeQuestLogicValvesVC: CodeQuestLogicValvesDelegate {
    func codeQuestLogicValvesSolved() {
        codeQuestShowSuccess(xp: 60, cp: 20)
    }
    
    func codeQuestLogicValvesFailed(reason: String) {
        codeQuestShowFail(message: reason)
    }
}

protocol CodeQuestLogicValvesDelegate: AnyObject {
    func codeQuestLogicValvesSolved()
    func codeQuestLogicValvesFailed(reason: String)
}

final class CodeQuestLogicValvesScene: SKScene {
    
    weak var codeQuestGameDelegate: CodeQuestLogicValvesDelegate?
    
    // MARK: - Operators
    private enum CodeQuestOp: String, CaseIterable {
        case not = "!"
        case and = "&&"
        case or = "||"
    }
    
    private enum CodeQuestSlotKind { case unary, binary }
    
    // MARK: - Token
    private final class CodeQuestToken: SKShapeNode {
        let codeQuestOp: CodeQuestOp
        var codeQuestHomePosition: CGPoint = .zero
        var codeQuestAssignedSlotIndex: Int?
        
        init(op: CodeQuestOp, size: CGSize) {
            self.codeQuestOp = op
            super.init()
            
            let rect = CGRect(x: -size.width / 2, y: -size.height / 2, width: size.width, height: size.height)
            path = CGPath(roundedRect: rect, cornerWidth: 18, cornerHeight: 18, transform: nil)
            fillColor = UIColor.black.withAlphaComponent(0.18)
            strokeColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.35)
            lineWidth = 2
            
            let label = SKLabelNode(text: op.rawValue)
            label.fontName = "AvenirNext-Bold"
            label.fontSize = op == .not ? 26 : 22
            label.fontColor = .white
            label.verticalAlignmentMode = .center
            label.horizontalAlignmentMode = .center
            label.name = "label"
            addChild(label)
            
            name = "token"
            zPosition = 20
        }
        
        required init?(coder aDecoder: NSCoder) { nil }
    }
    
    // MARK: - Slot
    private struct CodeQuestSlot {
        let index: Int
        let kind: CodeQuestSlotKind
        let node: SKShapeNode
        var assignedOp: CodeQuestOp?
    }
    
    private var codeQuestSlots: [CodeQuestSlot] = []
    private var codeQuestTokens: [CodeQuestToken] = []
    private var codeQuestDraggingToken: CodeQuestToken?
    
    // Inputs are derived from simple arithmetic/comparisons (arithmetico-logical theme).
    private var codeQuestX: Int = 0
    private var codeQuestY: Int = 0
    private var codeQuestZ: Int = 0
    private var codeQuestA: Bool = false // (x % 2 == 0)
    private var codeQuestB: Bool = false // (y > 5)
    private var codeQuestC: Bool = false // (z == 3)
    
    // Correct solution operators (binary valves can repeat!).
    private var codeQuestRequiredBinary1: CodeQuestOp = .and
    private var codeQuestRequiredBinary2: CodeQuestOp = .or
    
    private var codeQuestWaterRunning = false
    private var codeQuestHeaderResultLabel: SKLabelNode?
    
    override func didMove(to view: SKView) {
        backgroundColor = .clear
        codeQuestBuildLevel()
    }
    
    private func codeQuestBuildLevel() {
        removeAllChildren()
        codeQuestSlots.removeAll()
        codeQuestTokens.removeAll()
        codeQuestDraggingToken = nil
        codeQuestWaterRunning = false
        
        codeQuestGenerateUniquePuzzle()
        
        // Header card with expression and inputs.
        let header = SKShapeNode(rectOf: CGSize(width: size.width * 0.92, height: 156), cornerRadius: 18)
        header.fillColor = UIColor.black.withAlphaComponent(0.22)
        header.strokeColor = UIColor.white.withAlphaComponent(0.10)
        header.lineWidth = 2
        header.position = CGPoint(x: size.width * 0.5, y: size.height * 0.83)
        header.zPosition = 2
        addChild(header)
        
        let exprTitle = SKLabelNode(text: "Соберите выражение:")
        exprTitle.fontName = "AvenirNext-Bold"
        exprTitle.fontSize = 16
        exprTitle.fontColor = .white
        exprTitle.horizontalAlignmentMode = .center
        exprTitle.verticalAlignmentMode = .center
        exprTitle.position = CGPoint(x: 0, y: 48)
        header.addChild(exprTitle)
        
        let expr = SKLabelNode(text: "( [ ] A   [ ] B )   [ ] C  = true")
        expr.fontName = "AvenirNext-Bold"
        expr.fontSize = 16
        expr.fontColor = UIColor.white.withAlphaComponent(0.95)
        expr.horizontalAlignmentMode = .center
        expr.verticalAlignmentMode = .center
        expr.position = CGPoint(x: 0, y: 26)
        header.addChild(expr)
        
        // Inputs split into 3 short lines (SKLabelNode multiline is unreliable).
        let aLine = SKLabelNode(text: "A: x%2==0, x=\(codeQuestX) → \(codeQuestA ? "true" : "false")")
        aLine.fontName = "AvenirNext-Medium"
        aLine.fontSize = 13
        aLine.fontColor = UIColor.white.withAlphaComponent(0.88)
        aLine.horizontalAlignmentMode = .center
        aLine.verticalAlignmentMode = .center
        aLine.position = CGPoint(x: 0, y: 2)
        header.addChild(aLine)
        
        let bLine = SKLabelNode(text: "B: y>5, y=\(codeQuestY) → \(codeQuestB ? "true" : "false")")
        bLine.fontName = "AvenirNext-Medium"
        bLine.fontSize = 13
        bLine.fontColor = UIColor.white.withAlphaComponent(0.88)
        bLine.horizontalAlignmentMode = .center
        bLine.verticalAlignmentMode = .center
        bLine.position = CGPoint(x: 0, y: -16)
        header.addChild(bLine)
        
        let cLine = SKLabelNode(text: "C: z==3, z=\(codeQuestZ) → \(codeQuestC ? "true" : "false")")
        cLine.fontName = "AvenirNext-Medium"
        cLine.fontSize = 13
        cLine.fontColor = UIColor.white.withAlphaComponent(0.88)
        cLine.horizontalAlignmentMode = .center
        cLine.verticalAlignmentMode = .center
        cLine.position = CGPoint(x: 0, y: -34)
        header.addChild(cLine)
        
        let result = SKLabelNode(text: "Результат: ?")
        result.fontName = "AvenirNext-Bold"
        result.fontSize = 14
        result.fontColor = UIColor.white.withAlphaComponent(0.85)
        result.horizontalAlignmentMode = .center
        result.verticalAlignmentMode = .center
        result.position = CGPoint(x: 0, y: -58)
        header.addChild(result)
        codeQuestHeaderResultLabel = result
        
        // Pipe path (simple, decorative).
        let pipe = SKShapeNode(path: codeQuestPipePath())
        pipe.strokeColor = UIColor.white.withAlphaComponent(0.25)
        pipe.lineWidth = 18
        pipe.lineCap = .round
        pipe.lineJoin = .round
        pipe.zPosition = 1
        addChild(pipe)
        
        // Endpoints.
        let source = SKShapeNode(circleOfRadius: 16)
        source.fillColor = .systemBlue
        source.strokeColor = .white
        source.lineWidth = 3
        source.position = CGPoint(x: size.width * 0.15, y: size.height * 0.18)
        source.zPosition = 5
        addChild(source)
        let sLabel = SKLabelNode(text: "💧")
        sLabel.fontSize = 18
        sLabel.verticalAlignmentMode = .center
        source.addChild(sLabel)
        
        let house = SKShapeNode(rectOf: CGSize(width: 40, height: 40), cornerRadius: 10)
        house.fillColor = .systemBrown
        house.strokeColor = .white
        house.lineWidth = 3
        house.position = CGPoint(x: size.width * 0.85, y: size.height * 0.18)
        house.zPosition = 5
        addChild(house)
        let hLabel = SKLabelNode(text: "🏠")
        hLabel.fontSize = 20
        hLabel.verticalAlignmentMode = .center
        house.addChild(hLabel)
        
        // Valve slots.
        let slotY: [CGFloat] = [size.height * 0.34, size.height * 0.50, size.height * 0.66]
        let slotX: [CGFloat] = [size.width * 0.32, size.width * 0.50, size.width * 0.68]
        let kinds: [CodeQuestSlotKind] = [.unary, .binary, .binary]
        
        for i in 0..<3 {
            let slotNode = SKShapeNode(circleOfRadius: 26)
            slotNode.fillColor = UIColor.black.withAlphaComponent(0.18)
            slotNode.strokeColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.withAlphaComponent(0.55)
            slotNode.lineWidth = 3
            slotNode.position = CGPoint(x: slotX[i], y: slotY[i])
            slotNode.zPosition = 10
            slotNode.name = "slot_\(i)"
            
            let label = SKLabelNode(text: i == 0 ? "!" : "?")
            label.fontName = "AvenirNext-Bold"
            label.fontSize = 18
            label.fontColor = UIColor.white.withAlphaComponent(0.7)
            label.verticalAlignmentMode = .center
            label.horizontalAlignmentMode = .center
            label.name = "slotLabel"
            slotNode.addChild(label)
            
            addChild(slotNode)
            codeQuestSlots.append(CodeQuestSlot(index: i, kind: kinds[i], node: slotNode, assignedOp: nil))
        }
        
        // Tokens tray (IMPORTANT: allow duplicates so puzzles like || + || are possible).
        let tray = SKShapeNode(rectOf: CGSize(width: size.width * 0.92, height: 92), cornerRadius: 22)
        tray.fillColor = UIColor.black.withAlphaComponent(0.16)
        tray.strokeColor = UIColor.white.withAlphaComponent(0.08)
        tray.lineWidth = 2
        tray.position = CGPoint(x: size.width * 0.5, y: size.height * 0.08)
        tray.zPosition = 2
        addChild(tray)
        
        let trayLabel = SKLabelNode(text: "Перетащите вентили в слоты")
        trayLabel.fontName = "AvenirNext-Medium"
        trayLabel.fontSize = 12
        trayLabel.fontColor = UIColor.white.withAlphaComponent(0.75)
        trayLabel.verticalAlignmentMode = .center
        trayLabel.horizontalAlignmentMode = .center
        trayLabel.position = CGPoint(x: 0, y: 30)
        tray.addChild(trayLabel)
        
        let ops: [CodeQuestOp] = [.not, .and, .or, .and, .or]
        let baseY = tray.position.y - 18
        
        // Layout tokens to avoid overlap on any screen size.
        let trayWidth = size.width * 0.92
        let horizontalPadding: CGFloat = 16
        let gap: CGFloat = 10
        let available = trayWidth - horizontalPadding * 2
        let count = CGFloat(ops.count)
        let tokenWidth = min(90, max(44, (available - gap * (count - 1)) / count))
        let tokenHeight: CGFloat = 54
        let tokenSize = CGSize(width: tokenWidth, height: tokenHeight)
        
        let totalSpan = count * tokenWidth + (count - 1) * gap
        let startX = tray.position.x - totalSpan / 2 + tokenWidth / 2
        
        for i in 0..<ops.count {
            let token = CodeQuestToken(op: ops[i], size: tokenSize)
            token.position = CGPoint(x: startX + CGFloat(i) * (tokenWidth + gap), y: baseY)
            token.codeQuestHomePosition = token.position
            addChild(token)
            codeQuestTokens.append(token)
        }
        
        codeQuestUpdateLiveResult()
    }
    
    private func codeQuestPipePath() -> CGPath {
        let p = CGMutablePath()
        p.move(to: CGPoint(x: size.width * 0.15, y: size.height * 0.18))
        p.addCurve(
            to: CGPoint(x: size.width * 0.32, y: size.height * 0.34),
            control1: CGPoint(x: size.width * 0.18, y: size.height * 0.28),
            control2: CGPoint(x: size.width * 0.26, y: size.height * 0.34)
        )
        p.addCurve(
            to: CGPoint(x: size.width * 0.50, y: size.height * 0.50),
            control1: CGPoint(x: size.width * 0.38, y: size.height * 0.36),
            control2: CGPoint(x: size.width * 0.44, y: size.height * 0.46)
        )
        p.addCurve(
            to: CGPoint(x: size.width * 0.68, y: size.height * 0.66),
            control1: CGPoint(x: size.width * 0.56, y: size.height * 0.56),
            control2: CGPoint(x: size.width * 0.60, y: size.height * 0.64)
        )
        p.addCurve(
            to: CGPoint(x: size.width * 0.85, y: size.height * 0.18),
            control1: CGPoint(x: size.width * 0.78, y: size.height * 0.62),
            control2: CGPoint(x: size.width * 0.90, y: size.height * 0.34)
        )
        return p
    }
    
    private func codeQuestGenerateUniquePuzzle() {
        // Create A,B,C from small arithmetic/comparison rules.
        // Then choose (op1, op2) so that expression is solvable.
        // Expression:  ( !A op1 B ) op2 C  == true
        let binaries: [CodeQuestOp] = [.and, .or]
        let bools: [Bool] = [false, true]
        
        // Pick a boolean triple that has at least one solution.
        var picked: (Bool, Bool, Bool, CodeQuestOp, CodeQuestOp)?
        for _ in 0..<120 {
            let a = bools.randomElement()!
            let b = bools.randomElement()!
            let c = bools.randomElement()!
            
            var solutions: [(CodeQuestOp, CodeQuestOp)] = []
            for o1 in binaries {
                for o2 in binaries {
                    if codeQuestEvalExpression(a: a, b: b, c: c, op1: o1, op2: o2) {
                        solutions.append((o1, o2))
                    }
                }
            }
            if !solutions.isEmpty {
                let s = solutions.randomElement()!
                picked = (a, b, c, s.0, s.1)
                break
            }
        }
        
        let final = picked ?? (false, true, false, .or, .or)
        codeQuestA = final.0
        codeQuestB = final.1
        codeQuestC = final.2
        codeQuestRequiredBinary1 = final.3
        codeQuestRequiredBinary2 = final.4
        
        // Produce arithmetic inputs consistent with A,B,C.
        // A: x % 2 == 0
        // B: y > 5
        // C: z == 3
        codeQuestX = codeQuestA ? [2, 4, 6, 8, 10].randomElement()! : [1, 3, 5, 7, 9].randomElement()!
        codeQuestY = codeQuestB ? Int.random(in: 6...12) : Int.random(in: 0...5)
        codeQuestZ = codeQuestC ? 3 : [0, 1, 2, 4, 5].randomElement()!
    }
    
    // (Intentionally not using multiline SKLabelNode for inputs.)
    
    private func codeQuestEvalExpression(a: Bool, b: Bool, c: Bool, op1: CodeQuestOp, op2: CodeQuestOp) -> Bool {
        let leftIn = !a
        let left: Bool
        switch op1 {
        case .and: left = leftIn && b
        case .or: left = leftIn || b
        case .not: left = !leftIn // should never be used here
        }
        let out: Bool
        switch op2 {
        case .and: out = left && c
        case .or: out = left || c
        case .not: out = !left // should never be used here
        }
        return out
    }
    
    func codeQuestStartWater() {
        guard !codeQuestWaterRunning else { return }
        codeQuestWaterRunning = true
        
        // Validate: all slots filled.
        guard let op0 = codeQuestSlots.first(where: { $0.index == 0 })?.assignedOp,
              let op1 = codeQuestSlots.first(where: { $0.index == 1 })?.assignedOp,
              let op2 = codeQuestSlots.first(where: { $0.index == 2 })?.assignedOp else {
            codeQuestWaterRunning = false
            codeQuestGameDelegate?.codeQuestLogicValvesFailed(reason: "Заполните все вентили перед запуском воды.")
            return
        }
        
        // Check arity.
        if op0 != .not {
            codeQuestWaterRunning = false
            codeQuestGameDelegate?.codeQuestLogicValvesFailed(reason: "Первый вентиль должен быть операцией ! (NOT).")
            return
        }
        if op1 == .not || op2 == .not {
            codeQuestWaterRunning = false
            codeQuestGameDelegate?.codeQuestLogicValvesFailed(reason: "Операция ! ставится только в первый вентиль. Для остальных нужны && или ||.")
            return
        }
        
        // Correctness check: evaluate expression.
        let result = codeQuestEvalExpression(a: codeQuestA, b: codeQuestB, c: codeQuestC, op1: op1, op2: op2)
        if !result {
            codeQuestWaterRunning = false
            codeQuestGameDelegate?.codeQuestLogicValvesFailed(reason: "Выражение получилось false — вода не пошла.\nПопробуйте другие вентили.")
            return
        }
        
        // Animate water droplet along pipe.
        let droplet = SKShapeNode(circleOfRadius: 9)
        droplet.fillColor = .systemBlue
        droplet.strokeColor = .systemCyan
        droplet.lineWidth = 2
        droplet.zPosition = 30
        droplet.position = CGPoint(x: size.width * 0.15, y: size.height * 0.18)
        addChild(droplet)
        
        let points: [CGPoint] = [
            CGPoint(x: size.width * 0.32, y: size.height * 0.34),
            CGPoint(x: size.width * 0.50, y: size.height * 0.50),
            CGPoint(x: size.width * 0.68, y: size.height * 0.66),
            CGPoint(x: size.width * 0.85, y: size.height * 0.18)
        ]
        
        let actions = points.map { SKAction.move(to: $0, duration: 0.22) }
        droplet.run(SKAction.sequence(actions + [
            SKAction.wait(forDuration: 0.1),
            SKAction.removeFromParent(),
            SKAction.run { [weak self] in
                self?.codeQuestWaterRunning = false
                self?.codeQuestGameDelegate?.codeQuestLogicValvesSolved()
            }
        ]))
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard !codeQuestWaterRunning, let t = touches.first else { return }
        let loc = t.location(in: self)
        
        if let token = codeQuestToken(at: loc) {
            codeQuestDraggingToken = token
            token.zPosition = 50
            
            // If token was assigned, clear that slot.
            if let slotIndex = token.codeQuestAssignedSlotIndex {
                codeQuestSetSlot(slotIndex, op: nil)
                token.codeQuestAssignedSlotIndex = nil
            }
        }
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let token = codeQuestDraggingToken, let t = touches.first else { return }
        token.position = t.location(in: self)
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let token = codeQuestDraggingToken else { return }
        defer {
            token.zPosition = 20
            codeQuestDraggingToken = nil
        }
        
        // Try to drop into nearest slot.
        if let targetSlot = codeQuestSlots
            .map({ ($0, token.position.distance(to: $0.node.position)) })
            .filter({ $0.1 < 55 })
            .sorted(by: { $0.1 < $1.1 })
            .first?.0 {
            
            // Enforce arity.
            if targetSlot.kind == .unary && token.codeQuestOp != .not {
                codeQuestReject(token)
                return
            }
            if targetSlot.kind == .binary && token.codeQuestOp == .not {
                codeQuestReject(token)
                return
            }
            
            // Snap and assign.
            token.position = targetSlot.node.position
            token.codeQuestAssignedSlotIndex = targetSlot.index
            codeQuestSetSlot(targetSlot.index, op: token.codeQuestOp)
            codeQuestUpdateLiveResult()
            return
        }
        
        // Return home.
        codeQuestReject(token)
        codeQuestUpdateLiveResult()
    }
    
    private func codeQuestReject(_ token: CodeQuestToken) {
        let shake = SKAction.sequence([
            SKAction.moveBy(x: 10, y: 0, duration: 0.05),
            SKAction.moveBy(x: -20, y: 0, duration: 0.10),
            SKAction.moveBy(x: 10, y: 0, duration: 0.05)
        ])
        token.run(shake)
        token.position = token.codeQuestHomePosition
    }
    
    private func codeQuestSetSlot(_ index: Int, op: CodeQuestOp?) {
        for i in 0..<codeQuestSlots.count {
            if codeQuestSlots[i].index == index {
                codeQuestSlots[i].assignedOp = op
                
                if let label = codeQuestSlots[i].node.childNode(withName: "slotLabel") as? SKLabelNode {
                    if let op {
                        label.text = op.rawValue
                        label.fontColor = .white
                        label.alpha = 1.0
                    } else {
                        label.text = index == 0 ? "!" : "?"
                        label.fontColor = UIColor.white.withAlphaComponent(0.7)
                        label.alpha = 0.9
                    }
                }
                
                return
            }
        }
    }
    
    private func codeQuestUpdateLiveResult() {
        // If all operators placed and arity is valid, show current evaluation result.
        guard let resultLabel = codeQuestHeaderResultLabel else { return }
        guard let op0 = codeQuestSlots.first(where: { $0.index == 0 })?.assignedOp,
              let op1 = codeQuestSlots.first(where: { $0.index == 1 })?.assignedOp,
              let op2 = codeQuestSlots.first(where: { $0.index == 2 })?.assignedOp else {
            resultLabel.text = "Результат: ?"
            resultLabel.fontColor = UIColor.white.withAlphaComponent(0.85)
            return
        }
        
        if op0 != .not || op1 == .not || op2 == .not {
            resultLabel.text = "Результат: ?"
            resultLabel.fontColor = UIColor.white.withAlphaComponent(0.85)
            return
        }
        
        let v = codeQuestEvalExpression(a: codeQuestA, b: codeQuestB, c: codeQuestC, op1: op1, op2: op2)
        resultLabel.text = "Результат: \(v ? "true ✅" : "false ❌")"
        resultLabel.fontColor = v ? UIColor.systemGreen : UIColor.systemRed
    }
    
    private func codeQuestToken(at location: CGPoint) -> CodeQuestToken? {
        // `atPoint` often returns a child (e.g. the label). Walk up to find the token.
        var node: SKNode? = atPoint(location)
        var safety = 0
        while let current = node, safety < 10 {
            if let token = current as? CodeQuestToken {
                return token
            }
            node = current.parent
            safety += 1
        }
        return nil
    }
}

private extension CGPoint {
    func distance(to other: CGPoint) -> CGFloat {
        sqrt(pow(x - other.x, 2) + pow(y - other.y, 2))
    }
}

