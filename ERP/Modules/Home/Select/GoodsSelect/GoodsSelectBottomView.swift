//
//  GoodsSelectBottomView.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsSelectBottomView: UIView {
    
    let confirmNextRelay = PublishRelay<Void>()
    let selectedAllRelay = PublishRelay<Bool>()
    
    var isMulti: Bool = false {
        didSet {
            if isMulti {
                countLabel.isHidden = false
                allButton.isHidden = false
            } else {
                countLabel.isHidden = true
                allButton.isHidden = true
            }
        }
    }
    
    var nextTitle: String? {
        didSet {
            nextButton.setTitle(nextTitle, for: .normal)
        }
    }
    
    var isAllSelectd: Bool = false {
        didSet {
            allButton.isSelected = isAllSelectd
        }
    }

    var totalCount: Int = 0 {
        didSet {
            changeCount()
        }
    }
    var selectedCount: Int = 0 {
        didSet {
            changeCount()
            isAllSelectd = totalCount == selectedCount
        }
    }
    
    private lazy var contentView: UIView = {
        let view = UIView()
        return view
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
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t44)
        return label
    }()
    
    private lazy var nextButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("确定", for: .normal)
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
    
    func changeCount() {
        let attr1 = NSAttributedString(string: "已选", font: .regular(11), textColor: .t44)
        let attr2 = NSAttributedString(string: "\(selectedCount)", font: .medium(11), textColor: .theme)
        let attr3 = NSAttributedString(string: "件/\(totalCount)件", font: .regular(11), textColor: .t44)
        countLabel.attributedText = attr1 + attr2 + attr3
    }

}

private extension GoodsSelectBottomView {
    func setupUI() {
        backgroundColor = .white
        addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(68)
        }
        contentView.addSubview(allButton)
        contentView.addSubview(countLabel)
        contentView.addSubview(nextButton)
        
        allButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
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
