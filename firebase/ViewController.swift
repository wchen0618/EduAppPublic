import UIKit
import WebKit
import FirebaseAppDistribution

class ViewController: UIViewController {
    
    private var webView: WKWebView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupWebView()
        checkForUpdates()
        loadHomePage()
    }
    
    private func setupWebView() {
        let webConfiguration = WKWebViewConfiguration()
        webView = WKWebView(frame: .zero, configuration: webConfiguration)
        webView.translatesAutoresizingMaskIntoConstraints = false
        webView.navigationDelegate = self
        
        view.addSubview(webView)
        
        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func checkForUpdates() {
        // Check for new app distribution releases
        AppDistribution.appDistribution().checkForUpdate { updateAvailable, error in
            if let error = error {
                print("⚠️ Error checking for updates: \(error.localizedDescription)")
                return
            }
            
            if updateAvailable {
                self.showUpdateAlert()
            } else {
                print("✅ App is up to date")
            }
        }
    }
    
    private func showUpdateAlert() {
        let alert = UIAlertController(
            title: "New Version Available",
            message: "A new version of the app is available. Would you like to update?",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Update", style: .default) { _ in
            AppDistribution.appDistribution().signInTester { error in
                if let error = error {
                    print("⚠️ Sign in error: \(error.localizedDescription)")
                } else {
                    print("✅ Signed in as tester")
                }
            }
        })
        
        alert.addAction(UIAlertAction(title: "Later", style: .cancel))
        
        present(alert, animated: true)
    }
    
    private func loadHomePage() {
        // Try to load from bundle first
        if let htmlPath = Bundle.main.path(forResource: "home", ofType: "html"),
           let htmlString = try? String(contentsOfFile: htmlPath, encoding: .utf8) {
            let baseURL = Bundle.main.bundleURL
            webView.loadHTMLString(htmlString, baseURL: baseURL)
            print("✅ Loaded home.html from bundle")
        }
        // Try to load from Documents directory (for development/testing)
        else if let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first,
                 let htmlPath = documentsPath.appendingPathComponent("home.html").path,
                 FileManager.default.fileExists(atPath: htmlPath),
                 let htmlString = try? String(contentsOfFile: htmlPath, encoding: .utf8) {
            let baseURL = documentsPath
            webView.loadHTMLString(htmlString, baseURL: baseURL)
            print("✅ Loaded home.html from Documents")
        }
        // Fallback to remote URL
        else if let url = URL(string: "https://your-app-domain.com/home.html") {
            let request = URLRequest(url: url)
            webView.load(request)
            print("✅ Loading from remote URL")
        } else {
            // Fallback to a simple welcome page
            loadFallbackPage()
        }
    }
    
    private func loadFallbackPage() {
        let htmlString = """
        <!DOCTYPE html>
        <html>
        <head>
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <style>
                body {
                    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                    display: flex;
                    justify-content: center;
                    align-items: center;
                    height: 100vh;
                    margin: 0;
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                    color: white;
                    text-align: center;
                    padding: 20px;
                }
                h1 { font-size: 2.5em; margin-bottom: 0.5em; }
                p { font-size: 1.2em; opacity: 0.9; }
                .error { font-size: 0.9em; margin-top: 2em; opacity: 0.7; }
            </style>
        </head>
        <body>
            <div>
                <h1>🎓 Education App</h1>
                <p>Welcome to Firebase App Distribution!</p>
                <p class="error">HTML files not found. Please add home.html to the app bundle.</p>
            </div>
        </body>
        </html>
        """
        webView.loadHTMLString(htmlString, baseURL: nil)
        print("⚠️ Using fallback HTML")
    }
}

extension ViewController: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        print("✅ Page loaded successfully")
    }
    
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        print("❌ Failed to load page: \(error.localizedDescription)")
        loadFallbackPage()
    }
    
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        // Allow all navigation
        decisionHandler(.allow)
    }
}

