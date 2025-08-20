//
//  OrderDetailBottomView.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit
import MarkhorKit
import RxRelay

class OrderDetailBottomView: UIView {
    
    let cancleOrderRelay = PublishRelay<Void>()
    let modifyRelay = PublishRelay<Void>()
    let printRelay = PublishRelay<Void>()
    
    let cancleGoodsRelay = PublishRelay<Void>()
    let logRecordRelay = PublishRelay<Void>()

    var model: OrderModel? {
        didSet {
            guard let model else { return }
            cancleButton.isHidden = model.status == .cancle
            if !cancleButton.isHidden {
                cancleButton.isHidden = !UserManager.shared.permission.order.cancel
            }
        }
    }

    private lazy var printButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("打印订单", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .medium(16)
        btn.layer.borderWidth = 1.0
        btn.layer.borderColor = UIColor.t11.cgColor
        btn.layer.cornerRadius = 6
        btn.mk.setConstraintSize(CGSize(width: 108, height: 40))
        btn.rx.tap.bind(to: printRelay).disposed(by: rx.disposeBag)
        btn.isHidden = !UserManager.shared.permission.order.print
        return btn
    }()
    
    private lazy var modifyButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("修改订单", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.setConstraintSize(CGSize(width: 60, height: 40))
        btn.rx.tap.bind(to: modifyRelay).disposed(by: rx.disposeBag)
        btn.isHidden = !UserManager.shared.permission.order.edit
        return btn
    }()
    
    private lazy var cancleButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("取消订单", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.setConstraintSize(CGSize(width: 60, height: 40))
        btn.rx.tap.bind(to: cancleOrderRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var moreButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("更多", for: .normal)
        btn.setTitleColor(.ta9, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleMore()
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFreeFillStack(spacing: 18)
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

private extension OrderDetailBottomView {
    func setupUI() {
        backgroundColor = .white
        addSubview(stackView)
        addSubview(moreButton)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(8)
            make.right.equalTo(-16)
            make.height.equalTo(40)
        }
        moreButton.snp.makeConstraints { make in
            make.centerY.equalTo(stackView)
            make.left.equalTo(16)
        }
        stackView.addArrangedSubview(cancleButton)
        stackView.addArrangedSubview(modifyButton)
        stackView.addArrangedSubview(printButton)
    }
    
    func handleMore() {
        let bubble = BTBubble()
        bubble.fillColor = UIColor.white
        bubble.edgeInsets = .zero
        bubble.cornerRadius = 8.0
        bubble.animationIn = 0.2
        let customView = OrderDetailBottomMoreView(isEnableCancle: !cancleButton.isHidden)
        customView.cancleGoodsRelay.bind(to: cancleGoodsRelay).disposed(by: rx.disposeBag)
        customView.logRecordRelay.bind(to: logRecordRelay).disposed(by: rx.disposeBag)
        bubble.show(customView: customView, direction: .up, from: moreButton, duration: nil)
    }
}

