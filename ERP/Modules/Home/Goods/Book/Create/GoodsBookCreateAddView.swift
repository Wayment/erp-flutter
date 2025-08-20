//
//  GoodsBookCreateAddView.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

class GoodsBookCreateAddView: UIView {
    
    var model: GoodsModel? {
        didSet {
            guard let model else {
                goodsBackView.isHidden = true
                return
            }
            goodsBackView.isHidden = false
            coverView.urlString = model.productImage
            titleLabel.text = model.productName
            countLabel.text = "x\(model.stock)"
            noLabel.text = model.storeProductCode
            
            let sAttr1 = NSAttributedString(string: "成本价", font: .regular(11), textColor: .hex(0x397BEC))
            let sAttr2 = NSAttributedString(string: "¥", font: .medium(11), textColor: .hex(0x397BEC))
            let sAttr3 = NSAttributedString(string: "\(model.costPrice)", font: .medium(15), textColor: .hex(0x397BEC))
            priceLabel.attributedText = sAttr1+sAttr2+sAttr3
        }
    }
    
    private lazy var goodsBackView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 8
        view.isHidden = true
        return view
    }()
    
    private lazy var coverView: GoodsSampleImageView = {
        let view = GoodsSampleImageView()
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
    private lazy var priceLabel: EdgeInsetLabel = {
        let label = EdgeInsetLabel(font: .regular(10), textColor: .theme)
        label.textInsets = UIEdgeInsets(top: 2, left: 4, bottom: 2, right: 4)
        label.backgroundColor = .hex(0xF6FAFF)
        label.layer.cornerRadius = 2
        label.layer.masksToBounds = true
        return label
    }()
    
    private lazy var holderView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "goods_book_add_holder"))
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

private extension GoodsBookCreateAddView {
    func setupUI() {
        backgroundColor = .clear
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 88.scale+24))
        
        addSubview(holderView)
        addSubview(goodsBackView)
        holderView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12))
        }
        goodsBackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12))
        }
        
        goodsBackView.addSubview(coverView)
        goodsBackView.addSubview(titleLabel)
        goodsBackView.addSubview(countLabel)
        goodsBackView.addSubview(noLabel)
        goodsBackView.addSubview(priceLabel)
        coverView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
            make.size.equalTo(CGSize(width: 64.scale, height: 64.scale))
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
            make.top.equalTo(titleLabel.snp.bottom).offset(4)
        }
        priceLabel.snp.makeConstraints { make in
            make.left.equalTo(titleLabel.snp.left)
            make.bottom.equalTo(coverView.snp.bottom).offset(0)
        }
    }
}
