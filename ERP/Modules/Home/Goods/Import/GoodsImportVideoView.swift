//
//  GoodsImportVideoView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit
import Photos

class GoodsImportVideoView: GoodsImportBasePartView {
    
    var videoBody: GoodsImageBody? {
        guard let coverUrl, let videoUrl else {
            return nil
        }
        return GoodsImageBody.video(coverUrl: coverUrl, videoUrl: videoUrl)
    }
    
    private var coverUrl: String?
    private var videoUrl: String?
    
    private lazy var uploadButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("上传视频", for: .normal)
        btn.setTitleColor(.t7f, for: .normal)
        btn.titleLabel?.font = .regular(10)
        btn.setImage(UIImage(named: "uploader_video_select"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageTop, space: 2)
        btn.backgroundColor = .hex(0xF9F9F9)
        btn.layer.borderColor = UIColor.hex(0xD4D4D4).cgColor
        btn.layer.borderWidth = 0.5
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectVideo()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var deleteButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("删除视频", for: .normal)
        btn.setTitleColor(.theme, for: .normal)
        btn.titleLabel?.font = .regular(10)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleDeleteVideo()
        }).disposed(by: rx.disposeBag)
        btn.isHidden = true
        return btn
    }()
    
    private lazy var coveImageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    func update(coverUrl: String?, videoUrl: String?) {
        self.coverUrl = coverUrl
        self.videoUrl = videoUrl
        coveImageView.kf.setImage(with: coverUrl?.toUrl)
    }
}

private extension GoodsImportVideoView {
    func setupUI() {
        titleLabel.text = "商品视频（120s以内）"
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 44+105))
        
        addSubview(uploadButton)
        addSubview(deleteButton)
        addSubview(coveImageView)
        uploadButton.snp.makeConstraints { make in
            make.top.equalTo(44+15)
            make.left.equalTo(22)
            make.size.equalTo(CGSize(width: 143, height: 75))
        }
        deleteButton.snp.makeConstraints { make in
            make.bottom.equalTo(uploadButton.snp.bottom)
            make.left.equalTo(uploadButton.snp.right).offset(16)
        }
        coveImageView.snp.makeConstraints { make in
            make.edges.equalTo(uploadButton)
        }
        
    }
    
    func handleSelectVideo() {
        PhotoPickerManager.shared.openPickerAsset(isVideo: true, minVideoDuration: 1, maxVideoDuration: 120) {[weak self] assets in
            guard let first = assets.first else { return }
            self?.handleUploadVideo(first)
        }
    }
    
    func handleUploadVideo(_ video: (UIImage, PHAsset)) {
        let cover = video.0
        PHCachingImageManager.default().requestAVAsset(forVideo: video.1, options: nil) { video, _, _ in
            guard let url = (video as? AVURLAsset)?.url else { return }
            DDLogDebug("--->urlAsset url:\(url)")
            self.doUpload(cover, url: url)
        }
    }
    
    func doUpload(_ cover: UIImage, url: URL) {
        ToastManager.showLoading()
        APIUploader.imageUpload(cover).subscribe {[weak self] coverUrl in
            guard let self else { return }
            APIUploader.videoUpload(url).subscribe {[weak self] videoUrl in
                self?.coverUrl = coverUrl
                self?.videoUrl = videoUrl
                self?.coveImageView.kf.setImage(with: coverUrl.toUrl)
                self?.deleteButton.isHidden = false
                ToastManager.hideLoading()
            } onFailure: { err in
                ToastManager.showText(err.toastText)
            }.disposed(by: self.rx.disposeBag)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)

    }
    
    func handleDeleteVideo() {
        update(coverUrl: nil, videoUrl: nil)
    }
}
