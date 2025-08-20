//
//  ToastManager.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/27.
//

import UIKit
import ProgressHUD
import Toast_Swift

public class ToastManager {

    public static func initToastManager() {
    }

    public static func showText(_ text: String) {
        hideLoading()
        guard !text.isEmpty else { return }
        UIApplication.mk.delegateWindow()?.makeToast(text, position: .center)
    }

    /// 默认不锁定界面
    public static func showLoading(_ text: String? = nil, interaction: Bool = true) {
        ProgressHUD.animate(text, interaction: interaction)
    }

    public static func hideLoading() {
        ProgressHUD.dismiss()
    }
    
    public static func showSuccess(_ text: String) {
        ProgressHUD.succeed(text)
    }
    
    public static func showError(_ text: String) {
        guard !text.isEmpty else {
            ProgressHUD.dismiss()
            return
        }
        ProgressHUD.failed(text)
    }
    
    ///  系统确定提示框
    public static func showConfirmAlertView(title: String? = nil,
                                     message: String? = nil,
                                     cancleText: String = "取消",
                                     confirmText: String = "确定",
                                     confirmHandler: ((UIAlertAction) -> Void)? = nil) {
        guard let currentVC = UIViewController.mk.current() else { return }
        let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let cancleAction = UIAlertAction(title: cancleText, style: .cancel)
        let confirmAction = UIAlertAction(title: confirmText, style: .destructive, handler: confirmHandler)
        alertVC.addAction(cancleAction)
        alertVC.addAction(confirmAction)
        currentVC.present(alertVC, animated: true)
    }
}
