//
//  WarehouseViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit


class WarehouseViewCell: UICollectionViewCell, Reusable {

    var model: WarehouseModel? {
        didSet {
            guard let model else { return }
            let firstChar = model.warehouseName.prefix(1)
            avatarView.text = "\(firstChar)"
            avatarView.backgroundColor = .hexString(model.color)
            titleLabel.text = model.warehouseName
            let createText = "\(model.createTime) \(model.createBy)创建"
            let limitText: String = CommonDataManager.shared.getDictTypeValue(type: .bus_warehouse_dept)["\(model.warehousePermission)"]?.dictLabel ?? ""
            introLabel.text = "\(createText) \(limitText)"
            
            /// 详细富文本
            let attr1 = NSAttributedString(string: "库存", font: .regular(12), textColor: .t11)
            let attr2 = NSAttributedString(string: "\(model.stockNum)", font: .regular(12), textColor: .theme)
            let attr3 = NSAttributedString(string: " 本月入库", font: .regular(12), textColor: .t11)
            let attr4 = NSAttributedString(string: "\(model.inputNum)", font: .regular(12), textColor: .theme)
            let attr5 = NSAttributedString(string: " 总成本", font: .regular(12), textColor: .t11)
            let attr6 = NSAttributedString(string: "\(model.costPrice.dollorString())", font: .regular(12), textColor: .theme)
            let attr7 = NSAttributedString(string: "元", font: .regular(12), textColor: .t11)
            detailLabel.attributedText = attr1+attr2+attr3+attr4+attr5+attr6+attr7
        }
    }

    var moveBlock: (() -> ())?
    var deleteBlock: (() -> ())?
    var editBlock: (() -> ())?

    private lazy var avatarView: UILabel = {
        let label = UILabel(font: .semibold(18), textColor: .white)
        label.layer.cornerRadius = 6
        label.textAlignment = .center
        label.layer.masksToBounds = true
        return label
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t00)
        return label
    }()
    
    private lazy var detailLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t11)
        return label
    }()
    
    private lazy var introLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .ta9)
        return label
    }()
    
    private lazy var brokenView: BrokenLineView = {
        let view = BrokenLineView(size: CGSizeMake(ScreenHelper.minLength-32-18, 1), color: .td4)
        return view
    }()
    
    private lazy var toolsStackView: UIStackView = {
        let view = UIStackView.HFreeFillStack()
        return view
    }()
    
    private lazy var moveButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("移库", for: .normal)
        btn.setTitleColor(.t00, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "warehouse_tool_move"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.moveBlock?()
        }).disposed(by: rx.disposeBag)
        btn.mk.setConstraintSize(CGSize(width: 64, height: 44))
        btn.isHidden = !UserManager.shared.permission.move.list
        return btn
    }()
    private lazy var deleteButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("删除", for: .normal)
        btn.setTitleColor(.t00, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "warehouse_tool_delete"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.deleteBlock?()
        }).disposed(by: rx.disposeBag)
        btn.mk.setConstraintSize(CGSize(width: 64, height: 44))
        btn.isHidden = !UserManager.shared.permission.warehouse.remove
        return btn
    }()
    private lazy var editButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("编辑", for: .normal)
        btn.setTitleColor(.t00, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "warehouse_tool_edit"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.editBlock?()
        }).disposed(by: rx.disposeBag)
        btn.mk.setConstraintSize(CGSize(width: 64, height: 44))
        btn.isHidden = !UserManager.shared.permission.warehouse.edit
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension WarehouseViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 8
        
        contentView.addSubview(avatarView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(detailLabel)
        contentView.addSubview(introLabel)
        contentView.addSubview(brokenView)
        contentView.addSubview(toolsStackView)
        avatarView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(12)
            make.width.height.equalTo(34)
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(9)
            make.left.equalTo(60)
        }
        detailLabel.snp.makeConstraints { make in
            make.top.equalTo(32)
            make.left.equalTo(60)
        }
        introLabel.snp.makeConstraints { make in
            make.top.equalTo(51)
            make.left.equalTo(60)
        }
        brokenView.snp.makeConstraints { make in
            make.top.equalTo(80)
            make.left.equalTo(12)
            make.right.equalTo(-6)
            make.height.equalTo(1)
        }
        toolsStackView.snp.makeConstraints { make in
            make.bottom.equalToSuperview()
            make.right.equalTo(-10)
            make.height.equalTo(44)
        }
        toolsStackView.addArrangedSubview(moveButton)
        toolsStackView.addArrangedSubview(deleteButton)
        toolsStackView.addArrangedSubview(editButton)
    }
}
