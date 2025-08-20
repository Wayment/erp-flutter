//
//  WebViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import UIKit
import MarkhorKit
import WebKit
import CocoaLumberjack

class WebViewController: BaseViewController {

    var isFullScreen: Bool = false
    private static let processPool = WKProcessPool()
    
    private var estimatedProgress: Float = 0.0
    
    private lazy var webConfig: WKWebViewConfiguration = {
        let webConfig = WKWebViewConfiguration()
        webConfig.processPool = Self.processPool
        webConfig.preferences.minimumFontSize = 10
        webConfig.preferences.javaScriptEnabled = true
        webConfig.preferences.javaScriptCanOpenWindowsAutomatically = true
        webConfig.applicationNameForUserAgent = "windoor,version=" + "\(Bundle.main.releaseVersion)"
        
        let userController = WKUserContentController()
        let scriptMessageHandler = WeakScriptMessage(self)

        userController.add(scriptMessageHandler, name: "whiteBook")
        webConfig.userContentController = userController
        
        webConfig.allowsInlineMediaPlayback = true
        
        return webConfig
    }()
    
    lazy var webView: WKWebView = {
        let view = WKWebView(frame: .zero, configuration: webConfig)
        view.navigationDelegate = self
        view.uiDelegate = self
        view.isUserInteractionEnabled = true
        view.allowsBackForwardNavigationGestures = true
        return view
    }()
    
    private lazy var progressView: UIProgressView = {
        let progressView = UIProgressView()
        progressView.trackTintColor = .hex(0x999999)
        progressView.tintColor = .theme
        return progressView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupWebUI()
        setupWebObserve()
    }

    func loadUrlString(_ urlString: String) {
        guard let url = urlString.toUrl else { return }
        let request = URLRequest(url: url)
        webView.load(request)
    }

}

private extension WebViewController {
    func setupWebUI() {
        view.addSubview(webView)
        view.addSubview(progressView)
        let topInset: CGFloat = isFullScreen ? 0 : ScreenHelper.navigationBarMaxY
        webView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: topInset, left: 0, bottom: 0, right: 0))
        }
        progressView.snp.makeConstraints { make in
            make.top.left.right.equalTo(webView)
            make.height.equalTo(2)
        }
    }
    
    private func setupWebObserve() {
        webView.rx.observe(String.self, "title").subscribe(onNext: {[weak self] (newTitle) in
            guard let self = self, let newTitle, newTitle.count > 0 else { return }
            self.title = newTitle
        }).disposed(by: rx.disposeBag)
        
        webView.rx.observeWeakly(Double.self, "estimatedProgress").subscribe(onNext: {[weak self] (estimatedProgress) in
            guard let self = self else { return }
            self.progressView.isHidden = false
            self.estimatedProgress = Float(estimatedProgress ?? 0)
            self.progressView.setProgress(self.estimatedProgress, animated: true)
            if self.estimatedProgress >= 1.0 {
                MKMainAsync(after: 0.5) {
                    self.progressView.isHidden = true
                }
            }
        }).disposed(by: rx.disposeBag)
    }
}

extension WebViewController: WKNavigationDelegate {
    
}

extension WebViewController: WKUIDelegate {
    
}

extension WebViewController: WKScriptMessageHandler {
    /*AndroidNative.whiteBook()       -----白色返回按钮
     AndroidNative.returnToStore()       -----返回商城
     AndroidNative.orderNow()       ----------马上下单*/
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        DDLogDebug("message name:\(message.name) body:\(message.body)")
        if message.name == "whiteBook" {
            DDLogDebug("白色返回按钮")
            navigationController?.popViewController(animated: true)
        }
    }
    
    
}
