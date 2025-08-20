//
//  PrintSettingReceiptPreviewView.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import UIKit
import MarkhorKit

let PrintA4Scale: CGFloat = 0.707

class PrintSettingReceiptPreviewView: UIView {
    
    private lazy var backView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private lazy var previewView: PrintReceiptPreviewView = {
        let view = PrintReceiptPreviewView.fullView(nil)
        view.loadImageCompletion = {[weak self] in
            MKMainAsync(after: 0.25) {
                self?.backView.layer.contents = self?.previewView.mk.exportImage()?.cgImage
            }
        }
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        
        previewView.layoutIfNeeded()
        backView.layer.contents = previewView.mk.exportImage()?.cgImage
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    
    func reloadLogo(_ topUrl: String?, bottomUrl: String?) {
        previewView.topUrl = topUrl
        previewView.bottomUrl = bottomUrl
    }
}

private extension PrintSettingReceiptPreviewView {
    func setupUI() {
        backgroundColor = .clear
        
        addSubview(backView)
        let margin: CGFloat = 64
        let backWidth = ScreenHelper.minLength-margin*2
        let backHeight = ceil(backWidth / PrintA4Scale)
        backView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(margin)
            make.width.equalTo(backWidth)
            make.height.equalTo(backHeight)
            make.bottom.equalTo(-12)
        }
    }
}
