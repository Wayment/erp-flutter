//
//  HomeSearchView.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit

class HomeSearchView: UIView {
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "home_search_icon"))
        view.contentMode = .center
        return view
    }()
    
    private lazy var textLabel: UILabel = {
        let view = UILabel()
        view.font = .regular(14)
        view.textColor = .td4
        view.text = "请输入商品关键词/编号/货编"
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension HomeSearchView {
    func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 12
        
        addSubview(iconView)
        addSubview(textLabel)
        textLabel.snp.makeConstraints { make in
            make.left.equalTo(44)
            make.centerY.equalToSuperview()
        }
        iconView.snp.makeConstraints { make in
            make.top.left.bottom.equalToSuperview()
            make.width.equalTo(44)
        }
        
    }
}
