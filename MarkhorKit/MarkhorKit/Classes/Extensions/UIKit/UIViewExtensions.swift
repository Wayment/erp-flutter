//
//  UIViewExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/27.
//

import UIKit
import SnapKit

/// 属性
public extension MKWrapper where Base: UIView {
    var heightConstraint: NSLayoutConstraint? {
        return base.constraints.filter({ $0.firstAttribute == .height }).first
    }
}

/// method
public extension MKWrapper where Base: UIView {
    
    func setConstraintSize(_ size: CGSize) {
        base.snp.makeConstraints { make in
            make.size.equalTo(size)
        }
    }
    
    func addCircleCorener(cornerRadius: CGFloat) {
        addRoundedCorners(corners: [.allCorners], cornerRadius: cornerRadius, size: CGSize(width: cornerRadius*2, height: cornerRadius*2))
    }
    
    func addRoundedCorners(corners: UIRectCorner, cornerRadius: CGFloat, size: CGSize) {
        addRoundedCorners(corners: corners,
                          radii: CGSize(width: cornerRadius, height: cornerRadius),
                          rect: CGRect(origin: .zero, size: size))
    }

    func addRoundedCorners(corners: UIRectCorner, radii: CGSize, rect: CGRect) {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: radii)
        let shape = CAShapeLayer()
        shape.path = path.cgPath
        base.layer.mask = shape
    }

    func removeRoundedCorners() {
        base.layer.mask = nil
    }
    
    
    func addTapGesture(tapNumber: Int = 1, target: AnyObject, action: Selector) {
        let tap = UITapGestureRecognizer(target: target, action: action)
        tap.numberOfTapsRequired = tapNumber
        base.addGestureRecognizer(tap)
        base.isUserInteractionEnabled = true
    }

    func addTapGesture(tapNumber: Int = 1, action: ((UITapGestureRecognizer) -> Void)?) {
        let tap = BlockTap(tapCount: tapNumber, fingerCount: 1, action: action)
        base.addGestureRecognizer(tap)
        base.isUserInteractionEnabled = true
    }

    func exportImage() -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(base.bounds.size, false, 0)
        if let context = UIGraphicsGetCurrentContext() {
            base.layer.render(in: context)
        }
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return image
    }
    
    /// SwifterSwift: Take screenshot of view (if applicable).
    var screenshot: UIImage? {
        let size = base.layer.frame.size
        guard size != .zero else { return nil }
        return UIGraphicsImageRenderer(size: size).image { context in
            base.layer.render(in: context.cgContext)
        }
    }

    @discardableResult
    func setTopLine(color: UIColor, height: CGFloat = 1, left: CGFloat = 0, right: CGFloat = 0, top: CGFloat = 0) -> UIView {
        let lineView = UIView()
        lineView.backgroundColor = color
        base.addSubview(lineView)
        lineView.snp.makeConstraints { (make) in
            make.top.equalToSuperview().offset(top)
            make.left.equalToSuperview().offset(left)
            make.right.equalToSuperview().offset(-right)
            make.height.equalTo(height)
        }
        return lineView
    }
    
    @discardableResult
    func setLeftLine(color: UIColor, width: CGFloat = 1, top: CGFloat = 0, bottom: CGFloat = 0) -> UIView {
        let lineView = UIView()
        lineView.backgroundColor = color
        base.addSubview(lineView)
        lineView.snp.makeConstraints { (make) in
            make.left.equalToSuperview()
            make.top.equalToSuperview().offset(top)
            make.bottom.equalToSuperview().offset(-bottom)
            make.width.equalTo(width)
        }
        return lineView
    }
    
    @discardableResult
    func setRightLine(color: UIColor, width: CGFloat = 1, top: CGFloat = 0, bottom: CGFloat = 0) -> UIView {
        let lineView = UIView()
        lineView.backgroundColor = color
        base.addSubview(lineView)
        lineView.snp.makeConstraints { (make) in
            make.right.equalToSuperview()
            make.top.equalToSuperview().offset(top)
            make.bottom.equalToSuperview().offset(-bottom)
            make.width.equalTo(width)
        }
        return lineView
    }
    
    @discardableResult
    func setBottomLine(color: UIColor, height: CGFloat = 1, left: CGFloat = 0, right: CGFloat = 0, bottom: CGFloat = 0) -> UIView {
        let lineView = UIView()
        lineView.backgroundColor = color
        base.addSubview(lineView)
        lineView.snp.makeConstraints { (make) in
            make.bottom.equalToSuperview().offset(-bottom)
            make.left.equalToSuperview().offset(left)
            make.right.equalToSuperview().offset(-right)
            make.height.equalTo(height)
        }
        return lineView
    }
    
    /// 约束更改后刷新高度，重新设置Frame
    func reloadHeightFrame() {
        var reloadFrame = base.frame
        reloadFrame.size.height = ceil(base.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).height)
        base.frame = reloadFrame
    }
}

/// MARK: - Gesture Extensions
open class BlockTap: UITapGestureRecognizer {
    private var tapAction: ((UITapGestureRecognizer) -> Void)?

    public override init(target: Any?, action: Selector?) {
        super.init(target: target, action: action)
    }

    public convenience init (
        tapCount: Int = 1,
        fingerCount: Int = 1,
        action: ((UITapGestureRecognizer) -> Void)?) {
        self.init()
        self.numberOfTapsRequired = tapCount
        self.numberOfTouchesRequired = fingerCount

        self.tapAction = action
        self.addTarget(self, action: #selector(BlockTap.didTap(_:)))
    }

    @objc open func didTap (_ tap: UITapGestureRecognizer) {
        tapAction?(tap)
    }
}
