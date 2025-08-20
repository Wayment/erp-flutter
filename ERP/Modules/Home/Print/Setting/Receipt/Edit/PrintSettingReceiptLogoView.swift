//
//  PrintSettingReceiptLogoView.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import UIKit
import MarkhorKit
import RxRelay

class PrintSettingReceiptLogoView: UIView {
    
    let uploadRelay = PublishRelay<Void>()
    
    var urlString: String? {
        didSet {
            if let urlString, !urlString.isEmpty {
                iconView.isHidden = false
                iconView.kf.setImage(with: urlString.toUrl)
            } else {
                iconView.isHidden = true
            }
        }
    }
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        return label
    }()
    
    private lazy var tipLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .ta9)
        label.text = "图片建议尺寸:150*60像素"
        return label
    }()
    
    private lazy var uploadButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("上传图片", for: .normal)
        btn.setTitleColor(.ta9, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.setImage(UIImage(named: "print_receipt_logo_add"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 4)
        btn.backgroundColor = .hex(0xF5F5F5)
        btn.rx.tap.bind(to: uploadRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension PrintSettingReceiptLogoView {
    func setupUI() {
        backgroundColor = .white
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 74))
        addSubview(titleLabel)
        addSubview(tipLabel)
        addSubview(uploadButton)
        addSubview(iconView)
       
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(16)
        }
        tipLabel.snp.makeConstraints { make in
            make.top.equalTo(40)
            make.left.equalTo(16)
        }
        uploadButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
            make.size.equalTo(CGSize(width: 104, height: 36))
        }
        iconView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
            make.size.equalTo(CGSize(width: 104, height: 36))
        }
    }
}
