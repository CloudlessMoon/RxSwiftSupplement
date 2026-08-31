Pod::Spec.new do |s|
  s.name             = "RxSwiftSupplement"

  s.version          = "5.0.0"
  s.platform         = :ios, "15.0"
  s.swift_versions   = ["5.9"]
  s.requires_arc     = true
  
  s.summary          = "RxSwift Supplement"
  s.homepage         = "https://github.com/CloudlessMoon/RxSwiftSupplement"
  s.license          = "MIT"
  s.author           = "CloudlessMoon"
  s.source           = { :git => "https://github.com/CloudlessMoon/RxSwiftSupplement.git", :tag => "#{s.version}" }
    
  # Core dependency
  s.dependency "ThreadSafe", "~> 2.0"
  s.dependency "RxSwift",  "~> 6.0"
  s.dependency "RxRelay",  "~> 6.0"

  s.subspec "Core" do |ss|
    ss.source_files = "Sources/Core/**/*.{swift}"
  end

  s.subspec "PropertyWrapper" do |ss|
    ss.source_files = "Sources/PropertyWrapper/**/*.{swift}"
    ss.dependency "RxSwiftSupplement/Core"
  end

  s.subspec "DisposeBag" do |ss|
    ss.source_files = "Sources/DisposeBag/**/*.{swift}"
    ss.dependency "RxSwiftSupplement/Core"
  end
end