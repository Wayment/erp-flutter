//
//  PairvVerticalLabel.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/10/28.
//

import UIKit
import MarkhorKit

public class PairvVerticalLabel: UIView {
    
    public var topText: String? {
        didSet {
            topLable.text = topText
        }
    }
    
    public var bottomText: String? {
        didSet {
            bottomLabel.text = bottomText
        }
    }
    
    public lazy var topLable: UILabel = {
        let label = UILabel()
        return label
    }()
    
    public lazy var bottomLabel: UILabel = {
        let label = UILabel()
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    public var vSpace: CGFloat = 4 {
        didSet {
            bottomLabel.snp.updateConstraints { make in
                make.top.equalTo(topLable.snp.bottom).offset(vSpace)
            }
            layoutIfNeeded()
        }
    }

    /// 样式一致的
    public static func label(topColor: UIColor, topFont: UIFont,
                             bottomColor: UIColor, bottomFont: UIFont,
                             topText: String? = nil, bottomText: String? = nil) -> PairvVerticalLabel {
        let view = PairvVerticalLabel()
        view.topLable.textColor = topColor
        view.topLable.font = topFont
        view.topLable.text = topText
        view.bottomLabel.textColor = bottomColor
        view.bottomLabel.font = bottomFont
        view.bottomLabel.text = bottomText
        return view
    }
    
}

private extension PairvVerticalLabel {
    func setupUI() {
        addSubview(topLable)
        addSubview(bottomLabel)
        
        topLable.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.centerX.equalToSuperview()
        }
        bottomLabel.snp.makeConstraints { make in
            make.top.equalTo(topLable.snp.bottom).offset(4)
            make.centerX.equalToSuperview()
        }
    }
}
