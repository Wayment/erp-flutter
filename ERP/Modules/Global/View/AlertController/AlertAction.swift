//
//  ERPAlertAction.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import UIKit

class ERPAlertAction: NSObject {
    
    public enum Style: Int {
        case `default`
        /// 主题绿
        case theme
    }
    
    init(title: String?, style: Style, handler: ((ERPAlertAction) -> Void)? = nil) {
        self.handler = handler
        self.title = title
        self.style = style
    }
    
    init(attributedTitle: NSAttributedString?, style: Style, handler: ((ERPAlertAction) -> Void)? = nil) {
        self.handler = handler
        self.attributedTitle = attributedTitle
        self.style = style
    }
    
    var title: String?
    var attributedTitle: NSAttributedString?
    var style: Style
    var handler:((ERPAlertAction) -> Void)?
}

