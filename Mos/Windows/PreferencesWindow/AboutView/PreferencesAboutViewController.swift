// Adapted from Mos by Caldis, 2017–2026. CC BY-NC 4.0.
import Cocoa

final class PreferencesAboutViewController: NSViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        let icon = NSImageView(frame: NSRect(x: 15, y: 48, width: 92, height: 92))
        icon.image = NSApp.applicationIconImage
        icon.imageScaling = .scaleProportionallyUpOrDown
        view.addSubview(icon)
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
        let title = NSTextField(labelWithString: "LumaMos  \(version)")
        title.font = .systemFont(ofSize: 22, weight: .semibold)
        title.frame = NSRect(x: 120, y: 105, width: 314, height: 30)
        view.addSubview(title)
        let subtitle = NSTextField(labelWithString: NSLocalizedString("On-device mouse controls", comment: "About subtitle"))
        subtitle.frame = NSRect(x: 120, y: 82, width: 314, height: 20)
        view.addSubview(subtitle)
        let credit = NSTextField(labelWithString: "Mos 4.4.1  ·  © 2017–2026 Caldis  ·  CC BY-NC 4.0")
        credit.font = .systemFont(ofSize: 11)
        credit.textColor = .secondaryLabelColor
        credit.frame = NSRect(x: 120, y: 60, width: 314, height: 18)
        view.addSubview(credit)
        let actions: [(String, Selector)] = [
            (NSLocalizedString("Welcome", comment: "Show welcome window"), #selector(welcome)),
            (NSLocalizedString("Local help", comment: "Offline help"), #selector(helpPanel)),
            (NSLocalizedString("License", comment: "About license"), #selector(licensePanel))
        ]
        for (index, action) in actions.enumerated() {
            let button = NSButton(title: action.0, target: self, action: action.1)
            button.frame = NSRect(x: 14 + CGFloat(index) * 142, y: 14, width: 138, height: 32)
            view.addSubview(button)
        }
    }

    @objc private func welcome() {
        WindowManager.shared.showWindow(withIdentifier: WINDOW_IDENTIFIER.introductionWindowController, withTitle: "")
    }

    private func showInfo(_ title: String, _ body: String) {
        let panel = NSAlert()
        panel.messageText = title
        panel.informativeText = body
        panel.runModal()
    }

    @objc private func helpPanel() {
        showInfo(NSLocalizedString("Local help", comment: "Offline help"),
                 NSLocalizedString("Enable LumaMos in System Settings → Privacy & Security → Accessibility. Adjust scrolling and buttons from the menu bar. If you hide the menu icon, reopen LumaMos to access settings. User scripts and other apps can access the network independently.", comment: "Offline setup"))
    }

    @objc private func licensePanel() {
        showInfo(NSLocalizedString("License", comment: "About license"), """
        LumaMos · 流光鼠标
        Noncommercial adaptation of Mos 4.4.1
        © 2017–2026 Caldis. All rights reserved.
        https://github.com/Caldis/Mos/tree/4.4.1
        CC BY-NC 4.0 · https://creativecommons.org/licenses/by-nc/4.0/
        Modified branding, signing and packaging. Removed online updates and web links. No endorsement or warranty.
        非商业改编，已更换品牌、签名和打包方式，移除联网更新及外部跳转。原作者未为本版本背书。
        """)
    }
}
