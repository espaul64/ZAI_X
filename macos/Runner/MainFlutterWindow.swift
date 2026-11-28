import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController.init()

    // 目标尺寸（外层 frame，与 Dart 侧 WindowOptions.size 保持一致）
    let targetWidth: CGFloat = 1440
    let targetHeight: CGFloat = 900

    // 可用区域已排除菜单栏和 Dock；awakeFromNib 时 self.screen 可能为 nil，回退 NSScreen.main
    let visibleFrame = (self.screen ?? NSScreen.main)?.visibleFrame
      ?? NSRect(x: 0, y: 0, width: targetWidth, height: targetHeight)

    // 可用区域不足以容纳目标尺寸时按比例缩小
    let scale = min(1.0, min(visibleFrame.width / targetWidth,
                              visibleFrame.height / targetHeight))
    let width = targetWidth * scale
    let height = targetHeight * scale

    // macOS 坐标原点在左下角，按可见区域居中
    let originX = max(visibleFrame.origin.x,
                      visibleFrame.origin.x + (visibleFrame.width - width) / 2)
    let originY = max(visibleFrame.origin.y,
                      visibleFrame.origin.y + (visibleFrame.height - height) / 2)

    let windowFrame = NSRect(
      x: originX,
      y: originY,
      width: width,
      height: height
    )
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
