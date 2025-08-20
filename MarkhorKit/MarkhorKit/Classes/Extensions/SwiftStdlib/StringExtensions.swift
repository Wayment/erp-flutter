//
//  StringExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import UIKit
import SwiftyJSON
import CryptoKit

public extension String {

    var toUrl: URL? {
        return URL(string: self.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? self)
    }
    
    /// 判断是否为空字符串（包括只有空格/换行）
    var isBlank: Bool {
        return trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    /// 编码地址
    var toEncodeUrl: URL? {
        let decodeStr = urlDecoded()
        let encodeStr = decodeStr.urlEncoded()
        return URL(string: encodeStr)
    }

    var toFileUrl: URL {
        return URL(fileURLWithPath: self)
    }

    var isFileDirectoryExists: Bool {
        let directoryPath = (self as NSString).deletingLastPathComponent
        return (FileManager.default.fileExists(atPath: directoryPath))
    }

    func urlEncoded() -> String {
        var charSet = CharacterSet.urlQueryAllowed
        charSet.insert("#")
        let encodeStr = self.addingPercentEncoding(withAllowedCharacters: charSet) ?? ""
        return encodeStr
    }

    func urlDecoded() -> String {
        return removingPercentEncoding ?? ""
    }

    var md5: String {
        guard let data = data(using: .utf8) else {
            return self
        }
        let hash = Insecure.MD5.hash(data: data)
        return hash.map({ String(format: "%02hhx", $0) }).joined()
    }
    
    // 手机号格式判断
    func isPhoneValid() -> Bool {
        let phone = self.replacingOccurrences(of: " ", with: "", options: .literal, range: nil)
        let regex = "1[0-9]{10}"
        let predicate = NSPredicate.init(format: "SELF MATCHES %@", regex)
        return predicate.evaluate(with: phone)
    }
    
    /// 拼音
    var pinyin: String {
        let mutableString = NSMutableString(string: self)
        CFStringTransform(mutableString, nil, kCFStringTransformToLatin, false)
        CFStringTransform(mutableString, nil, kCFStringTransformStripDiacritics, false)
        let string = String(mutableString)
        return string.replacingOccurrences(of: " ", with: "")
    }

    // 是否包含中文
    func isIncludeChinese() -> Bool {
        return self.contains(where: {"\u{4E00}" <= $0  && $0 <= "\u{9FA5}"})
    }

    // 第一个字符是否中文
    func isFirstWordChinese() -> Bool {
        if let ch = self.first {
            if ("\u{4E00}" <= ch && ch <= "\u{9FA5}") {
                return true
            }
        }
        return false
    }
    
    // 第一个字符是否字母
    func isFirstEnglishLetter() -> Bool {
        guard let ch = self.first else { return false }
        return (ch > "a" && ch < "z") || (ch > "A" && ch < "Z")
    }
    
    // 是否全部为中文
    func isFullWordChinese() -> Bool {
        let match: String = "(^[\\u4e00-\\u9fa5]+$)"
        let predicate = NSPredicate(format: "SELF matches %@", match)
        return predicate.evaluate(with: self)
    }
    
    func isNewerVersion(than aVersionStrng: String) -> Bool {
        return compare(aVersionStrng, options: .numeric) == .orderedDescending
    }
    
    func textWidth(_ font: UIFont) -> CGFloat {
        return textSize(font, maxWidth: CGFloat.greatestFiniteMagnitude).width
    }

    func textSize(_ font: UIFont, maxWidth: CGFloat) -> CGSize {
        return textSize(font, CGSize(width: maxWidth, height: CGFloat.greatestFiniteMagnitude), 0)
    }
    
    func textHeight(_ font: UIFont, maxWidth: CGFloat) -> CGFloat {
        return textSize(font, maxWidth: maxWidth).height
    }
    
    /**
     *  字符串 size计算
     */
    func textSize(_ font: UIFont, _ maxSize: CGSize, _ lineMargin: CGFloat) -> CGSize {
        let options = NSStringDrawingOptions.usesLineFragmentOrigin
        let paragraphStyle: NSMutableParagraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = lineMargin
        var attributes: [NSAttributedString.Key: Any] = [:]
        attributes[NSAttributedString.Key.font] = font
        attributes[NSAttributedString.Key.paragraphStyle] = paragraphStyle
        let textBouds = self.boundingRect(with: maxSize,
                                          options: options,
                                          attributes: attributes,
                                          context: nil)
        return CGSize(width: ceil(textBouds.width), height: ceil(textBouds.height))

    }

    static func radomKey() -> String {
        let UUIDRef = CFUUIDCreate(kCFAllocatorDefault)
        let UUIDStringRef = CFUUIDCreateString(kCFAllocatorDefault, UUIDRef)
        let UUIDString = CFBridgingRetain(UUIDStringRef) as? NSString ?? "random"
        let time = CFAbsoluteTimeGetCurrent()
        let nsString = String(format: "%@%f", UUIDString, time).md5
        return nsString as String
    }

    // 生产二维码
    func createQRImage() -> UIImage {
        let colorFilter = CIFilter(name: "CIQRCodeGenerator")!
        colorFilter.setDefaults()
        let stringData = self.data(using: String.Encoding.utf8, allowLossyConversion: false)
        colorFilter.setValue(stringData, forKey: "inputMessage")
        let codeImage = UIImage(ciImage: (colorFilter.outputImage!.transformed(by: CGAffineTransform(scaleX: 5, y: 5))))
        return codeImage
    }
    
    //
    func htmlStringToAttributedString() -> NSAttributedString? {
        guard let data = self.data(using: String.Encoding.unicode, allowLossyConversion: true) else {
            return nil
        }
        guard let attstr = try? NSAttributedString(data: data,
                                                   options: [NSAttributedString.DocumentReadingOptionKey.documentType: NSAttributedString.DocumentType.html], documentAttributes: nil) else {
            return nil
        }
        return attstr
    }
    
    func toJson() -> JSON? {
        guard let data = self.data(using: .utf8)  else { return nil }
        return JSON(data)
    }
    
    

}


