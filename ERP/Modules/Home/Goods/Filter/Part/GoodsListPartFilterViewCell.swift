//
//  GoodsListPartFilterViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit


class GoodsListPartFilterViewCell: UICollectionViewCell, Reusable {

    var model: CommonDictModel? {
        didSet {
            textLabel.text = model?.dictLabel
        }
    }
    
    var isCustomSelected: Bool = false {
        didSet {
            if isCustomSelected {
                contentView.backgroundColor = .hex(0xF6FAFF)
                textLabel.textColor = .theme
            } else {
                contentView.backgroundColor = .hex(0xF9F9F9)
                textLabel.textColor = .t44
            }
        }
    }
    
    private lazy var textLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t44)
        label.numberOfLines = 2
        label.textAlignment = .center
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension GoodsListPartFilterViewCell {
    
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .hex(0xF9F9F9)
        contentView.layer.cornerRadius = 4
        
        contentView.addSubview(textLabel)
        textLabel.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
    }
    
}
