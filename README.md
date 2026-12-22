# realme GT Neo5 240W · RMX3708

本仓库收录 realme GT Neo5 240W 的 Linux 5.10.236 内核源码与设备配置，内置 FinaSU、SUSFS 和 NoMount。

## 当前版本

| 组件 | 版本 |
| --- | --- |
| 目标机型 | realme GT Neo5 240W（RMX3708，SM8475） |
| 内核基线 | realme Android B 公开源码，Linux 5.10.236 |
| FinaSU | [v2.1.1](https://github.com/LyraVoid/FinaSU/releases/tag/v2.1.1)，驱动 33448，UAPI 7 |
| SUSFS | v2.4.0，`gki-android12-5.10` |
| NoMount | v2.4.0，来自 FinaSU 收录的内核端源码 |

**管理器与驱动须配套更新到 v2.1.1。** [上游修复](https://github.com/LyraVoid/FinaSU/commit/19ab34b16668c09dc62a544b1d6f500712c61807)恢复了 fastbootd 救援、UID 策略快照和变更通知的接口编号。新旧版本都显示 UAPI 7，请同时核对驱动版本。新版管理器应显示 `33448-7`。

## 源码目录

- [kernel_platform/common](kernel_platform/common) 包含实际使用的内核源码及本地改动。
- [kernel_platform/rmx3708-config](kernel_platform/rmx3708-config) 和 [build.config.rmx3708](kernel_platform/common/build.config.rmx3708) 保存设备配置。
- [kernel_platform/msm-kernel](kernel_platform/msm-kernel) 和 [vendor](vendor) 保存平台及厂商源码。
- [FinaSU/kernel](FinaSU/kernel)、[FinaSU/uapi](FinaSU/uapi) 和 [NoMount](FinaSU/userspace/nomount) 保存内核端所需的 FinaSU 文件。
- [SUSFS](kernel_platform/common/fs/susfs.c) 和相关头文件已包含在 common 源码树中。

## 历史实测记录

以下记录对应 FinaSU v2.1.0（33447），不代表 v2.1.1 已通过真机验证。

- 测试设备为 RMX3708，固件 `RMX3708_16.0.5.1320(CN01)`，Android 16，原厂内核为 5.10.246。
- 原实测 boot 中的内核与当时的 `Image` 一致，SHA-256 为 `606b0797fa769d6f34828ebaedd54f7312200c37e7a8e4fc0a634450b5b85cae`。
- [9f396a5b](https://github.com/starlight196/RMX3708_kernel_fina_susfs_nomount/commit/9f396a5b1e69c3ffba11f4ead2cf8494953befcf) 的浅克隆构建已在该设备上临时启动。不同提交生成的镜像哈希可能不同。

## 构建与版本记录

仓库使用相对符号链接，请在支持符号链接和区分文件名大小写的文件系统上检出。外部工具链需按[路径映射](docs/tool-links.tsv)配置。仓库不含工具链、编译产物、管理器 APK 或镜像。

普通克隆和浅克隆都从 [snapshot-version.mk](FinaSU/kernel/snapshot-version.mk) 读取 FinaSU 上游版本信息。提交 `19ab34b1` 的历史计数为 3,448，按上游公式得到驱动版本 `33448`，完整标识为 `v2.1.1-19ab34b1@HEAD`。若使用独立的 FinaSU Git 仓库，Kbuild 优先读取该仓库的 Git 历史。

更新驱动时，请从对应版本的完整 FinaSU 仓库同步提交数、标签、短提交号和分支信息。Linux 内核自身使用本仓库的提交号和时间戳。

## 代码贡献者

- [starlight196](https://github.com/starlight196) 负责仓库维护和 RMX3708 真机测试。
- [OpenAI Codex](https://github.com/codex)（AI 编程助手）协助整理内核源码、[修复 FinaSU 驱动版本识别](https://github.com/starlight196/RMX3708_kernel_fina_susfs_nomount/commit/9f396a5b1e69c3ffba11f4ead2cf8494953befcf)，并验证浅克隆构建。

## 来源与许可

[上游版本及工具记录](docs/sources.md) 列出了原工程各组件的提交号。各文件保留原有版权及许可声明，包括 [Linux](kernel_platform/common/COPYING)、[FinaSU 内核端](FinaSU/kernel/LICENSE)、[SUSFS](docs/licenses/SUSFS-LICENSE) 和 [NoMount](FinaSU/userspace/nomount/LICENSE) 的许可文件。
