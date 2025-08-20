//
//  GoodsBatchBottomView.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsBatchBottomView: UIView {
    
    let alreadyRelay = PublishRelay<Void>()
    let confirmRelay = PublishRelay<Void>()
    let selectedAllRelay = PublishRelay<Bool>()
    
    var isAllSelectd: Bool = false {
        didSet {
            allButton.isSelected = isAllSelectd
        }
    }
    
    lazy var alreadyButton: ThemeBorderButton = {
        let btn = ThemeBorderButton(type: .custom)
        btn.setTitle("已选件", for: .normal)
        btn.rx.tap.bind(to: alreadyRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    lazy var confirmButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("完成", for: .normal)
        btn.rx.tap.bind(to: confirmRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var allButton: ThemeSelectButton = {
        let btn = ThemeSelectButton(type: .custom)
        btn.setTitle("全选", for: .normal)
        btn.setTitleColor(.t44, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 8)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let self = self else { return }
            self.allButton.isSelected = !self.allButton.isSelected
            selectedAllRelay.accept(self.allButton.isSelected)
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

private extension GoodsBatchBottomView {
    func setupUI() {
        backgroundColor = .white
        addSubview(alreadyButton)
        addSubview(confirmButton)
        addSubview(allButton)
        
        confirmButton.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.right.equalTo(-12)
            make.size.equalTo(CGSize(width: 120, height: 44))
        }
        alreadyButton.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.right.equalTo(confirmButton.snp.left).offset(-12)
            make.size.equalTo(CGSize(width: 120, height: 44))
        }
        allButton.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(12)
            make.size.equalTo(CGSize(width: 60, height: 44))
        }
    }
}
