//
//  UITextFieldExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/23.
//

import UIKit

///
public extension MKWrapper where Base: UITextField {
    
    func setInset(left: CGFloat, right: CGFloat) {
        base.leftViewMode = .always
        base.rightViewMode = .always
        base.leftView = UIView(frame: CGRect(x: 0, y: 0, width: left, height: 1))
        base.rightView = UIView(frame: CGRect(x: 0, y: 0, width: right, height: 1))
    }
    
}
