//
//  StaffRowInputView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class StaffRowInputView: UIView {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()

    lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .medium(14)
        view.textColor = .t11
        view.textAlignment = .right
        return view
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension StaffRowInputView {
    func setupUI() {
        backgroundColor = .white
        addSubview(titleLabel)
        addSubview(textField)
        
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
            make.width.equalTo(ScreenHelper.minLength*0.4)
        }
        textField.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
            make.width.equalTo(ScreenHelper.minLength*0.4)
        }
        mk.setBottomLine(color: .lineae, left: 10)
    }
}
