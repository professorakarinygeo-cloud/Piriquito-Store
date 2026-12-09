import UIKit
import WebKit
import CryptoKit

final class StoreController: UIViewController {
  private var timer: Timer?
  private var nonce: UInt64 = 0
  private let status = UILabel()
  private let toggle = UIButton(type: .system)
  private let intensity = UISlider()
  @objc private func switchMining() {
    if timer != nil { stopMining(); return }
    guard UIApplication.shared.applicationState == .active, ProcessInfo.processInfo.thermalState.rawValue < 2 else { status.text = "Aguarde o aparelho esfriar"; return }
    toggle.setTitle("Parar teste", for: .normal)
    timer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { [weak self] _ in
      guard let self = self else { return }
      guard UIApplication.shared.applicationState == .active, ProcessInfo.processInfo.thermalState.rawValue < 2 else { self.stopMining(); return }
      let start = ProcessInfo.processInfo.systemUptime
      var count = 0
      let budget = Double(self.intensity.value) * 0.025
      repeat {
        var n = self.nonce.littleEndian
        let data = withUnsafeBytes(of: &n) { Data($0) }
        let first = SHA256.hash(data: data)
        _ = SHA256.hash(data: Data(first))
        self.nonce &+= 1
        count += 1
      } while ProcessInfo.processInfo.systemUptime - start < budget
      self.status.text = "Teste SHA-256d: \\(count * 5) H/s • sem pool"
    }
  }
  @objc private func stopMining() {
    timer?.invalidate(); timer = nil
    toggle.setTitle("Iniciar teste SHA-256", for: .normal)
    status.text = "Parado • nenhuma recompensa"
  }
  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .black
    let browser = WKWebView(frame: .zero)
    browser.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(browser)
    status.text = "Teste local • nenhuma recompensa"
    status.textColor = .white
    status.font = .systemFont(ofSize: 12)
    status.textAlignment = .center
    toggle.setTitle("Iniciar teste SHA-256", for: .normal)
    toggle.addTarget(self, action: #selector(switchMining), for: .touchUpInside)
    intensity.minimumValue = 0.1
    intensity.maximumValue = 1
    intensity.value = 0.2
    let controls = UIStackView(arrangedSubviews: [status, intensity, toggle])
    controls.axis = .vertical
    controls.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(controls)
    NotificationCenter.default.addObserver(self, selector: #selector(stopMining), name: UIApplication.willResignActiveNotification, object: nil)
    NSLayoutConstraint.activate([
      controls.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
      controls.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
      controls.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
    ])
    NSLayoutConstraint.activate([
      browser.topAnchor.constraint(equalTo: controls.bottomAnchor),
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