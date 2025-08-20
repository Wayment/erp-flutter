//
//  PrintTicketEditPreviewHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import UIKit
import MarkhorKit
import RxRelay

class PrintTicketEditPreviewHeaderView: PrintTicketEditPreviewBaseItemView {
    
    var hiddenTitleBlock: ((_ isHidden: Bool) -> ())?
    
    var title: String? {
        didSet {
            titleLabel.text = title
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(27), textColor: .t11)
        return label
    }()
    
    lazy var hideButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("标题\n隐藏", for: .normal)
        btn.setTitleColor(.hex(0xCCCCCC), for: .normal)
        btn.setTitleColor(.hex(0x111111), for: .selected)
        btn.titleLabel?.font = .medium(12)
        btn.titleLabel?.numberOfLines = 2
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let self = self else { return }
            self.hideButton.isSelected = !self.hideButton.isSelected
            self.hiddenTitleBlock?(self.hideButton.isSelected)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var previewButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("打印预览", for: .normal)
        btn.setTitleColor(.hex(0xFFFFFF), for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.backgroundColor = .hex(0xD4D4D4)
        btn.layer.cornerRadius = 3
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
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

private extension PrintTicketEditPreviewHeaderView {
    func setupUI() {
        backgroundColor = .white
        snp.makeConstraints { make in
            make.height.equalTo(64)
        }
        
        addSubview(titleLabel)
        addSubview(previewButton)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(15)
            make.centerX.equalToSuperview()
        }
        previewButton.snp.makeConstraints { make in
            make.top.equalTo(6)
            make.left.equalTo(6)
            make.size.equalTo(CGSize(width: 57, height: 16))
        }
        rightView.addSubview(hideButton)
        hideButton.snp.makeConstraints { make in
            make.top.equalTo(8)
            make.left.right.equalToSuperview()
        }
    }
}
