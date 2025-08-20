//
//  GoodsImportItemBaseView.swift
//  ERP
//
//  Created by wyman on 2025/1/20.
//

import UIKit
import MarkhorKit

class GoodsImportItemBaseView: UIView {
    
    var isEnableEdit: Bool = true
    
    var isRequired: Bool = false {
        didSet {
            requireLabel.text = isRequired ? "*" : ""
        }
    }
    
    var invalidTipText: String? {
        didSet {
            invalidLabel.text = invalidTipText
        }
    }
    
    var isValid: Bool = true {
        didSet {
            invalidLabel.isHidden = isValid
        }
    }
    
    lazy var requireLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .hex(0xF62A2A))
        return label
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        return label
    }()
    
    private lazy var invalidLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .mainRed)
        label.isHidden = true
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        baseSetupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsImportItemBaseView {
    func baseSetupUI() {
        backgroundColor = .white
        addSubview(requireLabel)
        addSubview(titleLabel)
        addSubview(invalidLabel)
        
        requireLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(20)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(requireLabel.snp.right)
        }
        
        invalidLabel.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.right.equalTo(-14)
        }
        
        mk.setBottomLine(color: .lineae, left: 8)
    }
}
