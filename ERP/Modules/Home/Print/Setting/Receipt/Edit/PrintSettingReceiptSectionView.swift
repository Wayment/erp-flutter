//
//  PrintSettingReceiptSectionView.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import UIKit
import MarkhorKit

class PrintSettingReceiptSectionView: UIView {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18)
        return label
    }()
    
    lazy var valueLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension PrintSettingReceiptSectionView {
    func setupUI() {
        backgroundColor = .white
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 44))
        
        addSubview(titleLabel)
        addSubview(valueLabel)
        
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(20)
        }
        valueLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
}
