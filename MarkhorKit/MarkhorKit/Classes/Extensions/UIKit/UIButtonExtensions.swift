//
//  UIButtonExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/27.
//

import UIKit

// 修改button的图片位置
public enum ButtonEdgeInsetsStyle {
    case imageTop
    case imageLeft
    case imageBottom
    case imageRight
}

public extension MKWrapper where Base: UIButton {
    func layoutButton(edgeInsetsStyle: ButtonEdgeInsetsStyle, space: CGFloat) {
        base.titleLabel?.lineBreakMode = .byCharWrapping
        base.titleLabel?.numberOfLines = 1
        // 1. 得到imageView和titleLabel的宽、高
        let imageWith = base.imageView?.intrinsicContentSize.width ?? 0
        let imageHeight = base.imageView?.intrinsicContentSize.width ?? 0

        let labelWidth = base.titleLabel?.intrinsicContentSize.width ?? 0
        let labelHeight = base.titleLabel?.intrinsicContentSize.height ?? 0

        // 2. 声明全局的imageEdgeInsets和labelEdgeInsets
        var imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        var labelEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)

        let space = space/2.0
        // 3. 根据style和space得到imageEdgeInsets和labelEdgeInsets的值
        switch edgeInsetsStyle {
        case .imageTop:
            imageEdgeInsets = UIEdgeInsets(top: -labelHeight-space, left: 0, bottom: 0, right: -labelWidth)
            labelEdgeInsets = UIEdgeInsets(top: 0, left: -imageWith, bottom: -imageHeight-space, right: 0)
        case .imageLeft:
            imageEdgeInsets = UIEdgeInsets(top: 0, left: -space, bottom: 0, right: space)
            labelEdgeInsets = UIEdgeInsets(top: 0, left: space, bottom: 0, right: -space)
        case .imageBottom:
            imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: -labelHeight-space, right: -labelWidth)
            labelEdgeInsets = UIEdgeInsets(top: -imageHeight-space, left: -imageWith, bottom: 0, right: 0)
        case .imageRight:
            imageEdgeInsets = UIEdgeInsets(top: 0, left: labelWidth+space, bottom: 0, right: -labelWidth-space)
            labelEdgeInsets = UIEdgeInsets(top: 0, left: -imageWith-space, bottom: 0, right: imageWith+space)
        }

        base.titleEdgeInsets = labelEdgeInsets
        base.imageEdgeInsets = imageEdgeInsets
    }
}
