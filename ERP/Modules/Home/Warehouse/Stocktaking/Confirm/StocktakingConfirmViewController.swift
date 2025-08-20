//
//  StocktakingConfirmViewController.swift
//  ERP
//
//  Created by wyman on 2025/4/17.
//

import UIKit
import MarkhorKit

class StocktakingConfirmViewController: SheetViewController {
    
    // 正常盘点对象
    fileprivate var stocktakingDetail: StocktakingItemModel?
    
    // 扫码/搜索盘点
    fileprivate var goodsDetail: GoodsModel?
    fileprivate var stocktakingId: Int?
    
    var stocktakingSuccessBlock: ((_ itemModel: StocktakingItemModel?) -> ())?
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .semibold(16), textColor: .t11, text: "盘点")
        return label
    }()
    
    private lazy var coverImageView: GoodsSampleImageView = {
        let view = GoodsSampleImageView()
        if let stocktakingDetail {
            view.urlString = stocktakingDetail.productImage
        } else if let goodsDetail {
            view.urlString = goodsDetail.productImage
        }
        return view
    }()
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel(font: .regular(13), textColor: .t11, text: "货品数量")
        if let stocktakingDetail {
            label.text = stocktakingDetail.productName
        } else if let goodsDetail {
            label.text = goodsDetail.productName
        }
        label.numberOfLines = 2
        return label
    }()
    
    private lazy var countView: AmountOperationView = {
        let view = AmountOperationView()
        return view
    }()
    
    private lazy var textView: LimitTextView = {
        let view = LimitTextView()
        view.maxCount = 200
        view.placeholder = "请填写备注信息200字以内"
        view.layer.cornerRadius = 8
        view.backgroundColor = .hex(0xF9F9F9)
        view.contentInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        return view
    }()
    
    private lazy var cancleButton: ThemeGrayFillButton = {
        let btn = ThemeGrayFillButton(type: .custom)
        btn.setTitle("取消", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.customDismiss()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var confirmButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("确定", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    /// 正常盘点
    static func confirm(stocktakingDetail: StocktakingItemModel, successComplete: @escaping ((_ itemModel: StocktakingItemModel?) -> ())) {
        let vc = StocktakingConfirmViewController()
        vc.stocktakingDetail = stocktakingDetail
        vc.stocktakingSuccessBlock = successComplete
        vc.customShow(direction: .center)
    }
    
    ///  搜索盘点/扫码盘点
    static func outConfirm(goods: GoodsModel,
                           stocktakingId: Int,
                           successComplete: @escaping ((_ itemModel: StocktakingItemModel?) -> ())) {
        let vc = StocktakingConfirmViewController()
        vc.goodsDetail = goods
        vc.stocktakingId = stocktakingId
        vc.stocktakingSuccessBlock = successComplete
        vc.customShow(direction: .center)
    }

}

private extension StocktakingConfirmViewController {
    func setupUI() {
        contentView.layer.cornerRadius = 8
        contentView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.left.right.equalToSuperview().inset(35)
            make.height.equalTo(292)
        }
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(coverImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(countView)
        contentView.addSubview(textView)
        contentView.addSubview(cancleButton)
        contentView.addSubview(confirmButton)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.centerX.equalToSuperview()
        }

        coverImageView.snp.makeConstraints { make in
            make.top.equalTo(52)
            make.left.equalTo(16)
            make.width.height.equalTo(44)
        }
        nameLabel.snp.makeConstraints { make in
            make.left.equalTo(coverImageView.snp.right).offset(8)
            make.right.equalTo(countView.snp.left).offset(-8)
            make.centerY.equalTo(coverImageView)
        }
        
        countView.snp.makeConstraints { make in
            make.centerY.equalTo(coverImageView)
            make.right.equalTo(-16)
            make.size.equalTo(CGSize(width: 112, height: 32))
        }
        textView.snp.makeConstraints { make in
            make.top.equalTo(108)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(98)
        }
        
        cancleButton.snp.makeConstraints { make in
            make.left.equalTo(16)
            make.bottom.equalTo(-16)
            make.height.equalTo(42)
        }
        confirmButton.snp.makeConstraints { make in
            make.right.equalTo(-16)
            make.bottom.equalTo(-16)
            make.height.equalTo(cancleButton.snp.height)
            make.width.equalTo(cancleButton.snp.width)
            make.left.equalTo(cancleButton.snp.right).offset(12)
        }
    }

    func handleConfirm() {
        if let stocktakingDetailId = stocktakingDetail?.erpStocktakingDetailId, stocktakingDetailId > 0 {
            askStocktaking(stocktakingDetailId: stocktakingDetailId)
        } else if let goodsDetail, let stocktakingId {
            askStocktaking(goodsId: goodsDetail.erpProductId, stocktakingId: stocktakingId)
        }
    }
    
    func askStocktaking(stocktakingDetailId: Int) {
        let count = countView.count
        let remark = textView.text
        ToastManager.showLoading()
        APIStocktaking.stocktaking(stocktakingDetailId, pdNum: count, remark: remark).subscribe {[weak self] itemModel in
            ToastManager.showText("盘点成功")
            self?.stocktakingSuccessBlock?(itemModel)
            self?.customDismiss()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func askStocktaking(goodsId: Int, stocktakingId: Int) {
        let count = countView.count
        let remark = textView.text
        ToastManager.showLoading()
        APIStocktaking.searchStocktaking(goodsId,
                                         stocktakingId: stocktakingId,
                                         pdNum: count,
                                         remark: remark).subscribe {[weak self] _ in
            ToastManager.showText("盘点成功")
            self?.stocktakingSuccessBlock?(nil)
            self?.customDismiss()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }

}
