//
//  GoodsDetailHeaderGoodsView.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit

class GoodsDetailHeaderGoodsView: UIView {
    
    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            coverView.urlString = model.productImage
            statusView.text = model.status.rawValue.erp.commonDataLabel(.business_product_status)
            statusView.isHidden = model.status != .putoff
            waitStatusView.isHidden = model.status != .wait
            titleLabel.text = model.productName
            detailLabel.text = "\(model.storeProductCode)"
            wareLabel.text = model.erpWarehouseName
            amountLabel.text = "x\(model.stock)"
        }
    }
    
    private lazy var coverView: GoodsSampleImageView = {
        let view = GoodsSampleImageView()
        return view
    }()
    
    private lazy var waitStatusView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "goods_list_status_wait"))
        return view
    }()
    
    private lazy var statusView: UILabel = {
        let label = UILabel(font: .medium(13), textColor: .white)
        label.textAlignment = .center
        label.backgroundColor = .hex(0x000000, alpha: 0.5)
        return label
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t00)
        label.numberOfLines = 3
        return label
    }()
    
    private lazy var detailLabel: UILabel = {
        let label = UILabel(font: .medium(12), textColor: .hex(0x00B89F))
        return label
    }()
    
    private lazy var copyButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "common_text_copy"), for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            UIPasteboard.general.string = self?.model?.storeProductCode
            ToastManager.showText("复制成功")
        }).disposed(by: rx.disposeBag)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        return btn
    }()
    
    private lazy var wareLabel: UILabel = {
        let label = UILabel(font: .regular(11), textColor: .t7f)
        return label
    }()
    
    private lazy var amountLabel: UILabel = {
        let label = UILabel(font: .regular(11), textColor: .ta9)
        return label
    }()
    
    private lazy var helpButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "detail_amout_help"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.showBubble()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var bubble: BTBubble = {
        let bel = BTBubble()
        bel.font = .regular(11)
        bel.textColor = .t7f
        bel.fillColor = .lineae
        return bel
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsDetailHeaderGoodsView {
    func setupUI() {
        backgroundColor = .white
        
        addSubview(coverView)
        coverView.addSubview(statusView)
        coverView.addSubview(waitStatusView)
        addSubview(titleLabel)
        addSubview(detailLabel)
        addSubview(copyButton)
        addSubview(wareLabel)
        addSubview(amountLabel)
        addSubview(helpButton)

        coverView.snp.makeConstraints { make in
            make.top.equalTo(14)
            make.left.equalTo(16)
            make.width.height.equalTo(77)
        }
        statusView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(24)
        }
        waitStatusView.snp.makeConstraints { make in
            make.top.left.equalToSuperview()
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(14)
            make.left.equalTo(coverView.snp.right).offset(14)
            make.right.equalTo(-36)
        }
        detailLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(4)
            make.left.equalTo(titleLabel.snp.left)
        }
        copyButton.snp.makeConstraints { make in
            make.centerY.equalTo(detailLabel)
            make.left.equalTo(detailLabel.snp.right).offset(4)
        }
        wareLabel.snp.makeConstraints { make in
            make.top.equalTo(detailLabel.snp.bottom).offset(4)
            make.left.equalTo(titleLabel.snp.left)
            make.right.equalTo(titleLabel.snp.right)
        }
        amountLabel.snp.makeConstraints { make in
            make.bottom.equalTo(titleLabel.snp.bottom).offset(-1)
            make.right.equalTo(-26)
        }
        helpButton.snp.makeConstraints { make in
            make.bottom.equalTo(titleLabel.snp.bottom).offset(-4)
            make.right.equalTo(-12)
            make.width.height.equalTo(10)
        }
    }
    
    func showBubble() {
        guard let model else { return }
        let text = "库存数量: \(model.stock)\n可售数量: \(model.sellableStock)\n锁定数量: \(model.blockedStock)"
        self.bubble.show(text: text, from: self.helpButton)
    }
    
}
