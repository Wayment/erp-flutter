
platform :ios, '13.0'
inhibit_all_warnings!
use_frameworks!

flutter_application_path = '../../Flutter/erp_module'
load File.join(flutter_application_path, '.ios', 'Flutter', 'podhelper.rb')

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings["EXCLUDED_ARCHS[sdk=iphonesimulator*]"] = "arm64"
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
   end
  end
  flutter_post_install(installer)
end

# 提取共用 pod 配置的方法
def common_pods
  pod 'MarkhorKit', :path => '../MarkhorKit'
#  pod 'MarkhorKit', :git => '../MarkhorKit', :commit => 'efc3dd3159a31e1364b997e80a63b94b23920abb'
  # pod 'Bugly'
  pod 'FLEX', :configurations => ['Debug']
  
end

target 'ERP' do
  common_pods
  install_all_flutter_pods(flutter_application_path)
end

target 'ERP-Dev' do
  common_pods
  install_all_flutter_pods(flutter_application_path)
end
