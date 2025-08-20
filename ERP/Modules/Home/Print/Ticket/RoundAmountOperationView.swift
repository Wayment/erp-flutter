//
//  RoundAmountOperationView.swift
//  ERP
//
//  Created by wyman on 2025/5/9.
//

import UIKit
import MarkhorKit

class RoundAmountOperationView: UIView {
    
    var count: Int = 1 {
        didSet {
            countLabel.text = "\(count)"
        }
    }
    
    var minCount: Int = 1 {
        didSet {
            if count < minCount {
                count = minCount
            }
        }
    }
    var maxCount: Int = 9999 {
        didSet {
            if count > maxCount {
                count = maxCount
            }
        }
    }
    
    var countChangeBlock: ((_ count: Int) -> ())?
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11, text: "1")
        label.textAlignment = .center
        return label
    }()
    
    private lazy var minusButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "round_amount_minus"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleMinus()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    private lazy var addButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "round_amount_add"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleAdd()
        }).disposed(by: rx.disposeBag)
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

private extension RoundAmountOperationView {
    
    func setupUI() {
        backgroundColor = .clear
        
        addSubview(countLabel)
        addSubview(minusButton)
        addSubview(addButton)
        countLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        minusButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalToSuperview()
        }
        addButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalToSuperview()
        }
    }
    
    func handleMinus() {
        guard count > minCount else { return }
        count -= 1
        countChangeBlock?(count)
    }
    
    func handleAdd() {
        guard count < maxCount else { return }
        count += 1
        countChangeBlock?(count)
    }
    
}
