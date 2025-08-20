//
//  WarehouseSelectSectionView.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

class WarehouseSelectSectionView: UIView {
    
    var title: String? {
        didSet {
            titleLabel.text = title
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .td4)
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

private extension WarehouseSelectSectionView {
    func setupUI() {
        backgroundColor = .white
        addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
    }
}
