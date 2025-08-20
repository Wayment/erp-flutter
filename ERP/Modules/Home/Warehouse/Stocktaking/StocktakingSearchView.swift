//
//  StocktakingSearchView.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit
import RxRelay

class StocktakingSearchView: UIView {
    
    let editingDidEndRelay = PublishRelay<String>()
    
    var searchText: String? {
        return searchView.searchText
    }

    lazy var searchView: SearchTextView = {
        let view = SearchTextView()
        view.placeholder = "请输入仓库名称"
        view.editingDidEndRelay.bind(to: editingDidEndRelay).disposed(by: rx.disposeBag)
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

private extension StocktakingSearchView {
    func setupUI() {
        backgroundColor = .white
        addSubview(searchView)
        mk.setTopLine(color: .lineae)
        mk.setBottomLine(color: .lineae)
        searchView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}
