# Pixel Experience 10 · 堅果 Pro

**v1.1.1 音訊修補版｜v1.1 完整 ROM｜Android 10｜60 Hz｜版本號 `95e39da94c`**

[下載 v1.1.1 Boot 修補檔](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.1.1/PE10-odin-v1.1.1-60Hz-boot.img) · [下載 v1.1 刷機包（898 MiB）](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.1/PixelExperience_odin-10.0-20261226-1619-UNOFFICIAL.zip) · [修補說明](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/tag/v1.1.1) · [回報問題](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/issues)

適用於第一代 Smartisan 堅果 Pro（`odin`），已在 **OD103（standard）** 實機驗證。內建 Google 服務，不需另刷 GApps。其他硬體版本尚未驗證，請勿刷入堅果 Pro 2、Pro 2S、Pro 3 或同代號的小米 MIX 4。

> **建議使用備用機。** 本版未插卡測試，行動數據、通話與 VoLTE 仍待確認。安全性修補程式停在 2020-12-05，SELinux 為寬容模式（Permissive），使用測試金鑰簽署。不建議用於主要通訊或處理敏感資料。

## v1.1.1 聽筒增益歸零修正

**這是 Boot 修補檔，不是完整 ROM。** 僅適用於已安裝本專案 [v1.1 完整 ROM](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/tag/v1.1)（`95e39da94c`）的第一代堅果 Pro OD103（standard）。新安裝請先刷 v1.1 並確認能開機，再套用本修補檔。請勿用於小米 MIX 4。

播放音樂時，將聽筒增益調到 0 曾讓底部揚聲器一起靜音。修正後，關閉聽筒會保留底部揚聲器仍在使用的共用音訊時鐘。螢幕維持 60 Hz。

**實測範圍：** OD103 使用保留 Magisk 的修正版核心，播放網易雲音樂時將增益從 67 調到 0，底部仍有聲音。重開機後以靜音音軌測試 0 → 67 → 0 → 45 → 0，輸出與時鐘狀態皆正常。公開的 IMG 使用相同核心修正及 v1.1 原版 ramdisk，未內建 Magisk，未另做無 Root 實機開機測試。

### 安裝與復原

1. 備份目前的 Boot 分割區並另存到電腦。下載 [PE10-odin-v1.1.1-60Hz-boot.img](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.1.1/PE10-odin-v1.1.1-60Hz-boot.img)，核對 SHA-256。
2. 進入 TWRP，選擇「安裝 → 安裝映像檔」，選取 IMG，目標只選 **Boot**，確認後重新啟動。不需清除資料。若已安裝 Magisk，直接刷入會移除原本的 Root。
3. 若無法正常開機，請回到 TWRP 還原自己的 Boot 備份。重新刷入 v1.1 完整 ZIP 也會覆寫此修正。

檔案大小：11,539,752 位元組。SHA-256：

```text
B17133B80552E4B47DCF8DE4FF08D18C132589E5F2E3E115B3D174B1B49BBDF4
```

## v1.1 更新

- **雙揚聲器與聽筒增益**：在「設定 → 音效」開啟雙揚聲器，播放媒體時可讓聽筒與底部揚聲器一起發聲。滑桿範圍 0–124，預設 67，設為 0 可關閉聽筒。可隨時點選「恢復預設」。媒體音量提高時，系統會降低實際增益。
- **隱藏手勢條**：在「設定 → 系統 → 手勢 → 系統導覽」選用手勢導覽，再開啟隱藏選項，同時移除底部留白。
- **高通資料服務**：補上舊版 IMS 回呼介面，修正 CNE 讀取空卡槽訂閱資料時的當機問題。另修正 TWRP 機型判斷指令。
- **螢幕維持 60 Hz**：使用原本的面板時序，未納入超頻實驗設定。

上述功能已整合到系統，不需要 Root 或 Magisk 模組。刷機包未內建 Magisk。**124 是滑桿上限，不是建議值。** 調高至 84 以上須再次確認；過高增益可能造成破音或損壞聽筒，建議維持預設值。

## 實機測試與已知限制

| 項目 | OD103 測試結果 |
| --- | --- |
| 升級與開機 | 已從未加密的 PE10 `a3b58bedd7` 透過 TWRP 3.3.1-20190801.00 保留資料升級並正常開機。v1.1 尚未另做全新安裝測試。 |
| 音訊與導覽 | 已驗證滑桿調整、取消高增益、恢復預設、雙路輸出、停止播放後關閉聽筒及隱藏手勢條。 |
| 行動網路 | 無 SIM 卡時 CNE 服務正常啟動。尚未驗證插卡後的通話、行動數據及 VoLTE。 |
| 機型顯示 | DevCheck 5.40 會將代號 `odin` 誤判為 Xiaomi MIX 4；實機的製造商為 `smartisan`、型號為 `OD103`。請勿只憑代號選擇刷機包。 |
| 其他限制 | 未提供 Motorola 臉部解鎖。Wi-Fi、藍牙、相機、指紋辨識、NFC 及其他硬體版本尚未完整驗證。 |

## 刷機前先確認

- **機型與韌體：** 安裝程式會檢查裝置代號 `odin` 與數據機韌體時間戳記 `2019-06-13 09:40:23`。若檢查失敗，請停止安裝，不要移除檢查條件。
- **復原環境：** 需已解鎖開機載入程式，並備妥相容的 TWRP。本次升級僅驗證未加密的 PE10。
- **備份：** 全新安裝會清除應用程式、帳號和設定。請把照片、下載項目及重要資料另存到電腦，並備妥原系統的 Boot、System 與 Recovery。請勿直接使用其他人的裝置備份。

## 從本專案的 PE10 升級

1. 先備份資料並核對 ZIP。若先前裝過本專案的手勢條或雙揚聲器 Magisk 模組（`odin_gesture`），請先停用並重新開機，以免舊檔覆蓋新版系統元件。
2. 進入 TWRP，選擇「安裝」，刷入 v1.1 ZIP。**保留資料升級請勿執行 Wipe 或 Format Data。** 安裝成功後重新啟動系統。
3. 此包會更新 Boot 和 System，原有 Root 可能失效。不要刷回舊版修補過的 Boot。若安裝失敗，請保留復原紀錄，先不要清除資料。

## 全新安裝

1. 從本頁下載檔名以 `PixelExperience_odin` 開頭的 ZIP。GitHub 自動產生的 Source code 壓縮檔不能刷入。
2. 比對下方 SHA-256，確認相符後，將 ZIP 原封不動複製到手機內部儲存空間。
3. 進入 TWRP，選擇「安裝」（Install），選取 ZIP 並滑動確認。若安裝失敗，請保留復原紀錄，先不要清除資料或重新開機。
4. 安裝成功後，回到「清除」（Wipe），使用「滑動恢復原廠設定」（Swipe to Factory Reset）。要保留內部儲存空間，**不要選 Format Data，也不要勾選 Internal Storage**。若 TWRP 無法讀取資料，請先停止操作。
5. 選擇「重新啟動」→「系統」。首次開機可能較久。進入設定精靈後，請先測試 SIM 卡、通話和行動數據。

若反覆重新開機，請回到 TWRP，將 `/tmp/recovery.log` 複製到電腦，再使用自己的備份還原。回報問題時請附上機型、原系統版本、操作步驟與已移除個人資訊的紀錄。

## 核對 v1.1 完整 ROM

在下載資料夾開啟 PowerShell，執行：

```powershell
Get-FileHash .\PixelExperience_odin-10.0-20261226-1619-UNOFFICIAL.zip -Algorithm SHA256
```

檔案大小：940,595,355 位元組（約 898 MiB）。SHA-256：

```text
3317BB36EEB1FAE71E70312311B4EC3B2C3028F216B1D475094C8C2B935ABA97
```

## 原始碼與致謝

基於 [PixelExperience ten](https://github.com/PixelExperience/manifest/tree/ten)、[MoKee 裝置樹](https://github.com/MoKee/android_device_smartisan_odin/tree/mkq-mr1)、[MSM8953 共用裝置樹](https://github.com/MoKee/android_device_smartisan_msm8953-common/tree/mkq-mr1) 與 [MoKee Linux 3.18.124 核心](https://github.com/MoKee/android_kernel_smartisan_msm8953/commit/8e029b92a84269ee83eef8d4376917506dcc3c01)。感謝 AOSP、PixelExperience、MoKee、LineageOS 與 TWRP 社群。

[裝置樹、核心設定與移植修補檔](source/) · [核心原始碼（基底）](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.0/odin-kernel-3.18.124-v1.0.tar.gz)

`UNOFFICIAL` 表示這是社群移植版本，並非 PixelExperience 團隊或錘子科技的官方發行版。
