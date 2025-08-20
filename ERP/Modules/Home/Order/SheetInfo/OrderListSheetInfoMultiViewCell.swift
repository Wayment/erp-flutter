//
//  OrderListSheetInfoMultiViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit


class OrderListSheetInfoMultiViewCell: UITableViewCell, Reusable {

    var model: OrderListSheetInfoViewModel? {
        didSet {
            guard let model else { return }
            typeLabel.text = model.name
            dataList = model.childs ?? []
            collectionView.reloadData()
            
            lineContainView.subviews.forEach({ $0.removeFromSuperview() })
            
            let row = Int(ceil(dataList.count.cgFloat/2.0))
            guard row > 0 else { return }
            lineContainView.mk.setLeftLine(color: .hex(0xEFEFEF), top: 14, bottom: 14, left: Self.itemWidth)
            guard row > 1 else { return }
            for i in 1..<row {
                lineContainView.mk.setTopLine(color: .hex(0xEFEFEF), left: 14, right: 14, top: Self.itemHeight*i.cgFloat)
            }
        }
    }
    
    lazy var typeLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    lazy var lineContainView: UIView = {
        let view = UIView()
        view.isUserInteractionEnabled = false
        return view
    }()
    
    private var dataList: [OrderListSheetInfoViewModel] = []
    
    static let itemHeight: CGFloat = 68
    static let itemWidth: CGFloat = (ScreenHelper.minLength-32)*0.5
    
    lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: Self.itemWidth, height: Self.itemHeight)
        flowLayout.minimumLineSpacing = 0
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: OrderListSheetInfoAmountView.self)
        collectionView.backgroundColor = .hex(0xFBFBFB)
        collectionView.isUserInteractionEnabled = false
        
        return collectionView
    }()
    

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    static func cellHeight(_ itemCount: Int) -> CGFloat {
        var baseHeight: CGFloat = 48 + 12
        let row = ceil(itemCount.cgFloat/2.0)
        baseHeight += row*Self.itemHeight
        return baseHeight
    }

}

private extension OrderListSheetInfoMultiViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(typeLabel)
        contentView.addSubview(collectionView)
        contentView.addSubview(lineContainView)

        typeLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(16)
        }
        
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(48)
            make.left.right.equalToSuperview().inset(16)
            make.bottom.equalTo(-12)
        }
        lineContainView.snp.makeConstraints { make in
            make.edges.equalTo(collectionView)
        }
    }
}


extension OrderListSheetInfoMultiViewCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: OrderListSheetInfoAmountView = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
}
