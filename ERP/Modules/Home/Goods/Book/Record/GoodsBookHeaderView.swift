//
//  GoodsBookHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class GoodsBookHeaderView: UIView {
    
    var model: ReservationStatisticsModel? {
        didSet {
            guard let model else { return }
            priceItemView.amountLabel.text = model.costTotal.dollorString()
            countItemView.amountLabel.text = "\(model.salesStoreNum)"
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack()
        view.layer.contents = UIImage(named: "goods_book_header_bg")?.cgImage
        return view
    }()
    
    private lazy var priceItemView: HeaderItemView = {
        let view = HeaderItemView()
        view.titleLabel.text = "定金金额"
        view.unitLabel.text = "元"
        return view
    }()
    
    private lazy var countItemView: HeaderItemView = {
        let view = HeaderItemView()
        view.titleLabel.text = "商品件数"
        view.unitLabel.text = "件"
        view.mk.setLeftLine(color: .hex(0xFFFFFF, alpha: 0.5), top: 14, bottom: 14)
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

private extension GoodsBookHeaderView {
    func setupUI() {
        backgroundColor = .white
        mk.setBottomLine(color: .lineae)
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 7, left: 12, bottom: 7, right: 12))
        }
        
        stackView.addArrangedSubview(priceItemView)
        stackView.addArrangedSubview(countItemView)
    }
}


fileprivate class HeaderItemView: UIView {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .white)
        return label
    }()
    
    lazy var amountLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .white, text: "0")
        return label
    }()
    
    lazy var unitLabel: UILabel = {
        let label = UILabel(font: .regular(9), textColor: .white)
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(titleLabel)
        addSubview(amountLabel)
        addSubview(unitLabel)
        
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(12)
        }
        amountLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview().offset(-5)
            make.top.equalTo(titleLabel.snp.bottom)
        }
        unitLabel.snp.makeConstraints { make in
            make.left.equalTo(amountLabel.snp.right).offset(2)
            make.bottom.equalTo(amountLabel.snp.bottom).offset(-3)
        }
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
}
