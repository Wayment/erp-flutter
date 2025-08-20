//
//  CountLabel.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/15.
//

import UIKit

public class CountLabel: UIView {
    
    @objc public var maxShowCount: Int = 99
    
    @objc public var count: Int = 0 {
        didSet {
            if count < 0 {  // 负数只显示圆点
                countLabel.text = ""
            } else if count <= maxShowCount {
                countLabel.text = "\(count)"
            } else  {
                countLabel.text = "\(maxShowCount)+"
            }
            isHidden = count == 0
        }
    }
    
    private lazy var countLabel: UILabel = {
        let label = UILabel()
        label.textColor = .hex(0xFFFFFF)
        label.font = .regular(9)
        label.textAlignment = .center
        return label
    }()
    
    private let diameter: CGFloat

    @objc public init(diameter: CGFloat) {
        self.diameter = diameter
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension CountLabel {
    func setupUI() {
        isHidden = true
        backgroundColor = .hex(0xDB6646)
        layer.cornerRadius = diameter * 0.5
        addSubview(countLabel)
        countLabel.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 4, bottom: 0, right: 4))
            make.height.equalTo(diameter)
            make.width.greaterThanOrEqualTo(diameter-8)
        }
    }
}
