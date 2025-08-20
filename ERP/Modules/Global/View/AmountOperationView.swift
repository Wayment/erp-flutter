//
//  AmountOperationView.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

class AmountOperationView: UIView {
    
    var count: Int = 1 {
        didSet {
            countLabel.text = "\(count)"
        }
    }
    
    var countWidth: CGFloat = 48 {
        didSet {
            countLabel.snp.updateConstraints { make in
                make.width.equalTo(countWidth)
            }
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
    var minusFailBlock: ((_ count: Int) -> ())?
    var addFailBlock: ((_ count: Int) -> ())?

    private lazy var countLabel: UITextField = {
        let label = UITextField()
        label.font = .medium(16)
        label.textColor = .t11
        label.text = "1"
        label.keyboardType = .numberPad
        label.delegate = self
//        let label = UILabel(font: .medium(16), textColor: .t11, text: "1")
        label.textAlignment = .center
        label.backgroundColor = .hex(0xF9F9F9)
        label.layer.borderWidth = 1
        label.layer.borderColor = UIColor.hex(0xF5F5F5).cgColor
        return label
    }()
    
    private lazy var minusButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("-", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .bold(16)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleMinus()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    private lazy var addButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("+", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .bold(16)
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

private extension AmountOperationView {
    
    func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 16
        layer.borderWidth = 1
        layer.borderColor = UIColor.hex(0xF5F5F5).cgColor
        
        addSubview(countLabel)
        addSubview(minusButton)
        addSubview(addButton)
        countLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.top.bottom.equalToSuperview()
            make.width.equalTo(countWidth)
        }
        minusButton.snp.makeConstraints { make in
            make.top.left.bottom.equalToSuperview()
            make.right.equalTo(countLabel.snp.left)
        }
        addButton.snp.makeConstraints { make in
            make.top.bottom.right.equalToSuperview()
            make.left.equalTo(countLabel.snp.right)
        }
    }
    
    func handleMinus() {
        guard count > minCount else {
            minusFailBlock?(minCount)
            return
        }
        count -= 1
        countChangeBlock?(count)
    }
    
    func handleAdd() {
        guard count < maxCount else {
            addFailBlock?(maxCount)
            return
        }
        count += 1
        countChangeBlock?(count)
    }
    
}


extension AmountOperationView: UITextFieldDelegate {
    func textFieldDidEndEditing(_ textField: UITextField) {
        let editCount = Int(textField.text ?? "") ?? count
        count = min(editCount, maxCount)
    }
}
