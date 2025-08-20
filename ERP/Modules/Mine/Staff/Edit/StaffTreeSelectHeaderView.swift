//
//  StaffTreeSelectHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit
import RxRelay

class StaffTreeSelectHeaderView: UIView {
    
    let expandRelay = PublishRelay<Bool>()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        label.text = ""
        return label
    }()
    
    lazy var expandButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("展开", for: .normal)
        btn.setTitle("收回", for: .selected)
        btn.setTitleColor(.theme, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let self = self else { return }
            self.expandButton.isSelected = !self.expandButton.isSelected
            self.expandRelay.accept(self.expandButton.isSelected)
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

private extension StaffTreeSelectHeaderView {
    func setupUI() {
        addSubview(titleLabel)
        addSubview(expandButton)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(20)
        }
        expandButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-12)
        }
    }
}
