//
//  PrintTicketView.swift
//  ERP
//
//  Created by wyman on 2025/3/22.
//

import UIKit
import MarkhorKit

class PrintTicketPreviewView: UIView {
    
    fileprivate static let textFont: UIFont = .bold(19)

    var isHiddenPreviewTag: Bool = false {
        didSet {
            previewButton.isHidden = isHiddenPreviewTag
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(27), textColor: .t11)
        return label
    }()
    
    private lazy var textLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var codeView: PrintTicketQRCodeView = {
        let view = PrintTicketQRCodeView()
        view.isHidden = true
        return view
    }()
    
    private lazy var previewButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("打印预览", for: .normal)
        btn.setTitleColor(.hex(0xFFFFFF), for: .normal)
        btn.titleLabel?.font = .regular(12)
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
    
    func fillInfo(_ list: [GoodsPrintItemModel]) {
        var totalText = ""
        codeView.isHidden = true
        for item in list {
            switch item.type {
            case .title:
                titleLabel.text = item.printContent
            case .text:
                if totalText.count > 0 {
                    totalText.append("\n")
                }
                totalText.append(item.printContent)
            case .qrcode:
                codeView.isHidden = false
                codeView.valueLabel.text = item.shopCode
                let codeText = "PID.\(item.printContent)"
                codeView.codeImageView.image = codeText.createQRImage()
            }
        }
        let paragraphStyle = NSAttributedString.defaultParagraphStyle
        paragraphStyle.lineSpacing = 8
        paragraphStyle.paragraphSpacing = 8
        paragraphStyle.lineBreakMode = .byCharWrapping
        let attr = NSAttributedString(string: totalText, font: Self.textFont, textColor: .t00, paragraphStyle: paragraphStyle)
        textLabel.attributedText = attr
    }

    /// 打印
    static func printFullView(_ list: [GoodsPrintItemModel]) -> PrintTicketPreviewView {
        let view = PrintTicketPreviewView()
        view.isHiddenPreviewTag = true
        view.fillInfo(list)
        view.layoutIfNeeded()
        return view
    }
}

private extension PrintTicketPreviewView {
    func setupUI() {
        backgroundColor = .white
        snp.makeConstraints { make in
            make.width.equalTo(254)
        }
        
        addSubview(previewButton)
        addSubview(titleLabel)
        addSubview(textLabel)
        addSubview(codeView)
        
        previewButton.snp.makeConstraints { make in
            make.top.equalTo(6)
            make.left.equalTo(6)
            make.size.equalTo(CGSize(width: 58, height: 16))
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(24)
            make.centerX.equalToSuperview()
        }
        textLabel.snp.makeConstraints { make in
            make.top.equalTo(72)
            make.left.right.equalToSuperview().inset(16)
        }
        codeView.snp.makeConstraints { make in
            make.top.equalTo(textLabel.snp.bottom).offset(0)
            make.left.right.equalToSuperview().inset(0)
            make.height.equalTo(146)
            make.bottom.equalToSuperview()
        }
    }
}


class PrintTicketQRCodeView: UIView {
    
    lazy var codeImageView: UIImageView = {
        let view = UIImageView()
        view.backgroundColor = .hex(0xF5F5F5)
        return view
    }()
    
    lazy var valueLabel: UILabel = {
        let label = UILabel(font: PrintTicketPreviewView.textFont, textColor: .t11)
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(codeImageView)
        addSubview(valueLabel)
        
        codeImageView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalToSuperview().offset(16)
            make.width.height.equalTo(110)
        }
        valueLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(codeImageView.snp.right).offset(16)
        }
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
}
