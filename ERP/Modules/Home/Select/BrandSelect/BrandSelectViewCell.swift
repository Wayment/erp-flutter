//
//  BrandSelectViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

class BrandSelectSectionViewModel {
    var isHot: Bool = false
    var firstChar: Character
    var list: [BrandSelectViewModel] = []
    
    init(firstChar: Character, list: [BrandSelectViewModel]) {
        self.firstChar = firstChar
        self.list = list
    }
    
    var isShouldLast: Bool {
        return firstChar == "#"
    }
}

class BrandSelectViewModel {
    var brand: GoodsBrandModel
    var namePinyin: String
    var nameFirstCharacter: Character = "#"
    
    init(brand: GoodsBrandModel) {
        self.brand = brand
        self.namePinyin = brand.brandName
        guard brand.brandEnglishName.isFirstEnglishLetter() else { return }
        // 大写字母
        if let first = brand.brandEnglishName.capitalized.first {
            nameFirstCharacter = first
        }
    }
}


class BrandSelectViewCell: UITableViewCell, Reusable {

    var model: BrandSelectViewModel? {
        didSet {
            guard let model else { return }
            var showName = model.brand.brandEnglishName
            if !model.brand.brandName.isEmpty {
                showName.append("/\(model.brand.brandName)")
            }
            titleLabel.text = showName
        }
    }
    
    var isCustomSelected: Bool = false {
        didSet {
            if isCustomSelected {
                titleLabel.textColor = .theme
            } else {
                titleLabel.textColor = .t18
            }
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

private extension BrandSelectViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .white
        
        contentView.addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        
        contentView.mk.setBottomLine(color: .lineae, left: 12)
    }
}
