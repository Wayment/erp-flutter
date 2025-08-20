//
//  UIViewControllerExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import UIKit

public extension MKWrapper where Base: UIViewController {

    // 当前控制器
    static func current(base: UIViewController? = UIApplication.mk.delegateRootViewController()) -> UIViewController? {
        if let nav = base as? UINavigationController {
            return current(base: nav.visibleViewController)
        }
        if let tab = base as? UITabBarController {
            return current(base: tab.selectedViewController)
        }
        if let presented = base?.presentedViewController {
            return current(base: presented)
        }
        return base
    }

    static func currentNavigation() -> UINavigationController? {
        return UIViewController.mk.current()?.navigationController
    }

    func removeNavigationMiddleViewControllers() {
        guard let naviVC = base.navigationController else { return }
        let originVCs = naviVC.viewControllers
        guard originVCs.count > 2 else { return }
        var newChilds: [UIViewController] = []
        if let first = originVCs.first {
            newChilds.append(first)
        }
        if let last = originVCs.last {
            newChilds.append(last)
        }
        naviVC.viewControllers = newChilds
    }

}

public enum PresentDierction: Int {
    case top
    case left
    case right
    case bottom
    case center
}

/// 自定义modal动画
public extension MKWrapper where Base: UIViewController {
    
    /// 自定义五个方向的present动画
    func present(contentView: UIView, dierction: PresentDierction, completion: (() -> Void)? = nil) {
        guard let currentVC = UIViewController.mk.current() else { return }
        base.modalPresentationStyle = .overFullScreen
        base.view.alpha = 0.0
        currentVC.present(base, animated: false) {
            let oriFrame = contentView.frame
            var hideFrame = oriFrame
            switch dierction {
            case .top:
                hideFrame.origin.y -= oriFrame.height
            case .left:
                hideFrame.origin.x -= hideFrame.width
            case .right:
                hideFrame.origin.x += hideFrame.width
            case .bottom:
                hideFrame.origin.y += oriFrame.height
            default:
                break
            }
            contentView.frame = hideFrame
            UIView.animate(withDuration: 0.25) {
                base.view.alpha = 1.0
                contentView.frame = oriFrame
            } completion: { _ in
                completion?()
            }
        }
    }
    
    func dismiss(contentView: UIView, dierction: PresentDierction, completion: (() -> Void)? = nil) {
        let oriFrame = contentView.frame
        var toFrame = contentView.frame
        switch dierction {
        case .top:
            toFrame.origin.y -= toFrame.height
        case .left:
            toFrame.origin.x -= toFrame.width
        case .right:
            toFrame.origin.x += toFrame.width
        case .bottom:
            toFrame.origin.y += toFrame.height
        default:
            break
        }
        
        UIView.animate(withDuration: 0.25) {
            contentView.frame = toFrame
            if dierction == .center {
                base.view.alpha = 0.0
            } else {
                base.view.backgroundColor = .hex(0x000000, alpha: 0.0)
            }
        } completion: { _ in
            base.dismiss(animated: false) {
                contentView.frame = oriFrame
                completion?()
            }
        }
    }
    
    /// 自定义五个方向的add动画
    func show(contentView: UIView, dierction: PresentDierction, completion: (() -> Void)? = nil) {
        guard let currentVC = UIViewController.mk.current() else { return }
        base.modalPresentationStyle = .overFullScreen
        base.view.alpha = 0.0
        currentVC.addChild(base)
        currentVC.view.addSubview(base.view)
        base.view.frame = currentVC.view.bounds
        
        let oriFrame = contentView.frame
        var hideFrame = oriFrame
        switch dierction {
        case .top:
            hideFrame.origin.y -= oriFrame.height
        case .left:
            hideFrame.origin.x -= hideFrame.width
        case .right:
            hideFrame.origin.x += hideFrame.width
        case .bottom:
            hideFrame.origin.y += oriFrame.height
        default:
            break
        }
        contentView.frame = hideFrame
        UIView.animate(withDuration: 0.25) {
            base.view.alpha = 1.0
            contentView.frame = oriFrame
        } completion: { _ in
            completion?()
        }
    }
    
    func hide(contentView: UIView, dierction: PresentDierction, completion: (() -> Void)? = nil) {
        let oriFrame = contentView.frame
        var toFrame = contentView.frame
        switch dierction {
        case .top:
            toFrame.origin.y -= toFrame.height
        case .left:
            toFrame.origin.x -= toFrame.width
        case .right:
            toFrame.origin.x += toFrame.width
        case .bottom:
            toFrame.origin.y += toFrame.height
        default:
            break
        }
        
        UIView.animate(withDuration: 0.25) {
            contentView.frame = toFrame
            if dierction == .center {
                base.view.alpha = 0.0
            } else {
                base.view.backgroundColor = .hex(0x000000, alpha: 0.0)
            }
        } completion: { _ in
            base.removeFromParent()
            base.view.removeFromSuperview()
            contentView.frame = oriFrame
            completion?()
        }
    }
}


public extension MKWrapper where Base: UIApplication {
    ///
    static func delegateRootViewController() -> UIViewController? {
        return delegateWindow()?.rootViewController
    }
    
    ///
    static func delegateWindow() -> UIWindow? {
        guard let window = UIApplication.shared.windows.filter({ $0.isKeyWindow }).first else {
            return nil
        }
        return window
    }
}
