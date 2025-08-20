//
//  PrintReceiptPreviewLogoView.swift
//  ERP
//
//  Created by wyman on 2025/4/29.
//

import UIKit
import MarkhorKit

class PrintReceiptPreviewLogoView: UIView {
    
    var loadImageCompletion: (() -> ())?
    
    var url: String? {
        didSet {
            if let url {
                imageView.kf.setImage(with: url.toUrl) {[weak self] _ in
                    self?.loadImageCompletion?()
                }
                holderLabel.isHidden = true
            } else {
                holderLabel.isHidden = false
            }
        }
    }
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private lazy var holderLabel: UILabel = {
        let label = UILabel(font: .regular(16), textColor: .t11, text: "logo")
        label.textAlignment = .center
        label.layer.borderWidth = 1
        label.layer.borderColor = UIColor.hex(0x111111).cgColor
        label.backgroundColor = .hex(0xF5F5F5)
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(imageView)
        addSubview(holderLabel)
        imageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        holderLabel.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}
