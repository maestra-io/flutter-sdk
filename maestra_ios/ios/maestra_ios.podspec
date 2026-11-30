#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint maestra_ios.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'maestra_ios'
  s.version          = '3.0.0'
  s.summary          = 'Maestra Flutter SDK'
  s.description      = <<-DESC
The implementation of 'maestra' plugin for the iOS platform
                       DESC
  s.homepage         = 'https://github.com/maestra-io/flutter-sdk'
  s.license          = { :type => 'Proprietary', :file => '../LICENSE' }
  s.author           = { 'Maestra' => 'support@maestra.io' }
  s.source           = { :path => '.' }
  s.source_files = 'maestra_ios/Sources/maestra_ios/**/*.swift', 'Classes/MaestraFlutterAppDelegate.{h,m}'
  s.dependency 'Flutter'
  s.dependency 'Maestra', '3.0.0'
  s.dependency 'MaestraNotifications', '3.0.0'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end