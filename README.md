# MagicMount-Metaverse 结果报告

本仓库用于保存 `FHYUYO/MagicMount-Metaverse` 的公开结果性比对结论。

目标仓库：
- [FHYUYO/MagicMount-Metaverse](https://github.com/FHYUYO/MagicMount-Metaverse)

相关上游：
- [KernelSU-Modules-Repo/meta-mm](https://github.com/KernelSU-Modules-Repo/meta-mm)
- [KernelSU-Modules-Repo/meta-overlayfs](https://github.com/KernelSU-Modules-Repo/meta-overlayfs)
- [Tools-cx-app/meta-magic_mount-rs](https://github.com/Tools-cx-app/meta-magic_mount-rs)


## 结论摘要

- `MagicMount-Metaverse` 中的 `mmd` 对应的三组二进制文件与 `meta-mm v1.0.1-sprout` 官方 release 中的 `mm_*` 文件 SHA256 完全一致。
- `MagicMount-Metaverse` 中的 `mm_overlay` 对应的两组二进制文件与 `meta-overlayfs v1.3.1` 官方 release 中的二进制文件 SHA256 完全一致。
- `mmd` 呈现 C/clang 编译指纹，不呈现当前 `meta-magic_mount-rs` 官方 release 的 Rust 二进制特征。
- `MagicMount-Metaverse` 公开仓库中未见用于生成上述二进制的对应 C/Rust 源码或构建文件。
- 在已检查的说明文档、安装脚本和 WebUI 文件中，未检出对 `meta-mm`、`meta-overlayfs`、`KernelSU Developers`、`7a72`、`ovo` 或 `codeberg` 的明确来源标注。

## 3.0 版本变化审查（实测）

本节基于 2026-04-21 对 `FHYUYO/MagicMount-Metaverse` 主分支（含 `v3.0` 提交）重新拉取后的实测结果。

### 可见变化

- 版本标识已更新为 `v3.0`（`module.prop` 中 `version=v3.0`、`versionCode=300`）。
- 文档宣称新增“模块识别面板”“独立挂载模式”“KernelSU 兼容修复”“移除 ignore 模式”。
- 实际脚本与 WebUI 中确实新增/保留了 `mount_mode`、`module_mount_modes`、`skip_mount`、状态刷新与模块列表展示等对应逻辑。

### 二进制与实现来源变化

- `mmd` 三架构哈希与 `meta-mm v1.0.1-sprout` 仍完全一致（未观察到 3.0 自主重编译迹象）。
- `mm_overlay` 两架构哈希与 `meta-overlayfs v1.3.1` 仍完全一致。
- `mmd` 仍呈现 C/clang 指纹；`meta-magic_mount-rs` release 仍呈现 Rust 指纹，二者特征不一致。

### 对 3.0 的审查判断

- `3.0` 的主要增量集中在脚本层与 WebUI 层（配置项、展示与流程编排），属于“壳层增强”。
- 核心二进制来源关系与历史版本相比未发生本质变化。
- 公开仓库仍未提供核心二进制对应源码及完整构建链；来源标注问题依旧存在。

## 3.0 增补后的持续更新审查（2026-04-22 实测）

本节基于 2026-04-22 对 `FHYUYO/MagicMount-Metaverse` 主分支最新提交（`module.prop` 显示 `version=v3.4.1`、`versionCode=341`）重新拉取后的实测结果。

### 可见变化

- 版本标识已从 3.0 继续迭代到 `v3.4.1`。
- 当前 `CHANGELOG.md` 仅保留“BETA 测试版本”提示，未给出逐项技术变更清单。
- 仓库结构中可见用于状态更新与测试的脚本（如 `status_updater.sh`、`test_module_modes.sh`）以及既有 WebUI 资源与安装链路文件。

### 二进制与来源关系复核

- `bin/mm_amd64`、`bin/mm_arm64`、`bin/mm_armv7` 的 SHA256 与 `meta-mm v1.0.1-sprout` 对应文件再次实测完全一致。
- `bin/mm_overlay_amd64`、`bin/mm_overlay_arm64` 的 SHA256 与 `meta-overlayfs v1.3.1` 对应文件再次实测完全一致。
- `mm_amd64` 的 `.comment` 与字符串仍显示 C/clang 指纹（`Alpine clang version 20.1.8`、`magic_mount.c`、`module_tree.c` 等）。
- 对照 `meta-magic_mount-rs` 当前 release 二进制仍可见 Rust 指纹（`rustc version 1.97.0-nightly`、`magic_mount_rs::`、`__rust_begin_short_backtrace`），与 `mmd` 指纹持续不一致。

### 对“3.0 增补后持续版本”的审查判断

- 自 3.0 至当前 `v3.4.1` 的公开可见变化主要仍集中在脚本/配置/UI 组织层。
- 核心二进制来源关系与 3.0 审查结论相比未见本质变化。
- 公开仓库中仍未提供核心二进制的对应源码与完整构建链；来源标注问题仍延续。

### 3.4.1 脚本变化拆解（实现与声明一致性视角）

以下为 `v3.0..v3.4.1` 的脚本实改项（`customize.sh`、`metamount.sh`、`status_updater.sh`、`uninstall.sh`、`mm.conf`、`mm_extended.conf`）：

- **安装器新增了可落地交互**：`customize.sh` 增加了音量键选择挂载模式（`Volume Up=magic` / `Volume Down=overlayfs`）并将结果写入 `mm_extended.conf` 的 `mount_mode`。
- **挂载器新增了可落地过滤逻辑**：`metamount.sh` 新增 `force_mount_modules` / `ignored_modules` 读取、`should_skip_module` 判定、分区可挂载检查和“仅挂载已明确选择模式模块”的流程。
- **分区策略更激进**：默认分区列表扩展为 `system/vendor/odm/my_product/system_ext/product/*_dlkm`，并尝试在运行时补挂载未挂载分区。
- **状态统计做了同步更新**：`status_updater.sh` 由仅检查 `system/` 改为检查多分区目录，模块计数口径与新挂载逻辑更接近。
- **卸载脚本改为显式清理文件**：`uninstall.sh` 增加对模块内二进制与脚本文件的逐项删除步骤。

对应结论（实现与声明一致性）：

- **存在可验证落地项**：3.4.1 的确存在一批可执行、可观测的脚本侧改动，尤其是“音量键选模式 + 模块级挂载过滤 + 自定义忽略/强制挂载”。
- **核心能力层增量证据有限**：若将“能力升级”定义为核心挂载引擎变化，则当前公开证据仍不足——核心二进制哈希与历史上游 release 持续一致，变化主要集中在脚本编排/UI 控制层。
- **可操作判断**：现阶段更贴近“壳层增强持续迭代”，而非“核心实现代际升级”。

## 3.5 版本审查增补（2026-04-24 实测）

本节基于 2026-04-24 对 `FHYUYO/MagicMount-Metaverse` 主分支最新提交重新拉取后的实测结果。当前主分支可见版本标识为 `v3.5`（`module.prop`：`version=v3.5`、`versionCode=350`）。

### 可见变化

- 版本已从前次审查时的 `v3.4.1` 迭代至 `v3.5`，`module.prop` 描述调整为“已修复已知问题”。
- `CHANGELOG.md` 现为一行 BETA 提示文本，仍未给出逐项技术变更说明。
- 以 tag 对比 `v3.4.1..v3.5`，公开仓库可见改动覆盖安装脚本、挂载脚本、状态脚本与 WebUI（`customize.sh`、`metamount.sh`、`status_updater.sh`、`webroot/index.html`、`webroot/assets/md3.js` 等），属于脚本/UI 层的持续重排与增强。
- `v3.5` tag 之后主分支还出现了 `CHANGELOG.md` 与 `update.json` 的后续修订提交，其中 `update.json` 最终更新为 `v3.5` 对应下载地址。

### 二进制与来源关系复核

- `bin/mm_amd64`、`bin/mm_arm64`、`bin/mm_armv7` 的 SHA256 与 `meta-mm v1.0.1-sprout` 对应文件再次实测完全一致。
- `bin/mm_overlay_amd64`、`bin/mm_overlay_arm64` 的 SHA256 与 `meta-overlayfs v1.3.1` 对应文件再次实测完全一致。
- `v3.4.1..v3.5` 的仓库变更中未见 `bin/` 二进制与 `checksums` 的更新记录。
- `mm_amd64` 仍呈现 C/clang 指纹（`Alpine clang version 20.1.8`、`magic_mount.c`、`module_tree.c`）；对照 `meta-magic_mount-rs` release 仍可见 Rust 指纹（`rustc version 1.97.0-nightly`、`magic_mount_rs::`、`__rust_begin_short_backtrace`），两者特征持续不一致。

### 对 3.5 的审查判断

- `v3.5` 相较 `v3.4.1` 确有较大规模脚本/WebUI 侧调整，但公开变更说明粒度较粗，难以仅凭官方说明直接建立“声明-实现”一一映射。
- 就当前可复核证据看，核心挂载二进制来源关系与前次审查结论未发生本质变化。
- 公开仓库仍未提供核心二进制对应源码与完整构建链；来源标注问题在当前可见范围内仍未实质改善。

## 关键结果

### 1. `mmd` 与 `meta-mm` 官方 release 二进制一致

参考 release：

- 仓库：[KernelSU-Modules-Repo/meta-mm](https://github.com/KernelSU-Modules-Repo/meta-mm)
- tag：`v1.0.1-sprout`
- 资产：`meta-magic_mount-v1.0.1-sprout-release.zip`

SHA256：

| 架构 | `MagicMount-Metaverse` | `meta-mm` |
| --- | --- | --- |
| x86_64 | `e870b7a12d31e7e7cfb900f7310a936d7c4dd8b2789dc108e375bd3f14cd95a4` | `e870b7a12d31e7e7cfb900f7310a936d7c4dd8b2789dc108e375bd3f14cd95a4` |
| arm64 | `8e3ae419ce6dc3b98d5eec7d7ac5f92820d27ed42696d239493851b85977f0d4` | `8e3ae419ce6dc3b98d5eec7d7ac5f92820d27ed42696d239493851b85977f0d4` |
| armv7 | `f011a6f8dff677cc042795424b0950ddd84ebd67166aba9aa5d8d021701af119` | `f011a6f8dff677cc042795424b0950ddd84ebd67166aba9aa5d8d021701af119` |

结果：

- 上述三组 `mmd` 对应二进制与 `meta-mm` 官方 release 二进制字节级一致。

### 2. `mmd` 不呈现当前 `mmrs` 官方 release 的 Rust 特征

`mmd` 的已识别特征：

- 静态链接、strip 后 ELF 可执行文件。
- `.comment` 节包含：
  - `Alpine clang version 20.1.8`
  - `Linker: LLD 20.1.8`
- 可见字符串包含：
  - `magic_mount.c`
  - `module_tree.c`
  - `build_mount_tree`
  - `node_scan_dir`
  - `partition_scan_from_modules`

当前 `meta-magic_mount-rs` 官方 release 的已识别特征：

- `rustc version 1.97.0-nightly`
- `magic_mount_rs::...`
- `__rust_begin_short_backtrace`
- `panicked at`
- `/home/runner/.cargo/registry/...`

结果：

- `mmd` 未呈现当前 `meta-magic_mount-rs` 官方 release 的 Rust 二进制特征。
- `mmd` 的可见指纹与当前 `meta-magic_mount-rs` 官方 release 二进制不一致。

### 3. `mm_overlay` 与 `meta-overlayfs` 官方 release 二进制一致

参考 release：

- 仓库：[KernelSU-Modules-Repo/meta-overlayfs](https://github.com/KernelSU-Modules-Repo/meta-overlayfs)
- tag：`v1.3.1`
- 资产：`meta-overlayfs-13100-1.3.1.zip`

SHA256：

| 架构 | `MagicMount-Metaverse` | `meta-overlayfs` |
| --- | --- | --- |
| x86_64 | `4ff9a64aaff1095ee172bd16189b8ffb37cacf522523edebadd191547ef125b6` | `4ff9a64aaff1095ee172bd16189b8ffb37cacf522523edebadd191547ef125b6` |
| arm64 | `04ef286eb33dd6650be08c368cc16d06e369aeae2c582f8df520d0a7dcc2fa95` | `04ef286eb33dd6650be08c368cc16d06e369aeae2c582f8df520d0a7dcc2fa95` |

结果：

- 上述两组 `mm_overlay` 对应二进制与 `meta-overlayfs` 官方 release 二进制字节级一致。

### 4. 公开仓库中未见对应源码或构建文件

在目标仓库公开内容中，未检出以下文件：

- `.c`
- `.h`
- `.rs`
- `Cargo.toml`
- `Makefile`
- `CMakeLists.txt`

同时，仓库公开分发了以下预编译二进制：

- `bin/mm_amd64`
- `bin/mm_arm64`
- `bin/mm_armv7`
- `bin/mm_overlay_amd64`
- `bin/mm_overlay_arm64`

结果：

- 目标仓库公开分发了核心二进制文件，但公开仓库内容中未见其对应源码或构建文件。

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

## 合规说明

本仓库仅记录公开可验证的技术结果，不提供法律意见。

从公开结果看：

- `MagicMount-Metaverse` 公开分发了与上游 release 字节级一致的二进制文件。
- 其公开仓库中未见对应源码或构建文件。
- 其公开仓库中未见已检查范围内的明确上游来源标注。

上述结果可能涉及第三方组件再分发时的许可证合规问题。具体法律评价仍应由律师、平台法务或相关权利方作最终判断。

## 功能核对

### 已实现

- 配置读写。
- 模块扫描与 `skip_mount` 切换。
- 日志读取。
- `mount_mode` 与 `module_mount_modes` 的保存和读取。
- 基础系统指标展示，包含 CPU、内存、磁盘。

### 弱实现

- 挂载状态展示主要依赖配置值和简单条件，不是完整的运行态探针。
- “模块管理”当前主要体现为 `skip_mount` 切换，而非完整的启用/禁用生命周期管理。
- `APatch` 兼容主要体现在读取 `AOK_PATH` 后做显示分支，闭环不完整。

### 仅配置或 UI 占位

- `randomize_id`
- `alternate_path`
- `spoof_name`
- `hide_from_list`
- `bypass_detection`
- `enable_modules_img`
- `modules_img_size`
- `auto_backup`
- `backup_dir`

## Shell 来源核对

以下结论基于公开 shell 文件的结构、调用关系和关键逻辑对照，属于结果性来源判断，不表示逐文件逐行完全一致。

### 1. `customize.sh`

结果：

- [customize.sh](https://github.com/FHYUYO/MagicMount-Metaverse/blob/main/customize.sh) 的安装主流程与 `meta-mm` 的 `customize.sh` 明显同源。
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

- [metamount.sh](https://github.com/FHYUYO/MagicMount-Metaverse/blob/main/metamount.sh) 不是单一上游脚本的直接副本，而是将 `meta-mm` 与 `meta-overlayfs` 两条挂载路径组合后的壳层。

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

- [uninstall.sh](https://github.com/FHYUYO/MagicMount-Metaverse/blob/main/uninstall.sh) 与 [metauninstall.sh](https://github.com/FHYUYO/MagicMount-Metaverse/blob/main/metauninstall.sh) 同样表现为混合来源。

可见对应关系包括：

- `meta-mm` 的 metamodule 清理思路。
- `meta-overlayfs` 的挂载点与镜像清理思路。

### 4. 目前更像项目自增壳层的部分

在当前对照范围内，以下脚本未定位到直接同文件上游版本：

- `metainstall.sh`
- `service.sh`
- `post-mount.sh`
- `status_updater.sh`

结果：

- 这些文件更像是在既有上游二进制与挂载脚本外新增的一层项目壳逻辑。

## 复现

本仓库附带两个脚本：

- `scripts/fetch_artifacts.sh`
- `scripts/verify_hashes.sh`

使用方法：

```sh
./scripts/fetch_artifacts.sh
./scripts/verify_hashes.sh
```
