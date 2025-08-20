//
//  TitleSheetViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit

class TitleSheetViewController: SheetViewController {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .t18
        label.font = .semibold(16)
        return label
    }()
    
    lazy var closeButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("关闭", for: .normal)
        btn.setTitleColor(.t18, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.customDismiss()
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        titleSheesetupUI()
    }

}

private extension TitleSheetViewController {
    func titleSheesetupUI() {
        contentView.layer.cornerRadius = 12
        contentView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        contentView.addSubview(titleLabel)
        contentView.addSubview(closeButton)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(20)
            make.centerX.equalToSuperview()
        }
        closeButton.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(0)
            make.size.equalTo(CGSize(width: 52, height: 44))
        }
    }

}
