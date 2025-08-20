//
//  GoodsRankItemButton.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit

enum GoodsRankType: String {
    case warehouse
    case putTime
    case price
    
    var title: String? {
        switch self {
        case .warehouse:
            return "存放仓库"
        case .putTime:
            return "入库时间"
        case .price:
            return "价格排序"
        }
    }
    var normalImage: UIImage? {
        switch self {
        case .warehouse:
            return UIImage(named: "list_option_rank_more")
        default:
            return UIImage(named: "list_option_rank_normal")
        }
    }
    ///正序图片
    var ascImage: UIImage? {
        return UIImage(named: "list_option_rank_up")
    }
    /// 倒序图片
    var descImage: UIImage? {
        return UIImage(named: "list_option_rank_down")
    }
}

class GoodsRankItemButton: UIButton {
    
    var currentSelectedType: GoodsRankType = .price {
        didSet {
            isSelected = type == currentSelectedType
            guard type != .warehouse else { return }
            /// 点击还要判断正反a
            if isSelected {
                isOrderByAsc = !isOrderByAsc
                if isOrderByAsc {
                    setImage(type.ascImage, for: .selected)
                } else {
                    setImage(type.descImage, for: .selected)
                }
            } else {
                /// 重置
                isOrderByAsc = false
            }
        }
    }
    
    /// 是否正序
    var isOrderByAsc: Bool = false
    
    var type: GoodsRankType
    
    init(filterType: GoodsRankType) {
        self.type = filterType
        super.init(frame: .zero)
        setImage(type.normalImage, for: .normal)
        setTitle(type.title, for: .normal)
        setTitleColor(.t11, for: .normal)
        setTitleColor(.theme, for: .selected)
        titleLabel?.font = .regular(14)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

