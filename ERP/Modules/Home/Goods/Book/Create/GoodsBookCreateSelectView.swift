//
//  GoodsBookCreateSelectView.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

class GoodsBookCreateSelectView: GoodsBookCreateBaseItemView {
    
    var selectedSaff: UserInfoModel? {
        didSet {
            textField.text = selectedSaff?.nickName
        }
    }
    
    var selectedDate: Date? {
        didSet {
            textField.text = selectedDate?.customDateFormat("yyyy-MM-dd")
        }
    }
    
    lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .regular(14)
        view.textColor = .t11
        view.textAlignment = .right
        view.isUserInteractionEnabled = false
        return view
    }()
    
    private lazy var arrowView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "filter_more_arrow"))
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

private extension GoodsBookCreateSelectView {
    func setupUI() {
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        addSubview(textField)
        addSubview(arrowView)
        textField.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-28)
        }
        arrowView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
    

}
