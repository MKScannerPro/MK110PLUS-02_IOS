Pod::Spec.new do |s|
  s.name             = 'MKGatewayMeteringTwo'
  s.version          = '0.0.1'
  s.summary          = 'A short description of MKGatewayMeteringTwo.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/lovexiaoxia/MKGatewayMeteringTwo'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKGatewayMeteringTwo.git', :tag => s.version.to_s }
  s.ios.deployment_target = '14.0'
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKGatewayMeteringTwo' => ['MKGatewayMeteringTwo/Assets/*.png']
  }
  
  # ========== 公共依赖 ==========
  s.dependency 'MLInputDodger'
  s.dependency 'MKBaseModuleLibrary'
  s.dependency 'MKCustomUIModule'
  s.dependency 'MKScannerCommonModule'
  
  # ========== Target 层 ==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKGatewayMeteringTwo/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKGatewayMeteringTwo/Functions'
  end
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKGatewayMeteringTwo/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'CTMediator'
  end
  
  # ========== DeviceModel 层 ==========
  s.subspec 'DeviceModel' do |ss|
    ss.source_files = 'MKGatewayMeteringTwo/Classes/DeviceModel/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKGatewayMeteringTwo/SDK'
  end
  
  # ========== 数据库层 ==========
  s.subspec 'DatabaseManager' do |ss|
    ss.source_files = 'MKGatewayMeteringTwo/Classes/DatabaseManager/**/*.{h,m}'
    ss.dependency 'MKGatewayMeteringTwo/SDK'
    ss.dependency 'FMDB'
    ss.dependency 'MKGatewayMeteringTwo/DeviceModel'
  end
  
  # ========== SDK 层 ==========
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKGatewayMeteringTwo/Classes/SDK/**/*.{h,m}'
    ss.dependency 'MKBaseBleModule'
    ss.dependency 'MKBaseMQTTModule'
  end
  
  # ========== 登录管理 ==========
  s.subspec 'LoginManager' do |ss|
    ss.source_files = 'MKGatewayMeteringTwo/Classes/LoginManager/**/*.{h,m}'
    ss.dependency 'MKIotCloudManager'
  end
  
  # ========== 扫描模块管理 ==========
  s.subspec 'ScannerModuleManager' do |ss|
    ss.source_files = 'MKGatewayMeteringTwo/Classes/ScannerModuleManager/**/*.{h,m}'
    ss.dependency 'MKScannerCommonModule'
    ss.dependency 'MKGatewayMeteringTwo/SDK'
  end
  
  # ========== 完整功能层（包含所有页面）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKGatewayMeteringTwo/Classes/Functions/**/*.{h,m}'
    
    ss.dependency 'MKGatewayMeteringTwo/SDK'
    ss.dependency 'MKGatewayMeteringTwo/DatabaseManager'
    ss.dependency 'MKGatewayMeteringTwo/DeviceModel'
    ss.dependency 'MKGatewayMeteringTwo/CTMediator'
    ss.dependency 'MKGatewayMeteringTwo/LoginManager'
    ss.dependency 'MKGatewayMeteringTwo/ScannerModuleManager'
  end
  
end
