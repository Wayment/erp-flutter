//
//  OrderDetailContentGoodsItemView.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit
import MarkhorKit



class OrderDetailContentGoodsItemView: UICollectionViewCell, Reusable {

    var model: OrderGoodsModel? {
        didSet {
            guard let model else { return }
            coverView.urlString = model.productImage
            titleLabel.text = model.productName
            countLabel.text = "x\(model.productNum)"
            
            noLabel.text = model.storeProductCode
            liveLabel.text = model.liveName
            
            let sAttr1 = NSAttributedString(string: "成交价", font: .regular(11), textColor: .hex(0x397BEC))
            let sAttr2 = NSAttributedString(string: "¥", font: .medium(11), textColor: .hex(0x397BEC))
            let sAttr3 = NSAttributedString(string: "\(model.productAmount)", font: .medium(15), textColor: .hex(0x397BEC))
            priceLabel.attributedText = sAttr1+sAttr2+sAttr3
            
            statusLabel.isHidden = model.status == .complte
            statusLabel.text = model.status.rawValue.erp.commonDataLabel(.business_order_line_status)
            bookTagView.isHidden = !model.isReservation
        }
    }
    
    lazy var coverView: GoodsSampleImageView = {
        let view = GoodsSampleImageView()
        view.backgroundColor = .lightGray
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t00)
        return label
    }()
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .ta9)
        return label
    }()
    private lazy var noLabel: UILabel = {
        let label = UILabel(font: .medium(12), textColor: .hex(0x00B89F))
        return label
    }()
    private lazy var liveLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t18)
        return label
    }()
    
    private lazy var priceLabel: UILabel = {
        let label = EdgeInsetLabel(font: .medium(16), textColor: .hex(0x397BEC))
        label.textInsets = UIEdgeInsets(top: 2, left: 4, bottom: 2, right: 4)
        label.backgroundColor = .hex(0xF6FAFF)
        label.layer.cornerRadius = 2
        label.layer.masksToBounds = true
        return label
    }()
    
    private lazy var bookTagView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "order_goods_book_tag"))
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private lazy var statusLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .hex(0xFF770B))
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension OrderDetailContentGoodsItemView {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        contentView.mk.setBottomLine(color: .lineae, height: 1, left: 86, right: 16)
        
        contentView.addSubview(coverView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(countLabel)
        contentView.addSubview(noLabel)
        contentView.addSubview(liveLabel)
        contentView.addSubview(priceLabel)
        contentView.addSubview(statusLabel)
        
        coverView.addSubview(bookTagView)
        
        coverView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
            make.size.equalTo(CGSize(width: 64, height: 64))
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(coverView.snp.top).offset(2)
            make.left.equalTo(coverView.snp.right).offset(10)
            make.right.equalTo(-28)
        }
        countLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-16)
        }
        noLabel.snp.makeConstraints { make in
            make.left.equalTo(titleLabel.snp.left)
            make.top.equalTo(titleLabel.snp.bottom).offset(2)
        }
        liveLabel.snp.makeConstraints { make in
            make.right.equalTo(-16)
            make.centerY.equalTo(noLabel)
        }
        priceLabel.snp.makeConstraints { make in
            make.left.equalTo(titleLabel.snp.left)
            make.top.equalTo(noLabel.snp.bottom).offset(8)
        }
        
        bookTagView.snp.makeConstraints { make in
            make.top.left.equalToSuperview()
        }
        statusLabel.snp.makeConstraints { make in
            make.bottom.equalTo(priceLabel.snp.bottom)
            make.right.equalTo(-16)
        }
    }
}


class OrderDetailContentGoodsSelectItemView: OrderDetailContentGoodsItemView {
    
    var isCustomSelected: Bool = false {
        didSet {
            selectButton.isSelected = isCustomSelected
        }
    }
    
    var isDisableSelected: Bool = false {
        didSet {
            selectButton.isEnabled = !isDisableSelected
        }
    }
    
    private lazy var selectButton: ThemeSelectButton = {
        let btn = ThemeSelectButton(type: .custom)
        btn.isUserInteractionEnabled = false
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        coverView.snp.updateConstraints { make in
            make.left.equalTo(42)
        }
        contentView.addSubview(selectButton)
        selectButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
