//
//  CategorySelectSecondSectionView.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

class CategorySelectSecondSectionView: UIView {
    
    var title: String? {
        didSet {
            titleLabel.text = title
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t44)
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

private extension CategorySelectSecondSectionView {
    func setupUI() {
        backgroundColor = .white
        addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(0)
        }
    }
}
