//
//  LimitTextView.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit


class LimitTextView: UITextView {
    
    var maxCount: Int = 0
    
    var textCountChangeBlock: ((_ count: Int) -> ())?
    var textCountChangeStringBlock: ((_ text: String) -> ())?

    var placeholder: String? {
        didSet {
            placeholderLabel.text = placeholder
        }
    }
    
    override var font: UIFont? {
        didSet {
            placeholderLabel.font = font
        }
    }
    
    lazy var placeholderLabel: UILabel = {
        let label = UILabel()
        label.textColor = .hex(0xCCCCCC)
        return label
    }()
    
    override init(frame: CGRect, textContainer: NSTextContainer?) {
        super.init(frame: frame, textContainer: textContainer)
        self.textContainer.lineFragmentPadding = 0
        textContainerInset = .zero
        addSubview(placeholderLabel)
        placeholderLabel.snp.makeConstraints { make in
            make.top.left.equalToSuperview()
        }
        font = .regular(14)
        textColor = .t11
        delegate = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override var text: String! {
        didSet {
            handleTextChange()
        }
    }
    
    
    func handleTextChange() {
        placeholderLabel.isHidden = text.count > 0
        textCountChangeBlock?(text.count)
        textCountChangeStringBlock?("\(text.count)/\(maxCount)")
        
        guard maxCount > 0 else { return }
        if text.count > maxCount {
            text = String(text.prefix(maxCount))
            textCountChangeBlock?(maxCount)
            textCountChangeStringBlock?("\(maxCount)/\(maxCount)")
        }
    }
}


extension LimitTextView: UITextViewDelegate {
    
    func textViewDidChange(_ textView: UITextView) {
        handleTextChange()
    }
}
