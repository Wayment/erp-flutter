//
//  PrintTicketEditContentView.swift
//  ERP
//
//  Created by wyman on 2025/3/22.
//

import UIKit
import MarkhorKit

class PrintTicketEditContentView: AutoLayoutScrollView {
    
    /// 编辑
    var ticketDetail: PrintTicketModel? {
        didSet {
            guard let ticketDetail else { return }
            categoryItemView.defaultSelecteCategoryIds = ticketDetail.erpCategoryId
            optionsItemView.defaultSelectedTicketItemList = ticketDetail.configList
            editItemView.isHiddenTitle = ticketDetail.isHiddenTitle
            editItemView.fullItemList = ticketDetail.configList
            editItemView.title = ticketDetail.title
        }
    }
    
    /// 初始化数据
    var configModel: PrintTicketConfigModel? {
        didSet {
            guard let configModel else { return }
            categoryItemView.categoryList = configModel.categoryList
            optionsItemView.ticketItemList = configModel.contentList
            editItemView.fullItemList = configModel.contentList
            customLayoutScrollView()
        }
    }
    
    private lazy var typeItemView: PrintTicketEditTextItemView = {
        let view = PrintTicketEditTextItemView()
        view.leftLabel.text = "打印机类型"
        view.rightLabel.text = "wifi打印机"
        return view
    }()
    
    private lazy var sizeItemView: PrintTicketEditTextItemView = {
        let view = PrintTicketEditTextItemView()
        view.leftLabel.text = "打印尺寸"
        view.rightLabel.text = "宽29mm，高自适应"
        return view
    }()
    
    private lazy var categoryItemView: PrintTicketEditOptionsView = {
        let view = PrintTicketEditOptionsView()
        view.titleLabel.text = "适用类别"
        return view
    }()
    
    private lazy var optionsItemView: PrintTicketEditOptionsView = {
        let view = PrintTicketEditOptionsView()
        view.titleLabel.text = "打印内容配置"
        view.selectedTicketItemBlock = {[weak self] list in
            self?.editItemView.fullItemList = list
        }
        return view
    }()
    
    private lazy var previewItemView: PrintTicketEditTextItemView = {
        let view = PrintTicketEditTextItemView()
        view.leftLabel.text = "打印预览"
        return view
    }()
    
    private lazy var editItemView: PrintTicketEditPreviewView = {
        let view = PrintTicketEditPreviewView()
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    func getBody() -> PrintTickerBody {
        var body = PrintTickerBody()
        body.displayTitle = editItemView.isHiddenTitle ? "0" : "1"
        body.erpCategoryId = categoryItemView.selectedCategoryIds
        body.configList = editItemView.fullItemList.map({ $0.toItemBody() })
        return body
    }
}

private extension PrintTicketEditContentView {
    
    func setupUI() {
        alwaysBounceVertical = true
        containView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        stackView.addArrangedSubview(typeItemView)
        stackView.addArrangedSubview(sizeItemView)
        stackView.addArrangedSubview(buildHolderView())
        stackView.addArrangedSubview(categoryItemView)
        stackView.addArrangedSubview(buildHolderView())
        stackView.addArrangedSubview(optionsItemView)
        stackView.addArrangedSubview(buildHolderView())
        stackView.addArrangedSubview(previewItemView)
        stackView.addArrangedSubview(editItemView)

        
        customLayoutScrollView()
    }
    
    func buildHolderView() -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 12))
        return view
    }
}


