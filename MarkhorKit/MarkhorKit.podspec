#
# Be sure to run `pod lib lint MarkhorKit.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'MarkhorKit'
  s.version          = '0.1.1'
  s.summary          = 'A short description of MarkhorKit.'

  s.homepage         = 'https://github.com/Wyman/MarkhorKit'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Wyman' => 'ina006@qq.com' }
  s.source           = { :git => 'https://github.com/Wyman/MarkhorKit.git', :tag => s.version.to_s }

  s.ios.deployment_target = '13.0'

  s.source_files = 'MarkhorKit/Classes/**/*'
  
  s.resource_bundles = {
    'MarkhorKit' => ['MarkhorKit/Assets/*', "MarkhorKit/Resources/*"]
  }

  s.swift_version = '5.0'
  
  s.dependency 'Moya'
  s.dependency 'SwiftyJSON'
  s.dependency 'SmartCodable'
  s.dependency 'Kingfisher'
  
  s.dependency 'RxSwift'
  s.dependency 'RxCocoa'
  s.dependency 'NSObject+Rx'
  
  # swift
  s.dependency 'SnapKit'
  s.dependency 'SwiftDate'
  s.dependency 'Tiercel'
  s.dependency 'ProgressHUD'
  s.dependency 'Toast-Swift'
  # 日志
  s.dependency 'CocoaLumberjack/Swift'
  # 分类切换滚动视图
  s.dependency 'JXSegmentedView'
  s.dependency 'JXPagingView/Paging'

  # 图片选择
  s.dependency 'ZLPhotoBrowser'
  # 图片浏览
  s.dependency 'JXPhotoBrowser'
  # 通用选择器
  s.dependency 'BRPickerView'
  # 日历选择器
  s.dependency 'Fastis'
  # banner轮播
  s.dependency 'FSPagerView'
  
  # 键盘
  s.dependency 'IQKeyboardManagerSwift'
  
  s.dependency 'SwiftyUserDefaults'
  
  # oc
  s.dependency 'MJRefresh'

end
