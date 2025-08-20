//
//  PrintSettingTicketPreviewHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/5/8.
//

import UIKit
import MarkhorKit

class PrintSettingTicketPreviewHeaderView: UIView {
    
    var title: String? {
        didSet {
            titleLabel.text = title
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(18), textColor: .t11)
        label.text = "Essen"
        return label
    }()
    
    private lazy var previewButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("打印预览", for: .normal)
        btn.setTitleColor(.hex(0xFFFFFF), for: .normal)
        btn.titleLabel?.font = .regular(8)
        btn.backgroundColor = .hex(0xD4D4D4)
        btn.layer.cornerRadius = 2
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

private extension PrintSettingTicketPreviewHeaderView {
    func setupUI() {
        backgroundColor = .white
        snp.makeConstraints { make in
            make.height.equalTo(46)
        }
        
        addSubview(titleLabel)
        addSubview(previewButton)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(10)
            make.centerX.equalToSuperview()
        }
        previewButton.snp.makeConstraints { make in
            make.top.equalTo(4)
            make.left.equalTo(4)
            make.size.equalTo(CGSize(width: 38, height: 12))
        }
    }
}
