//
//  UIImageExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/26.
//

import UIKit

// MARK: - Methods

public extension UIImage {
    /** color 转为 Image
     * color : 颜色
     * size : 尺寸
     * cornerRadius : 圆角
     */
    convenience init?(color: UIColor, size: CGSize = CGSize(width: 1, height: 1), cornerRadius: CGFloat = 0) {
        let rect = CGRect(origin: .zero, size: size)
        UIGraphicsBeginImageContextWithOptions(rect.size, false, 0.0)
        let currentContext = UIGraphicsGetCurrentContext()
        color.setFill()
        let path = UIBezierPath.init(roundedRect: rect, cornerRadius: cornerRadius)
        currentContext?.addPath(path.cgPath)
        currentContext?.fillPath()
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        guard let cgImage = image?.cgImage, let imageOrientation = image?.imageOrientation else { return nil }
        self.init(cgImage: cgImage, scale: UIScreen.main.scale, orientation: imageOrientation)
    }

    /// 创建一个渐变的图片
    convenience init?(gradientColors: [UIColor], imageSize: CGSize, cornerRadius: CGFloat = 0, startPoint: CGPoint = CGPoint.init(x: 0, y: 0), endPoint: CGPoint = CGPoint.init(x: 0, y: 1), locations: [CGFloat] = [0, 1]) {

        UIGraphicsBeginImageContextWithOptions(imageSize, false, 0.0)
        defer {
            UIGraphicsEndImageContext()
        }

        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        guard let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                                        colors: gradientColors.map({ $0.cgColor }) as CFArray,
                                        locations: locations) else { return nil}

        let rect = CGRect(origin: .zero, size: imageSize)
        let path = UIBezierPath.init(roundedRect: rect, cornerRadius: cornerRadius)
        context.addPath(path.cgPath)
        context.clip()

        let imageStartPoint = CGPoint.init(x: imageSize.width * startPoint.x, y: imageSize.height * startPoint.y)
        let imageEndPoint = CGPoint.init(x: imageSize.width * endPoint.x, y: imageSize.height * endPoint.y)
        context.drawLinearGradient(gradient,
                                   start: imageStartPoint,
                                   end: imageEndPoint,
                                   options: [])
        guard let cgImage = UIGraphicsGetImageFromCurrentImageContext()?.cgImage else { return nil }
        self.init(cgImage: cgImage)
    }

}


public extension MKWrapper where Base: UIImage {
    

}
