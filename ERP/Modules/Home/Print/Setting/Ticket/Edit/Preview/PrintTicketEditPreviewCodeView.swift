//
//  PrintTicketEditPreviewCodeView.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import UIKit
import MarkhorKit

class PrintTicketEditPreviewCodeView: PrintTicketEditPreviewBaseItemView {
    
    private lazy var codeLabel: UILabel = {
        let label = UILabel(font: .regular(18), textColor: .ta9, text: "二维码")
        label.textAlignment = .center
        label.backgroundColor = .hex(0xF5F5F5)
        return label
    }()
    
    lazy var noLabel: UILabel = {
        let label = UILabel(font: .regular(18), textColor: .t11)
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

private extension PrintTicketEditPreviewCodeView {
    func setupUI() {
        backgroundColor = .white
        
        snp.makeConstraints { make in
            make.height.equalTo(138)
        }
        
        addSubview(codeLabel)
        addSubview(noLabel)
        
        codeLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
            make.width.height.equalTo(110)
        }
        noLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(codeLabel.snp.right).offset(16)
        }
    }
}
