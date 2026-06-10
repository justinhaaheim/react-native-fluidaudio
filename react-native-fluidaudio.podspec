require 'json'

package = JSON.parse(File.read(File.join(__dir__, 'package.json')))

Pod::Spec.new do |s|
  s.name         = "react-native-fluidaudio"
  s.version      = package['version']
  s.summary      = package['description']
  s.homepage     = package['homepage']
  s.license      = package['license']
  s.authors      = package['author']

  s.platforms    = { :ios => "17.0" }
  s.source       = { :git => package['repository']['url'], :tag => "#{s.version}" }

  s.swift_version = "5.10"

  # React Native dependencies
  s.dependency "React-Core"

  # FluidAudio dependency.
  # NOTE: CocoaPods trunk only publishes FluidAudio up to 0.7.8. To use newer
  # FluidAudio (>= 0.8, currently 0.15.x) the consuming app must point the
  # `FluidAudio` pod at a git tag (or use cocoapods-spm), since the version is
  # not on trunk. The relaxed constraint below accepts those newer versions.
  s.dependency "FluidAudio", ">= 0.7"

  s.ios.frameworks = "CoreML", "AVFoundation", "Accelerate", "UIKit"

  # Source files - Legacy Bridge architecture only
  s.source_files = "ios/**/*.{h,m,mm,swift}"

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'SWIFT_COMPILATION_MODE' => 'wholemodule',
    'CLANG_CXX_LANGUAGE_STANDARD' => 'c++17',
    'ARCHS[sdk=iphonesimulator*]' => 'arm64',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386 x86_64',
    'ARCHS[sdk=iphoneos*]' => 'arm64'
  }
end
