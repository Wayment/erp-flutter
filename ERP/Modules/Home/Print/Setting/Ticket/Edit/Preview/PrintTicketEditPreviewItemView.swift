//
//  PrintTicketEditPreviewItemView.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import UIKit

class PrintTicketEditPreviewBaseItemView: UIView {
    
    lazy var rightView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0xF5F5F5)
        view.mk.setLeftLine(color: .hex(0xD4D4D4))
        view.mk.setRightLine(color: .hex(0xD4D4D4))
        return view
    }()
    
    lazy var rightButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "print_ticker_item_normal"), for: .normal)
        btn.setImage(UIImage(named: "print_ticker_item_selected"), for: .selected)
        btn.isHidden = true
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(rightView)
        addSubview(rightButton)
        rightView.snp.makeConstraints { make in
            make.top.bottom.right.equalToSuperview()
            make.width.equalTo(36)
        }
        rightButton.snp.makeConstraints { make in
            make.edges.equalTo(rightView)
        }
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
}

class PrintTicketEditPreviewItemView: PrintTicketEditPreviewBaseItemView {
    
    lazy var textLabel: UILabel = {
        let label = UILabel(font: .regular(18), textColor: .t11)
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

private extension PrintTicketEditPreviewItemView {
    func setupUI() {
        backgroundColor = .white
        rightButton.isHidden = true
        
        addSubview(textLabel)
        textLabel.snp.makeConstraints { make in
            make.top.equalTo(4)
            make.left.equalToSuperview().inset(16)
            make.right.equalToSuperview().inset(16+36)
            make.bottom.equalTo(-4)
        }

    }
}
