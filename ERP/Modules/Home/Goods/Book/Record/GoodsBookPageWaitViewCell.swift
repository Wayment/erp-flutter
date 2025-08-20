//
//  GoodsBookPageWaitViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit


class GoodsBookPageWaitViewCell: GoodsBookPageDoneViewCell {
    
    var cancleBlock: (() -> ())?
    var changeBlock: (() -> ())?
    var confirmBlock: (() -> ())?


    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFreeFillStack(spacing: 10)
        return view
    }()
    
    private lazy var cancleItemButton: UIButton = {
        let view = buildItemButton(title: "取消订单")
        view.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.cancleBlock?()
        }).disposed(by: rx.disposeBag)
        view.isHidden = !UserManager.shared.permission.reservation.remove
        return view
    }()
    
    private lazy var changeItemButton: UIButton = {
        let view = buildItemButton(title: "修改预订")
        view.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.changeBlock?()
        }).disposed(by: rx.disposeBag)
        view.isHidden = !UserManager.shared.permission.reservation.edit
        return view
    }()
    
    private lazy var confirmItemButton: UIButton = {
        let view = buildItemButton(title: "正式开单")
        view.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.confirmBlock?()
        }).disposed(by: rx.disposeBag)
        view.isSelected = true
        view.isHidden = !UserManager.shared.permission.order.add
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupWaitUI()
    }
 
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

private extension GoodsBookPageWaitViewCell {
    func setupWaitUI() {
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.bottom.equalTo(-10)
            make.right.equalTo(-12)
            make.height.equalTo(28)
        }
        
        stackView.addArrangedSubview(cancleItemButton)
        stackView.addArrangedSubview(changeItemButton)
        stackView.addArrangedSubview(confirmItemButton)
    }
    
    func buildItemButton(title: String) -> UIButton {
        let btn = UIButton()
        btn.setTitle(title, for: .normal)
        btn.setTitleColor(.t7f, for: .normal)
        btn.setTitleColor(.theme, for: .selected)
        btn.setBackgroundImage(UIImage(color: .hex(0xF7F7F7)), for: .normal)
        btn.setBackgroundImage(UIImage(color: .hex(0xF6FAFF)), for: .selected)
        btn.layer.cornerRadius = 4
        btn.layer.masksToBounds = true
        btn.titleLabel?.font = .regular(12)
        btn.mk.setConstraintSize(CGSize(width: 80, height: 28))
        return btn
    }
}
