import UIKit

class CodeQuestFactsVC: UIViewController {
    
    private var codeQuestFactsViewModel: CodeQuestFactsViewModel!
    private var codeQuestCollectionView: UICollectionView!
    private var codeQuestGradientLayer: CAGradientLayer!
    private var codeQuestPageControl: UIPageControl!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestFactsViewModel = CodeQuestFactsViewModel()
        codeQuestSetupUI()
        codeQuestSetupCollectionView()
        codeQuestUpdateUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if codeQuestFactsViewModel != nil && codeQuestCollectionView != nil && codeQuestPageControl != nil {
            codeQuestUpdateUI()
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        codeQuestGradientLayer?.frame = view.bounds
    }
    
    private func codeQuestSetupUI() {
        title = "📖 Факты"
        
        codeQuestGradientLayer = CodeQuestDesignSystem.codeQuestShared.codeQuestGradientBackground()
        codeQuestGradientLayer.frame = view.bounds
        view.layer.insertSublayer(codeQuestGradientLayer, at: 0)
        
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationController?.navigationBar.largeTitleTextAttributes = [
            .foregroundColor: CodeQuestDesignSystem.codeQuestShared.codeQuestTextPrimary,
            .font: UIFont.systemFont(ofSize: 24, weight: .semibold)
        ]
        navigationController?.navigationBar.tintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        
        codeQuestPageControl = UIPageControl()
        codeQuestPageControl.translatesAutoresizingMaskIntoConstraints = false
        codeQuestPageControl.currentPageIndicatorTintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor
        codeQuestPageControl.pageIndicatorTintColor = CodeQuestDesignSystem.codeQuestShared.codeQuestTextSecondary
        view.addSubview(codeQuestPageControl)
    }
    
    private func codeQuestSetupCollectionView() {
        let codeQuestLayout = UICollectionViewFlowLayout()
        codeQuestLayout.scrollDirection = .horizontal
        codeQuestLayout.minimumLineSpacing = 0
        codeQuestLayout.minimumInteritemSpacing = 0
        
        codeQuestCollectionView = UICollectionView(frame: .zero, collectionViewLayout: codeQuestLayout)
        codeQuestCollectionView.translatesAutoresizingMaskIntoConstraints = false
        codeQuestCollectionView.delegate = self
        codeQuestCollectionView.dataSource = self
        codeQuestCollectionView.backgroundColor = .clear
        codeQuestCollectionView.isPagingEnabled = true
        codeQuestCollectionView.showsHorizontalScrollIndicator = false
        codeQuestCollectionView.register(CodeQuestFactCell.self, forCellWithReuseIdentifier: "CodeQuestFactCell")
        view.addSubview(codeQuestCollectionView)
        
        NSLayoutConstraint.activate([
            codeQuestCollectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            codeQuestCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            codeQuestCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            codeQuestCollectionView.bottomAnchor.constraint(equalTo: codeQuestPageControl.topAnchor, constant: -8),
            
            codeQuestPageControl.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            codeQuestPageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            codeQuestPageControl.heightAnchor.constraint(equalToConstant: 30)
        ])
    }
    
    private func codeQuestUpdateUI() {
        guard let codeQuestViewModel = codeQuestFactsViewModel else { return }
        guard let codeQuestCollectionView = codeQuestCollectionView else { return }
        guard let codeQuestPageControl = codeQuestPageControl else { return }
        codeQuestViewModel.codeQuestLoadFacts()
        codeQuestPageControl.numberOfPages = codeQuestViewModel.codeQuestGetFactsCount()
        codeQuestCollectionView.reloadData()
    }
}

extension CodeQuestFactsVC: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        guard let codeQuestViewModel = codeQuestFactsViewModel else { return 0 }
        return codeQuestViewModel.codeQuestGetFactsCount()
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let codeQuestViewModel = codeQuestFactsViewModel else {
            return UICollectionViewCell()
        }
        let codeQuestCell = collectionView.dequeueReusableCell(withReuseIdentifier: "CodeQuestFactCell", for: indexPath) as! CodeQuestFactCell
        let codeQuestFact = codeQuestViewModel.codeQuestGetFact(at: indexPath.item)
        codeQuestCell.codeQuestConfigure(with: codeQuestFact)
        codeQuestCell.codeQuestOnTap = { [weak self] in
            let codeQuestDetailVC = CodeQuestFactDetailVC()
            codeQuestDetailVC.codeQuestFact = codeQuestFact
            self?.navigationController?.pushViewController(codeQuestDetailVC, animated: true)
        }
        return codeQuestCell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.bounds.width, height: collectionView.bounds.height)
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let codeQuestPage = Int(scrollView.contentOffset.x / scrollView.bounds.width)
        codeQuestPageControl.currentPage = codeQuestPage
    }
    
    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        let codeQuestPage = Int(scrollView.contentOffset.x / scrollView.bounds.width)
        codeQuestPageControl.currentPage = codeQuestPage
    }
}
