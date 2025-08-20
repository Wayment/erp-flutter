//
//  ImageHelper.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit
import ZLPhotoBrowser
import Photos
import Kingfisher
import RxSwift

class ImageHelper: NSObject {
    
    private static var disposeBag = DisposeBag()
    
    static func saveImage(_ image: UIImage) {
        UIImageWriteToSavedPhotosAlbum(image, self, #selector(imagedidFinishSave(image:error:contextInfo:)), nil)
    }
    
    static func saveImageUrl(_ url: String) {
        let status = PHPhotoLibrary.authorizationStatus()
        if status == .denied {
            ToastManager.showConfirmAlertView(title: "请先允许相册权限", confirmText: "去设置") { _ in
                SceneManager.openAppSettings()
            }
            return
        }
        ToastManager.showLoading()
        MKCloud.downloadImage(url.toUrl).subscribe { result in
            UIImageWriteToSavedPhotosAlbum(result, self, #selector(imageBatchSave(image:error:contextInfo:)), nil)
            ToastManager.showSuccess("保存成功")
        } onFailure: { err in
            ToastManager.showSuccess("保存失败")
        }.disposed(by: disposeBag)
    }
    
    static func saveImages(_ urls: [String]) {
        let status = PHPhotoLibrary.authorizationStatus()
        if status == .denied {
            ToastManager.showConfirmAlertView(title: "请先允许相册权限", confirmText: "去设置") { _ in
                SceneManager.openAppSettings()
            }
            return
        }
        let taskList = urls.compactMap({ MKCloud.downloadImage($0.toUrl).asObservable() })
        let downSigle = Observable.merge(taskList)
        let totalCount = taskList.count
        var completeCount = 0
        ToastManager.showLoading("正在下载：\(completeCount)/\(totalCount)")
        downSigle.subscribe { result in
            UIImageWriteToSavedPhotosAlbum(result, self, #selector(imageBatchSave(image:error:contextInfo:)), nil)
            completeCount += 1
            ToastManager.showLoading("正在下载：\(completeCount)/\(totalCount)")
            if totalCount == completeCount {
                ToastManager.showSuccess("下载完成")
            }
        } onError: { err in
            completeCount += 1
            if totalCount == completeCount {
                ToastManager.showSuccess("下载完成")
            }
        }.disposed(by: disposeBag)
    }
    
    /// urlString
    @MainActor
    static func previewImage(_ urlStringList: [String], index: Int = 0) {
        previewAnyImage(urlStringList.compactMap({ $0.toUrl }), index: index)
    }
    
    /// { $0 is PHAsset || $0 is UIImage || $0 is URL }
    @MainActor
    static func previewAnyImage(_ datas: [Any], index: Int = 0) {
        let previewVC = ZLImagePreviewController(datas: datas, index: index, showSelectBtn: false, showBottomView: false, urlImageLoader:  { url, imageView, progress, complete in
            imageView.kf.setImage(with: url)
        })
        previewVC.modalPresentationStyle = .fullScreen
        UIViewController.mk.current()?.showDetailViewController(previewVC, sender: nil)
    }
 
    static func previewVideo(_ urlString: String) {
        SceneManager.webPage(urlString)
//        let playerVC = VGPlayerViewController(urlString: urlString)
//        playerVC.modalPresentationStyle = .fullScreen
//        UIViewController.mk.current()?.present(playerVC, animated: true)
    }
    
    
}

private extension ImageHelper {

    @objc static func imagedidFinishSave(image: UIImage, error: Error?, contextInfo: Any) {
        if error == nil {
            ToastManager.showText("保存成功")
        } else {
            ToastManager.showText("保存失败")
        }
    }
    
    @objc static func imageBatchSave(image: UIImage, error: Error?, contextInfo: Any) {
  
    }
    
}
