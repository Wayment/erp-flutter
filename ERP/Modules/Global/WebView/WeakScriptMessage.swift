//
//  WeakScriptMessage.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import WebKit

class WeakScriptMessage: NSObject {
    weak var scriptMessageHandler: WKScriptMessageHandler?
    
    init(_ handler: WKScriptMessageHandler) {
        super.init()
        self.scriptMessageHandler = handler
    }
    
    deinit {
        
    }
}

extension WeakScriptMessage: WKScriptMessageHandler {
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        self.scriptMessageHandler?.userContentController(userContentController, didReceive: message)
    }
}
