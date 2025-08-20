//
//  CategorySelectFirstView.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

class CategorySelectFirstView: UIView {
    
    var selectSectionBlock: ((_ section: GoodsCategoryModel) -> ())?
    
    var dataList: [GoodsCategoryModel] = [] {
        didSet {
            tableView.reloadData()
        }
    }
    
    private var selectedIndexPath: IndexPath = IndexPath(row: 0, section: 0)
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 46
        tableView.separatorStyle = .none
        tableView.rd.register(reusableCell: CategorySelectFirstViewCell.self)
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: ScreenHelper.safeBottomMargin, right: 0)
        tableView.backgroundColor = .clear
        return tableView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension CategorySelectFirstView {
    func setupUI() {
        addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

extension CategorySelectFirstView: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: CategorySelectFirstViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.row]
        cell.isCustomSelected = indexPath == selectedIndexPath
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let lastCell = tableView.cellForRow(at: selectedIndexPath) as? CategorySelectFirstViewCell {
            lastCell.isCustomSelected = false
        }
        if let selectedCell = tableView.cellForRow(at: indexPath) as? CategorySelectFirstViewCell {
            selectedCell.isCustomSelected = true
        }
        selectedIndexPath = indexPath
        
        selectSectionBlock?(dataList[indexPath.row])
    }
    
}



fileprivate class CategorySelectFirstViewCell: UITableViewCell, Reusable {
    
    var model: GoodsCategoryModel? {
        didSet {
            guard let model else { return }
            titleLable.text = model.categoryName
        }
    }
    
    var isCustomSelected: Bool = false {
        didSet {
            if isCustomSelected {
                selectedTagView.isHidden = false
                contentView.backgroundColor = .white
                titleLable.textColor = .theme
                titleLable.font = .semibold(12)
            } else {
                selectedTagView.isHidden = true
                contentView.backgroundColor = .clear
                titleLable.textColor = .t44
                titleLable.font = .regular(12)
            }
        }
    }
    
    private lazy var titleLable: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t44)
        return label
    }()
    
    private lazy var selectedTagView: UIView = {
        let view = UIView()
        view.backgroundColor = .theme
        view.isHidden = true
        view.layer.cornerRadius = 1
        return view
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(titleLable)
        contentView.addSubview(selectedTagView)
        titleLable.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        selectedTagView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalToSuperview()
            make.size.equalTo(CGSize(width: 4, height: 22))
        }
    }
    
}
