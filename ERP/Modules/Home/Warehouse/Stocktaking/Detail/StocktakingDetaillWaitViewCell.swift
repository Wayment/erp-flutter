//
//  StocktakingDetaillViewCell.swift
//  ERP
//
//  Created by wyman on 2025/4/17.
//

import UIKit
import MarkhorKit


class StocktakingDetaillViewCell: UICollectionViewCell, Reusable {
    
    var stocktakingBlock: (() -> ())?

    var model: StocktakingItemModel? {
        didSet {
            guard let model else { return }
            coverView.kf.setImage(with: model.productImage.toUrl)
            titleLabel.text = model.productName
            countLabel.text = "x\(model.shouldNum)"
            let attr1 = NSAttributedString(string: model.storeProductCode, font: .medium(10), textColor: .t11)
            let customerName = model.customerName ?? "未知客户"
            let attr2 = NSAttributedString(string: " \(model.erpWarehouseName) \(model.productSource) \(customerName)", font: .regular(10), textColor: .t81)
            noLabel.attributedText = attr1+attr2
            amountDetailView.model = model
            operatorLabel.text = "盘点人:\(model.updateBy ?? "")"
            
            operatorLabel.isHidden = model.status == .wait
            stockButton.isHidden = model.status == .done
        }
    }
    
    private lazy var coverView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFill
        view.layer.masksToBounds = true
        view.layer.cornerRadius = 8
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(12), textColor: .t00)
        return label
    }()
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .ta9)
        return label
    }()
    private lazy var noLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .ta9)
        return label
    }()
    
    lazy var stockButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("盘点", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.titleLabel?.font = .medium(12)
        let backIamge = UIImage(gradientColors: [.hex(0x82C0FF), .hex(0x4B8CFF)],
                                imageSize: CGSize(width: 58, height: 22),
                                cornerRadius: 11,
                                startPoint: CGPoint(x: 0, y: 0), endPoint: CGPoint(x: 1, y: 1), locations: [0, 1])
        btn.setBackgroundImage(backIamge, for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.stocktakingBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var operatorLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        return label
    }()

    private lazy var amountDetailView: StocktakingDetaillGoodsAmountView = {
        let view = StocktakingDetaillGoodsAmountView()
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

private extension StocktakingDetaillViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        contentView.mk.setBottomLine(color: .lineae, left: 12, right: 12)
        
        contentView.addSubview(coverView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(countLabel)
        contentView.addSubview(noLabel)
        contentView.addSubview(stockButton)
        contentView.addSubview(amountDetailView)
        contentView.addSubview(operatorLabel)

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
            make.right.equalTo(-12)
        }
        noLabel.snp.makeConstraints { make in
            make.left.equalTo(titleLabel.snp.left)
            make.top.equalTo(titleLabel.snp.bottom).offset(4)
        }
        stockButton.snp.makeConstraints { make in
            make.right.equalTo(-12)
            make.bottom.equalTo(-10)
            make.size.equalTo(CGSize(width: 58, height: 22))
        }
        
        amountDetailView.snp.makeConstraints { make in
            make.bottom.equalTo(coverView.snp.bottom)
            make.left.equalTo(coverView.snp.right).offset(10)
        }
        
        operatorLabel.snp.makeConstraints { make in
            make.right.equalTo(-12)
            make.bottom.equalTo(-14)
        }
    }
}
