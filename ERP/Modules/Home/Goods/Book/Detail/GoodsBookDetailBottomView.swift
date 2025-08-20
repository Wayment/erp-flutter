//
//  GoodsBookDetailBottomView.swift
//  ERP
//
//  Created by wyman on 2025/4/1.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsBookDetailBottomView: UIView {
    
    let confimRelay = PublishRelay<Void>()
    let cancleRelay = PublishRelay<Void>()
    let modifyRelay = PublishRelay<Void>()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFreeFillStack(spacing: 20)
        return view
    }()

    private lazy var confirmButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("正式开单", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .medium(16)
        btn.layer.cornerRadius = 6
        btn.layer.borderWidth = 1
        btn.layer.borderColor = UIColor.t11.cgColor
        btn.rx.tap.bind(to: confimRelay).disposed(by: rx.disposeBag)
        btn.mk.setConstraintSize(CGSize(width: 108, height: 40))
        btn.isHidden = !UserManager.shared.permission.order.add
        return btn
    }()
    
    private lazy var cancleButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("取消预定", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -12, left: 0, bottom: -12, right: 0)
        btn.rx.tap.bind(to: cancleRelay).disposed(by: rx.disposeBag)
        btn.mk.setConstraintSize(CGSize(width: 58, height: 40))
        btn.isHidden = !UserManager.shared.permission.reservation.remove
        return btn
    }()
    
    private lazy var modifyButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("修改预定", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -12, left: 0, bottom: -12, right: 0)
        btn.rx.tap.bind(to: modifyRelay).disposed(by: rx.disposeBag)
        btn.mk.setConstraintSize(CGSize(width: 58, height: 40))
        btn.isHidden = !UserManager.shared.permission.reservation.edit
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

private extension GoodsBookDetailBottomView {
    func setupUI() {
        backgroundColor = .white
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(6)
            make.right.equalTo(-16)
            make.height.equalTo(40)
        }
        
        stackView.addArrangedSubview(modifyButton)
        stackView.addArrangedSubview(cancleButton)
        stackView.addArrangedSubview(confirmButton)
    }
}
