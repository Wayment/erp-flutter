//
//  OrderListSheetInfoThreeViewCell.swift
//  ERP
//
//  Created by wyman on 2025/4/23.
//

import UIKit
import MarkhorKit

class OrderListSheetInfoThreeViewCell: OrderListSheetInfoMultiViewCell {
    
    override var model: OrderListSheetInfoViewModel? {
        didSet {
            lineContainView.subviews.forEach({ $0.removeFromSuperview() })
            
            lineContainView.mk.setLeftLine(color: .hex(0xEFEFEF), top: Self.itemHeight, bottom: 14, left: Self.itemWidth)
            lineContainView.mk.setTopLine(color: .hex(0xEFEFEF), left: 14, right: 14, top: Self.itemHeight)
        }
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        typeLabel.font = .medium(14)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    

}



extension OrderListSheetInfoThreeViewCell: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if indexPath.item == 0 {
            return CGSize(width: Self.itemWidth*2, height: Self.itemHeight)
        }
        return CGSize(width: Self.itemWidth, height: Self.itemHeight)
    }
}
