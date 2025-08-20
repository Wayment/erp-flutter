//
//  OrderLogViewCell.swift
//  ERP
//
//  Created by wyman on 2025/4/15.
//

import UIKit
import MarkhorKit


class OrderLogViewCell: UICollectionViewCell, Reusable {
    
    fileprivate static let stackItemHeight: CGFloat = 52

    var model: RemoteLogModel? {
        didSet {
            guard let model else { return }
            operateTypeLabel.text = "操作类型：\(model.operType.name)"
            moduleTypeLabel.text = "业务操作：\(model.businessName)"
            detailLabel.text = model.operMsg
            orderNoView.rightText = model.orderNumber
            
            let attr1 = NSAttributedString(string: "\(model.operName)", font: .regular(12), textColor: .t11)
            let attr2 = NSAttributedString(string: "在", font: .regular(12), textColor: .ta9)
            let attr3 = NSAttributedString(string: "\(model.operTime)", font: .regular(12), textColor: .t11)
            let attr4 = NSAttributedString(string: "操作", font: .regular(12), textColor: .ta9)
            operLabel.attributedText = attr1+attr2+attr3+attr4
        }
    }
    
    private lazy var operateTypeLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        return label
    }()
    
    private lazy var moduleTypeLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        return label
    }()
    
    private lazy var operLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t18)
        return label
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        view.mk.setTopLine(color: .lineae)
        return view
    }()
    
    private lazy var orderNoView: PairRepulsionLabel = {
        let view = PairRepulsionLabel.uniquePari(leftFont: .regular(14), leftColor: .t99, rightFont: .regular(14), rightColor: .t11)
        view.leftText = "订单编号"
        view.mk.setBottomLine(color: .lineae, left: 12, right: 12)
        return view
    }()
    
    private lazy var detailLabel: EdgeInsetLabel = {
        let label = EdgeInsetLabel(font: .regular(14), textColor: .t7f)
        label.textInsets = UIEdgeInsets(top: 12, left: 8, bottom: 12, right: 8)
        label.numberOfLines = 0
        label.backgroundColor = .lineae
        label.layer.cornerRadius = 6
        label.layer.masksToBounds = true
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    static func cellHeight(_ model: RemoteLogModel) -> CGFloat {
        let baseHeight: CGFloat = 46 + stackItemHeight*1 + 12 + 56 + 24
        let detailHeight = model.operMsg.textHeight(.regular(14), maxWidth: ScreenHelper.minLength-64)
        return baseHeight+detailHeight
    }
}

private extension OrderLogViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 6
        
        contentView.addSubview(operateTypeLabel)
        contentView.addSubview(moduleTypeLabel)
        contentView.addSubview(stackView)
        contentView.addSubview(detailLabel)
        contentView.addSubview(operLabel)

        operateTypeLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(12)
        }
        moduleTypeLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.right.equalTo(-12)
        }

        stackView.snp.makeConstraints { make in
            make.top.equalTo(46)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(Self.stackItemHeight)
        }
        
        detailLabel.snp.makeConstraints { make in
            make.top.equalTo(stackView.snp.bottom).offset(12)
            make.left.right.equalToSuperview().inset(12)
        }
        
        operLabel.snp.makeConstraints { make in
            make.left.equalTo(12)
            make.bottom.equalTo(-12)
        }
        
        stackView.addArrangedSubview(orderNoView)
        
        mk.setBottomLine(color: .lineae, bottom: 44)
    }
}

