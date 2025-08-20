//
//  OrderDetailContentPanelTextView.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit
import MarkhorKit

class OrderDetailContentPanelTextView: UIView {
    
    var valueText: String? {
        didSet {
            if let valueText, !valueText.isEmpty {
                valueLabel.text = valueText
            } else {
                valueLabel.text = "-"
            }
        }
    }
    
    private lazy var titleLable: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t7f)
        return label
    }()
    
    private lazy var valueLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        label.numberOfLines = 0
        label.textAlignment = .right
        label.text = "-"
        return label
    }()

    init(title: String) {
        super.init(frame: .zero)
        setupUI()
        titleLable.text = title
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension OrderDetailContentPanelTextView {
    
    func setupUI() {
        addSubview(titleLable)
        addSubview(valueLabel)
        
        titleLable.snp.makeConstraints { make in
            make.top.equalTo(8)
            make.left.equalTo(12)
        }
        valueLabel.snp.makeConstraints { make in
            make.top.equalTo(8)
            make.right.equalTo(-12)
            make.width.equalTo(ScreenHelper.minLength*0.6)
            make.bottom.equalTo(-8)
        }
    }
    
}
