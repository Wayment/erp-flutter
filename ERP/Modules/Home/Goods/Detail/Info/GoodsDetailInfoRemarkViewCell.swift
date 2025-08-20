//
//  GoodsDetailInfoRemarkViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit


class GoodsDetailInfoRemarkViewCell: UICollectionViewCell, Reusable {

    var model: GoodsModel? {
        didSet {
            if let remark = model?.remark, remark.count > 0 {
                textView.text = remark
            } else {
                textView.text = "-"
            }
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18, text: "订单备注")
        return label
    }()
    
    private lazy var textView: UITextView = {
        let view = UITextView()
        view.font = .regular(14)
        view.textColor = .t11
        view.isEditable = false
        view.textContainerInset = .zero
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    static func cellHeight(_ model: GoodsModel?) -> CGFloat {
        var cellHeight: CGFloat = 44+12+12
        if let model {
            let textHeight = model.remark.textHeight(.medium(16), maxWidth: ScreenHelper.minLength-24)
            cellHeight += textHeight
        }
        return cellHeight
    }
}

private extension GoodsDetailInfoRemarkViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(textView)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(11)
            make.left.equalTo(20)
        }
        textView.snp.makeConstraints { make in
            make.top.equalTo(44+12)
            make.left.right.equalToSuperview().inset(12)
            make.bottom.equalTo(-12)
        }
        contentView.mk.setTopLine(color: .lineae, top: 44)
    }
}
