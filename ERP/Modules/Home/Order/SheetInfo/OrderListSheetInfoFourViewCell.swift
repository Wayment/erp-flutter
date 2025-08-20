//
//  OrderListSheetInfoFourViewCell.swift
//  ERP
//
//  Created by wyman on 2025/4/23.
//

import UIKit
import MarkhorKit


class OrderListSheetInfoFourViewCell: OrderListSheetInfoMultiViewCell {

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        typeLabel.font = .medium(14)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}
