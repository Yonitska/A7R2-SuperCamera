# 构建说明

## 1. 依赖

- Linux（已在 Ubuntu 上验证）
- Python 3.10+
- JDK 8
- Android SDK build-tools 30.0.3（`d8`、`zipalign`）
- apktool 2.12.1
- 签名密钥（PEM；测试包必须与旧版本同签名才能覆盖安装）

## 2. 需自备的输入

| 文件 | 说明 | 校验 |
| --- | --- | --- |
| `inputs/base.apk` | Ricoh Picture Effect Plus v1.1.4 | SHA-256 `80cb4a541f5f3dd49e8f53ffb1905048097fec17209fc9cb595a00681e65e8ea` |
| `inputs/RicohHook.smali` | 对应版本的 RicohHook | SHA-256 `2db88c8e42311c587ca8304c2c8ed7d70592ee988ee154327ed5503b107723ae` |
| `inputs/apktool.jar` | apktool 2.12.1 | — |

基底 APK 与索尼/理光固件相关文件不在本仓库中分发。

## 3. 生成 profiles

```bash
python3 tools/fit_luts.py          # 生成 fuji_official_approx.json（需自备参考 LUT）
python3 tools/calibrate_camera.py  # 生成 domain_calibration（需真机拍摄样片）
# 可选：理光/徕卡/超采 LUT
python3 tools/fit_leica.py
python3 tools/import_super_data.py --film-camera /path/to/A7R2-Film-Camera
```

没有 `profiles/fuji_official_approx.json` 时构建会拒绝运行，这是有意的安全检查。

## 4. 构建

```bash
python3 tools/build_apk.py \
  --input inputs/base.apk \
  --upstream-hook inputs/RicohHook.smali \
  --apktool inputs/apktool.jar \
  --work build-local/work \
  --movie
```

`--work` 必须是空目录。构建完成后按脚本输出路径签名；签名工具为
`tools/sign_apk.py`。

常用选项：

- `--flat-menu`：平铺胶片列表（本仓库默认产品形态）
- `--no-recipes` 已移除：配方功能已从工具与 App 中删除
- `--no-leica` / `--no-super`：跳过对应本地 profile 组
- `--safe`：最小稳定补丁（无额外按键/跨界钩子）
- `--movie`：启用实验性录像路径

## 5. 本地可选模块

以下模块因授权边界不在本仓库：

- `tools/pose_director/`：Pose 摆姿覆盖层（设计参考 + 非自由摆姿数据，不随仓库分发）
- `tools/super_transfer/`：手机传输服务（衍生自 GPL-3.0 项目，不随仓库分发）
- `tools/super_lut/`：运行时 LUT（GPL-3.0，且当前产品线不再使用）

若本地存在同名模块，`build_apk.py` 会自动安装；缺失时打印跳过提示并继续构建。

## 6. 真机注意

- 测试 APK 使用私有密钥签名，不可作为公开发行版。
- 相机内应用在部分菜单状态下安装/调试会断开 ADB 或 Wi-Fi，请准备手动恢复。
- 修改相机参数有风险；先在可恢复的备用机身上测试。
