//
//  GoodsBookNavigationBar.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsBookNavigationBar: CustomNavigationBar {
    
    let editingDidEndRelay = PublishRelay<String>()
    let filterRelay = PublishRelay<Void>()
    let qrcodeScanRley = PublishRelay<Void>()
    
    var isHiddenFilter: Bool = false {
        didSet {
            filterButton.isHidden = isHiddenFilter
            let leftInset: CGFloat = isHiddenFilter ? 12 : 62
            searchView.snp.updateConstraints { make in
                make.right.equalTo(-leftInset)
            }
        }
    }
    
    var searchText: String? {
        return searchView.textField.text
    }

    private lazy var searchView: GoodsSearchView = {
        let view = GoodsSearchView()
        view.editingDidEndRelay.bind(to: editingDidEndRelay).disposed(by: rx.disposeBag)
        view.qrcodeScanRley.bind(to: qrcodeScanRley).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var filterButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "filter_tools_all"), for: .normal)
        btn.setTitle("筛选", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 1)
        btn.rx.tap.bind(to: filterRelay).disposed(by: rx.disposeBag)
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsBookNavigationBar {
    func setupUI() {
        contentView.addSubview(searchView)
        contentView.addSubview(filterButton)
        searchView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(44)
            make.right.equalTo(-62)
            make.height.equalTo(34)
        }
        filterButton.snp.makeConstraints { make in
            make.top.bottom.right.equalToSuperview()
            make.width.equalTo(62)
        }
    }
}

