//
//  UIStackViewExtensions.swift
//  MarkhorKit
//
//  Created by wyman on 2024/10/30.
//

import Foundation

public extension UIStackView {
   
    /// 自动充满
    public static func HFillStack(spacing: CGFloat = 0) -> UIStackView {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.alignment = .fill
        stackView.spacing = spacing
        return stackView
    }
    
    public static func VFillStack(spacing: CGFloat = 0) -> UIStackView {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.alignment = .fill
        stackView.spacing = spacing
        return stackView
    }
    
    /// 自定义大小
    public static func HFreeStack(aligment: UIStackView.Alignment, spacing: CGFloat = 0) -> UIStackView {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.alignment = aligment
        stackView.spacing = spacing
        return stackView
    }
    
    public static func VFreeFillStack(aligment: UIStackView.Alignment, spacing: CGFloat = 0) -> UIStackView {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fill
        stackView.alignment = aligment
        stackView.spacing = spacing
        return stackView
    }
    
}
