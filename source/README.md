# v1.0 編譯資料

目標：`aosp_odin-userdebug`，Android 10（QQ3A.200805.001）。以 PixelExperience/manifest 的 `ten` 分支（0555a8c3144ade1cbe53d18780fd55f420aacb07）為基礎。

- `odin.xml`：同步前放入 `.repo/local_manifests/`，加入 NXP NFC 相依專案並排除 Motorola 臉部解鎖服務。
- `device-smartisan-odin.tar.gz`：從 Android 原始碼根目錄解開，含 odin 與 msm8953-common 裝置樹。`face-capability/` 是其中的功能判斷模組，無須重複加入。
- Release 中的 `odin-kernel-3.18.124-v1.0.tar.gz`：本版核心原始碼，從同一根目錄解開。核心授權請參閱核心目錄內的 COPYING。設定檔為 `mokee_odin_defconfig`，實際產生的組態見 `kernel.config`。`odin-unifdef.patch` 已套用，不必再套一次。
- 在 frameworks/base（3227aed0f430188da0f62316e05c5f2d6cb770a7）套用 `odin-face.patch`，在 vendor/aosp（ecde6a672227da048e8b626876c88bab079defd9）套用 `odin-host.patch`。後者針對 Ubuntu 編譯主機。
- 專有元件需自行從有權使用的韌體取得。此處未包含完整 Android 平台或可直接刷入的映像檔。
