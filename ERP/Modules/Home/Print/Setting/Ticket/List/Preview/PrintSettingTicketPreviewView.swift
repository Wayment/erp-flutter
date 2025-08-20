//
//  PrintSettingTicketPreviewView.swift
//  ERP
//
//  Created by wyman on 2025/5/8.
//

import UIKit
import MarkhorKit

class PrintSettingTicketPreviewView: UIView {
    
    var updateHeightBlock: (() -> ())?
    
    var title: String? {
        didSet {
            headerItemView.title = title
        }
    }
    
    var isHiddenTitle: Bool = false
    
    var fullItemList: [PrintTicketConfirmItemModel] = [] {
        didSet {
            stackView.arrangedSubviews.forEach({ $0.removeFromSuperview() })
            stackView.addArrangedSubview(headerItemView)
            for (_, item) in fullItemList.enumerated() {
                if item.contentType == .dynamicCode {
                    codeItemView.noLabel.text = item.defaultContent
                    stackView.addArrangedSubview(codeItemView)
                    codeItemView.isHidden = !item.isCurrentDispay
                } else {
                    let itemView = PrintSettingTicketPreviewItemView()
                    if isHiddenTitle {
                        itemView.textLabel.text = "\(item.defaultContent)"
                    } else {
                        itemView.textLabel.text = "\(item.contentName)：\(item.defaultContent)"
                    }
                    stackView.addArrangedSubview(itemView)
                    itemView.isHidden = !item.isCurrentDispay
                }
            }
            updateHeightBlock?()
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        return view
    }()
    
    private lazy var headerItemView: PrintSettingTicketPreviewHeaderView = {
        let view = PrintSettingTicketPreviewHeaderView()
        return view
    }()
    
    private lazy var codeItemView: PrintSettingTicketPreviewCodeView = {
        let view = PrintSettingTicketPreviewCodeView()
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

private extension PrintSettingTicketPreviewView {
    
    func setupUI() {
        backgroundColor = .white
        layer.borderWidth = 1.0
        layer.borderColor = UIColor.hex(0xD4D4D4).cgColor
        layer.cornerRadius = 6
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        stackView.addArrangedSubview(headerItemView)
    }
    
}
