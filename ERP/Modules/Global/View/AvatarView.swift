//
//  AvatarView.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import UIKit
import Kingfisher

class AvatarView: UIView {
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.image = AppearanceConfig.avatarImageHolder
        view.contentMode = .scaleAspectFill
        return view
    }()
    
    var url: String? {
        didSet {
            imageView.kf.setImage(with: url?.toUrl, placeholder: AppearanceConfig.avatarImageHolder)
        }
    }
    
    private let cornerRadius: CGFloat
    
    init(cornerRadius: CGFloat) {
        self.cornerRadius = cornerRadius
        super.init(frame: .zero)
        
        self.layer.borderColor = UIColor.white.cgColor
        self.layer.borderWidth = 1.0
        self.layer.cornerRadius = cornerRadius
        
        addSubview(imageView)
        let wh = cornerRadius * 2
        imageView.frame = CGRect(x: 0, y: 0, width: wh, height: wh)
        imageView.mk.addRoundedCorners(corners: [.allCorners], cornerRadius: cornerRadius, size: CGSize(width: wh, height: wh))
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
