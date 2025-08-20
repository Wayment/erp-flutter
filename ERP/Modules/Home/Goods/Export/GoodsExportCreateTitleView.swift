//
//  GoodsExportCreateTitleView.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class GoodsExportCreateTitleView: UIView {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18, text: "出库信息")
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsExportCreateTitleView {
    func setupUI() {
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 44))
        backgroundColor = .white
        addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(20)
        }
    }
}
