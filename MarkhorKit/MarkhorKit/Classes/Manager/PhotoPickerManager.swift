//
//  PhotoPickerManager.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/7.
//

import Foundation
import ZLPhotoBrowser
import Photos


public class PhotoPickerManager {
    
    public typealias ImagePickerHandle = (_ images: [UIImage]) -> Void
    public typealias AssetPickerHandle = (_ asset: [(UIImage, PHAsset)]) -> Void

    public static let shared = PhotoPickerManager()
    
    private var imagePickerHandle: ImagePickerHandle?
    
    /// 选择assert(图片+视频)
    public func openPickerAsset(maxCount: Int = 1, 
                                isVideo: Bool,
                                minVideoDuration: Int = 5,
                                maxVideoDuration: Int = 60,
                                completeHandler: @escaping AssetPickerHandle) {
        guard let currentVC = UIViewController.mk.current() else { return }
        ZLPhotoConfiguration.resetConfiguration()
        ZLPhotoConfiguration.default().maxSelectCount = maxCount
        if isVideo {
            ZLPhotoConfiguration.default().allowSelectImage = false
            ZLPhotoConfiguration.default().allowSelectVideo = true
            ZLPhotoConfiguration.default().maxSelectVideoDuration = maxVideoDuration
            ZLPhotoConfiguration.default().minSelectVideoDuration = minVideoDuration
        } else {
            ZLPhotoConfiguration.default().allowSelectImage = true
            ZLPhotoConfiguration.default().allowSelectVideo = false
        }
        ZLPhotoConfiguration.default().allowEditImage = true
        ZLPhotoConfiguration.default().allowEditVideo = false
        ZLPhotoConfiguration.default().allowSelectOriginal = false
        
        let ps = ZLPhotoPreviewSheet()
        ps.selectImageBlock = { results, isOriginal in
            completeHandler(results.map({ ($0.image, $0.asset) }))
        }
        ps.showPhotoLibrary(sender: currentVC)
    }
    
    /// 选择图片
    public func openPicker(maxCount: Int = 1, isEditAfterSelect: Bool = false, completeHandler: @escaping ImagePickerHandle) {
        guard let currentVC = UIViewController.mk.current() else { return }
        ZLPhotoConfiguration.resetConfiguration()
        ZLPhotoConfiguration.default().maxSelectCount = maxCount
        ZLPhotoConfiguration.default().allowSelectImage = true
        ZLPhotoConfiguration.default().allowSelectVideo = false
        ZLPhotoConfiguration.default().allowEditImage = true
        ZLPhotoConfiguration.default().allowEditVideo = false
        ZLPhotoConfiguration.default().allowSelectOriginal = false
        
        if isEditAfterSelect {
            let editImageConfiguration = ZLEditImageConfiguration()
            editImageConfiguration.clipRatios = [.wh1x1]
            editImageConfiguration.tools = [.clip]
            editImageConfiguration.showClipDirectlyIfOnlyHasClipTool = true
            ZLPhotoConfiguration.default().editImageConfiguration = editImageConfiguration
            ZLPhotoConfiguration.default().editAfterSelectThumbnailImage = true
        }
        
        let ps = ZLPhotoPreviewSheet()
        ps.selectImageBlock = { results, isOriginal in
            completeHandler(results.map({ $0.image }))
        }
        ps.showPhotoLibrary(sender: currentVC)
    }
    
    /// 相机选择图片
    public func openCamera(isEditAfterSelect: Bool = false, completeHandler: @escaping ((_ image: UIImage?) -> ())) {
        guard let currentVC = UIViewController.mk.current() else { return }
        ZLPhotoConfiguration.resetConfiguration()
        ZLPhotoConfiguration.default().maxSelectCount = 1
        ZLPhotoConfiguration.default().allowSelectImage = true
        ZLPhotoConfiguration.default().allowSelectVideo = false
        ZLPhotoConfiguration.default().allowEditImage = true
        ZLPhotoConfiguration.default().allowEditVideo = false
        ZLPhotoConfiguration.default().allowSelectOriginal = false
        
        if isEditAfterSelect {
            let editImageConfiguration = ZLEditImageConfiguration()
            editImageConfiguration.clipRatios = [.wh1x1]
            editImageConfiguration.tools = [.clip]
            editImageConfiguration.showClipDirectlyIfOnlyHasClipTool = true
            ZLPhotoConfiguration.default().editImageConfiguration = editImageConfiguration
            ZLPhotoConfiguration.default().editAfterSelectThumbnailImage = true
        }
        
        let camera = ZLCustomCamera()
        camera.takeDoneBlock = { (image, _) in
            completeHandler(image)
        }
        currentVC.showDetailViewController(camera, sender: nil)
    }
}
