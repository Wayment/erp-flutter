//
//  OrderListSheetInfoSectionView.swift
//  ERP
//
//  Created by wyman on 2025/4/23.
//

import UIKit
import MarkhorKit

class OrderListSheetInfoSectionView: UIView {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t7f)
        return label
    }()
    
    private lazy var leftLineView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0xF5F5F5)
        return view
    }()
    
    private lazy var rightLineView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0xF5F5F5)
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

private extension OrderListSheetInfoSectionView {
    func setupUI() {
        addSubview(titleLabel)
        addSubview(leftLineView)
        addSubview(rightLineView)
        titleLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        leftLineView.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.height.equalTo(1)
            make.left.equalTo(14)
            make.right.equalTo(titleLabel.snp.left).offset(-12)
        }
        rightLineView.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.height.equalTo(1)
            make.left.equalTo(titleLabel.snp.right).offset(12)
            make.right.equalTo(-14)
        }
    }
}
