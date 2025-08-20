//
//  GoodsBookCreateBaseItemView.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

class GoodsBookCreateBaseItemView: UIView {
    
    var isRequired: Bool = false {
        didSet {
            requireLabel.text = isRequired ? "*" : ""
        }
    }
    
    lazy var requireLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .hex(0xF62A2A))
        return label
    }()
    
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        addSubview(requireLabel)
        addSubview(titleLabel)
        requireLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.left.equalTo(12)
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(requireLabel.snp.right)
        }
        mk.setBottomLine(color: .lineae, left: 12)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}
