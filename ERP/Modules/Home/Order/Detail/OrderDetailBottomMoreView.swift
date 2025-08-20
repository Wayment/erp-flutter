//
//  OrderDetailBottomMoreView.swift
//  ERP
//
//  Created by wyman on 2025/4/30.
//

import UIKit
import MarkhorKit
import RxRelay

class OrderDetailBottomMoreView: UIView {
    
    let cancleGoodsRelay = PublishRelay<Void>()
    let logRecordRelay = PublishRelay<Void>()
    
    private lazy var recordButton: UIButton = {
        let btn = buildButton(title: "操作记录")
        btn.rx.tap.bind(to: logRecordRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var cancleGoodsButton: UIButton = {
        let btn = buildButton(title: "取消商品")
        btn.rx.tap.bind(to: cancleGoodsRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        return view
    }()
    
    init(isEnableCancle: Bool) {
        super.init(frame: .zero)
        layer.cornerRadius = 8
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 0))
        }
        stackView.addArrangedSubview(recordButton)
        if isEnableCancle {
            stackView.addArrangedSubview(cancleGoodsButton)
        }
        
        self.frame = CGRect(x: 0, y: 0, width: 82, height: stackView.arrangedSubviews.count*36+16)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func buildButton(title: String) -> UIButton {
        let btn = UIButton(type: .custom)
        btn.setTitle(title, for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(12)
        return btn
    }

}
