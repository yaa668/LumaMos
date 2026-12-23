# 流光鼠标 LumaMos 1.0.0

- [x] 确认非商业改编计划。固定 Caldis/Mos 4.4.1，保留原版滚动、按键、脚本、应用配置、Logi 设备支持及必要的本地权限。
- [x] 保存 upstream-mos-4.4.1 原始快照，建立 develop。
- [x] 移除 Sparkle、更新入口、外站跳转及相关设置。保留用户主动运行的脚本、应用和文件。
- [x] 极光蓝应用图标、单色菜单栏、中文名流光鼠标、英文名 LumaMos、com.yaa668.lumamos。
- [ ] 工程检查、macOS 测试及通用 DMG。记录签名、离线及硬件实测范围。
- [ ] 核对产物后合并 main 并发布。

## 中断后继续

先检查本文件、develop 的最新提交及 Actions 结果。若尚未生成 develop，从 main 最近完成的步骤继续。禁止覆盖已有工作。保留上游版权和 CC BY-NC 4.0 授权，标明修改。运行期离线范围为本程序自身，用户脚本和其他应用独立运行。

### 构建检查点

原始提交 d482cf5c72024dd9f6eff82838903de3ca0582b7，快照分支的 Pages 工作流以纯文本保存。离线化 7b35a62，品牌资源 0965399。检查 .github/workflows/build.yml 最新运行，查看 test-log、release-log 和 LumaMos-1.0.0 三个产物。若失败，修复对应步骤后在 develop 推送继续。无 Apple 专用虚拟 HID 授权的构建保留 iPhone 镜像适配器，按上游逻辑跳过不可用的虚拟设备。
