//
//  BaseViewController.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/14.
//

import UIKit
import CocoaLumberjack

open class BaseViewController: UIViewController {
    
    public var isFirstDidAppear: Bool = true
    
    open override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
    }
    
    open override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        isFirstDidAppear = false
    }
    
    deinit {
#if DEBUG
        DDLogDebug("--------<\(type(of: self)) deinit >---------")
#endif
    }
    
    open override var preferredStatusBarStyle: UIStatusBarStyle {
        return .darkContent
    }
    
    open override var shouldAutorotate: Bool {
        return false
    }

    open override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }

    open override var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation {
        return .portrait
    }
    
}

public extension MKWrapper where Base: UIViewController {

//    var isDisabledInteractivePop: Bool {
//        get {
//            return base.fd_interactivePopDisabled
//        }
//        set {
//            base.fd_interactivePopDisabled = newValue
//        }
//    }
//
//    var isHiddenNavigationBar: Bool {
//        get {
//            return base.fd_prefersNavigationBarHidden
//        }
//        set {
//            base.fd_prefersNavigationBarHidden = newValue
//        }
//    }

}
