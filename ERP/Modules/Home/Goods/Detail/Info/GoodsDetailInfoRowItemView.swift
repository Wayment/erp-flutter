//
//  GoodsDetailInfoRowItemView.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit

class GoodsDetailInfoRowItemView: UIView {
    
    var leftText: String? {
        didSet {
            leftLabel.text = leftText
        }
    }
    
    var rightText: String? {
        didSet {
            if let rightText, !rightText.isEmpty {
                rightLabel.text = rightText
            } else {
                rightLabel.text = "-"
            }
        }
    }
    
    var isRequired: Bool = false {
        didSet {
            requireTagView.isHidden = !isRequired
        }
    }
    
    lazy var leftLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    lazy var rightLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    private lazy var requireTagView: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .mainRed, text: "*")
        label.isHidden = true
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsDetailInfoRowItemView {
    func setupUI() {
        addSubview(leftLabel)
        addSubview(rightLabel)
        addSubview(requireTagView)
        
        leftLabel.snp.makeConstraints { make in
            make.left.equalTo(16)
            make.centerY.equalToSuperview()
        }
        rightLabel.snp.makeConstraints { make in
            make.right.equalTo(-16)
            make.centerY.equalToSuperview()
            make.width.lessThanOrEqualTo(ScreenHelper.minLength*0.6)
        }
        requireTagView.snp.makeConstraints { make in
            make.left.equalTo(leftLabel.snp.right)
            make.centerY.equalToSuperview()
        }
        mk.setBottomLine(color: .lineae, left: 12, right: 12)
    }
}
