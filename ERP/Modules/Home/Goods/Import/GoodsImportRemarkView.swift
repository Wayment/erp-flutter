//
//  GoodsImportRemarkView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

class GoodsImportRemarkView: GoodsImportBasePartView {
    
    private let maxCount: Int = 200
    
    lazy var textView: LimitTextView = {
        let view = LimitTextView()
        view.font = .regular(14)
        view.textColor = .t18
        view.placeholder = "请填写备注信息200字以内"
        view.maxCount = maxCount
        view.textCountChangeStringBlock = {[weak self] countStr in
            self?.countLabel.text = countStr
        }
        return view
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .tcc)
        label.text = "0/\(maxCount)"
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

private extension GoodsImportRemarkView {
    func setupUI() {
        titleLabel.text = "商品备注"
        addSubview(textView)
        addSubview(countLabel)
        countLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-16)
        }
        textView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom).offset(10)
            make.left.right.equalToSuperview().inset(12)
            make.bottom.equalTo(-10)
        }
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 44+119))
    }
}
