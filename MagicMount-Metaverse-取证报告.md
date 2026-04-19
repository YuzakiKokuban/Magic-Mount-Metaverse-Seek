# MagicMount-Metaverse 取证报告

生成时间：2026-04-19（Asia/Shanghai）

目标仓库：
- [FHYUYO/MagicMount-Metaverse](https://github.com/FHYUYO/MagicMount-Metaverse)

相关上游：
- [KernelSU-Modules-Repo/meta-mm](https://github.com/KernelSU-Modules-Repo/meta-mm)
- [KernelSU-Modules-Repo/meta-overlayfs](https://github.com/KernelSU-Modules-Repo/meta-overlayfs)
- [Tools-cx-app/meta-magic_mount-rs](https://github.com/Tools-cx-app/meta-magic_mount-rs)

## 一、结论摘要

目前已可坐实两条来源链：

1. `MagicMount-Metaverse` 中的 `mmd` 实际来自 `meta-mm` 的 release 二进制，而不是当前 `mmrs` 的 Rust 产物。
2. `MagicMount-Metaverse` 中的 `mm_overlay` 与 `meta-overlayfs v1.3.1` 官方 release 二进制逐字节一致。

同时，`MagicMount-Metaverse` 仓库本身：

- 公开分发了多架构预编译二进制；
- 仓库中未见对应的 C/Rust 源码或构建脚本；
- 顶层仅有 1 个提交；
- 文档、脚本、WebUI 中未检索到对 `meta-mm` / `meta-overlayfs` / 原作者的明确来源说明。

这至少构成了较强的“二进制拼装再发行”迹象。是否构成最终法律意义上的许可证违反，仍应由律师或平台法务作最终判断；但从工程取证角度，当前证据链已经足以支持“要求其补齐对应源码、保留原始版权/许可信息、说明修改内容和来源”的主张。

## 二、核心发现

### 1. `mmd` 与 `meta-mm` 官方 release 二进制完全一致

`meta-mm` 最新 release：

- 仓库：[KernelSU-Modules-Repo/meta-mm](https://github.com/KernelSU-Modules-Repo/meta-mm)
- tag：`v1.0.1-sprout`
- 发布时间：2026-01-11
- 资产：`meta-magic_mount-v1.0.1-sprout-release.zip`

`MagicMount-Metaverse` 的 `mmd` 对应原始文件：

- `bin/mm_amd64`
- `bin/mm_arm64`
- `bin/mm_armv7`

双边 SHA256：

| 架构 | Metaverse | meta-mm release |
| --- | --- | --- |
| x86_64 | `e870b7a12d31e7e7cfb900f7310a936d7c4dd8b2789dc108e375bd3f14cd95a4` | `e870b7a12d31e7e7cfb900f7310a936d7c4dd8b2789dc108e375bd3f14cd95a4` |
| arm64 | `8e3ae419ce6dc3b98d5eec7d7ac5f92820d27ed42696d239493851b85977f0d4` | `8e3ae419ce6dc3b98d5eec7d7ac5f92820d27ed42696d239493851b85977f0d4` |
| armv7 | `f011a6f8dff677cc042795424b0950ddd84ebd67166aba9aa5d8d021701af119` | `f011a6f8dff677cc042795424b0950ddd84ebd67166aba9aa5d8d021701af119` |

本地证据路径：

- Metaverse 样本：[mm_amd64](/tmp/MagicMount-Metaverse/bin/mm_amd64) [mm_arm64](/tmp/MagicMount-Metaverse/bin/mm_arm64) [mm_armv7](/tmp/MagicMount-Metaverse/bin/mm_armv7)
- meta-mm release 样本：[mm_amd64](/tmp/meta-mm-release/bin/mm_amd64) [mm_arm64](/tmp/meta-mm-release/bin/mm_arm64) [mm_armv7](/tmp/meta-mm-release/bin/mm_armv7)

工程判断：

- 这不是“行为相似”或“独立重编译”，而是相同二进制的直接再分发。

### 2. `mmd` 不是当前 `mmrs` 的 Rust 产物

对 `mmd` 的二进制指纹分析结果：

- 文件类型为静态链接、strip 后 ELF：
  - x86_64：`ELF 64-bit LSB executable, statically linked, stripped`
  - arm64：`ELF 64-bit LSB executable, statically linked, stripped`
  - armv7：`ELF 32-bit LSB executable, statically linked, stripped`
- `.comment` 节直接显示：
  - `Alpine clang version 20.1.8`
  - `Linker: LLD 20.1.8`
- 二进制字符串直接暴露 C 风格源码文件名与函数名：
  - `magic_mount.c`
  - `module_tree.c`
  - `build_mount_tree`
  - `node_scan_dir`
  - `partition_scan_from_modules`

反面对照：当前 [Tools-cx-app/meta-magic_mount-rs](https://github.com/Tools-cx-app/meta-magic_mount-rs) 的 release 二进制则具有典型 Rust 指纹：

- `rustc version 1.97.0-nightly`
- `magic_mount_rs::...`
- `__rust_begin_short_backtrace`
- `panicked at`
- `/home/runner/.cargo/registry/...`

工程判断：

- `mmd` 大概率是 `meta-mm` / 更早 C 系谱的 Magic Mount 实现，而不是当前 `mmrs` 仓库的 Rust 可执行产物。

### 3. `mm_overlay` 与 `meta-overlayfs v1.3.1` 官方 release 二进制完全一致

`meta-overlayfs` 最新 release：

- 仓库：[KernelSU-Modules-Repo/meta-overlayfs](https://github.com/KernelSU-Modules-Repo/meta-overlayfs)
- tag：`v1.3.1`
- 发布时间：2025-12-02
- 资产：`meta-overlayfs-13100-1.3.1.zip`

双边 SHA256：

| 架构 | Metaverse | meta-overlayfs release |
| --- | --- | --- |
| x86_64 | `4ff9a64aaff1095ee172bd16189b8ffb37cacf522523edebadd191547ef125b6` | `4ff9a64aaff1095ee172bd16189b8ffb37cacf522523edebadd191547ef125b6` |
| arm64 | `04ef286eb33dd6650be08c368cc16d06e369aeae2c582f8df520d0a7dcc2fa95` | `04ef286eb33dd6650be08c368cc16d06e369aeae2c582f8df520d0a7dcc2fa95` |

本地证据路径：

- Metaverse 样本：[mm_overlay_amd64](/tmp/MagicMount-Metaverse/bin/mm_overlay_amd64) [mm_overlay_arm64](/tmp/MagicMount-Metaverse/bin/mm_overlay_arm64)
- meta-overlayfs release 样本：[meta-overlayfs-x86_64](/tmp/meta-overlayfs-release/meta-overlayfs-x86_64) [meta-overlayfs-aarch64](/tmp/meta-overlayfs-release/meta-overlayfs-aarch64)

工程判断：

- `mm_overlay` 不是“参考实现后重写”，而是与官方 release 二进制一致的直接再分发。

### 4. `MagicMount-Metaverse` 仓库未公开对应二进制源码

对目标仓库做源文件检索：

- 未发现 `.c`
- 未发现 `.h`
- 未发现 `.rs`
- 未发现 `Cargo.toml`
- 未发现 `Makefile`
- 未发现 `CMakeLists.txt`

同时，仓库却直接公开分发了以下预编译二进制：

- `bin/mm_amd64`
- `bin/mm_arm64`
- `bin/mm_armv7`
- `bin/mm_overlay_amd64`
- `bin/mm_overlay_arm64`

仓库提交概况：

- 顶层提交数：`1`
- 可见提交头：`a3d8758 Update update.json`

工程判断：

- 对外分发了 GPL 系上游二进制，但仓库本身未见生成这些二进制所需的对应源码与构建链。

### 5. 目标仓库未见明确上游来源标注

在以下位置检索：

- `README.md`
- `CHANGELOG.md`
- `module.prop`
- `customize.sh`
- `metainstall.sh`
- `metamount.sh`
- `metauninstall.sh`
- `mm.conf`
- `mm_extended.conf`
- `webroot/`

未检出以下上游标识：

- `meta-mm`
- `meta-overlayfs`
- `KernelSU Developers`
- `7a72`
- `ovo`
- `codeberg`

工程判断：

- 至少从当前公开仓库内容看，没有充分保留上游来源说明与归属信息。

## 三、与许可证相关的初步判断

以下内容属于工程与许可证合规视角的初步判断，不构成律师意见。

### 1. 关于 `mm_overlay`

`meta-overlayfs` 仓库明确为 GPL-3.0 项目，且其 release 二进制已被确认与 Metaverse 中的 `mm_overlay` 一致。

如果 `MagicMount-Metaverse` 对外分发该二进制，却没有同时提供其“对应源码”或明确提供可获取对应源码的方式，则存在较强的 GPL 合规风险。

### 2. 关于 `mmd`

`mmd` 已被确认与 `meta-mm` 的 release 二进制一致，而 `meta-mm` 的 GitHub 镜像仓库又明确把 `sourceUrl` 指向 `https://codeberg.org/ovo/meta-magic_mount`。

如果 `MagicMount-Metaverse` 重新打包并分发 `mmd`，但未在自身仓库中提供对应源码、上游来源说明、修改说明或原始版权/许可信息，同样存在显著的 GPL 合规风险。

### 3. 关于本仓库自称 `AGPL-3.0`

目标仓库顶层放置了 `AGPL-3.0` 文本，但从当前证据看，它至少混合分发了来自：

- `meta-mm`
- `meta-overlayfs`

的二进制。

若作者将整个仓库统一包装为“自己的 AGPL-3.0 项目”，但没有清晰区分第三方 GPL 组件、原始作者、来源仓库、修改部分与对应源码，则存在较强的许可证表述不清、归属不清和对应源码不完整问题。

## 四、建议的下一步

### 1. 固化证据

建议保留以下材料：

- 目标仓库完整镜像
- `meta-mm` release ZIP
- `meta-overlayfs` release ZIP
- 所有 SHA256 结果
- 当前网页与 release 页截图

### 2. 发 issue 或投诉时的重点主张

可以直接主张以下几点：

1. `mmd` 与 `meta-mm v1.0.1-sprout` release 二进制逐字节一致。
2. `mm_overlay` 与 `meta-overlayfs v1.3.1` release 二进制逐字节一致。
3. 目标仓库未公开这些二进制的对应源码与构建链。
4. 目标仓库未充分保留或说明上游来源、作者与修改情况。
5. 因此，请求其补充完整对应源码、保留原始许可与版权信息、明确第三方组件来源，并说明修改内容。

### 3. 如需继续深挖

接下来可继续做两件事：

1. 对 `webroot` 和壳脚本逐文件比对，确认哪些是自行新增，哪些是直接搬运或改写。
2. 继续追 `meta-mm -> codeberg.org/ovo/meta-magic_mount` 的源码关系，把 `mmd` 的更早来源链补齐。

## 五、可复现实验命令

```sh
# 1. 比对 mmd
sha256sum /tmp/MagicMount-Metaverse/bin/mm_amd64 /tmp/MagicMount-Metaverse/bin/mm_arm64 /tmp/MagicMount-Metaverse/bin/mm_armv7
sha256sum /tmp/meta-mm-release/bin/mm_amd64 /tmp/meta-mm-release/bin/mm_arm64 /tmp/meta-mm-release/bin/mm_armv7

# 2. 比对 overlay
sha256sum /tmp/MagicMount-Metaverse/bin/mm_overlay_amd64 /tmp/MagicMount-Metaverse/bin/mm_overlay_arm64
sha256sum /tmp/meta-overlayfs-release/meta-overlayfs-x86_64 /tmp/meta-overlayfs-release/meta-overlayfs-aarch64

# 3. 查看 mmd 指纹
objdump -s -j .comment /tmp/MagicMount-Metaverse/bin/mm_amd64
strings -n 6 /tmp/MagicMount-Metaverse/bin/mm_amd64 | rg 'magic_mount\\.c|module_tree\\.c|build_mount_tree|node_scan_dir|partition_scan_from_modules'

# 4. 查看 mmrs Rust 指纹
strings -n 6 /tmp/meta-magic_mount-rs-release/bin/magic_mount_rs.aarch64 | rg 'rustc version|magic_mount_rs::|__rust_begin_short_backtrace|panicked at'
```
