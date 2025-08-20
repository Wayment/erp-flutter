//
//  GradientView.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/2.
//

import UIKit

public enum GradientAxis: Int {
    case horizontal = 0
    case vertical = 1
}

open class GradientView: UIView {
    
    open var gradientAxis: GradientAxis = .horizontal {
        didSet {
            switch gradientAxis {
            case .horizontal:
                gradientLayer.startPoint = CGPoint(x: 0, y: 0.5)
                gradientLayer.endPoint = CGPoint(x: 1, y: 0.5)
            case .vertical:
                gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
                gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)
            }
        }
    }
    
    open var gradientCcolors: [UIColor]? {
        didSet {
            gradientLayer.colors = gradientCcolors?.compactMap({ $0.cgColor })
        }
    }

    open var gradientLocations: [NSNumber]? {
        didSet {
            gradientLayer.locations = gradientLocations
        }
    }
    
    open lazy var gradientLayer: CAGradientLayer = {
        let layer = CAGradientLayer()
        return layer
    }()

    public override init(frame: CGRect) {
        super.init(frame: frame)
        _baseSetupUI()
    }
    
    required public init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    open override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.cornerRadius = layer.cornerRadius
        gradientLayer.frame = bounds
    }

}

private extension GradientView {
    func _baseSetupUI() {
        gradientAxis = .horizontal
        layer.insertSublayer(gradientLayer, at: 0)
    }
}
