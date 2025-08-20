//
//  PrintReceiptPreviewView.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import UIKit
import MarkhorKit

class PrintReceiptPreviewView: UIView {
    
    var loadImageCompletion: (() -> ())?
    
    var topUrl: String? {
        didSet {
            topLogoView.url = topUrl
        }
    }
    var bottomUrl: String? {
        didSet {
            bottomLogoView.url = bottomUrl
        }
    }
    
    var detail: OrderPrintModel? {
        didSet {
            guard let detail else { return }
            topUrl = detail.topUrl
            bottomUrl = detail.bottomUrl
            companyLabel.text = detail.deptInfo?.deptName
            addrLabel.text = "Add：\(detail.deptInfo?.email ?? "")"
            telLabel.text = "Tel：\(detail.deptInfo?.phone ?? "")"
            guard let order = detail.order else { return }
            let itemList = order.erpOrderLineList.map({ $0.toReceiptItemModel() })
//            itemList.append(contentsOf: itemList)
//            itemList.append(contentsOf: itemList)
//            itemList.append(contentsOf: itemList)
//            itemList.append(contentsOf: itemList)
//            itemList.append(contentsOf: itemList)
//            itemList.append(contentsOf: itemList)
//            itemList.append(contentsOf: itemList)
            
            itemStackView.arrangedSubviews.forEach({ $0.removeFromSuperview() })
            for item in itemList {
                itemStackView.addArrangedSubview(item.getItemView())
            }
            rightTotalLabel.text = "¥ \(order.orderAmount.dollorString())"
            salerNameLabel.text = order.salesName
            orderNoLabel.text = order.orderNumber
            
            /// 触发分页
            if itemList.count > 24 {
                bottomLineView.snp.remakeConstraints { make in
                    make.top.equalTo(itemStackView.snp.bottom).offset(32)
                    make.bottom.equalTo(-162)
                    make.left.equalTo(14)
                    make.right.equalTo(-22)
                    make.height.equalTo(2)
                }
            }
        }
    }
    
    private var itemList: [PrintReceiptPreviewGoodsItemModel] = []
    
    private lazy var topLogoView: PrintReceiptPreviewLogoView = {
        let view = PrintReceiptPreviewLogoView()
        view.loadImageCompletion = {[weak self] in
            self?.loadImageCompletion?()
        }
        return view
    }()
    
    private lazy var bottomLogoView: PrintReceiptPreviewLogoView = {
        let view = PrintReceiptPreviewLogoView()
        view.loadImageCompletion = {[weak self] in
            self?.loadImageCompletion?()
        }
        return view
    }()
    
    private lazy var companyLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .t11, text: "ESSEN")
        return label
    }()
    private lazy var addrLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        label.text = "Add：天源路"
        return label
    }()
    private lazy var telLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        label.text = "Tel：13666669999"
        return label
    }()
    private lazy var orderNoLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        label.text = "2"
        return label
    }()
    private lazy var dateLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        let dateText = Date().customDateFormat("yyyy-MM-dd HH:mm:ss")
        label.text = "Date：\(dateText)"
        return label
    }()
    
    private lazy var topLineView: UIView = {
        let view = UIView()
        view.backgroundColor = .t11
        return view
    }()
    
    private lazy var bottomLineView: UIView = {
        let view = UIView()
        view.backgroundColor = .t11
        return view
    }()
    
    private lazy var chTitleView: PrintReceiptPreviewGoodsItemView = {
        let item = PrintReceiptPreviewGoodsItemModel.chineseTitle()
        let view = PrintReceiptPreviewGoodsItemView(itemModel: item)
        return view
    }()
    private lazy var enTitleView: PrintReceiptPreviewGoodsItemView = {
        let item = PrintReceiptPreviewGoodsItemModel.englishTitle()
        let view = PrintReceiptPreviewGoodsItemView(itemModel: item)
        return view
    }()
    
    private lazy var itemStackView: UIStackView = {
        let view = UIStackView.VFillStack(spacing: 2)
        return view
    }()
    
    private lazy var leftTotalLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t11, text: "共计")
        return label
    }()
    
    private lazy var rightTotalLabel: UILabel = {
        let label = UILabel(font: .semibold(16), textColor: .t11, text: "¥ 0")
        return label
    }()
    
    private lazy var chSalerTitleLabel: UILabel = {
        let label = UILabel(font: .semibold(12), textColor: .t11, text: "销售顾问：")
        return label
    }()
    private lazy var enSalerTitleLabel: UILabel = {
        let label = UILabel(font: .systemFont(ofSize: 10, weight: .thin), textColor: .t11, text: "SalePerson")
        return label
    }()
    
    private lazy var salerNameLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t11)
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    
    static func fullView(_ detail: OrderPrintModel?) -> PrintReceiptPreviewView {
        let view = PrintReceiptPreviewView()
        view.detail = detail
        view.layoutIfNeeded()
        return view
    }
}

private extension PrintReceiptPreviewView {
    func setupUI() {
        backgroundColor = .white
        snp.makeConstraints { make in
            make.width.equalTo(595)
        }
        
        addSubview(topLogoView)
        addSubview(bottomLogoView)
        addSubview(companyLabel)
        addSubview(addrLabel)
        addSubview(telLabel)
        addSubview(orderNoLabel)
        addSubview(dateLabel)
        addSubview(topLineView)
        addSubview(bottomLineView)
        addSubview(chTitleView)
        addSubview(enTitleView)
        addSubview(itemStackView)
        
        addSubview(chSalerTitleLabel)
        addSubview(enSalerTitleLabel)
        addSubview(salerNameLabel)
        
        addSubview(leftTotalLabel)
        addSubview(rightTotalLabel)

        topLogoView.snp.makeConstraints { make in
            make.top.equalTo(22)
            make.centerX.equalToSuperview()
            make.size.equalTo(CGSize(width: 150, height: 60))
        }

        companyLabel.snp.makeConstraints { make in
            make.top.equalTo(124)
            make.left.equalTo(28)
        }
        addrLabel.snp.makeConstraints { make in
            make.top.equalTo(146)
            make.left.equalTo(28)
        }
        telLabel.snp.makeConstraints { make in
            make.top.equalTo(167)
            make.left.equalTo(28)
        }
        
        orderNoLabel.snp.makeConstraints { make in
            make.top.equalTo(146)
            make.right.equalTo(-20)
        }
        dateLabel.snp.makeConstraints { make in
            make.top.equalTo(167)
            make.right.equalTo(-20)
        }
        topLineView.snp.makeConstraints { make in
            make.top.equalTo(201)
            make.left.equalTo(28)
            make.right.equalTo(-20)
            make.height.equalTo(2)
        }

        chTitleView.snp.makeConstraints { make in
            make.top.equalTo(211)
            make.left.right.equalToSuperview()
            make.height.equalTo(14)
        }
        enTitleView.snp.makeConstraints { make in
            make.top.equalTo(224)
            make.left.right.equalToSuperview()
            make.height.equalTo(14)
        }
        itemStackView.snp.makeConstraints { make in
            make.top.equalTo(251)
            make.left.right.equalToSuperview()
        }
        
        bottomLineView.snp.makeConstraints { make in
            make.top.equalTo(677)
            make.bottom.equalTo(-162)
            make.left.equalTo(14)
            make.right.equalTo(-22)
            make.height.equalTo(2)
        }
        bottomLogoView.snp.makeConstraints { make in
            make.top.equalTo(bottomLineView.snp.bottom).offset(87)
            make.centerX.equalToSuperview()
            make.size.equalTo(CGSize(width: 180, height: 50))
        }
        leftTotalLabel.snp.makeConstraints { make in
            make.bottom.equalTo(bottomLineView.snp.top).offset(-12)
            make.left.equalTo(28)
        }
        rightTotalLabel.snp.makeConstraints { make in
            make.bottom.equalTo(bottomLineView.snp.top).offset(-12)
            make.right.equalTo(-36)
        }

        chSalerTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(bottomLineView.snp.bottom).offset(12)
            make.right.equalTo(-89)
        }
        enSalerTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(bottomLineView.snp.bottom).offset(32)
            make.right.equalTo(-92)
        }
        salerNameLabel.snp.makeConstraints { make in
            make.centerY.equalTo(chSalerTitleLabel)
            make.left.equalTo(chSalerTitleLabel.snp.right).offset(8)
        }
    }
}



