//
//  ThemeButton.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit

/// 主题蓝充满
class ThemeFillButton: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        _baseSetupUI()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func _baseSetupUI() {
        setTitleColor(UIColor.hex(0xFFFFFF), for: .normal)
        setTitleColor(UIColor.hex(0xFFFFFF), for: .disabled)
        titleLabel?.font = .medium(16)
        setBackgroundImage(UIImage(color: .theme), for: .normal)
        setBackgroundImage(UIImage(color: .hex(0x3E7EEC, alpha: 0.3)), for: .disabled)
        layer.cornerRadius = 8
        layer.masksToBounds = true
    }

}

/// 主题蓝边框
class ThemeBorderButton: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        _baseSetupUI()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func _baseSetupUI() {
        layer.borderColor = UIColor.theme.cgColor
        layer.borderWidth = 1.0
        layer.cornerRadius = 8
        setTitleColor(.theme, for: .normal)
        titleLabel?.font = .medium(14)
    }

}

/// 主题灰充满
class ThemeGrayFillButton: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        _baseSetupUI()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func _baseSetupUI() {
        setTitleColor(UIColor.t18, for: .normal)
        titleLabel?.font = .medium(14)
        layer.cornerRadius = 8
        setBackgroundImage(UIImage(color: .hex(0xF9F9F9)), for: .normal)
        layer.masksToBounds = true
    }

}

/// 主题灰边框
class ThemeGrayBorderButton: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        _baseSetupUI()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height * 0.5
    }

    private func _baseSetupUI() {
        layer.borderColor = UIColor.hex(0xCCCCCC).cgColor
        layer.borderWidth = 1.0
        setTitleColor(.t11, for: .normal)
        titleLabel?.font = .regular(16)
    }

}


/// 选择按钮
class ThemeSelectButton: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        _baseSetupUI()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func _baseSetupUI() {
        setImage(UIImage(named: "common_select_normal"), for: .normal)
        setImage(UIImage(named: "common_select_disable"), for: .disabled)
        setImage(UIImage(named: "common_select_selected"), for: .selected)
        mk.hitTestEdgeInsets = UIEdgeInsets(top: -12, left: -12, bottom: -12, right: -12)
    }
    
}
