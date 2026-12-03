# A7R2-SuperCamera

Sony a7R II（ILCE-7RM2）PlayMemories Camera Apps 机内应用的实验性构建工具集。
本项目在 Ricoh Picture Effect Plus v1.1.4 基底上打补丁，加入胶片外观、对焦点选择、
特殊模式、录像画幅切换和调试工具。

> 本仓库只包含**自有代码、工具与文档**。基底 APK、签名密钥、LUT、摆姿数据、
> 以及 GPL 衍生的传输/LUT 模块均不在此仓库中，需要使用者自备并在本地放置。
> 详细授权边界见 [NOTICE.md](NOTICE.md)。

## 当前内容

- **胶片**：17 个默认胶片外观（片基 App 的胶片/风格列表），配方（Recipe）功能已完全移除。
- **对焦点选择**：C2 键打开对焦点覆盖层。
- **APS-C / 全画幅**：录像模式下菜单可切换；Fn 键在录像模式直接切换，并在屏幕左上角显示
  `APS-C` / `全画幅`（仅录像模式）。录像模式下 Fn 不再打开 Pose。
- **特殊模式**：夜景、HDR、DRO、人像等原生模式菜单项。
- **调试**：运行日志、Wi-Fi/ADB 控制、NAS 备份等工具类。
- Pose 覆盖层与手机传输为**本地可选模块**：对应源码因授权边界不在本仓库；缺失时构建会跳过它们。

## 构建

构建需要自备：

1. Ricoh Picture Effect Plus v1.1.4 基底 APK（SHA-256 `80cb4a54...`，见 `docs/BUILD.md`）
2. 对应版本的 `RicohHook.smali`（SHA-256 `2db88c8e...`）
3. apktool 2.12.1、JDK 8、Android SDK build-tools（d8）
4. 用于覆盖安装的签名密钥
5. 本地拟合的 `profiles/` 数据（脚本已包含，需按文档生成）

```bash
python3 tools/build_apk.py \
  --input inputs/base.apk \
  --upstream-hook inputs/RicohHook.smali \
  --apktool inputs/apktool.jar \
  --work build-local/work \
  --movie
```

完整步骤、参数与本地模块说明见 [docs/BUILD.md](docs/BUILD.md)。

## English

Experimental build toolkit for a Sony a7R II in-camera PlayMemories Camera Apps
application, patched onto the Ricoh Picture Effect Plus v1.1.4 base. It provides the
17 default film looks, focus-point selection (C2), movie-mode APS-C/full-frame
switching via Fn with an on-screen indicator, special shooting modes and diagnostic
tools. Recipe support has been removed.

The base APK, signing keys, LUTs, pose data and GPL-derived transfer/LUT modules are
**not** part of this repository; supply them locally. See [NOTICE.md](NOTICE.md).

## 授权 / License

本仓库自有代码与文档采用 [PolyForm Noncommercial License 1.0.0](LICENSE)。
第三方组件与不包含在本仓库中的组件遵循各自许可证，详见 [NOTICE.md](NOTICE.md)
与 [LICENSING.md](LICENSING.md)。
