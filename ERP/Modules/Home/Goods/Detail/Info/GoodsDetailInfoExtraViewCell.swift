//
//  GoodsDetailInfoExtraViewCell.swift
//  ERP
//
//  Created by wyman on 2025/8/8.
//


import UIKit
import MarkhorKit


class GoodsDetailInfoExtraViewCell: UICollectionViewCell, Reusable {

    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            customerItemView.rightText = model.customerService
            promoterItemView.rightText = model.promoter
            clientNameItemView.rightText = model.customerName
            clientPhoneItemView.rightText = model.customerMobile
        }
    }
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        return view
    }()
    
    private lazy var customerItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "客服"
        return view
    }()
    private lazy var promoterItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "推广员"
        return view
    }()
    private lazy var clientNameItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "来源客户名称"
        return view
    }()
    private lazy var clientPhoneItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "来源客户手机号"
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    static func cellHeight(model: GoodsModel?) -> CGFloat {
        return 52 * 4
    }
}

private extension GoodsDetailInfoExtraViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        stackView.addArrangedSubview(customerItemView)
        stackView.addArrangedSubview(promoterItemView)
        stackView.addArrangedSubview(clientNameItemView)
        stackView.addArrangedSubview(clientPhoneItemView)
    }
}
