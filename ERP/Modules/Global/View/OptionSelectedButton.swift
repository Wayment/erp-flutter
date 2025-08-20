//
//  OptionSelectedButton.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import UIKit
import MarkhorKit

class OptionSelectedButton: UIButton {
    
    override var isSelected: Bool {
        didSet {
            if isSelected {
                backgroundColor = .hex(0xF6FAFF)
                layer.borderColor = UIColor.theme.cgColor
            } else {
                backgroundColor = .tf9
                layer.borderColor = UIColor.tf9.cgColor
            }
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setTitleColor(.t44, for: .normal)
        setTitleColor(.theme, for: .selected)
        titleLabel?.font = .regular(12)
        backgroundColor = .tf9
        layer.cornerRadius = 4
        layer.borderWidth = 1
        layer.borderColor = UIColor.tf9.cgColor
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}
