import UIKit

class CodeQuestCatalogVC: UIViewController {
    
    private var codeQuestCatalogViewModel: CodeQuestCatalogViewModel!
    private var codeQuestCollectionView: UICollectionView!
    private var codeQuestGradientLayer: CAGradientLayer!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestCatalogViewModel = CodeQuestCatalogViewModel()
        codeQuestSetupUI()
        codeQuestSetupCollectionView()
        codeQuestUpdateUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        codeQuestUpdateUI()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "📖 Каталог"
        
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
    
    private func codeQuestSetupCollectionView() {
        let codeQuestLayout = UICollectionViewFlowLayout()
        let codeQuestItemWidth = (view.bounds.width - 48) / 2
        codeQuestLayout.itemSize = CGSize(width: codeQuestItemWidth, height: 120)
        codeQuestLayout.minimumLineSpacing = 16
        codeQuestLayout.minimumInteritemSpacing = 16
        codeQuestLayout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        
        codeQuestCollectionView = UICollectionView(frame: view.bounds, collectionViewLayout: codeQuestLayout)
        codeQuestCollectionView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCollectionView.delegate = self
        codeQuestCollectionView.dataSource = self
        codeQuestCollectionView.backgroundColor = .clear
        codeQuestCollectionView.register(CodeQuestConceptCell.self, forCellWithReuseIdentifier: "CodeQuestConceptCell")
        view.addSubview(codeQuestCollectionView)
        
        NSLayoutConstraint.activate([
            codeQuestCollectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            codeQuestCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestCollectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func codeQuestUpdateUI() {
        codeQuestCatalogViewModel.codeQuestLoadConcepts()
        codeQuestCollectionView.reloadData()
    }
}

extension CodeQuestCatalogVC: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return codeQuestCatalogViewModel.codeQuestGetConceptsCount()
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let codeQuestCell = collectionView.dequeueReusableCell(withReuseIdentifier: "CodeQuestConceptCell", for: indexPath) as! CodeQuestConceptCell
        let codeQuestConcept = codeQuestCatalogViewModel.codeQuestGetConcept(at: indexPath.item)
        codeQuestCell.codeQuestConfigure(with: codeQuestConcept)
        return codeQuestCell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let codeQuestConcept = codeQuestCatalogViewModel.codeQuestGetConcept(at: indexPath.item)
        if codeQuestConcept.codeQuestConceptIsUnlocked {
            let codeQuestDetailVC = CodeQuestConceptDetailVC()
            codeQuestDetailVC.codeQuestConcept = codeQuestConcept
            navigationController?.pushViewController(codeQuestDetailVC, animated: true)
        }
    }
}
