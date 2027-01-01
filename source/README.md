# v1.1 至 v1.1.3 編譯資料

目標：`aosp_odin-userdebug`，Android 10（QQ3A.200805.001）。以 PixelExperience/manifest 的 `ten` 分支（0555a8c3144ade1cbe53d18780fd55f420aacb07）為基礎。

- `odin.xml`：同步前放入 `.repo/local_manifests/`，加入 NXP NFC 相依專案並排除 Motorola 臉部解鎖服務。
- `device-smartisan-odin.tar.gz`：從 Android 原始碼根目錄解開，含 odin 與 msm8953-common 裝置樹。`face-capability/` 是其中的功能判斷模組，無須重複加入。
- v1.0 Release 中的 `odin-kernel-3.18.124-v1.0.tar.gz`：本版核心原始碼，從同一根目錄解開。核心授權請參閱核心目錄內的 COPYING。設定檔為 `mokee_odin_defconfig`，實際產生的組態見 `kernel.config`。`odin-unifdef.patch` 已套用，不必再套一次。
- 在 frameworks/base（3227aed0f430188da0f62316e05c5f2d6cb770a7）套用 `odin-face.patch`，在 vendor/aosp（ecde6a672227da048e8b626876c88bab079defd9）套用 `odin-host.patch`。後者針對 Ubuntu 編譯主機。
- 專有元件需自行從有權使用的韌體取得。此處未包含完整 Android 平台或可直接刷入的映像檔。

## v1.1.3 相機、開機與系統服務修正

完成下方 v1.1 至 v1.1.2 的原始碼設定後，在 Android 原始碼根目錄執行以下指令。將第一行改成本儲存庫的 `source` 絕對路徑。裝置樹壓縮檔仍為基底，請套用增量修補一次。

```bash
PATCHES=/path/to/source
git apply "$PATCHES/odin-113-device.patch"
git -C frameworks/base apply "$PATCHES/odin-113-frameworks-base.patch"
git -C frameworks/av apply "$PATCHES/odin-113-frameworks-av.patch"
source build/envsetup.sh
lunch aosp_odin-userdebug
m bacon
```

裝置樹修補包含相機 HAL、fstab 與 ppd 關機順序。`frameworks/base` 修補包含套件管理員與電話服務共用的 Binder 介面，須一起編譯；`frameworks/av` 以 `94ed05622d13278f20ba3d5a4306f81cde607fe8` 為基底，補上 VNDK-lite 的圖形函式庫搜尋路徑。單刷 Boot 不會更新這些元件。

## v1.1.2 手勢導覽修正

重建 v1.1.2 時，先套用下方 v1.1 增量修補及 v1.1.1 核心修補，再於 `frameworks/base` 執行 `git apply /path/to/source/odin-gesture-inset.patch`。此修補依賴 `odin-systemui-ims.patch`，僅修改 SystemUI 的 NavigationModeController。返回 Android 原始碼根目錄編譯完整 ROM，單獨編譯 Boot 不會包含這項變更。

在 `build/make`（`e9c47cbb1bdd56b81927acf26bb9dfcf9c9d8cb3`）套用 `git apply /path/to/source/odin-banner.patch`，讓 odin 的 TWRP 安裝畫面顯示 `by YuNaiAFK`。其他裝置沿用上游署名。

## v1.1.1 音訊核心修補

在 v1.1 原始碼環境中，進入 `kernel/smartisan/msm8953`，執行 `patch -p1 < /path/to/source/odin-ear-clock.patch`。返回 Android 原始碼根目錄，執行 `source build/envsetup.sh`、`lunch aosp_odin-userdebug`。完整 ROM 執行 `m bacon`；只編譯 Boot 則執行 `m bootimage`。輸出位於 `out/target/product/odin/`。修正僅涉及 MSM8x16 音訊編解碼器，不修改面板時序。重建原版 v1.1 時請略過本步驟。

## v1.1 增量修補

使用本版裝置樹，已內含 OdinEdge、混音路徑及 TWRP 機型判斷修正。先完成上述基礎設定，再於各專案執行 `git apply`，套用下列修補檔。

| 專案 | 基準提交 | 修補檔 |
| --- | --- | --- |
| frameworks/base | 3227aed0f430188da0f62316e05c5f2d6cb770a7 | odin-systemui-ims.patch |
| frameworks/opt/net/ims | 6c9eecc3b69efb82f9a11555db7dadb3814f9e5f | odin-ims.patch |
| packages/apps/Settings | 00c563060f85405733df9ebdd7b9dd139327ae1a | odin-settings.patch |
| hardware/qcom-caf/msm8996/audio | c3ced4d09f129a831b2c35f01abd29abfdc5f29f | odin-audio.patch |

### CNE 空卡槽修正

從 Android 原始碼根目錄執行 `bash /path/to/source/cne/rebuild-cne.sh`。需備妥原始 CNEService.apk、Python 3、原始碼樹內的 JDK 9，以及 smali、baksmali 2.5.2 和相依套件（預設在 /usr/share/java，可使用 SMALI_CP 指定）。腳本僅適用於相符的 CNE 版本，若找不到預期程式碼請停止。

在 `vendor/smartisan/msm8953-common/Android.bp` 的 CNEService 模組，將 apk 路徑改為 `proprietary/priv-app/CNEService/CNEService-odin.apk`，保留 platform 簽署及原有設定。最後執行 `source build/envsetup.sh`、`lunch aosp_odin-userdebug`、`m bacon`。
