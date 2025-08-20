//
//  UILabelExtensions.swift
//  MarkhorKit
//
//  Created by wyman on 2024/10/30.
//

import UIKit

public extension UILabel {
   
    convenience init(font: UIFont, textColor: UIColor, text: String? = nil) {
        self.init()
        self.font = font
        self.textColor = textColor
        self.text = text
    }
    
}
