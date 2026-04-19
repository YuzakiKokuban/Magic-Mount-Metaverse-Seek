# MagicMount-Metaverse 取证报告

更新时间：2026-04-19（Asia/Shanghai）

目标仓库：
- [FHYUYO/MagicMount-Metaverse](https://github.com/FHYUYO/MagicMount-Metaverse)

相关上游：
- [KernelSU-Modules-Repo/meta-mm](https://github.com/KernelSU-Modules-Repo/meta-mm)
- [KernelSU-Modules-Repo/meta-overlayfs](https://github.com/KernelSU-Modules-Repo/meta-overlayfs)
- [Tools-cx-app/meta-magic_mount-rs](https://github.com/Tools-cx-app/meta-magic_mount-rs)

## 一、范围说明

本报告仅记录公开仓库与公开 release 资产之间可验证的技术结果，重点包括：

- 二进制一致性比对
- 二进制指纹识别
- 公开仓库源码与构建文件可见性
- 已检查文件中的来源标注情况

本报告不提供法律意见。

## 二、结果摘要

1. `MagicMount-Metaverse` 中的 `mmd` 对应三组二进制与 `meta-mm v1.0.1-sprout` 官方 release 中的 `mm_*` 文件 SHA256 完全一致。
2. `MagicMount-Metaverse` 中的 `mm_overlay` 对应两组二进制与 `meta-overlayfs v1.3.1` 官方 release 中的二进制文件 SHA256 完全一致。
3. `mmd` 呈现 C/clang 编译指纹，不呈现当前 `meta-magic_mount-rs` 官方 release 的 Rust 二进制特征。
4. `MagicMount-Metaverse` 的公开仓库中未见用于生成上述二进制的对应 C/Rust 源码或构建文件。
5. 在已检查的说明文档、安装脚本和 WebUI 文件中，未检出对 `meta-mm`、`meta-overlayfs`、`KernelSU Developers`、`7a72`、`ovo` 或 `codeberg` 的明确来源标注。

## 三、详细结果

### 1. `mmd` 与 `meta-mm` 官方 release 二进制一致

参考 release：

- 仓库：[KernelSU-Modules-Repo/meta-mm](https://github.com/KernelSU-Modules-Repo/meta-mm)
- tag：`v1.0.1-sprout`
- 发布时间：2026-01-11
- 资产：`meta-magic_mount-v1.0.1-sprout-release.zip`

比对对象：

- `MagicMount-Metaverse/bin/mm_amd64`
- `MagicMount-Metaverse/bin/mm_arm64`
- `MagicMount-Metaverse/bin/mm_armv7`

对应上游文件：

- `meta-mm-release/bin/mm_amd64`
- `meta-mm-release/bin/mm_arm64`
- `meta-mm-release/bin/mm_armv7`

SHA256：

| 架构 | `MagicMount-Metaverse` | `meta-mm` |
| --- | --- | --- |
| x86_64 | `e870b7a12d31e7e7cfb900f7310a936d7c4dd8b2789dc108e375bd3f14cd95a4` | `e870b7a12d31e7e7cfb900f7310a936d7c4dd8b2789dc108e375bd3f14cd95a4` |
| arm64 | `8e3ae419ce6dc3b98d5eec7d7ac5f92820d27ed42696d239493851b85977f0d4` | `8e3ae419ce6dc3b98d5eec7d7ac5f92820d27ed42696d239493851b85977f0d4` |
| armv7 | `f011a6f8dff677cc042795424b0950ddd84ebd67166aba9aa5d8d021701af119` | `f011a6f8dff677cc042795424b0950ddd84ebd67166aba9aa5d8d021701af119` |

结果：

- 三组 `mmd` 对应二进制与 `meta-mm` 官方 release 二进制字节级一致。

### 2. `mmd` 不呈现当前 `meta-magic_mount-rs` 官方 release 的 Rust 特征

`mmd` 的可识别特征：

- 文件类型：
  - `ELF 64-bit LSB executable, statically linked, stripped`
  - `ELF 64-bit LSB executable, statically linked, stripped`
  - `ELF 32-bit LSB executable, statically linked, stripped`
- `.comment` 节：
  - `Alpine clang version 20.1.8`
  - `Linker: LLD 20.1.8`
- 可见字符串：
  - `magic_mount.c`
  - `module_tree.c`
  - `build_mount_tree`
  - `node_scan_dir`
  - `partition_scan_from_modules`

当前 `meta-magic_mount-rs` 官方 release 的可识别特征：

- `rustc version 1.97.0-nightly`
- `magic_mount_rs::...`
- `__rust_begin_short_backtrace`
- `panicked at`
- `/home/runner/.cargo/registry/...`

结果：

- `mmd` 未呈现当前 `meta-magic_mount-rs` 官方 release 的 Rust 二进制特征。
- `mmd` 与当前 `meta-magic_mount-rs` 官方 release 二进制的指纹不一致。

### 3. `mm_overlay` 与 `meta-overlayfs` 官方 release 二进制一致

参考 release：

- 仓库：[KernelSU-Modules-Repo/meta-overlayfs](https://github.com/KernelSU-Modules-Repo/meta-overlayfs)
- tag：`v1.3.1`
- 发布时间：2025-12-02
- 资产：`meta-overlayfs-13100-1.3.1.zip`

比对对象：

- `MagicMount-Metaverse/bin/mm_overlay_amd64`
- `MagicMount-Metaverse/bin/mm_overlay_arm64`

对应上游文件：

- `meta-overlayfs-release/meta-overlayfs-x86_64`
- `meta-overlayfs-release/meta-overlayfs-aarch64`

SHA256：

| 架构 | `MagicMount-Metaverse` | `meta-overlayfs` |
| --- | --- | --- |
| x86_64 | `4ff9a64aaff1095ee172bd16189b8ffb37cacf522523edebadd191547ef125b6` | `4ff9a64aaff1095ee172bd16189b8ffb37cacf522523edebadd191547ef125b6` |
| arm64 | `04ef286eb33dd6650be08c368cc16d06e369aeae2c582f8df520d0a7dcc2fa95` | `04ef286eb33dd6650be08c368cc16d06e369aeae2c582f8df520d0a7dcc2fa95` |

结果：

- 两组 `mm_overlay` 对应二进制与 `meta-overlayfs` 官方 release 二进制字节级一致。

### 4. 公开仓库中未见对应源码或构建文件

在目标仓库公开内容中，未检出以下文件：

- `.c`
- `.h`
- `.rs`
- `Cargo.toml`
- `Makefile`
- `CMakeLists.txt`

同时，目标仓库公开分发了以下预编译二进制：

- `bin/mm_amd64`
- `bin/mm_arm64`
- `bin/mm_armv7`
- `bin/mm_overlay_amd64`
- `bin/mm_overlay_arm64`

公开仓库提交概况：

- 顶层提交数：`1`
- 可见提交头：`a3d8758 Update update.json`

结果：

- 目标仓库公开分发了核心二进制文件，但公开仓库中未见其对应源码或构建文件。

### 5. 已检查文件中未见明确上游来源标注

已检查范围：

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

未检出以下标识：

- `meta-mm`
- `meta-overlayfs`
- `KernelSU Developers`
- `7a72`
- `ovo`
- `codeberg`

结果：

- 在已检查范围内，未见明确的上游来源标注。

## 四、与许可证相关的说明

本节仅概述公开结果所对应的合规关注点，不构成法律意见。

### 1. 关于 `meta-overlayfs`

公开结果显示：

- `MagicMount-Metaverse` 分发的 `mm_overlay` 与 `meta-overlayfs v1.3.1` 官方 release 二进制字节级一致。
- 目标仓库公开内容中未见对应源码或构建文件。

### 2. 关于 `meta-mm`

公开结果显示：

- `MagicMount-Metaverse` 分发的 `mmd` 与 `meta-mm v1.0.1-sprout` 官方 release 二进制字节级一致。
- `meta-mm` 的公开 `module.json` 将 `sourceUrl` 指向 `https://codeberg.org/ovo/meta-magic_mount`。
- 目标仓库公开内容中未见对应源码或构建文件。

### 3. 关于目标仓库的公开许可证表述

公开结果显示：

- 目标仓库顶层包含 `AGPL-3.0` 文本。
- 同一公开仓库中同时分发了与 `meta-mm`、`meta-overlayfs` 官方 release 字节级一致的二进制文件。
- 在已检查范围内，未见明确的上游来源标注。

上述结果可能涉及第三方组件再分发时的许可证合规问题。具体法律评价仍应由律师、平台法务或相关权利方作最终判断。

## 五、复现方式

仓库附带以下脚本：

- `scripts/fetch_artifacts.sh`
- `scripts/verify_hashes.sh`

用途：

- 下载目标仓库与相关上游 release 资产。
- 复现二进制 SHA256 比对。
- 复现 `mmd` 的 clang/C 指纹与 `mmrs` 的 Rust 指纹对照。

使用方法：

```sh
./scripts/fetch_artifacts.sh
./scripts/verify_hashes.sh
```

## 六、功能核对

本节仅对公开 README 中的功能宣称与当前仓库代码可见实现之间的对应关系作结果性整理。

### 1. 已实现

以下功能在当前代码中可见明确实现路径：

- 配置读写。
- 模块扫描与 `skip_mount` 切换。
- 日志读取。
- `mount_mode` 与 `module_mount_modes` 的保存和读取。
- CPU、内存、磁盘指标展示。

### 2. 弱实现或部分实现

以下功能存在代码路径，但实现强度与 README 表述之间存在差距：

- 挂载状态展示主要依赖配置值与简单条件判断，不构成完整运行态探针。
- “模块管理”当前主要体现为 `skip_mount` 切换，未见完整的启用/禁用生命周期管理闭环。
- `APatch` 兼容主要体现在 UI 层读取 `AOK_PATH` 后的显示分支，未见完整闭环。

### 3. 仅配置项或 UI 占位

以下字段在当前仓库中主要体现为配置模板或 UI 读写，未见明确后端消费路径：

- `randomize_id`
- `alternate_path`
- `spoof_name`
- `hide_from_list`
- `bypass_detection`
- `enable_modules_img`
- `modules_img_size`
- `auto_backup`
- `backup_dir`

### 4. 结果说明

基于当前公开代码，可将 README 中的功能表述理解为：

- 一部分已有实际实现。
- 一部分仅完成了 UI 与配置层。
- 一部分存在描述强度高于当前代码落地程度的情况。

## 七、Shell 来源核对

本节仅对公开 shell 文件与已识别上游脚本之间的结构性对应关系作结果性整理。

### 1. `customize.sh`

结果：

- `MagicMount-Metaverse/customize.sh` 的安装主流程与 `meta-mm` 的 `customize.sh` 明显同源。
- 当前版本在该骨架上增加了 `mm_overlay` 安装、额外脚本复制、扩展配置安装和 UI 展示内容。

可见对应关系包括：

- 解压 ZIP。
- 校验 `checksums`。
- 读取 `ro.product.cpu.abi`。
- 按架构选择 `mm_*`。
- 将所选二进制安装为 `mmd`。
- 初始化 `/data/adb/magic_mount`。
- 处理 `/data/adb/metamodule` 链接。

### 2. `metamount.sh`

结果：

- `MagicMount-Metaverse/metamount.sh` 不是单一上游脚本的直接副本，而是将 `meta-mm` 与 `meta-overlayfs` 两条挂载路径组合后的壳层。

可见对应关系包括：

- `Magic` 路径保留了 `meta-mm` 的 `mmd` 调用模型。
- `OverlayFS` 路径保留了 `meta-overlayfs` 的 `modules.img`、`mnt`、`chcon`、`mount -t ext4 -o loop,rw,noatime`、`MODULE_CONTENT_DIR` 这一套处理模型。
- 在此基础上增加了：
  - `mount_mode`
  - `module_mount_modes`
  - `optimization_level`
  - `mount_delay`
  - 日志过滤与状态更新

### 3. `uninstall.sh` 与 `metauninstall.sh`

结果：

- `MagicMount-Metaverse/uninstall.sh` 与 `MagicMount-Metaverse/metauninstall.sh` 同样表现为混合来源。

可见对应关系包括：

- `meta-mm` 的 metamodule 清理思路。
- `meta-overlayfs` 的挂载点与镜像清理思路。

### 4. 当前对照范围内未定位到直接同文件上游版本的脚本

以下脚本在当前对照范围内未定位到直接同文件上游版本：

- `metainstall.sh`
- `service.sh`
- `post-mount.sh`
- `status_updater.sh`

结果：

- 这些文件更像是在既有上游二进制与挂载脚本外新增的一层项目壳逻辑。
