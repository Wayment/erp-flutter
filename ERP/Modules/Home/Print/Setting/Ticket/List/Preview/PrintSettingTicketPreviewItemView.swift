//
//  PrintSettingTicketPreviewItemView.swift
//  ERP
//
//  Created by wyman on 2025/5/8.
//

import UIKit


class PrintSettingTicketPreviewItemView: UIView {
    
    lazy var textLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t11)
        label.numberOfLines = 0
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

private extension PrintSettingTicketPreviewItemView {
    func setupUI() {
        backgroundColor = .white
        
        addSubview(textLabel)
        textLabel.snp.makeConstraints { make in
            make.top.equalTo(2)
            make.left.equalToSuperview().inset(10)
            make.right.equalToSuperview().inset(10)
            make.bottom.equalTo(-2)
        }

    }
}
