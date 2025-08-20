//
//  NSAttributedStringExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/1.
//

import Foundation

// MARK: - Methods
public extension NSAttributedString {
    
    /// SwifterSwift: Add a NSAttributedString to another NSAttributedString.
    ///
    /// - Parameters:
    ///   - lhs: NSAttributedString to add to.
    ///   - rhs: NSAttributedString to add.
    static func += (lhs: inout NSAttributedString, rhs: NSAttributedString) {
        let string = NSMutableAttributedString(attributedString: lhs)
        string.append(rhs)
        lhs = string
    }
    
    /// SwifterSwift: Add a NSAttributedString to another NSAttributedString and return a new NSAttributedString instance.
    ///
    /// - Parameters:
    ///   - lhs: NSAttributedString to add.
    ///   - rhs: NSAttributedString to add.
    /// - Returns: New instance with added NSAttributedString.
    static func + (lhs: NSAttributedString, rhs: NSAttributedString) -> NSAttributedString {
        let string = NSMutableAttributedString(attributedString: lhs)
        string.append(rhs)
        return NSAttributedString(attributedString: string)
    }

    func textSizeForLabel(maxWidth: CGFloat) -> CGSize {
        let defaultOptions: NSStringDrawingOptions = [.usesLineFragmentOrigin]
        let maxSize = CGSize(width: maxWidth, height: CGFloat.greatestFiniteMagnitude)
        let bounds = self.boundingRect(with: maxSize, options: defaultOptions, context: nil)
        return CGSize(width: ceil(bounds.width), height: ceil(bounds.height))
    }
    
}

//兼容
public extension NSAttributedString {
    
    static var defaultParagraphStyle: NSMutableParagraphStyle {
        let paragraph = NSMutableParagraphStyle()
        paragraph.lineBreakMode = .byTruncatingTail
        return paragraph
    }
    
    convenience init(string: String, font: UIFont?, textColor: UIColor?, paragraphStyle: NSParagraphStyle? = defaultParagraphStyle) {
        var attributes: [NSAttributedString.Key:Any] = [:]
        if let textColor_ = textColor {
            attributes[NSAttributedString.Key.foregroundColor] = textColor_
        }
        if let font_ = font {
            attributes[NSAttributedString.Key.font] = font_
        }
        if let paragraph = paragraphStyle {
            attributes[NSAttributedString.Key.paragraphStyle] = paragraph
        }
        self.init(string: string, attributes: attributes)
    }
    
    convenience init(string: String, font: UIFont?, textColor: UIColor?, lineSpacing: CGFloat) {
        var attributes: [NSAttributedString.Key:Any] = [:]
        if let textColor_ = textColor {
            attributes[NSAttributedString.Key.foregroundColor] = textColor_
        }
        if let font_ = font {
            attributes[NSAttributedString.Key.font] = font_
        }
        
        let paragraphStyle = NSAttributedString.defaultParagraphStyle
        paragraphStyle.lineSpacing = lineSpacing
        paragraphStyle.lineBreakMode = .byWordWrapping
        attributes[NSAttributedString.Key.paragraphStyle] = paragraphStyle
        self.init(string: string, attributes: attributes)
    }
    
    convenience init(image: UIImage?, size: CGSize) {
        let attachImage = NSTextAttachment()
        attachImage.image = image
        attachImage.bounds = CGRect(origin: .zero, size: size)
        self.init(attachment: attachImage)
    }
    
    convenience init(image: UIImage?, bounds: CGRect) {
        let attachImage = NSTextAttachment()
        attachImage.image = image
        attachImage.bounds = bounds
        self.init(attachment: attachImage)
    }
}

