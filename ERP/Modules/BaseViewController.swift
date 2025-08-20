//
//  BaseViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class BaseViewController: MarkhorKit.BaseViewController {
    
    /// 固定导航栏颜色
    var navigationBarColor: UIColor = .clear {
        didSet {
            navigationHolderView.backgroundColor = navigationBarColor
        }
    }
    
    private lazy var navigationHolderView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.isUserInteractionEnabled = false
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationItems()
        view.backgroundColor = .mainBackground
        
        navigationHolderView.frame = CGRect(x: 0, y: 0, width: ScreenHelper.minLength, height: ScreenHelper.navigationBarMaxY)
        view.insertSubview(navigationHolderView, at: 0)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationHolderView.isHidden = view.bounds.height < ScreenHelper.maxLength
    }

    func delayPopViewController(_ delay: TimeInterval = 0.25) {
        MKMainAsync(after: delay) {
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    func handleNavigationBack() {
        navigationController?.popViewController(animated: true)
    }
    
}

private extension BaseViewController {
    
    func setupNavigationItems() {
        let iconView = UIImageView(image: AppearanceConfig.backImage)
        iconView.contentMode = .center
        iconView.frame = CGRect(x: 0, y: 10, width: 24, height: 24)
        let backButton = UIButton(frame: CGRect(x: 0, y: 0, width: 44, height: 44))
        backButton.addSubview(iconView)
        backButton.addTarget(self, action: #selector(_handleNavigationBack), for: .touchUpInside)
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: backButton)
    }
    
    @objc func _handleNavigationBack() {
        handleNavigationBack()
    }
    
}


public extension ERPWrapper where Base: UIViewController {

    var isDisabledInteractivePop: Bool {
        get {
            return base.fd_interactivePopDisabled
        }
        set {
            base.fd_interactivePopDisabled = newValue
        }
    }

    var isHiddenNavigationBar: Bool {
        get {
            return base.fd_prefersNavigationBarHidden
        }
        set {
            base.fd_prefersNavigationBarHidden = newValue
        }
    }

}
