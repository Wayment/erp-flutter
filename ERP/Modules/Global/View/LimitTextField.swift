//
//  LimitTextField.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit

class LimitTextField: UITextField {
    
    var maxCount: Int = 0

    override init(frame: CGRect) {
        super.init(frame: frame)
        delegate = self
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}


extension LimitTextField: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard maxCount > 0 else {
            return true
        }
        
        let existedLength = textField.text?.count ?? 0
        let selectedLength = range.length
        let replaceLength = string.count
        
        if existedLength - selectedLength + replaceLength > maxCount {
            return false
        } else {
            return true
        }
    }

}
