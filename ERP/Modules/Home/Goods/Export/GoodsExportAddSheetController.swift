//
//  GoodsExportAddSheetController.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class GoodsExportAddSheetController: TitleSheetViewController {
    
    var confirmAddFromScanBlock: ((_ isScan: Bool) -> ())?
    
    private lazy var centerCloseButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "comment_sheet_close"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.customDismiss()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack()
        return view
    }()
    
    private lazy var scanItemView: GoodsAddItemView = {
        let view = GoodsAddItemView()
        view.iconView.image = UIImage(named: "goods_add_type_scan")
        view.titleLabel.text = "快捷扫码"
        view.tipLabel.text = "扫描信息卡添加"
        view.quickTagView.isHidden = false
        view.mk.addTapGesture {[weak self] _ in
            self?.confirmAddFromScanBlock?(true)
            self?.customDismiss()
        }
        return view
    }()
    
    private lazy var searchItemView: GoodsAddItemView = {
        let view = GoodsAddItemView()
        view.iconView.image = UIImage(named: "goods_add_type_search")
        view.titleLabel.text = "商品列表"
        view.tipLabel.text = "商品列表添加"
        view.mk.addTapGesture {[weak self] _ in
            self?.confirmAddFromScanBlock?(false)
            self?.customDismiss()
        }
        return view
    }()
    

    override func viewDidLoad() {
        contentHeight = 240+ScreenHelper.safeBottomMargin
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

}

private extension GoodsExportAddSheetController {
    func setupUI() {
        titleLabel.text = "添加商品"
        closeButton.isHidden = true
        
        contentView.addSubview(stackView)
        contentView.addSubview(centerCloseButton)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(55)
            make.left.right.equalToSuperview()
            make.height.equalTo(120)
        }
        centerCloseButton.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(-ScreenHelper.safeBottomMargin-22)
        }
        
        stackView.addArrangedSubview(scanItemView)
        stackView.addArrangedSubview(searchItemView)
    }

    func setupBind() {
    
    }
}



fileprivate class GoodsAddItemView: UIView {
    
    lazy var iconView: UIImageView = {
        let view = UIImageView()
        return view
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    lazy var tipLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .ta9)
        return label
    }()
    
    lazy var quickTagView: UILabel = {
        let label = UILabel(font: .semibold(8), textColor: .white, text: "便捷")
        label.textAlignment = .center
        label.backgroundColor = .hex(0x5E5E5E)
        label.layer.cornerRadius = 6.5
        label.layer.borderWidth = 1
        label.layer.borderColor = UIColor.white.cgColor
        label.layer.masksToBounds = true
        label.isHidden = true
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupUI() {
        addSubview(iconView)
        addSubview(titleLabel)
        addSubview(tipLabel)
        
        iconView.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.centerX.equalToSuperview()
            make.width.height.equalTo(60)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(iconView.snp.bottom).offset(15)
        }
        tipLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(titleLabel.snp.bottom).offset(3)
        }
        
        iconView.addSubview(quickTagView)
        quickTagView.snp.makeConstraints { make in
            make.top.equalTo(iconView.snp.top).offset(3)
            make.right.equalTo(iconView.snp.right).offset(12)
            make.size.equalTo(CGSize(width: 28, height: 13))
        }
    }
}

