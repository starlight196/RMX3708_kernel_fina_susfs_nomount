# realme GT Neo5 240W · RMX3708

这份仓库保存了在 RMX3708 上实测可启动的 Linux 5.10.236 内核源码，包含内置的 FinaSU、SUSFS 和 NoMount。适用记录限于这台设备与当时的固件。仓库仅收录源码和配置。

| 项目 | 实测构建记录 |
| --- | --- |
| 机型 | realme GT Neo5 240W（RMX3708，SM8475） |
| 测试固件 | `RMX3708_16.0.5.1320(CN01)`，Android 16 |
| 内核基线 | realme Android B 公开源码，Linux 5.10.236。该固件的原厂内核为 5.10.246 |
| FinaSU | v2.1.0，原构建驱动版本 33447 |
| SUSFS | v2.4.0，`gki-android12-5.10` |
| NoMount | v2.4.0，来自 FinaSU 收录的内核端源码 |

## 源码目录

- [kernel_platform/common](kernel_platform/common) 包含实际使用的内核源码及本地改动。
- [kernel_platform/rmx3708-config](kernel_platform/rmx3708-config) 和 [build.config.rmx3708](kernel_platform/common/build.config.rmx3708) 保存设备配置。
- [kernel_platform/msm-kernel](kernel_platform/msm-kernel) 和 [vendor](vendor) 保存平台及厂商源码。
- [FinaSU/kernel](FinaSU/kernel)、[FinaSU/uapi](FinaSU/uapi) 和 [NoMount](FinaSU/userspace/nomount) 保存内核端所需的 FinaSU 文件。
- [SUSFS](kernel_platform/common/fs/susfs.c) 和相关头文件已包含在 common 源码树中。

## 快照范围

原实测 boot 的内核段与构建输出 `Image` 逐字节一致。两者的 SHA-256 均为 `606b0797fa769d6f34828ebaedd54f7312200c37e7a8e4fc0a634450b5b85cae`。

仓库保留源码内容和可执行权限，将工程内链接改为相对路径。请使用支持符号链接和区分文件名大小写的文件系统。外部工具链只记录[路径映射](docs/tool-links.tsv)，不含本机工具、编译产物、分区备份、管理器 APK 或镜像。

## FinaSU 驱动版本

本仓库把 FinaSU 直接收录在源码树中。普通克隆和浅克隆都从 [snapshot-version.mk](FinaSU/kernel/snapshot-version.mk) 读取上游 v2.1.0 的版本信息。原独立仓库在提交 `4a9b5d6a` 时有 3,447 个提交，按上游公式得到驱动版本 `33447`，完整标识为 `v2.1.0-4a9b5d6a@HEAD`。若使用独立的 FinaSU Git 仓库，Kbuild 仍优先读取它的 Git 历史。

更新驱动时，请从对应版本的完整 FinaSU 仓库同步提交数、标签、短提交号和分支信息。Linux 内核自身使用本仓库的提交号和时间戳。上面的镜像哈希与开机记录仅对应原始实测构建。

## 代码贡献者

- [starlight196](https://github.com/starlight196) 负责仓库维护和 RMX3708 真机测试。
- [OpenAI Codex](https://github.com/codex)（AI 编程助手）协助整理内核源码、[修复 FinaSU 驱动版本识别](https://github.com/starlight196/RMX3708_kernel_fina_susfs_nomount/commit/9f396a5b1e69c3ffba11f4ead2cf8494953befcf)，并验证浅克隆构建。

## 来源与许可

[上游版本及工具记录](docs/sources.md) 列出了原工程各组件的提交号。各文件保留原有版权及许可声明，包括 [Linux](kernel_platform/common/COPYING)、[FinaSU 内核端](FinaSU/kernel/LICENSE)、[SUSFS](docs/licenses/SUSFS-LICENSE) 和 [NoMount](FinaSU/userspace/nomount/LICENSE) 的许可文件。
