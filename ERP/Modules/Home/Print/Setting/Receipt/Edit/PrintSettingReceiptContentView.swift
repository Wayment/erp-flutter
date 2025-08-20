//
//  PrintSettingReceiptContentView.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import UIKit
import MarkhorKit
import RxRelay

class PrintSettingReceiptContentView: AutoLayoutScrollView {
    
    var model: PrintReceiptModel? {
        didSet {
            guard let model else { return }
            updateLogo(model.topUrl, bottomUrl: model.bottomUrl)
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        return view
    }()
    
    private lazy var logoSectionView: PrintSettingReceiptSectionView = {
        let view = PrintSettingReceiptSectionView()
        view.titleLabel.text = "模版设置"
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    
    private lazy var topLogoView: PrintSettingReceiptLogoView = {
        let view = PrintSettingReceiptLogoView()
        view.titleLabel.text = "顶部LOGO"
        view.mk.setBottomLine(color: .lineae, left: 16, right: 16)
        view.uploadRelay.subscribe(onNext: {[weak self] in
            self?.handleSelectImage(true)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var bottomLogoView: PrintSettingReceiptLogoView = {
        let view = PrintSettingReceiptLogoView()
        view.titleLabel.text = "低部LOGO"
        view.uploadRelay.subscribe(onNext: {[weak self] in
            self?.handleSelectImage(false)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var sizeSectionView: PrintSettingReceiptSectionView = {
        let view = PrintSettingReceiptSectionView()
        view.titleLabel.text = "打印尺寸"
        view.valueLabel.text = "A4纸(29cm*21cm)"
        return view
    }()
    
    private lazy var previewSectionView: PrintSettingReceiptSectionView = {
        let view = PrintSettingReceiptSectionView()
        view.titleLabel.text = "销售单预览"
        return view
    }()
    
    private lazy var previewContentView: PrintSettingReceiptPreviewView = {
        let view = PrintSettingReceiptPreviewView()
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func updateLogo(_ topUrl: String?, bottomUrl: String?) {
        topLogoView.urlString = topUrl
        bottomLogoView.urlString = bottomUrl
        previewContentView.reloadLogo(topUrl, bottomUrl: bottomUrl)
    }

}

private extension PrintSettingReceiptContentView {
    func setupUI() {
        alwaysBounceVertical = true
        containView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 0, bottom: ScreenHelper.safeBottomMargin, right: 0))
        }
        stackView.addArrangedSubview(buildHolderView())
        if UserManager.shared.permission.print.tagEdit {
            stackView.addArrangedSubview(logoSectionView)
            stackView.addArrangedSubview(topLogoView)
            stackView.addArrangedSubview(bottomLogoView)
            stackView.addArrangedSubview(buildHolderView())
        }
        stackView.addArrangedSubview(sizeSectionView)
        stackView.addArrangedSubview(buildHolderView())
        stackView.addArrangedSubview(previewSectionView)
        stackView.addArrangedSubview(previewContentView)

        customLayoutScrollView()
    }
    
    func buildHolderView() -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 12))
        return view
    }
    
    func handleSelectImage(_ isTop: Bool) {
        PhotoPickerManager.shared.openPicker { images in
            guard let image = images.first else { return }
            ToastManager.showLoading()
            APIUploader.imageUpload(image).subscribe {[weak self] url in
                if isTop {
                    self?.handleUpload(topUrl: url)
                } else {
                    self?.handleUpload(bottomUrl: url)
                }
            } onFailure: { err in
                ToastManager.showText(err.toastText)
            }.disposed(by: self.rx.disposeBag)
        }
    }
    
    func handleUpload(bottomUrl: String? = nil, topUrl: String? = nil) {
        APIPrint.modifyReceipt(bottomUrl: bottomUrl, topUrl: topUrl).subscribe {[weak self] _ in
            ToastManager.hideLoading()
            if let topUrl {
                self?.model?.topUrl = topUrl
                self?.topLogoView.urlString = topUrl
                self?.updateLogo(topUrl, bottomUrl: self?.model?.bottomUrl)
            }
            if let bottomUrl {
                self?.model?.bottomUrl = bottomUrl
                self?.bottomLogoView.urlString = bottomUrl
                self?.updateLogo(self?.model?.topUrl, bottomUrl: bottomUrl)
            }
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}
