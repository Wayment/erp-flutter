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
    
    lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .regular(14)
        view.textColor = .t11
        view.textAlignment = .right
        view.isUserInteractionEnabled = false
        view.placeholder = "请选择销售员"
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
        
        mk.addTapGesture {[weak self] _ in
            self?.handleSelectStaff()
        }
    }
    
    func handleSelectStaff() {
        SceneManager.choiceStaff(.saler) {[weak self] staff in
            self?.selectedSaff = staff
        }
    }
}
