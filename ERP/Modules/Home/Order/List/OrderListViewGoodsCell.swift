//
//  OrderListViewGoodsCell.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit


class OrderListViewGoodsCell: UICollectionViewCell, Reusable {

    var model: OrderGoodsModel? {
        didSet {
            guard let model else { return }
            coverView.urlString = model.productImage
            
            statusLabel.isHidden = model.status == .complte
            statusLabel.text = model.status.rawValue.erp.commonDataLabel(.business_order_line_status)
            bookTagView.isHidden = !model.isReservation
        }
    }
    
    private lazy var coverView: GoodsSampleImageView = {
        let view = GoodsSampleImageView()
        return view
    }()
    
    private lazy var statusLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .white)
        label.backgroundColor = .hex(0x000000, alpha: 0.4)
        label.textAlignment = .center
        return label
    }()
    
    private lazy var bookTagView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "order_goods_book_tag"))
        view.contentMode = .scaleAspectFit
        return view
    }()


    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension OrderListViewGoodsCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(coverView)
        coverView.addSubview(statusLabel)
        coverView.addSubview(bookTagView)

        coverView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        statusLabel.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(18)
        }
        bookTagView.snp.makeConstraints { make in
            make.top.left.equalToSuperview()
        }
    }
}
