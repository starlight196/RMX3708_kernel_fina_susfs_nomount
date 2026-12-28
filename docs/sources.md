# 原工程来源

## 源码基线

| 项目 | 提交 |
| --- | --- |
| [realme common](https://github.com/realme-kernel-opensource/realme_GTneo5_GTneo5-240W_GT3-240W-AndroidB-common-source/commit/e30ca8ff10a00d0ca0f1f66f1b043d27006585cf) | `e30ca8ff10a00d0ca0f1f66f1b043d27006585cf` |
| [realme kernel](https://github.com/realme-kernel-opensource/realme_GTneo5_GTneo5-240W_GT3-240W-AndroidB-kernel-source/commit/0fd25ffc87d9b4febcb3f43603d204f0a739f08c) | `0fd25ffc87d9b4febcb3f43603d204f0a739f08c` |
| [realme vendor](https://github.com/realme-kernel-opensource/realme_GTneo5_GTneo5-240W_GT3-240W-AndroidB-vendor-source/commit/a4f6778f879057e73d719cb8b545e667152dd3ea) | `a4f6778f879057e73d719cb8b545e667152dd3ea` |
| [FinaSU v2.2.1](https://github.com/LyraVoid/FinaSU/commit/1da3052fbf4020d8887cd405555512fb7f7e42b6) | `1da3052fbf4020d8887cd405555512fb7f7e42b6` |
| [SUSFS v2.4.0](https://gitlab.com/simonpunk/susfs4ksu/-/commit/6f9968f20f0afa11a21f40ed159262c3b3881c73) | `6f9968f20f0afa11a21f40ed159262c3b3881c73` |
| [NoMount v2.4.0](https://github.com/maxsteeel/nomount/commit/950d2ca6193d26fcd460e39397c31758e04d06ae) | `950d2ca6193d26fcd460e39397c31758e04d06ae` |

以上为原始基线，快照还包含本地改动。NoMount 对应文件及校验值见 [UPSTREAM.md](../FinaSU/userspace/nomount/UPSTREAM.md)。

## RMX3708 兼容性调整

FinaSU v2.2.1 引用的 FUSE 辅助函数在本机所用的 SUSFS 5.10 分支中缺失。此快照沿用本机内核的目录读取行为，找不到缓存 inode 时保留该目录项。未从其他内核移植该功能。

## 原构建环境

Android Clang 12.0.5（r416183b，7284624），Linux x86_64。

| 项目 | 提交 |
| --- | --- |
| [build-tools](https://android.googlesource.com/platform/prebuilts/build-tools/+/cfedc16ec3deb680fca6fe2aff44a1837a97b50d) | `cfedc16ec3deb680fca6fe2aff44a1837a97b50d` |
| [host-sysroot](https://android.googlesource.com/platform/prebuilts/gcc/linux-x86/host/x86_64-linux-glibc2.17-4.8/+/4e6f66acf138d40d9a80be24b275abb9c6eed729) | `4e6f66acf138d40d9a80be24b275abb9c6eed729` |
| [kernel-build-tools](https://android.googlesource.com/kernel/prebuilts/build-tools/+/ca5b087f88c0302ff66f59a6f26be663e92baf15) | `ca5b087f88c0302ff66f59a6f26be663e92baf15` |
| [kernel-configs](https://android.googlesource.com/kernel/configs/+/c10b7ea022edc356d37c092d7ca46bcb860f8a90) | `c10b7ea022edc356d37c092d7ca46bcb860f8a90` |
| [mkbootimg](https://android.googlesource.com/platform/system/tools/mkbootimg/+/34bc8bfb493401f7aadbd3b434f9fbfa521e9301) | `34bc8bfb493401f7aadbd3b434f9fbfa521e9301` |

[tool-links.tsv](tool-links.tsv) 每行第一列为原工程内的工具链接位置，第二列为相对于本地工具目录的目标路径。GNU 汇编器由原系统提供。
