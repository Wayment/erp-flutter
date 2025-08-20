//
//  PairAttractionLabel.swift
//  MarkhorKit
//
//  Created by wyman on 2024/10/11.
//
// 相吸的label

import UIKit
import MarkhorKit

public class PairAttractionLabel: UIView {
    
    public  var leftText: String? {
        didSet {
            leftLabel.text = leftText
        }
    }
    
    public var rightText: String? {
        didSet {
            rightLabel.text = rightText
        }
    }
    
    public var leftAttributedText: NSAttributedString? {
        didSet {
            leftLabel.attributedText = leftAttributedText
        }
    }
    
    public var rightAttributedText: NSAttributedString? {
        didSet {
            rightLabel.attributedText = rightAttributedText
        }
    }
    
    public lazy var leftLabel: UILabel = {
        let label = UILabel()
        return label
    }()
    
    public lazy var rightLabel: UILabel = {
        let label = UILabel()
        return label
    }()
    
    public var rightMaxLength: CGFloat = ScreenHelper.minLength {
        didSet {
            rightLabel.snp.makeConstraints { make in
                make.width.lessThanOrEqualTo(rightMaxLength)
            }
            layoutIfNeeded()
        }
    }
    
    public var textSpace: CGFloat = 0 {
        didSet {
            rightLabel.snp.updateConstraints { make in
                make.left.equalTo(leftLabel.snp.right).offset(textSpace)
            }
            layoutIfNeeded()
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(leftLabel)
        addSubview(rightLabel)
        leftLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalToSuperview()
        }
        rightLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(leftLabel.snp.right)
            make.width.lessThanOrEqualTo(rightMaxLength)
        }
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    /// 样式一致的
    public static func samePari(font: UIFont, textColor: UIColor, leftText: String? = nil, rightText: String? = nil) -> PairAttractionLabel {
        let view = PairAttractionLabel()
        view.leftLabel.text = leftText
        view.leftLabel.font = font
        view.leftLabel.textColor = textColor
        view.rightLabel.text = rightText
        view.rightLabel.font = font
        view.rightLabel.textColor = textColor
        return view
    }
    
    /// 样式不一致的
    public static func uniquePari(leftFont: UIFont, leftColor: UIColor, rightFont: UIFont, rightColor: UIColor, leftText: String? = nil, rightText: String? = nil) -> PairAttractionLabel {
        let view = PairAttractionLabel()
        view.leftLabel.font = leftFont
        view.leftLabel.textColor = leftColor
        view.rightLabel.font = rightFont
        view.rightLabel.textColor = rightColor
        return view
    }
    
}
