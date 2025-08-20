//
//  StocktakingSearchHolderView.swift
//  ERP
//
//  Created by wyman on 2025/4/25.
//

import UIKit
import MarkhorKit
import RxRelay
import SwiftyUserDefaults

class StocktakingSearchHolderView: UIView {
    
    let selectHistoryTextRelay = PublishRelay<String>()
    
    var scopeType: StocktakingSearchScopeType {
        return outButton.isSelected ? .outTask : .inTask
    }
    
    private let maxCount: Int = 10
    private var dataList: [String] = []
    
    private lazy var outButton: ThemeSelectButton = {
        let btn = ThemeSelectButton(type: .custom)
        btn.setTitle("所有库存查询", for: .normal)
        btn.setTitleColor(.t18, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelect(isOut: true)
        }).disposed(by: rx.disposeBag)
        btn.isSelected = true
        return btn
    }()
    
    private lazy var inButton: ThemeSelectButton = {
        let btn = ThemeSelectButton(type: .custom)
        btn.setTitle("盘点范围内查询", for: .normal)
        btn.setTitleColor(.t18, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelect(isOut: false)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var searchTitleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18, text: "搜索历史")
        return label
    }()
    
    private lazy var tagsView: LJTagsView = {
        let view = LJTagsView()
        view.backgroundColor = .white
        view.tagsViewDelegate = self
        view.tagsViewContentInset = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20)
        view.minimumLineSpacing = 8;
        view.minimumInteritemSpacing = 8;
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func loadHistory() {
        dataList = Defaults[\.stocktakingSearchHistoryList]
        reloadData()
    }
    
    func addHistory(_ text: String?) {
        guard let text, text.count > 0 else { return }
        dataList.removeAll(where: { $0 == text })
        dataList.insert(text, at: 0)
        dataList = Array(dataList.prefix(maxCount))
        reloadData()
        Defaults[\.stocktakingSearchHistoryList] = dataList
    }
    
    func reloadData() {
        tagsView.dataSource = dataList
        tagsView.reloadData()
    }
}

private extension StocktakingSearchHolderView {
    func setupUI() {
        backgroundColor = .white
        addSubview(outButton)
        addSubview(inButton)
        mk.setTopLine(color: .mainBackground, height: 10, top: 44)
        
        outButton.snp.makeConstraints { make in
            make.left.equalTo(16)
            make.top.equalTo(0)
            make.height.equalTo(44)
            make.width.equalTo(120)
        }
        inButton.snp.makeConstraints { make in
            make.left.equalTo(outButton.snp.right).offset(12)
            make.top.equalTo(0)
            make.height.equalTo(44)
            make.width.equalTo(132)
        }
        
        addSubview(searchTitleLabel)
        addSubview(tagsView)
        searchTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(66)
            make.left.equalTo(20)
        }
        tagsView.snp.makeConstraints { make in
            make.top.equalTo(104)
            make.left.right.equalToSuperview().inset(0)
            make.bottom.equalToSuperview()
        }
    }
    
    func handleSelect(isOut: Bool) {
        outButton.isSelected = isOut
        inButton.isSelected = !isOut
    }

}

extension StocktakingSearchHolderView: LJTagsViewProtocol {
    
    func tagsViewUpdatePropertyModel(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        item.contentView.backgroundColor = .hex(0xF9F9F9)
        item.titleLabel.font = .regular(13)
        item.titleLabel.textColor = .t44
        item.contentInset = UIEdgeInsets(top: 4, left: 16, bottom: 4, right: 16)
    }
    
    func tagsViewItemTapAction(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        selectHistoryTextRelay.accept(tagsView.dataSource[index])
        DDLogDebug("tagsViewItemTapAction index:\(index) isSelcted:\(item.isSelected)")
    }
    
}
