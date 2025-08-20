//
//  WarehouseNavigationBar.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class WarehouseNavigationBar: CustomNavigationBar {
    
    lazy var searchView: SearchTextView = {
        let view = SearchTextView()
        view.placeholder = "请输入仓库名称"
        view.backView.snp.remakeConstraints { make in
            make.edges.equalToSuperview()
        }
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

private extension WarehouseNavigationBar {
    func setupUI() {
        contentView.addSubview(searchView)
        searchView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(44)
            make.right.equalTo(-12)
            make.height.equalTo(34)
        }
    }
}
