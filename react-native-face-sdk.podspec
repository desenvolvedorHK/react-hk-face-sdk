require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "react-native-face-sdk"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.description  = <<-DESC
                  react-native-face-sdk
                   DESC
  s.homepage     = "https://github.com/github_account/react-native-face-sdk"
  s.license      = "MIT"
  # s.license    = { :type => "MIT", :file => "FILE_LICENSE" }
  s.authors      = { "Your Name" => "yourname@email.com" }
  s.platforms    = { :ios => "13.0" }
  s.source       = { :git => "https://github.com/github_account/react-native-face-sdk.git", :tag => "#{s.version}" }

  s.source_files = "ios/**/*.{h,m,swift}"
  s.requires_arc = true

  s.dependency "React"

  s.preserve_paths = 'ios/Frameworks/**/*'
  s.vendored_frameworks = 'ios/Frameworks/FaceSdk.framework', 'ios/Frameworks/fsdk.framework', 'ios/Frameworks/IBetaPlugin.framework'
  s.pod_target_xcconfig = { 
    "OTHER_LDFLAGS" => "-framework FaceSdk -framework fsdk"
  }

end

