//
//  AboutViewCell.swift
//  ERP
//
//  Created by wyman on 2025/8/1.
//

import UIKit
import MarkhorKit


class AboutViewCell: UICollectionViewCell, Reusable {
    
    var cellType: AboutViewType = .agreement {
        didSet {
            titleLabel.text = cellType.title
        }
    }

    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        return label
    }()
    
    private lazy var arrowView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "common_cell_arrow"))
        view.contentMode = .scaleAspectFit
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension AboutViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 12
        contentView.addSubview(titleLabel)
        contentView.addSubview(arrowView)
        

        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
        arrowView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
}
