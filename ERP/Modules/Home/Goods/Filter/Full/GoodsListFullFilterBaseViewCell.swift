//
//  GoodsListFullFilterBaseViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import UIKit
import MarkhorKit


class GoodsListFullFilterBaseViewCell: UIView {
    
    let filterType: GoodsListFullFilterType

    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t18)
        return label
    }()

    public init(filterType: GoodsListFullFilterType) {
        self.filterType = filterType
        super.init(frame: .zero)
        baseSetupUI()
        titleLabel.text = filterType.name
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func clearSelected() {

    }
}

private extension GoodsListFullFilterBaseViewCell {
    func baseSetupUI() {
        backgroundColor = .clear
        
        addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(12)
        }
    }
}
