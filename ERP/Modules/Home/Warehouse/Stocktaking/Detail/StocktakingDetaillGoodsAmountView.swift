//
//  StocktakingDetaillGoodsAmountView.swift
//  ERP
//
//  Created by wyman on 2025/4/23.
//

import UIKit
import MarkhorKit

class StocktakingDetaillGoodsAmountView: UIView {
    
    var model: StocktakingItemModel? {
        didSet {
            guard let model else { return }
            
            shouldItemView.amountLabel.text = "\(model.shouldNum)"
            actualItemView.amountLabel.text = "\(model.actualNum)"
            profitItemView.amountLabel.text = "\(model.profitNum)"
            loseItemView.amountLabel.text = "\(model.loseNum)"

            outItemView.isHidden = model.shouldNum > 0
            shouldItemView.isHidden = model.shouldNum == 0
            profitItemView.isHidden = model.profitNum == 0
            loseItemView.isHidden = model.loseNum == 0
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFreeFillStack()
        return view
    }()
    
    private lazy var outItemView: StocktakingDetaillGoodsAmountOutItemView = {
        let view = StocktakingDetaillGoodsAmountOutItemView()
        return view
    }()
    
    private lazy var shouldItemView: StocktakingDetaillGoodsAmountItemView = {
        let view = StocktakingDetaillGoodsAmountItemView()
        view.titleLabel.text = "应盘"
        view.leftLineView.isHidden = true
        return view
    }()
    
    private lazy var actualItemView: StocktakingDetaillGoodsAmountItemView = {
        let view = StocktakingDetaillGoodsAmountItemView()
        view.titleLabel.text = "实盘"
        return view
    }()
    
    private lazy var profitItemView: StocktakingDetaillGoodsAmountItemView = {
        let view = StocktakingDetaillGoodsAmountItemView()
        view.titleLabel.text = "盘盈"
        view.amountLabel.textColor = .hex(0x3E7EEC)
        return view
    }()
    
    private lazy var loseItemView: StocktakingDetaillGoodsAmountItemView = {
        let view = StocktakingDetaillGoodsAmountItemView()
        view.titleLabel.text = "盘亏"
        view.amountLabel.textColor = .hex(0xF62A2A)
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

private extension StocktakingDetaillGoodsAmountView {
    func setupUI() {
        backgroundColor = .hex(0xF5F5F5)
        layer.cornerRadius = 2
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.height.equalTo(20)
        }
        
        stackView.addArrangedSubview(outItemView)
        stackView.addArrangedSubview(shouldItemView)
        stackView.addArrangedSubview(actualItemView)
        stackView.addArrangedSubview(profitItemView)
        stackView.addArrangedSubview(loseItemView)
    }
}


fileprivate class StocktakingDetaillGoodsAmountItemView: UIView {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t7f)
        return label
    }()
    
    lazy var amountLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .t11)
        label.text = "0"
        return label
    }()
    
    lazy var leftLineView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0xD4D4D4)
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupUI() {
        addSubview(titleLabel)
        addSubview(amountLabel)
        addSubview(leftLineView)
        
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(6)
        }
        amountLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(titleLabel.snp.right).offset(3)
            make.right.equalTo(-8)
        }
        leftLineView.snp.makeConstraints { make in
            make.left.equalToSuperview()
            make.top.bottom.equalToSuperview().inset(5)
            make.width.equalTo(1)
        }
    }
}

fileprivate class StocktakingDetaillGoodsAmountOutItemView: UIView {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t7f)
        label.text = "盘点清单外"
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.right.equalToSuperview().inset(6)
            make.left.equalTo(6)
        }
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}
