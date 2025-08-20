//
//  WarehouseMoveConfirmHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit

class WarehouseMoveConfirmHeaderView: UICollectionReusableView, Reusable {
    
    var addGoodsBlock: (() -> ())?
    var qrAddGoodsBlock: (() -> ())?
    var listAddGoodsBlock: (() -> ())?

    var selectedDate: Date = Date() {
        didSet {
            timeItemView.textField.text = selectedDate.customDateFormat("yyyy-MM-dd HH:mm")
        }
    }
    var selectedWarehouse: WarehouseModel? {
        didSet {
            warehouseItemView.textField.text = selectedWarehouse?.warehouseName ?? "请选择"
        }
    }
    
    var totalCount: Int = 0 {
        didSet {
            goodsCountLabel.text = "选中货品(\(totalCount))"
        }
    }
    
    private lazy var timeItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.textField.isUserInteractionEnabled = false
        view.titleLabel.text = "移库时间"
        view.textField.text = selectedDate.customDateFormat("yyyy-MM-dd HH:mm")
        return view
    }()
    
    private lazy var warehouseItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "移入仓库"
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectWarehouse()
        }
        view.selectBlock = {[weak self] in
            self?.handleSelectWarehouse()
        }
        return view
    }()
    
    private lazy var itemStackView: UIStackView = {
        let view = UIStackView.VFillStack()
        view.backgroundColor = .white
        view.mk.setTopLine(color: .lineae)
        return view
    }()
    
    private lazy var textBackView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private lazy var textTitleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18, text: "备注信息")
        return label
    }()
    
    private lazy var textCountLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .tcc, text: "0/\(textView.maxCount)")
        return label
    }()
    
    private lazy var textView: LimitTextView = {
        let view = LimitTextView()
        view.font = .regular(14)
        view.textColor = .t18
        view.placeholder = "请填写备注信息200字以内"
        view.maxCount = 200
        view.textCountChangeStringBlock = {[weak self] countStr in
            self?.textCountLabel.text = countStr
        }
        return view
    }()
    
    private lazy var tipLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .tcc)
        label.text = "如果清单中的商品，它的源仓库/目标仓库相同，移库操作将忽略这些商品"
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var goodsCountLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18)
        label.text = "选中货品(0)"
        return label
    }()
    
    private lazy var btnStackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 8)
        return view
    }()
    
    private lazy var addMoreButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("添加货品", for: .normal)
        btn.setTitleColor(.theme, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "warehouse_move_addmore"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 3)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.addGoodsBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var qrAddButton: ThemeBorderButton = {
        let btn = ThemeBorderButton(type: .custom)
        btn.setTitle("扫码添加", for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.qrAddGoodsBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var listAddButton: ThemeBorderButton = {
        let btn = ThemeBorderButton(type: .custom)
        btn.setTitle("列表添加", for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.listAddGoodsBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension WarehouseMoveConfirmHeaderView {
    func setupUI() {
        addSubview(itemStackView)
        addSubview(textBackView)
        addSubview(tipLabel)
        addSubview(goodsCountLabel)
        addSubview(btnStackView)
        itemStackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(52*2)
        }
        textBackView.snp.makeConstraints { make in
            make.top.equalTo(itemStackView.snp.bottom).offset(10)
            make.left.right.equalToSuperview()
            make.height.equalTo(146)
        }
        tipLabel.snp.makeConstraints { make in
            make.top.equalTo(textBackView.snp.bottom).offset(10)
            make.left.right.equalToSuperview().inset(12)
        }
        goodsCountLabel.snp.makeConstraints { make in
            make.left.equalTo(12)
            make.bottom.equalTo(-10)
        }
        btnStackView.snp.makeConstraints { make in
            make.right.equalTo(-12)
            make.width.equalTo(72*2+8)
            make.height.equalTo(24)
            make.centerY.equalTo(goodsCountLabel)
        }
        
        itemStackView.addArrangedSubview(timeItemView)
        itemStackView.addArrangedSubview(warehouseItemView)
        
        btnStackView.addArrangedSubview(qrAddButton)
        btnStackView.addArrangedSubview(listAddButton)

        textBackView.addSubview(textTitleLabel)
        textBackView.addSubview(textCountLabel)
        textBackView.addSubview(textView)
        textTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(12)
        }
        textCountLabel.snp.makeConstraints { make in
            make.centerY.equalTo(textTitleLabel).offset(8)
            make.right.equalTo(-16)
        }
        textView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 46, left: 12, bottom: 12, right: 12))
        }
    }
    
    func handleSelectWarehouse() {
        SceneManager.singleChoiceWarehouse {[weak self] model in
            self?.selectedWarehouse = model
        }
    }
}
