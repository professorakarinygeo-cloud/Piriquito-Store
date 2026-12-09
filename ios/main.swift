import UIKit
import WebKit

final class StoreController: UIViewController {
  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .black
    let browser = WKWebView(frame: .zero)
    browser.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(browser)
    NSLayoutConstraint.activate([
      browser.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
      browser.bottomAnchor.constraint(equalTo: view.bottomAnchor),
      browser.leadingAnchor.constraint(equalTo: view.leadingAnchor),
      browser.trailingAnchor.constraint(equalTo: view.trailingAnchor)
    ])
    if let path = Bundle.main.path(forResource: "index", ofType: "html", inDirectory: "web") {
      let url = URL(fileURLWithPath: path)
      browser.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
    }
  }
}

@main final class PiriquitoStoreApp: UIResponder, UIApplicationDelegate {
  var window: UIWindow?
  func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    let window = UIWindow(frame: UIScreen.main.bounds)
    window.rootViewController = StoreController()
    window.makeKeyAndVisible()
    self.window = window
    return true
  }
}