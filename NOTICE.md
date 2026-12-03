# NOTICE / 第三方与授权边界

本仓库的**自有代码与文档**采用 PolyForm Noncommercial License 1.0.0（见 `LICENSE`）。

## 不包含在仓库中的内容

- **Sony PMCA 框架、Ricoh Picture Effect Plus v1.1.4 基底 APK**：版权归 Sony / Ricoh 及
  相关权利人所有，需使用者自备，不再分发。
- **签名密钥**：不提供。
- **LUT 资产与拟合 profile 数据**：需使用者自行生成/提供，不随仓库分发。
- **摆姿卡片数据**：来源非自由，明确不可再分发；本仓库不含 `pose_pack.json` 或图片。
- **A7R2-Film-Camera 传输/LUT 模块**：该上游项目为 GPL-3.0；为避免与本仓库的
  PolyForm 许可发生冲突，`super_transfer/`、`super_lut/` 及传输菜单集成不在本仓库中。
- **Recipe Lab 配方数据与代码**：配方功能已从 App 与工具中完全移除，仓库不含配方数据。

## 仓库中使用的第三方代码

### OpenMemories: Tweak（MIT）

`tools/super_debug/java/com/github/ma1co/` 与对应 smali 源自
[ma1co/OpenMemories-Tweak](https://github.com/ma1co/OpenMemories-Tweak)，
Copyright (c) 2016 ma1co，MIT License。许可证全文见
`third-party/OpenMemories-Tweak-LICENSE.txt`。相关二进制库（`libtweak.so` 等）不包含在仓库中。

### Film Studio / 上游文档与许可

本项目的许可与部分文档沿用 Film Studio 的 PolyForm Noncommercial 1.0.0 与
Apache-2.0 声明，见 `LICENSE`、`LICENSING.md`、`Apache-2.0.txt`、`NOTICE`。

## 设计参考

- [bonyback1/sony-pmca-ricoh-mod](https://github.com/bonyback1/sony-pmca-ricoh-mod)：
  硬件色彩处理方法的参考。
- Fujifilm 公开 LUT：色彩研究参考，数据不随仓库分发。
- M-Film：仅作为界面设计参考；本仓库不含其代码或数据。
