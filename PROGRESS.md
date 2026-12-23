### 1.0.0 首次发布的断点

- [开发源码和说明](https://github.com/yaa668/LumaMos/tree/develop) · [原版快照](https://github.com/yaa668/LumaMos/tree/upstream-mos-4.4.1)
- [源码检查与 macOS 构建 #4](https://github.com/yaa668/LumaMos/actions/runs/51234611187) 对应 56e6e96061c9bcc772c9b7bcc03dd21223e8b261。Swift 语法解析、源码和依赖检查已通过。
- [发布工作流](https://github.com/yaa668/LumaMos/actions/workflows/verified-release.yml) 仅接受该次构建验证通过的安装包。首次发布直接复用该产物，确认开发分支未变、下载校验、合并、发布。无需保持对话在线。失败时从失败步骤继续，若修复改变提交，请同步核对提交和运行编号。
- [安装与卸载](https://github.com/yaa668/LumaMos/blob/develop/INSTALL.md) · [验证范围](https://github.com/yaa668/LumaMos/blob/develop/VERIFICATION.md) · [正式版本](https://github.com/yaa668/LumaMos/releases)

<img src="branding/LumaMos-1024.png" width="120" alt="流光鼠标极光蓝图标">

# 流光鼠标 LumaMos 1.0.0

- [x] 确认非商业改编计划。固定 Caldis/Mos 4.4.1，保留原版滚动、按键、脚本、应用配置、Logi 设备支持及必要的本地权限。
- [x] 保存 upstream-mos-4.4.1 原始快照，建立 develop。
- [x] 移除 Sparkle、更新入口、外站跳转及相关设置。保留用户主动运行的脚本、应用和文件。
- [x] 极光蓝应用图标、单色菜单栏、中文名流光鼠标、英文名 LumaMos、com.yaa668.lumamos。
- [x] 静态检查通过，原滚动核心、按键核心与设备集成代码已比对，安装与验证说明已补齐。
- [ ] 工程检查、macOS 测试及通用 DMG。记录签名、离线及硬件实测范围。
- [ ] 核对产物后合并 main 并发布。

## 中断后继续

先检查本文件、develop 的最新提交及 Actions 结果。若尚未生成 develop，从 main 最近完成的步骤继续。禁止覆盖已有工作。保留上游版权和 CC BY-NC 4.0 授权，标明修改。运行期离线范围为本程序自身，用户脚本和其他应用独立运行。

### 构建检查点

原始提交 d482cf5c72024dd9f6eff82838903de3ca0582b7，快照分支的 Pages 工作流以纯文本保存。离线化 7b35a62，品牌资源 0965399。检查 .github/workflows/build.yml 最新运行，查看 test-log、release-log 和 LumaMos-1.0.0 三个产物。若失败，修复对应步骤后在 develop 推送继续。无 Apple 专用虚拟 HID 授权的构建保留 iPhone 镜像适配器，按上游逻辑跳过不可用的虚拟设备。

在 develop 验证完成后，快进 main 到对应的已测提交。main 推送会再次构建，只有源码检查、macOS 测试、打包检查和启动检查均成功，才会创建 v1.0.0 并附上安装包和校验值。已发布版本不覆盖。
