import UIKit

/// Used to load assets from Lightbox bundle
class AssetManager {

  static func image(_ named: String) -> UIImage? {
    #if SWIFT_PACKAGE
    let bundle = Bundle.module
    #else
    let bundle = Bundle(for: AssetManager.self)
    #endif
    return UIImage(named: "Lightbox.bundle/\(named)", in: bundle, compatibleWith: nil)
  }
}
