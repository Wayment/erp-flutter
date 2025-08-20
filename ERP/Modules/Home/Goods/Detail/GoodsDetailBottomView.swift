//
//  GoodsDetailBottomView.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsDetailBottomView: UIView {
    
    let editRelay = PublishRelay<Void>()
    let changeStockRelay = PublishRelay<Void>()
    let printRelay = PublishRelay<Void>()

    let putOffRelay = PublishRelay<Void>()
    let putOnRelay = PublishRelay<Void>()
    let billingRelay = PublishRelay<Void>()

    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            if model.status == .puton {
                putupButton.isHidden = true
                putdownButton.isHidden = false
                orderButton.isHidden = false
            } else {
                putupButton.isHidden = false
                putdownButton.isHidden = true
                orderButton.isHidden = true
            }
        }
    }
    
    private lazy var leftStackView: UIStackView = {
        let view = UIStackView.HFreeFillStack()
        return view
    }()
    
    private lazy var rightStackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 8)
        return view
    }()
    
    private lazy var editButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("编辑", for: .normal)
        btn.setTitleColor(.t18, for: .normal)
        btn.titleLabel?.font = .regular(10)
        btn.setImage(UIImage(named: "detail_tool_edit"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageTop, space: 3)
        btn.rx.tap.bind(to: editRelay).disposed(by: rx.disposeBag)
        btn.mk.setConstraintSize(CGSize(width: 42, height: 56))
        btn.isHidden = !UserManager.shared.permission.product.edit
        return btn
    }()
    
    private lazy var stockButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("改库存", for: .normal)
        btn.setTitleColor(.t18, for: .normal)
        btn.titleLabel?.font = .regular(10)
        btn.setImage(UIImage(named: "detail_tool_stock"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageTop, space: 3)
        btn.rx.tap.bind(to: changeStockRelay).disposed(by: rx.disposeBag)
        btn.mk.setConstraintSize(CGSize(width: 42, height: 56))
        btn.isHidden = !UserManager.shared.permission.order.refund
        return btn
    }()
    
    private lazy var printButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("打印", for: .normal)
        btn.setTitleColor(.t18, for: .normal)
        btn.titleLabel?.font = .regular(10)
        btn.setImage(UIImage(named: "detail_tool_print"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageTop, space: 3)
        btn.rx.tap.bind(to: printRelay).disposed(by: rx.disposeBag)
        btn.mk.setConstraintSize(CGSize(width: 42, height: 56))
        btn.isEnabled = UserManager.shared.permission.product.print
        return btn
    }()
    
    private lazy var putupButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("去上架", for: .normal)
        btn.rx.tap.bind(to: putOnRelay).disposed(by: rx.disposeBag)
        btn.isHidden = true
        btn.isEnabled = UserManager.shared.permission.product.puton
        return btn
    }()
    
    private lazy var putdownButton: ThemeBorderButton = {
        let btn = ThemeBorderButton(type: .custom)
        btn.setTitle("取消上架", for: .normal)
        btn.rx.tap.bind(to: putOffRelay).disposed(by: rx.disposeBag)
        btn.backgroundColor = .hex(0xF6FAFF)
        btn.isHidden = true
        btn.isEnabled = UserManager.shared.permission.product.putoff
        btn.alpha = btn.isEnabled ? 1.0 : 0.3
        return btn
    }()
    
    private lazy var orderButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("去开单", for: .normal)
        btn.rx.tap.bind(to: billingRelay).disposed(by: rx.disposeBag)
        btn.isHidden = true
        btn.isEnabled = UserManager.shared.permission.order.add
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


private extension GoodsDetailBottomView {
    func setupUI() {
        backgroundColor = .white
        addSubview(leftStackView)
        addSubview(rightStackView)

        leftStackView.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.left.equalTo(4)
            make.height.equalTo(56)
        }
        rightStackView.snp.makeConstraints { make in
            make.top.equalTo(8)
            make.height.equalTo(40)
            make.right.equalTo(-12)
            make.left.equalTo(leftStackView.snp.right).offset(8)
        }

        leftStackView.addArrangedSubview(editButton)
        leftStackView.addArrangedSubview(stockButton)
        leftStackView.addArrangedSubview(printButton)
        
        rightStackView.addArrangedSubview(putdownButton)
        rightStackView.addArrangedSubview(putupButton)
        rightStackView.addArrangedSubview(orderButton)
        
    }
}
