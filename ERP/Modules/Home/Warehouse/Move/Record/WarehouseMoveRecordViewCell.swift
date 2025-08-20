//
//  WarehouseMoveRecordViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit


class WarehouseMoveRecordViewCell: UICollectionViewCell, Reusable {

    var model: WarehouseMoveRecordModel? {
        didSet {
            guard let model else { return }
            let titleAttr1 = NSAttributedString(string: "移至", font: .semibold(14), textColor: .t11)
            let titleAttr2 = NSAttributedString(string: "\(model.targetWarehouseName)", font: .semibold(14), textColor: .theme)
            titleLabel.attributedText = titleAttr1 + titleAttr2
            
            let countAttr1 = NSAttributedString(string: "共", font: .regular(14), textColor: .t11)
            let countAttr2 = NSAttributedString(string: "\(model.moveProductStore)", font: .medium(14), textColor: .theme)
            let countAttr3 = NSAttributedString(string: "件", font: .regular(14), textColor: .t11)
            let countAttr4 = NSAttributedString(string: "\(model.moveProductNum)", font: .medium(14), textColor: .theme)
            let countAttr5 = NSAttributedString(string: "个商品", font: .regular(14), textColor: .t11)
            countLabel.attributedText = countAttr1 + countAttr2 + countAttr3 + countAttr4 + countAttr5
            
            let timeAttr1 = NSAttributedString(string: "操作时间：", font: .regular(12), textColor: .ta9)
            let timeAttr2 = NSAttributedString(string: "\(model.createTime)", font: .regular(12), textColor: .t18)
            timeLabel.attributedText = timeAttr1 + timeAttr2
            
            let nameAttr1 = NSAttributedString(string: "操作人：", font: .regular(12), textColor: .ta9)
            let nameAttr2 = NSAttributedString(string: "\(model.createBy)", font: .regular(12), textColor: .t18)
            nameLabel.attributedText = nameAttr1 + nameAttr2
            
            dataList = model.productImgs.split(separator: ",").map(String.init)
            collectionView.reloadData()
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .semibold(14), textColor: .t11)
        return label
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    private lazy var timeLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .ta9)
        return label
    }()
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .ta9)
        return label
    }()
    
    
    private var dataList: [String] = []
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .horizontal
        flowLayout.itemSize = CGSize(width: 64, height: 64)
        flowLayout.minimumLineSpacing = 12
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: WarehouseMoveLogGoodsItemCell.self)
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        collectionView.isUserInteractionEnabled = false
        
        return collectionView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension WarehouseMoveRecordViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 8
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(countLabel)
        contentView.addSubview(timeLabel)
        contentView.addSubview(nameLabel)
        contentView.addSubview(collectionView)
        contentView.mk.setBottomLine(color: .lineae, left: 12, right: 12, bottom: 43)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(12)
        }
        countLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-12)
        }
        timeLabel.snp.makeConstraints { make in
            make.left.equalTo(12)
            make.bottom.equalTo(-12)
        }
        nameLabel.snp.makeConstraints { make in
            make.right.equalTo(-12)
            make.bottom.equalTo(-12)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(56)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(64)
        }
    }
}

extension WarehouseMoveRecordViewCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: WarehouseMoveLogGoodsItemCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }
}

fileprivate class WarehouseMoveLogGoodsItemCell: UICollectionViewCell, Reusable {
    
    var model: String? {
        didSet {
            coverView.urlString = model
        }
    }
    
    private lazy var coverView: GoodsSampleImageView = {
        let view = GoodsSampleImageView()
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupUI() {
        contentView.addSubview(coverView)
        coverView.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.centerX.equalToSuperview()
            make.width.height.equalTo(64)
        }
    }
}

