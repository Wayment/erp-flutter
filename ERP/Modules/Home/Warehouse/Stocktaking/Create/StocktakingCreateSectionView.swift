//
//  StocktakingCreateSectionView.swift
//  ERP
//
//  Created by wyman on 2025/2/19.
//

import UIKit
import MarkhorKit

class StocktakingCreateSectionView: UIView {
    
    var isEnableList: Bool = false {
        didSet {
            if isEnableList {
                titleLabel.text = "可选仓库"
                tipLabel.text = ""
            } else {
                titleLabel.text = "不可选仓库"
                tipLabel.text = "(无库存或已在盘点中仓库)"
            }
        }
    }
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18)
        return label
    }()
    
    private lazy var tipLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .ta9)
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

private extension StocktakingCreateSectionView {
    func setupUI() {
        backgroundColor = .white
        mk.setTopLine(color: .mainBackground, height: 10)
        addSubview(titleLabel)
        addSubview(tipLabel)
        titleLabel.snp.makeConstraints { make in
            make.bottom.equalTo(-11)
            make.left.equalTo(20)
        }
        tipLabel.snp.makeConstraints { make in
            make.bottom.equalTo(titleLabel.snp.bottom)
            make.left.equalTo(titleLabel.snp.right).offset(0)
        }
    }
}
