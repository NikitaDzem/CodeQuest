import UIKit
import SpriteKit

class CodeQuestPlumbingVC: UIViewController, UIGestureRecognizerDelegate {
    
    private var codeQuestGradientLayer: CAGradientLayer!
    private var codeQuestSkView: SKView!
    private let codeQuestInfoLabel = UILabel()
    private let codeQuestRestartButton = UIButton(type: .system)
    private let codeQuestWaterButton = UIButton(type: .system)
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
            } else if let codeQuestScene = codeQuestSkView.scene as? CodeQuestPlumbingScene {
                if abs(codeQuestScene.size.width - codeQuestSkView.bounds.size.width) > 1 || abs(codeQuestScene.size.height - codeQuestSkView.bounds.size.height) > 1 {
                    codeQuestSetupGame()
                }
            }
        }
    }
    
    private func codeQuestSetupUI() {
        title = "🚰 Водопровод"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestInfoLabel.text = "Правильно разместите трубы и доведите воду до дома!"
        codeQuestInfoLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        codeQuestInfoLabel.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary
        codeQuestInfoLabel.textAlignment = .center
        codeQuestInfoLabel.numberOfLines = 0
        codeQuestInfoLabel.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestCardBackground.withAlphaComponent(0.8)
        codeQuestInfoLabel.layer.cornerRadius = 12
        codeQuestInfoLabel.clipsToBounds = true
        
        codeQuestWaterButton.backgroundColor = .systemBlue
        codeQuestWaterButton.setTitle("💧 Запустить воду", for: .normal)
        codeQuestWaterButton.setTitleColor(.white, for: .normal)
        codeQuestWaterButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        codeQuestWaterButton.layer.cornerRadius = 12
        codeQuestWaterButton.addTarget(self, action: #selector(codeQuestWaterButtonTapped), for: .touchUpInside)
        
        codeQuestRestartButton.backgroundColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestRestartButton.setTitle("🔄 Начать заново", for: .normal)
        codeQuestRestartButton.setTitleColor(.white, for: .normal)
        codeQuestRestartButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        codeQuestRestartButton.layer.cornerRadius = 12
        codeQuestRestartButton.addTarget(self, action: #selector(codeQuestRestartTapped), for: .touchUpInside)
        
        codeQuestSkView = SKView()
        codeQuestSkView.backgroundColor = .clear
        
        [codeQuestInfoLabel, codeQuestWaterButton, codeQuestRestartButton, codeQuestSkView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            codeQuestInfoLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            codeQuestInfoLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestInfoLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            codeQuestWaterButton.topAnchor.constraint(equalTo: codeQuestInfoLabel.bottomAnchor, constant: 10),
            codeQuestWaterButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            codeQuestWaterButton.widthAnchor.constraint(equalToConstant: 180),
            codeQuestWaterButton.heightAnchor.constraint(equalToConstant: 40),
            
            codeQuestRestartButton.topAnchor.constraint(equalTo: codeQuestInfoLabel.bottomAnchor, constant: 10),
            codeQuestRestartButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            codeQuestRestartButton.widthAnchor.constraint(equalToConstant: 180),
            codeQuestRestartButton.heightAnchor.constraint(equalToConstant: 40),
            
            codeQuestSkView.topAnchor.constraint(equalTo: codeQuestWaterButton.bottomAnchor, constant: 10),
            codeQuestSkView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestSkView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestSkView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    private func codeQuestSetupGame() {
        let codeQuestSceneSize = codeQuestSkView.bounds.size.width > 0 && codeQuestSkView.bounds.size.height > 0 ? codeQuestSkView.bounds.size : view.bounds.size
        let codeQuestScene = CodeQuestPlumbingScene(size: codeQuestSceneSize)
        codeQuestScene.codeQuestGameDelegate = self
        codeQuestScene.scaleMode = .resizeFill
        codeQuestSkView.presentScene(codeQuestScene)
        codeQuestSkView.ignoresSiblingOrder = true
    }
    
    @objc private func codeQuestRestartTapped() {
        codeQuestSetupGame()
    }
    
    @objc private func codeQuestWaterButtonTapped() {
        if let codeQuestScene = codeQuestSkView.scene as? CodeQuestPlumbingScene {
            codeQuestScene.codeQuestStartWaterFlow()
        }
    }
    
    private func codeQuestShowSuccess(difficulty: Int) {
        var codeQuestProgress = CodeQuestStorageManager.codeQuestShared.codeQuestLoadUserProgress()
        let codeQuestXP = 80 + difficulty * 10
        let codeQuestCP = 25 + difficulty * 5
        codeQuestProgress.codeQuestUserTotalExperiencePoints += codeQuestXP
        codeQuestProgress.codeQuestUserTotalCodePoints += codeQuestCP
        CodeQuestStorageManager.codeQuestShared.codeQuestSaveUserProgress(codeQuestProgress)
        
        let codeQuestMiniGamesWon = UserDefaults.standard.integer(forKey: "CodeQuestMiniGamesWon")
        UserDefaults.standard.set(codeQuestMiniGamesWon + 1, forKey: "CodeQuestMiniGamesWon")
        
        let codeQuestAlert = UIAlertController(title: "🎉 Успех!", message: "Вода дошла до дома!\n+\(codeQuestXP) XP\n+\(codeQuestCP) CP", preferredStyle: .alert)
        codeQuestAlert.addAction(UIAlertAction(title: "Отлично!", style: .default) { [weak self] _ in
            self?.codeQuestRestartTapped()
        })
        present(codeQuestAlert, animated: true)
    }
}

extension CodeQuestPlumbingVC: CodeQuestPlumbingDelegate {
    func codeQuestPlumbingCompleted(difficulty: Int) {
        codeQuestShowSuccess(difficulty: difficulty)
    }
}

protocol CodeQuestPlumbingDelegate: AnyObject {
    func codeQuestPlumbingCompleted(difficulty: Int)
}

enum CodeQuestPipeType {
    case codeQuestStraight
    case codeQuestCorner
    case codeQuestT
    case codeQuestCross
}

class CodeQuestPipe: SKShapeNode {
    var codeQuestPipeType: CodeQuestPipeType = .codeQuestStraight
    var codeQuestRotation: Int = 0
    var codeQuestIsConnected: Bool = false
    var codeQuestHasWater: Bool = false
    var codeQuestGridCol: Int = 0
    var codeQuestGridRow: Int = 0
    var codeQuestCorrectRotation: Int = 0
}

class CodeQuestPlumbingScene: SKScene {
    
    weak var codeQuestGameDelegate: CodeQuestPlumbingDelegate?
    
    private struct CodeQuestCell: Hashable {
        let col: Int
        let row: Int
    }
    
    private enum CodeQuestDirection: Int, CaseIterable {
        case up = 0
        case right = 1
        case down = 2
        case left = 3
        
        var opposite: CodeQuestDirection {
            switch self {
            case .up: return .down
            case .right: return .left
            case .down: return .up
            case .left: return .right
            }
        }
        
        var delta: (dc: Int, dr: Int) {
            switch self {
            case .up: return (0, 1)
            case .right: return (1, 0)
            case .down: return (0, -1)
            case .left: return (-1, 0)
            }
        }
    }
    
    private var codeQuestPipesByCell: [CodeQuestCell: CodeQuestPipe] = [:]
    private var codeQuestWaterSource: SKShapeNode!
    private var codeQuestHouse: SKShapeNode!
    private var codeQuestLevelDifficulty: Int = 1
    private var codeQuestGridSize: Int = 6
    private var codeQuestCellSize: CGFloat = 0
    private var codeQuestGridStartX: CGFloat = 0
    private var codeQuestGridStartY: CGFloat = 0
    private var codeQuestWaterFlowActive: Bool = false
    private var codeQuestWaterParticles: [SKShapeNode] = []
    private var codeQuestGridOverlay: SKShapeNode?
    private var codeQuestSourceExitDirection: CodeQuestDirection = .right
    private var codeQuestHouseConnectionDirection: CodeQuestDirection = .left
    
    override func didMove(to view: SKView) {
        backgroundColor = UIColor.clear
        codeQuestGenerateRandomLevel()
    }
    
    private func codeQuestGenerateRandomLevel() {
        codeQuestLevelDifficulty = Int.random(in: 1...3)
        codeQuestGridSize = 5 + codeQuestLevelDifficulty
        codeQuestSetupLevel()
    }
    
    func codeQuestSetupLevel() {
        removeAllChildren()
        codeQuestPipesByCell.removeAll()
        codeQuestWaterFlowActive = false
        codeQuestWaterParticles.removeAll()
        
        codeQuestCellSize = min(size.width, size.height * 0.8) / CGFloat(codeQuestGridSize)
        let codeQuestGridWidth = codeQuestCellSize * CGFloat(codeQuestGridSize)
        let codeQuestGridHeight = codeQuestCellSize * CGFloat(codeQuestGridSize)
        codeQuestGridStartX = (size.width - codeQuestGridWidth) / 2
        codeQuestGridStartY = (size.height - codeQuestGridHeight) / 2
        
        codeQuestCreateGridOverlay()
        codeQuestCreateWaterSource(at: CGPoint(x: codeQuestGridStartX + codeQuestCellSize / 2, y: codeQuestGridStartY + codeQuestCellSize / 2))
        codeQuestCreateHouse(at: CGPoint(x: codeQuestGridStartX + codeQuestGridWidth - codeQuestCellSize / 2, y: codeQuestGridStartY + codeQuestGridHeight - codeQuestCellSize / 2))
        codeQuestCreateRotationPuzzle()
    }

    private func codeQuestCreateGridOverlay() {
        codeQuestGridOverlay?.removeFromParent()
        
        let codeQuestGridWidth = codeQuestCellSize * CGFloat(codeQuestGridSize)
        let codeQuestGridHeight = codeQuestCellSize * CGFloat(codeQuestGridSize)
        let codeQuestRect = CGRect(x: codeQuestGridStartX, y: codeQuestGridStartY, width: codeQuestGridWidth, height: codeQuestGridHeight)
        
        let codeQuestOverlay = SKShapeNode(rect: codeQuestRect, cornerRadius: 16)
        codeQuestOverlay.strokeColor = UIColor.white.withAlphaComponent(0.12)
        codeQuestOverlay.lineWidth = 2
        codeQuestOverlay.fillColor = UIColor.white.withAlphaComponent(0.02)
        codeQuestOverlay.zPosition = 1
        addChild(codeQuestOverlay)
        
        for i in 1..<codeQuestGridSize {
            let x = codeQuestGridStartX + CGFloat(i) * codeQuestCellSize
            let y = codeQuestGridStartY + CGFloat(i) * codeQuestCellSize
            
            let vPath = CGMutablePath()
            vPath.move(to: CGPoint(x: x, y: codeQuestGridStartY))
            vPath.addLine(to: CGPoint(x: x, y: codeQuestGridStartY + codeQuestGridHeight))
            let v = SKShapeNode(path: vPath)
            v.strokeColor = UIColor.white.withAlphaComponent(0.07)
            v.lineWidth = 1
            v.zPosition = 1
            addChild(v)
            
            let hPath = CGMutablePath()
            hPath.move(to: CGPoint(x: codeQuestGridStartX, y: y))
            hPath.addLine(to: CGPoint(x: codeQuestGridStartX + codeQuestGridWidth, y: y))
            let h = SKShapeNode(path: hPath)
            h.strokeColor = UIColor.white.withAlphaComponent(0.07)
            h.lineWidth = 1
            h.zPosition = 1
            addChild(h)
        }
        
        codeQuestGridOverlay = codeQuestOverlay
    }
    
    private func codeQuestCreateWaterSource(at position: CGPoint) {
        codeQuestWaterSource = SKShapeNode(circleOfRadius: codeQuestCellSize * 0.3)
        codeQuestWaterSource.fillColor = .systemBlue
        codeQuestWaterSource.strokeColor = .white
        codeQuestWaterSource.lineWidth = 3
        codeQuestWaterSource.position = position
        codeQuestWaterSource.zPosition = 5
        addChild(codeQuestWaterSource)
        
        let codeQuestLabel = SKLabelNode(text: "💧")
        codeQuestLabel.fontSize = codeQuestCellSize * 0.4
        codeQuestLabel.verticalAlignmentMode = .center
        codeQuestWaterSource.addChild(codeQuestLabel)
    }
    
    private func codeQuestCreateHouse(at position: CGPoint) {
        codeQuestHouse = SKShapeNode(rectOf: CGSize(width: codeQuestCellSize * 0.6, height: codeQuestCellSize * 0.6))
        codeQuestHouse.fillColor = .systemBrown
        codeQuestHouse.strokeColor = .white
        codeQuestHouse.lineWidth = 3
        codeQuestHouse.position = position
        codeQuestHouse.zPosition = 5
        addChild(codeQuestHouse)
        
        let codeQuestLabel = SKLabelNode(text: "🏠")
        codeQuestLabel.fontSize = codeQuestCellSize * 0.4
        codeQuestLabel.verticalAlignmentMode = .center
        codeQuestHouse.addChild(codeQuestLabel)
    }
    
    private func codeQuestCreateRotationPuzzle() {
        let start = CodeQuestCell(col: 0, row: 0)
        let goal = CodeQuestCell(col: codeQuestGridSize - 1, row: codeQuestGridSize - 1)
        
        // Safety: retry generation until the constructed level is solvable.
        var codeQuestSolvedLayoutBuilt = false
        for _ in 0..<25 {
            // Clear any previous pipes (keep source/house/grid).
            for child in children {
                if child is CodeQuestPipe {
                    child.removeFromParent()
                }
            }
            codeQuestPipesByCell.removeAll()
            
            guard let path = codeQuestGeneratePath(from: start, to: goal) else { continue }
            
            if path.count >= 2 {
                codeQuestSourceExitDirection = codeQuestDirection(from: path[0], to: path[1])
                let lastMove = codeQuestDirection(from: path[path.count - 2], to: path[path.count - 1])
                codeQuestHouseConnectionDirection = lastMove.opposite
            }
            
            // Place pipes along the guaranteed path (excluding endpoints).
            if path.count >= 3 {
                for i in 1..<(path.count - 1) {
                    let prev = path[i - 1]
                    let cell = path[i]
                    let next = path[i + 1]
                    
                    let incoming = codeQuestDirection(from: cell, to: prev)
                    let outgoing = codeQuestDirection(from: cell, to: next)
                    
                    let (type, correctRotation) = codeQuestPipeTypeAndRotation(incomingFromNeighbor: incoming, outgoingToNeighbor: outgoing)
                    let pipe = codeQuestCreatePipe(type: type)
                    pipe.codeQuestGridCol = cell.col
                    pipe.codeQuestGridRow = cell.row
                    pipe.codeQuestCorrectRotation = correctRotation
                    pipe.codeQuestRotation = correctRotation
                    pipe.zRotation = CGFloat(correctRotation) * (.pi / 180)
                    pipe.position = codeQuestPosition(for: cell)
                    pipe.zPosition = 3
                    
                    addChild(pipe)
                    codeQuestPipesByCell[cell] = pipe
                }
            }
            
            // Validate: with correct rotations, water MUST be able to reach the house.
            if codeQuestFindConnectedPath() != nil {
                codeQuestSolvedLayoutBuilt = true
                break
            }
        }
        
        // If something goes very wrong, fall back to a fresh level.
        guard codeQuestSolvedLayoutBuilt else {
            codeQuestGenerateRandomLevel()
            return
        }
        
        // Add decoy pipes.
        let occupied = Set(codeQuestPipesByCell.keys)
        let targetPipeCount = Int(Double(codeQuestGridSize * codeQuestGridSize) * 0.38)
        let pipeTypes: [CodeQuestPipeType] = [.codeQuestStraight, .codeQuestCorner, .codeQuestT, .codeQuestCross]
        
        var tries = 0
        while codeQuestPipesByCell.count < targetPipeCount && tries < 900 {
            tries += 1
            let c = Int.random(in: 0..<codeQuestGridSize)
            let r = Int.random(in: 0..<codeQuestGridSize)
            let cell = CodeQuestCell(col: c, row: r)
            if cell == start || cell == goal { continue }
            if occupied.contains(cell) { continue }
            if codeQuestPipesByCell[cell] != nil { continue }
            
            let type = pipeTypes.randomElement() ?? .codeQuestStraight
            let pipe = codeQuestCreatePipe(type: type)
            pipe.codeQuestGridCol = cell.col
            pipe.codeQuestGridRow = cell.row
            pipe.codeQuestCorrectRotation = Int.random(in: 0...3) * 90
            pipe.codeQuestRotation = pipe.codeQuestCorrectRotation
            pipe.zRotation = CGFloat(pipe.codeQuestRotation) * (.pi / 180)
            pipe.position = codeQuestPosition(for: cell)
            pipe.zPosition = 2
            pipe.alpha = 0.92
            
            addChild(pipe)
            codeQuestPipesByCell[cell] = pipe
        }
        
        // Scramble rotations so player must rotate by tapping.
        for (_, pipe) in codeQuestPipesByCell {
            let scrambled = Int.random(in: 0...3) * 90
            pipe.codeQuestRotation = scrambled
            pipe.zRotation = CGFloat(scrambled) * (.pi / 180)
        }
    }
    
    private func codeQuestGeneratePath(from start: CodeQuestCell, to goal: CodeQuestCell) -> [CodeQuestCell]? {
        var attempt = 0
        while attempt < 120 {
            attempt += 1
            var path: [CodeQuestCell] = [start]
            var visited = Set<CodeQuestCell>([start])
            var current = start
            var safety = 0
            
            while current != goal && safety < codeQuestGridSize * codeQuestGridSize * 2 {
                safety += 1
                
                var moves: [(CodeQuestCell, Int)] = []
                for dir in CodeQuestDirection.allCases {
                    let (dc, dr) = dir.delta
                    let next = CodeQuestCell(col: current.col + dc, row: current.row + dr)
                    if next.col < 0 || next.row < 0 || next.col >= codeQuestGridSize || next.row >= codeQuestGridSize { continue }
                    if visited.contains(next) { continue }
                    let dist = abs(goal.col - next.col) + abs(goal.row - next.row)
                    moves.append((next, dist))
                }
                
                if moves.isEmpty { break }
                moves.sort { $0.1 < $1.1 }
                let pool = Array(moves.prefix(min(3, moves.count)))
                let next = pool.randomElement()!.0
                
                current = next
                visited.insert(current)
                path.append(current)
            }
            
            if current == goal, path.count >= 5 {
                return path
            }
        }
        return nil
    }
    
    private func codeQuestDirection(from a: CodeQuestCell, to b: CodeQuestCell) -> CodeQuestDirection {
        let dc = b.col - a.col
        let dr = b.row - a.row
        if dc == 0 && dr == 1 { return .up }
        if dc == 1 && dr == 0 { return .right }
        if dc == 0 && dr == -1 { return .down }
        return .left
    }
    
    private func codeQuestPipeTypeAndRotation(incomingFromNeighbor incoming: CodeQuestDirection, outgoingToNeighbor outgoing: CodeQuestDirection) -> (CodeQuestPipeType, Int) {
        let required: Set<CodeQuestDirection> = [incoming, outgoing]
        if required == [.left, .right] { return (.codeQuestStraight, 0) }
        if required == [.up, .down] { return (.codeQuestStraight, 90) }
        
        for rot in [0, 90, 180, 270] {
            let openings = Set(codeQuestOpenings(for: .codeQuestCorner, rotation: rot))
            if required.isSubset(of: openings) {
                return (.codeQuestCorner, rot)
            }
        }
        return (.codeQuestCorner, 0)
    }
    
    private func codeQuestPosition(for cell: CodeQuestCell) -> CGPoint {
        CGPoint(
            x: codeQuestGridStartX + (CGFloat(cell.col) + 0.5) * codeQuestCellSize,
            y: codeQuestGridStartY + (CGFloat(cell.row) + 0.5) * codeQuestCellSize
        )
    }
    
    private func codeQuestCreatePipe(type: CodeQuestPipeType) -> CodeQuestPipe {
        let codeQuestPipe = CodeQuestPipe()
        codeQuestPipe.codeQuestPipeType = type
        
        let codeQuestPath = CGMutablePath()
        let codeQuestSize = codeQuestCellSize * 0.8
        
        switch type {
        case .codeQuestStraight:
            codeQuestPath.move(to: CGPoint(x: -codeQuestSize / 2, y: 0))
            codeQuestPath.addLine(to: CGPoint(x: codeQuestSize / 2, y: 0))
        case .codeQuestCorner:
            codeQuestPath.move(to: CGPoint(x: -codeQuestSize / 2, y: 0))
            codeQuestPath.addLine(to: CGPoint(x: 0, y: 0))
            codeQuestPath.addLine(to: CGPoint(x: 0, y: codeQuestSize / 2))
        case .codeQuestT:
            codeQuestPath.move(to: CGPoint(x: -codeQuestSize / 2, y: 0))
            codeQuestPath.addLine(to: CGPoint(x: codeQuestSize / 2, y: 0))
            codeQuestPath.move(to: CGPoint(x: 0, y: 0))
            codeQuestPath.addLine(to: CGPoint(x: 0, y: codeQuestSize / 2))
        case .codeQuestCross:
            codeQuestPath.move(to: CGPoint(x: -codeQuestSize / 2, y: 0))
            codeQuestPath.addLine(to: CGPoint(x: codeQuestSize / 2, y: 0))
            codeQuestPath.move(to: CGPoint(x: 0, y: -codeQuestSize / 2))
            codeQuestPath.addLine(to: CGPoint(x: 0, y: codeQuestSize / 2))
        }
        
        codeQuestPipe.path = codeQuestPath
        codeQuestPipe.strokeColor = UIColor(white: 0.4, alpha: 1.0)
        codeQuestPipe.fillColor = .clear
        codeQuestPipe.lineWidth = 12
        codeQuestPipe.lineCap = .round
        codeQuestPipe.lineJoin = .round
        
        let codeQuestShadowPath = CGMutablePath()
        switch type {
        case .codeQuestStraight:
            codeQuestShadowPath.move(to: CGPoint(x: -codeQuestSize / 2, y: 2))
            codeQuestShadowPath.addLine(to: CGPoint(x: codeQuestSize / 2, y: 2))
        case .codeQuestCorner:
            codeQuestShadowPath.move(to: CGPoint(x: -codeQuestSize / 2, y: 2))
            codeQuestShadowPath.addLine(to: CGPoint(x: 0, y: 2))
            codeQuestShadowPath.addLine(to: CGPoint(x: 2, y: codeQuestSize / 2 + 2))
        case .codeQuestT:
            codeQuestShadowPath.move(to: CGPoint(x: -codeQuestSize / 2, y: 2))
            codeQuestShadowPath.addLine(to: CGPoint(x: codeQuestSize / 2, y: 2))
            codeQuestShadowPath.move(to: CGPoint(x: 2, y: 2))
            codeQuestShadowPath.addLine(to: CGPoint(x: 2, y: codeQuestSize / 2 + 2))
        case .codeQuestCross:
            codeQuestShadowPath.move(to: CGPoint(x: -codeQuestSize / 2, y: 2))
            codeQuestShadowPath.addLine(to: CGPoint(x: codeQuestSize / 2, y: 2))
            codeQuestShadowPath.move(to: CGPoint(x: 2, y: -codeQuestSize / 2))
            codeQuestShadowPath.addLine(to: CGPoint(x: 2, y: codeQuestSize / 2 + 2))
        }
        
        let codeQuestShadow = SKShapeNode(path: codeQuestShadowPath)
        codeQuestShadow.strokeColor = UIColor.black.withAlphaComponent(0.3)
        codeQuestShadow.fillColor = .clear
        codeQuestShadow.lineWidth = 12
        codeQuestShadow.lineCap = .round
        codeQuestShadow.lineJoin = .round
        codeQuestShadow.zPosition = 2
        codeQuestPipe.addChild(codeQuestShadow)
        
        let codeQuestHighlightPath = CGMutablePath()
        switch type {
        case .codeQuestStraight:
            codeQuestHighlightPath.move(to: CGPoint(x: -codeQuestSize / 2, y: -2))
            codeQuestHighlightPath.addLine(to: CGPoint(x: codeQuestSize / 2, y: -2))
        case .codeQuestCorner:
            codeQuestHighlightPath.move(to: CGPoint(x: -codeQuestSize / 2, y: -2))
            codeQuestHighlightPath.addLine(to: CGPoint(x: 0, y: -2))
            codeQuestHighlightPath.addLine(to: CGPoint(x: -2, y: codeQuestSize / 2 - 2))
        case .codeQuestT:
            codeQuestHighlightPath.move(to: CGPoint(x: -codeQuestSize / 2, y: -2))
            codeQuestHighlightPath.addLine(to: CGPoint(x: codeQuestSize / 2, y: -2))
            codeQuestHighlightPath.move(to: CGPoint(x: -2, y: -2))
            codeQuestHighlightPath.addLine(to: CGPoint(x: -2, y: codeQuestSize / 2 - 2))
        case .codeQuestCross:
            codeQuestHighlightPath.move(to: CGPoint(x: -codeQuestSize / 2, y: -2))
            codeQuestHighlightPath.addLine(to: CGPoint(x: codeQuestSize / 2, y: -2))
            codeQuestHighlightPath.move(to: CGPoint(x: -2, y: -codeQuestSize / 2))
            codeQuestHighlightPath.addLine(to: CGPoint(x: -2, y: codeQuestSize / 2 - 2))
        }
        
        let codeQuestHighlight = SKShapeNode(path: codeQuestHighlightPath)
        codeQuestHighlight.strokeColor = UIColor.white.withAlphaComponent(0.4)
        codeQuestHighlight.fillColor = .clear
        codeQuestHighlight.lineWidth = 6
        codeQuestHighlight.lineCap = .round
        codeQuestHighlight.lineJoin = .round
        codeQuestHighlight.zPosition = 4
        codeQuestPipe.addChild(codeQuestHighlight)
        
        codeQuestPipe.codeQuestRotation = 0
        return codeQuestPipe
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard !codeQuestWaterFlowActive, let t = touches.first else { return }
        let location = t.location(in: self)
        if let cell = codeQuestCell(at: location),
           let pipe = codeQuestPipesByCell[cell] {
            codeQuestRotatePipe(pipe)
        }
    }
    
    private func codeQuestCell(at location: CGPoint) -> CodeQuestCell? {
        let x = location.x - codeQuestGridStartX
        let y = location.y - codeQuestGridStartY
        if x < 0 || y < 0 { return nil }
        
        let col = Int(x / codeQuestCellSize)
        let row = Int(y / codeQuestCellSize)
        if col < 0 || row < 0 || col >= codeQuestGridSize || row >= codeQuestGridSize { return nil }
        if (col == 0 && row == 0) || (col == codeQuestGridSize - 1 && row == codeQuestGridSize - 1) { return nil }
        
        return CodeQuestCell(col: col, row: row)
    }
    
    private func codeQuestRotatePipe(_ pipe: CodeQuestPipe) {
        pipe.codeQuestHasWater = false
        pipe.strokeColor = UIColor(white: 0.4, alpha: 1.0)
        pipe.lineWidth = 12
        
        pipe.codeQuestRotation = (pipe.codeQuestRotation + 90) % 360
        pipe.run(SKAction.rotate(byAngle: .pi / 2, duration: 0.12))
    }
    
    func codeQuestStartWaterFlow() {
        guard !codeQuestWaterFlowActive else { return }
        codeQuestWaterFlowActive = true
        codeQuestWaterParticles.removeAll()
        codeQuestPipesByCell.values.forEach { $0.codeQuestHasWater = false }
        
        if let path = codeQuestFindConnectedPath() {
            codeQuestAnimateWater(along: path)
        } else {
            codeQuestShowFailedFlow()
        }
    }

    private func codeQuestOpenings(for type: CodeQuestPipeType, rotation: Int) -> [CodeQuestDirection] {
        let base: [CodeQuestDirection]
        switch type {
        case .codeQuestStraight:
            base = [.left, .right]
        case .codeQuestCorner:
            base = [.left, .up]
        case .codeQuestT:
            base = [.left, .right, .up]
        case .codeQuestCross:
            base = [.left, .right, .up, .down]
        }
        
        // SpriteKit positive rotation is CCW.
        let steps = ((rotation % 360) + 360) % 360 / 90
        return base.map { dir in
            let raw = (dir.rawValue + 4 - steps) % 4
            return CodeQuestDirection(rawValue: raw) ?? dir
        }
    }
    
    private func codeQuestSourceOpenings() -> [CodeQuestDirection] {
        [codeQuestSourceExitDirection]
    }
    
    private func codeQuestHouseOpenings() -> [CodeQuestDirection] {
        [codeQuestHouseConnectionDirection]
    }
    
    private func codeQuestFindConnectedPath() -> [CodeQuestCell]? {
        let start = CodeQuestCell(col: 0, row: 0)
        let goal = CodeQuestCell(col: codeQuestGridSize - 1, row: codeQuestGridSize - 1)
        
        var queue: [CodeQuestCell] = [start]
        var visited = Set<CodeQuestCell>([start])
        var parent: [CodeQuestCell: CodeQuestCell] = [:]
        
        while !queue.isEmpty {
            let current = queue.removeFirst()
            if current == goal { break }
            
            let openings: [CodeQuestDirection]
            if current == start {
                openings = codeQuestSourceOpenings()
            } else if let pipe = codeQuestPipesByCell[current] {
                openings = codeQuestOpenings(for: pipe.codeQuestPipeType, rotation: pipe.codeQuestRotation)
            } else {
                continue
            }
            
            for dir in openings {
                let (dc, dr) = dir.delta
                let next = CodeQuestCell(col: current.col + dc, row: current.row + dr)
                if next.col < 0 || next.row < 0 || next.col >= codeQuestGridSize || next.row >= codeQuestGridSize { continue }
                if visited.contains(next) { continue }
                
                let neighborOpenings: [CodeQuestDirection]
                if next == goal {
                    neighborOpenings = codeQuestHouseOpenings()
                } else if let neighborPipe = codeQuestPipesByCell[next] {
                    neighborOpenings = codeQuestOpenings(for: neighborPipe.codeQuestPipeType, rotation: neighborPipe.codeQuestRotation)
                } else {
                    continue
                }
                
                if neighborOpenings.contains(dir.opposite) {
                    visited.insert(next)
                    parent[next] = current
                    queue.append(next)
                }
            }
        }
        
        guard visited.contains(goal) else { return nil }
        
        var path: [CodeQuestCell] = []
        var cur: CodeQuestCell? = goal
        while let c = cur {
            path.append(c)
            cur = parent[c]
        }
        return path.reversed()
    }
    
    private func codeQuestAnimateWater(along path: [CodeQuestCell]) {
        let start = CodeQuestCell(col: 0, row: 0)
        let goal = CodeQuestCell(col: codeQuestGridSize - 1, row: codeQuestGridSize - 1)
        
        let points: [CGPoint] = path.map { cell in
            if cell == start { return codeQuestWaterSource.position }
            if cell == goal { return codeQuestHouse.position }
            if let pipe = codeQuestPipesByCell[cell] { return pipe.position }
            return codeQuestPosition(for: cell)
        }
        
        for cell in path {
            if let pipe = codeQuestPipesByCell[cell] {
                pipe.codeQuestHasWater = true
                pipe.strokeColor = .systemBlue
                pipe.lineWidth = 10
            }
        }
        
        let droplet = SKShapeNode(circleOfRadius: 7)
        droplet.fillColor = .systemBlue
        droplet.strokeColor = .systemCyan
        droplet.zPosition = 6
        droplet.position = points.first ?? codeQuestWaterSource.position
        addChild(droplet)
        
        var actions: [SKAction] = []
        for p in points.dropFirst() {
            actions.append(SKAction.move(to: p, duration: 0.18))
        }
        actions.append(SKAction.wait(forDuration: 0.2))
        actions.append(SKAction.run { [weak self] in
            guard let self else { return }
            self.codeQuestWaterFlowActive = false
            self.codeQuestGameDelegate?.codeQuestPlumbingCompleted(difficulty: self.codeQuestLevelDifficulty)
        })
        actions.append(SKAction.removeFromParent())
        
        droplet.run(SKAction.sequence(actions))
    }
    
    private func codeQuestShowFailedFlow() {
        let pulse = SKAction.sequence([
            SKAction.scale(to: 1.08, duration: 0.08),
            SKAction.scale(to: 1.0, duration: 0.08)
        ])
        codeQuestWaterSource.run(pulse)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [weak self] in
            self?.codeQuestWaterFlowActive = false
        }
    }
}
