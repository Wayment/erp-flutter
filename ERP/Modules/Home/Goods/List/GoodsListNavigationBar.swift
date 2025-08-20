//
//  GoodsListNavigationBar.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsListNavigationBar: CustomNavigationBar {
    
    let editingDidEndRelay = PublishRelay<String>()
    let qrcodeScanRley = PublishRelay<Void>()
    let batchRley = PublishRelay<Void>()

    var isHiddenBatch: Bool = false {
        didSet {
            batchButton.isHidden = isHiddenBatch
            let leftInset: CGFloat = isHiddenBatch ? 12 : 62
            searchView.snp.updateConstraints { make in
                make.right.equalTo(-leftInset)
            }
        }
    }
    
    var isHideenQrButton: Bool = false {
        didSet {
            searchView.isHideenQrButton = isHideenQrButton
        }
    }
    
    var searchText: String? {
        return searchView.textField.text
    }
    
     lazy var searchView: GoodsSearchView = {
        let view = GoodsSearchView()
        view.qrcodeScanRley.bind(to: qrcodeScanRley).disposed(by: rx.disposeBag)
        view.editingDidEndRelay.bind(to: editingDidEndRelay).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var batchButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "goods_bar_batch"), for: .normal)
        btn.setTitle("批量操作", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(9)
        btn.mk.layoutButton(edgeInsetsStyle: .imageTop, space: 2)
        btn.rx.tap.bind(to: batchRley).disposed(by: rx.disposeBag)
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func becomeSearch() {
        searchView.textField.becomeFirstResponder()
    }

}

private extension GoodsListNavigationBar {
    func setupUI() {
        contentView.addSubview(searchView)
        contentView.addSubview(batchButton)
        searchView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(44)
            make.right.equalTo(-62)
            make.height.equalTo(34)
        }
        batchButton.snp.makeConstraints { make in
            make.top.bottom.right.equalToSuperview()
            make.width.equalTo(62)
        }
    }
}

