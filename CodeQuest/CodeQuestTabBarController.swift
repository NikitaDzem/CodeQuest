import UIKit

class CodeQuestTabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        codeQuestSetupTabBar()
        delegate = self
    }
    
    private func codeQuestSetupTabBar() {
        let codeQuestLabVC = CodeQuestLabVC()
        let codeQuestLabNav = UINavigationController(rootViewController: codeQuestLabVC)
        codeQuestLabNav.tabBarItem = UITabBarItem(
            title: "Лаборатория",
            image: UIImage(systemName: "flask"),
            selectedImage: UIImage(systemName: "flask.fill")
        )
        codeQuestLabNav.tabBarItem.accessibilityLabel = "🧪 Лаборатория"
        
        let codeQuestTestStartVC = CodeQuestTestStartVC()
        let codeQuestTestNav = UINavigationController(rootViewController: codeQuestTestStartVC)
        codeQuestTestNav.tabBarItem = UITabBarItem(
            title: "Тест",
            image: UIImage(systemName: "doc.text"),
            selectedImage: UIImage(systemName: "doc.text.fill")
        )
        codeQuestTestNav.tabBarItem.accessibilityLabel = "📝 Тест"
        
        let codeQuestMissionsVC = CodeQuestMissionsVC()
        let codeQuestMissionsNav = UINavigationController(rootViewController: codeQuestMissionsVC)
        codeQuestMissionsNav.tabBarItem = UITabBarItem(
            title: "Миссии",
            image: UIImage(systemName: "globe"),
            selectedImage: UIImage(systemName: "globe")
        )
        codeQuestMissionsNav.tabBarItem.accessibilityLabel = "🌐 Миссии"
        
        let codeQuestFactsVC = CodeQuestFactsVC()
        let codeQuestFactsNav = UINavigationController(rootViewController: codeQuestFactsVC)
        codeQuestFactsNav.tabBarItem = UITabBarItem(
            title: "Факты",
            image: UIImage(systemName: "book"),
            selectedImage: UIImage(systemName: "book.fill")
        )
        codeQuestFactsNav.tabBarItem.accessibilityLabel = "📖 Факты"
        
        let codeQuestSettingsVC = CodeQuestSettingsVC()
        let codeQuestSettingsNav = UINavigationController(rootViewController: codeQuestSettingsVC)
        codeQuestSettingsNav.tabBarItem = UITabBarItem(
            title: "Настройки",
            image: UIImage(systemName: "gearshape"),
            selectedImage: UIImage(systemName: "gearshape.fill")
        )
        codeQuestSettingsNav.tabBarItem.accessibilityLabel = "⚙️ Настройки"
        
        viewControllers = [
            codeQuestLabNav,
            codeQuestTestNav,
            codeQuestMissionsNav,
            codeQuestFactsNav,
            codeQuestSettingsNav
        ]
        
        codeQuestApplyVisualStyle()
    }
    
    private func codeQuestApplyVisualStyle() {
        tabBar.backgroundColor = UIColor(red: 0.1, green: 0.23, blue: 0.25, alpha: 1.0)
        tabBar.tintColor = UIColor(red: 0.1, green: 0.33, blue: 0.36, alpha: 1.0)
        tabBar.unselectedItemTintColor = UIColor(red: 0.55, green: 0.55, blue: 0.55, alpha: 1.0)
    }
}

extension CodeQuestTabBarController: UITabBarControllerDelegate {
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        if let codeQuestNavController = viewController as? UINavigationController,
           let codeQuestTopVC = codeQuestNavController.topViewController {
            if codeQuestTopVC is CodeQuestSettingsVC {
                (codeQuestTopVC as? CodeQuestSettingsVC)?.viewWillAppear(false)
            } else if codeQuestTopVC is CodeQuestLabVC {
                (codeQuestTopVC as? CodeQuestLabVC)?.viewWillAppear(false)
            } else if codeQuestTopVC is CodeQuestMissionsVC {
                (codeQuestTopVC as? CodeQuestMissionsVC)?.viewWillAppear(false)
            } else if codeQuestTopVC is CodeQuestFactsVC {
                (codeQuestTopVC as? CodeQuestFactsVC)?.viewWillAppear(false)
            } else if codeQuestTopVC is CodeQuestTestStartVC {
                (codeQuestTopVC as? CodeQuestTestStartVC)?.viewWillAppear(false)
            }
        }
    }
}
