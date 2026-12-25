# Pixel Experience 10 · 堅果 Pro

**v1.0 社群正式版｜Android 10｜2026-12-25**

這是為第一代 Smartisan 堅果 Pro（代號 `odin`）移植的非官方 ROM，內建 Google 服務，不需另刷 GApps。已在 **OD103** 實機完成全新安裝，能開機並進入 Google 初始設定。其他型號尚未驗證，堅果 Pro 2、Pro 2S 與 Pro 3 不適用。

[下載 v1.0 刷機包](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.0/PixelExperience_odin-10.0-20261225-1409-UNOFFICIAL.zip) · [版本說明與核心原始碼](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/tag/v1.0) · [回報問題](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/issues)

> **建議用備用機測試。** 首次開機時，高通資料服務曾停止運作兩次。行動數據、通話與 VoLTE 尚未確認正常。系統安全性修補程式停在 2020-12-05，SELinux 為寬容模式（Permissive），並使用測試金鑰簽署。不建議當作主要通訊設備或用來處理敏感資料。

## 實機測試與已知限制

| 項目 | v1.0 測試結果 |
| --- | --- |
| 刷入與開機 | TWRP 3.3.1-20190801.00 安裝成功。開機動畫正常結束，Android 回報 `sys.boot_completed=1`。 |
| 初始設定 | 可進入 Google 設定精靈與螢幕鎖定設定。尚未完成日常使用測試。 |
| 行動網路 | `.dataservices` 曾發生 CNE 空值錯誤及 IMS 類別缺失。實際影響仍待確認。 |
| NFC | 安裝腳本在測試用 TWRP 不支援 `=~`，未執行機型差異處理。測試機為 `standard`，不需移除 NFC 設定；`advanced1` 版本請先不要刷入。 |
| 臉部解鎖 | 未提供 Motorola 臉部解鎖。 |
| 其他硬體 | Wi-Fi、藍牙、相機、指紋辨識、NFC 與音訊尚未逐項驗證。 |

## 刷機前先確認

- **機型與韌體：** 安裝程式會檢查裝置代號 `odin` 與數據機韌體時間戳記 `2019-06-13 09:40:23`。若檢查失敗，請停止安裝，不要移除檢查條件。
- **復原環境：** 需已解鎖開機載入程式，並備妥相容的 TWRP。實測起點為未加密的 MoKee Android 10。
- **備份：** 全新安裝會清除應用程式、帳號和設定。請把照片、下載項目及重要資料另存到電腦，並備妥原系統的 Boot、System 與 Recovery。請勿直接使用其他人的裝置備份。

## 全新安裝

1. 從本頁下載檔名以 `PixelExperience_odin` 開頭的 ZIP。GitHub 自動產生的 Source code 壓縮檔不能刷入。
2. 比對下方 SHA-256，確認相符後，將 ZIP 原封不動複製到手機內部儲存空間。
3. 進入 TWRP，選擇「安裝」（Install），選取 ZIP 並滑動確認。若安裝失敗，請保留復原紀錄，先不要清除資料或重新開機。
4. 安裝成功後，回到「清除」（Wipe），使用「滑動恢復原廠設定」（Swipe to Factory Reset）。要保留內部儲存空間，**不要選 Format Data，也不要勾選 Internal Storage**。若 TWRP 無法讀取資料，請先停止操作。
5. 選擇「重新啟動」→「系統」。首次開機可能較久。進入設定精靈後，請先測試 SIM 卡、通話和行動數據。

若反覆重新開機，請回到 TWRP，將 `/tmp/recovery.log` 複製到電腦，再使用自己的備份還原。回報問題時請附上機型、原系統版本、操作步驟與已移除個人資訊的紀錄。

## 核對下載檔案

在下載資料夾開啟 PowerShell，執行：

```powershell
Get-FileHash .\PixelExperience_odin-10.0-20261225-1409-UNOFFICIAL.zip -Algorithm SHA256
```

檔案大小：940,540,542 位元組（約 897 MiB）。SHA-256：

```text
E5EC3E91911362670C3BBEF15F7E76199A21BB171C9E3B6DF6B52C3D084209EE
```

## 原始碼與致謝

基於 [PixelExperience ten](https://github.com/PixelExperience/manifest/tree/ten)、[MoKee 裝置樹](https://github.com/MoKee/android_device_smartisan_odin/tree/mkq-mr1)、[MSM8953 共用裝置樹](https://github.com/MoKee/android_device_smartisan_msm8953-common/tree/mkq-mr1) 與 [MoKee Linux 3.18.124 核心](https://github.com/MoKee/android_kernel_smartisan_msm8953/commit/8e029b92a84269ee83eef8d4376917506dcc3c01)。感謝 AOSP、PixelExperience、MoKee、LineageOS 與 TWRP 社群。

[裝置樹、核心設定與移植修補檔](source/) · [本版核心原始碼](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.0/odin-kernel-3.18.124-v1.0.tar.gz)

`UNOFFICIAL` 表示這是社群移植版本，並非 PixelExperience 團隊或錘子科技的官方發行版。
