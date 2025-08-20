//
//  GoodsSampleImageView.swift
//  ERP
//
//  Created by wyman on 2025/8/12.
//

import UIKit
import MarkhorKit

class GoodsSampleImageView: UIImageView {
    
    var urlString: String? {
        didSet {
            kf.setImage(with: urlString?.erp.samelImageUrl.toUrl)
        }
    }

    
    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func setupUI() {
        contentMode = .scaleAspectFill
        layer.masksToBounds = true
        layer.cornerRadius = 8
    }

}

