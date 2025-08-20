//
//  WarehouseEditRemarkView.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit

class WarehouseEditRemarkView: UIView {
    
    private let maxCount: Int = 200
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18, text: "备注信息")
        return label
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .tcc, text: "0/\(maxCount)")
        return label
    }()
    
    lazy var textView: LimitTextView = {
        let view = LimitTextView()
        view.font = .regular(14)
        view.textColor = .t18
        view.maxCount = maxCount
        view.placeholder = "请填写备注信息200字以内"
        view.textCountChangeStringBlock = {[weak self] countText in
            self?.countLabel.text = countText
        }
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

private extension WarehouseEditRemarkView {
    func setupUI() {
        backgroundColor = .white
        mk.setTopLine(color: .mainBackground, height: 14)
        addSubview(titleLabel)
        addSubview(countLabel)
        addSubview(textView)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(30)
            make.left.equalTo(12)
        }
        countLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-16)
        }
        textView.snp.makeConstraints { make in
            make.top.equalTo(60)
            make.left.right.equalToSuperview().inset(12)
            make.bottom.equalTo(-12)
        }
    }
}
