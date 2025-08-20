//
//  PrintTicketEditPreviewView.swift
//  ERP
//
//  Created by wyman on 2025/3/22.
//

import UIKit
import MarkhorKit
import RxRelay

class PrintTicketEditPreviewView: UIView {
    
    let hiddenTitleRelay = PublishRelay<Bool>()
    
    var updateHeightBlock: (() -> ())?
    
    var title: String? {
        didSet {
            headerItemView.title = title
        }
    }
    
    var isHiddenTitle: Bool {
        get {
            return headerItemView.hideButton.isSelected
        }
        set {
            headerItemView.hideButton.isSelected = newValue
        }
    }
    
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
                    let itemView = PrintTicketEditPreviewItemView()
                    if isHiddenTitle {
                        itemView.textLabel.text = "\(item.defaultContent)"
                    } else {
                        itemView.textLabel.text = "\(item.contentName)：\(item.defaultContent)"
                    }
                    stackView.addArrangedSubview(itemView)
                    itemView.isHidden = !item.isCurrentDispay
                }
            }
            stackView.addArrangedSubview(bottomHolderItemVIew)
            
            updateHeightBlock?()
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        view.backgroundColor = .white
        view.layer.borderWidth = 1.0
        view.layer.borderColor = UIColor.hex(0xD4D4D4).cgColor
        return view
    }()
    
    private lazy var headerItemView: PrintTicketEditPreviewHeaderView = {
        let view = PrintTicketEditPreviewHeaderView()
        view.hiddenTitleBlock = {[weak self] isHiddenTitle in
            guard let self else { return }
            let list = self.fullItemList
            self.fullItemList = list
        }
        return view
    }()
    
    private lazy var codeItemView: PrintTicketEditPreviewCodeView = {
        let view = PrintTicketEditPreviewCodeView()
        return view
    }()
    
    private lazy var bottomHolderItemVIew: PrintTicketEditPreviewBaseItemView = {
        let view = PrintTicketEditPreviewBaseItemView()
        view.snp.updateConstraints { make in
            make.height.equalTo(4)
        }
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

private extension PrintTicketEditPreviewView {
    
    func setupUI() {
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(34)
            make.centerX.equalToSuperview()
            make.width.equalTo(290)
            make.bottom.equalTo(-34)
        }
        
        stackView.addArrangedSubview(headerItemView)
    }
    
}
