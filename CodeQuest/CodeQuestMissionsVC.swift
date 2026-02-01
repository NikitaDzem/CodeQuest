import UIKit

class CodeQuestMissionsVC: UIViewController {
    
    private var codeQuestMissionsViewModel: CodeQuestMissionsViewModel!
    private var codeQuestTableView: UITableView!
    private var codeQuestGradientLayer: CAGradientLayer!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestMissionsViewModel = CodeQuestMissionsViewModel()
        codeQuestSetupUI()
        codeQuestSetupTableView()
        codeQuestUpdateUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if codeQuestMissionsViewModel != nil && codeQuestTableView != nil {
            codeQuestUpdateUI()
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "🌐 Миссии"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationController?.navigationBar.largeTitleTextAttributes = [
            .foregroundColor: CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary,
            .font: UIFont.systemFont(ofSize: 24, weight: .semibold)
        ]
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
    }
    
    private func codeQuestSetupTableView() {
        codeQuestTableView = UITableView(frame: view.bounds, style: .plain)
        codeQuestTableView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestTableView.delegate = self
        codeQuestTableView.dataSource = self
        codeQuestTableView.backgroundColor = .clear
        codeQuestTableView.separatorStyle = .none
        codeQuestTableView.rowHeight = UITableView.automaticDimension
        codeQuestTableView.estimatedRowHeight = 200
        codeQuestTableView.register(CodeQuestMissionCell.self, forCellReuseIdentifier: "CodeQuestMissionCell")
        view.addSubview(codeQuestTableView)
        
        NSLayoutConstraint.activate([
            codeQuestTableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            codeQuestTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func codeQuestUpdateUI() {
        guard let codeQuestViewModel = codeQuestMissionsViewModel else { return }
        guard let codeQuestTableView = codeQuestTableView else { return }
        codeQuestViewModel.codeQuestLoadMissions()
        codeQuestTableView.reloadData()
    }
}

extension CodeQuestMissionsVC: UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        guard let codeQuestViewModel = codeQuestMissionsViewModel else { return 0 }
        return codeQuestViewModel.codeQuestGetLevelsCount()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        guard let codeQuestViewModel = codeQuestMissionsViewModel else { return 0 }
        return codeQuestViewModel.codeQuestGetMissionsCount(for: section)
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        guard let codeQuestViewModel = codeQuestMissionsViewModel else { return nil }
        let codeQuestLevel = codeQuestViewModel.codeQuestGetLevel(at: section)
        return "Уровень \(codeQuestLevel) — \(codeQuestViewModel.codeQuestGetLevelName(codeQuestLevel))"
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let codeQuestViewModel = codeQuestMissionsViewModel else {
            return UITableViewCell()
        }
        let codeQuestCell = tableView.dequeueReusableCell(withIdentifier: "CodeQuestMissionCell", for: indexPath) as! CodeQuestMissionCell
        let codeQuestMission = codeQuestViewModel.codeQuestGetMission(at: indexPath.row, in: indexPath.section)
        codeQuestCell.codeQuestConfigure(with: codeQuestMission)
        return codeQuestCell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 200
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard let codeQuestViewModel = codeQuestMissionsViewModel else { return }
        let codeQuestMission = codeQuestViewModel.codeQuestGetMission(at: indexPath.row, in: indexPath.section)
        let codeQuestDetailVC = CodeQuestMissionDetailVC()
        codeQuestDetailVC.codeQuestMission = codeQuestMission
        navigationController?.pushViewController(codeQuestDetailVC, animated: true)
    }
    
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        if let codeQuestHeader = view as? UITableViewHeaderFooterView {
            codeQuestHeader.textLabel?.textColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
            codeQuestHeader.textLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
            codeQuestHeader.backgroundView?.backgroundColor = .clear
        }
    }
}
