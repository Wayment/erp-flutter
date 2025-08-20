//
//  MainTabBarController.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit

public struct TabBarItem {
    public var VC: UIViewController.Type
    public var title: String
    public var normalImage: UIImage?
    public var selectImage: UIImage?
    
    public init(VC: UIViewController.Type, title: String, normalImage: UIImage? = nil, selectImage: UIImage? = nil) {
        self.VC = VC
        self.title = title
        self.normalImage = normalImage
        self.selectImage = selectImage
    }
}

public enum TabBarType: Int {
    case home = 0
    case mine


    public func buildItem() -> TabBarItem {
        switch self {
        case .home:
            return TabBarItem(VC: HomeViewController.self,
                              title: "主页",
                              normalImage: UIImage(named: "tabbar_home_normal"),
                              selectImage: UIImage(named: "tabbar_home_selected"))
        case .mine:
            return TabBarItem(VC: MineViewController.self,
                              title: "我的",
                              normalImage: UIImage(named: "tabbar_mine_normal"),
                              selectImage: UIImage(named: "tabbar_mine_selected"))
        }
    }
    
}

class MainTabBarController: UITabBarController {

    public lazy var tabBarTypeList: [TabBarType] = [.home, .mine]
    
    lazy var appareance = UITabBarAppearance(barAppearance: tabBar.standardAppearance)

    open override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    private func setupUI() {
        tabBar.backgroundColor = .white
        tabBar.isTranslucent = false

        self.viewControllers = buildViewControllers()
        
        appareance.shadowImage = UIImage()
        appareance.shadowColor = nil
        appareance.backgroundColor = .clear
        appareance.backgroundImage = UIImage(color: .white)
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .center
        appareance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.td4, .font: UIFont.medium(10), .paragraphStyle: paragraphStyle]
        appareance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.hex(0x4D8EFF), .font: UIFont.medium(10), .paragraphStyle: paragraphStyle]
        tabBar.standardAppearance = appareance
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = appareance
        }
        tabBar.layer.shadowColor = UIColor.black.withAlphaComponent(0.2).cgColor
        tabBar.layer.shadowOffset = CGSize(width: 0, height: 0)
        tabBar.layer.shadowRadius = 2
        tabBar.layer.shadowOpacity = 1.0
    }
    
    // 是否支持自动转屏
    open override var shouldAutorotate: Bool {
        guard let navigationController = selectedViewController as? UINavigationController else { return selectedViewController?.shouldAutorotate ?? false }
        return navigationController.topViewController?.shouldAutorotate ?? false
    }

    // 支持哪些屏幕方向
    open override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        guard let navigationController = selectedViewController as? UINavigationController else { return selectedViewController?.supportedInterfaceOrientations ?? .portrait }
        return navigationController.topViewController?.supportedInterfaceOrientations ?? .portrait
    }

    // 默认的屏幕方向（当前ViewController必须是通过模态出来的UIViewController（模态带导航的无效）方式展现出来的，才会调用这个方法）
    open override var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation {
        guard let navigationController = selectedViewController as? UINavigationController else { return selectedViewController?.preferredInterfaceOrientationForPresentation ?? .portrait }
        return navigationController.topViewController?.preferredInterfaceOrientationForPresentation ?? .portrait
    }

}

extension MainTabBarController {
    
    func buildViewControllers() -> [UIViewController] {
        return tabBarTypeList.map { barType in
            let item = barType.buildItem()
            let viewcontroller = item.VC.init()
            let nav = BaseNavigationController(rootViewController: viewcontroller)
            AppearanceConfig.configNavigationBar(navigationBar: nav.navigationBar)
            nav.tabBarItem = UITabBarItem(title: item.title,
                                          image: item.normalImage?.withRenderingMode(.alwaysOriginal),
                                          selectedImage: item.selectImage?.withRenderingMode(.alwaysOriginal))
            return nav
        }
    }
    
    public func changeIndexHome(_ type: TabBarType) {
        if let naviVC = selectedViewController as? UINavigationController {
            if let presentVC = naviVC.presentedViewController {
                presentVC.dismiss(animated: false, completion: nil)
            }
            naviVC.popToRootViewController(animated: false)
        }
        if let index = tabBarTypeList.firstIndex(of: type) {
            selectedIndex = index
        }
    }
    
}

