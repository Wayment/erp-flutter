//
//  ImageLabelView.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/11.
//

import UIKit

public class ImageLabelView: UIView {
    
    public enum ImagePosition: Int {
        case top
        case left
        case bottom
        case right
    }
    
    public var image: UIImage? {
        didSet {
            imageView.image = image
        }
    }
    public var selectedImage: UIImage?
    
    public var text: String? {
        didSet {
            textLabel.text = text
        }
    }
    public var selectedText: String?

    public var isSelected: Bool = false {
        didSet {
            if isSelected {
                if let _selectedImage = selectedImage {
                    imageView.image = _selectedImage
                }
                if let _selectedText = selectedText {
                    textLabel.text = _selectedText
                }
            } else {
                imageView.image = image
                textLabel.text = text
            }
                
        }
    }
    
    private var imagePosition: ImagePosition
    private var margin: CGFloat = 0
    
    public lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    public lazy var textLabel: UILabel = {
        let label = UILabel()
        label.textColor = .hex(0xC6C6C6)
        label.font = .regular(11)
        return label
    }()
    
    public init(imagePosition: ImagePosition, margin: CGFloat = 2) {
        self.margin = margin
        self.imagePosition = imagePosition
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    

}

private extension ImageLabelView {
    func setupUI() {
        addSubview(imageView)
        addSubview(textLabel)
        
        switch imagePosition {
        case .top:
            imageView.snp.makeConstraints { make in
                make.top.equalToSuperview()
                make.centerX.equalToSuperview()
            }
            textLabel.snp.makeConstraints { make in
                make.centerX.equalToSuperview()
                make.top.equalTo(imageView.snp.bottom).offset(margin)
                make.bottom.equalToSuperview()
            }

        case .left:
            imageView.snp.makeConstraints { make in
                make.centerY.equalToSuperview()
                make.left.equalToSuperview()
            }
            textLabel.snp.makeConstraints { make in
                make.centerY.equalToSuperview()
                make.left.equalTo(imageView.snp.right).offset(margin)
                make.right.equalToSuperview()
            }

        case .bottom:
            imageView.snp.makeConstraints { make in
                make.centerX.equalToSuperview()
                make.bottom.equalToSuperview()
            }
            textLabel.snp.makeConstraints { make in
                make.centerX.equalToSuperview()
                make.bottom.equalTo(imageView.snp.top).offset(-margin)
                make.top.equalToSuperview()
            }

        case .right:
            imageView.snp.makeConstraints { make in
                make.centerY.equalToSuperview()
                make.right.equalToSuperview()
            }
            textLabel.snp.makeConstraints { make in
                make.centerY.equalToSuperview()
                make.right.equalTo(imageView.snp.left).offset(-margin)
                make.left.equalToSuperview()
            }

        }
    }
}
