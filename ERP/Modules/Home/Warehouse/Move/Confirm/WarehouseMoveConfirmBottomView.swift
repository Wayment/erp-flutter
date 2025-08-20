//
//  WarehouseMoveConfirmBottomView.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit
import RxRelay

class WarehouseMoveConfirmBottomView: UIView {
    
    let confirmNextRelay = PublishRelay<Void>()

    var goodsCount: Int = 0 {
        didSet {
            let attr1 = NSAttributedString(string: "已选", font: .regular(12), textColor: .t44)
            let attr2 = NSAttributedString(string: "\(goodsCount)", font: .medium(12), textColor: .theme)
            let attr3 = NSAttributedString(string: "件", font: .regular(12), textColor: .t44)
            countLabel.attributedText = attr1+attr2+attr3
        }
    }
    
    private lazy var contentView: UIView = {
        let view = UIView()
        return view
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t44)
        return label
    }()
    
    private lazy var nextButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("确定移库", for: .normal)
        btn.rx.tap.bind(to: confirmNextRelay).disposed(by: rx.disposeBag)
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension WarehouseMoveConfirmBottomView {
    func setupUI() {
        backgroundColor = .white
        addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(68)
        }
        contentView.addSubview(countLabel)
        contentView.addSubview(nextButton)
        
        nextButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-12)
            make.size.equalTo(CGSize(width: 120, height: 44))
        }
        countLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(nextButton.snp.left).offset(-16)
        }
    }
}
