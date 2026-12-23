<p align="center"><img src="Mos/Assets.xcassets/AppIcon.appiconset/Base-256.png" width="132" alt="流光鼠标的极光蓝图标"></p>
<h1 align="center">流光鼠标 · LumaMos</h1>
<p align="center">macOS 菜单栏鼠标工具 · 本地滚动处理 · 无内置更新检查</p>

[版本下载](https://github.com/yaa668/LumaMos/releases) · [安装与卸载](INSTALL.md) · [验证范围](VERIFICATION.md) · [开发进度](PROGRESS.md)

### 如何使用

将应用拖入「应用程序」后启动，在辅助功能中授权。用菜单栏鼠标图标打开偏好设置。建议先退出原版 Mos 或其他同时处理滚轮的应用。隐藏菜单栏图标后，双击应用即可重新打开设置。

- 按水平和垂直方向分别设置平滑、反转、步长、速度和持续时间。可选模拟触控板滚动。
- 按应用继承或覆盖全局设置。可绑定侧键、滚轮、组合键、系统操作、本地程序、文件和脚本。
- 保留 Logi HID++ 接收器和蓝牙设备处理。具体表现取决于鼠标型号与系统权限。
- 移除应用更新框架、后台检查、手动更新及网页入口。关于页内含本地帮助、作者与授权信息。
- 设置使用独立标识 com.yaa668.lumamos。升级请退出应用再手动覆盖。用户选择的应用和脚本仍可能独立联网。

### 构建

需要安装完整 Xcode 26 的 Mac，首次解析 Swift 包时需要联网。已安装程序无需下载运行资源。开发工程保留 Mos 目标名及原测试模块名，以便与上游对照。

~~~bash
python3 scripts/qa/offline.py
bash scripts/qa/lint-logi-boundary.sh
xcodebuild -project Mos.xcodeproj -scheme Debug -destination 'platform=macOS' -testPlan Debug test
xcodebuild -project Mos.xcodeproj -scheme Debug -configuration Release -destination 'generic/platform=macOS' -derivedDataPath "$PWD/build/dd" ONLY_ACTIVE_ARCH=NO ARCHS="arm64 x86_64" build
bash scripts/package.sh "$PWD/build/dd"
~~~

输出在 dist。默认使用 ad hoc 签名，未公证。没有虚拟 HID 的专用签名权限时，iPhone 镜像应用无法使用专用的连续滚动路径。常规鼠标处理不依赖该权限。

### 来源与许可

基于 [Caldis/Mos 4.4.1](https://github.com/Caldis/Mos/tree/d482cf5c72024dd9f6eff82838903de3ca0582b7) 进行非商业改编。© 2017–2026 Caldis。遵循 [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/)，参见 [LICENSE](LICENSE) 与 [依赖声明](Mos/Notices.txt)。本版修改了品牌、更新模块、外部跳转、构建签名及安装包。与原项目独立，未获原作者背书。请勿上传至 App Store。
