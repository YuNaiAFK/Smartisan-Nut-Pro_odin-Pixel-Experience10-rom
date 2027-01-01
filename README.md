# Pixel Experience 10 · 堅果 Pro

**v1.1.3 社群正式版** · Android 10 · 60 Hz · Linux 3.18.124 · 版本號 `ff5bb45153`

[下載完整 ROM（897 MiB）](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.1.3/PixelExperience_odin-10.0-20270101-1727-UNOFFICIAL.zip) · [發行說明](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/tag/v1.1.3) · [編譯指南](source/README.md) · [回報問題](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/issues)

適用於第一代 Smartisan 堅果 Pro **OD103（standard）**。內建 Google 服務、雙揚聲器與手勢條設定，不需另刷 GApps，也不需要 Root。檔名中的 `UNOFFICIAL` 表示這是社群移植版，並非 PixelExperience 團隊或錘子科技的官方發行版。

> [!WARNING]
> **請先核對機型，不要只看代號 `odin`。** 小米 MIX 4 也使用這個代號，DevCheck 5.40 因此可能誤判。請確認製造商為 `smartisan`、型號為 `OD103`。其他硬體版本尚未驗證；小米 MIX 4、堅果 Pro 2、Pro 2S 與 Pro 3 均不適用。

## 該下載哪個檔案？

| 目前狀況 | 選擇與操作 |
| --- | --- |
| 首次安裝，或從其他 ROM 轉換 | 下載 [完整 ZIP](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.1.3/PixelExperience_odin-10.0-20270101-1727-UNOFFICIAL.zip)，按[全新安裝](#clean)操作。 |
| 已使用本專案的 PE10，想更新完整系統 | 下載 [完整 ZIP](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.1.3/PixelExperience_odin-10.0-20270101-1727-UNOFFICIAL.zip)，按[保留資料升級](#upgrade)操作。 |
| 已使用 v1.1（`95e39da94c`），只想修正聽筒增益歸零後的無聲問題 | 可只下載 [Boot IMG（11 MiB）](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.1.1/PE10-odin-v1.1.1-60Hz-boot.img)，按[僅更新 Boot](#boot-fix)操作。 |
| 已使用 v1.1.2 或更早版本，開啟相機時閃退 | 保留資料升級至 v1.1.3。本次更新包含相機驅動及系統元件，單刷 Boot 無效。 |

**v1.1.3 只提供完整 ZIP**，已包含 v1.1.1 的音訊修正。上表的舊版 Boot 僅供留在 v1.1 的使用者選用。GitHub 自動產生的 `Source code` 壓縮檔不能刷入。

## v1.1.3 更新重點

- **相機**：修正舊版相機驅動傳錯記憶體回呼參數，導致開啟預覽時閃退的問題。已實測前後鏡頭切換、拍照、錄影與回放。
- **開機**：OD103 沒有獨立的藍牙韌體分割區。改為嘗試掛載但不強制等待，保留資料分割區檢查。同一部手機一般重新開機的 `boot_complete` 從 67 秒降至 47 秒；更新後首次開機需額外時間。
- **影片**：補上軟體編解碼服務尋找圖形函式庫的路徑，修正載入失敗後的服務閃退。實測 VP8 編碼、解碼皆成功。
- **系統服務**：處理資源覆蓋服務停止失敗、修正主要使用者 ID 判斷，並由系統服務提供電信業者預載應用程式設定。關機時先停止高通顯示後處理服務。

## 內建功能

沿用 v1.1.2 的修正：隱藏手勢條後，重開機仍可移除底部留白。若開機時已啟用手勢導覽及隱藏選項，但系統仍保留導覽列高度，SystemUI 會重新套用設定。不需要 Root 或開機指令稿。TWRP 安裝畫面會顯示 `by YuNaiAFK`。

v1.1 在關閉聽筒時，會一併關閉底部揚聲器仍在使用的音訊時鐘。新版將聽筒增益調到 **0** 時，只會關閉聽筒，底部揚聲器可繼續播放。

| 功能 | 設定位置與用法 |
| --- | --- |
| 雙揚聲器 | 「設定 → 音效 → 雙揚聲器」。使用手機外放媒體時，聽筒與底部揚聲器會一起發聲。 |
| 聽筒增益 | 開啟雙揚聲器後才會顯示滑桿。預設 **67**，範圍 0–124。放開滑桿後套用；點選「恢復預設」即可回到 67。此項不調整通話音量。 |
| 隱藏手勢條 | 「設定 → 系統 → 手勢 → 系統導覽」。選用手勢導覽後，向下捲動並開啟「隱藏手勢條」，可一併移除底部留白。 |
| 螢幕更新率 | 沿用原廠面板時序，固定 60 Hz。未納入曾出現顯示或觸控異常的 65 Hz 實驗設定。 |

> [!CAUTION]
> **124 是滑桿上限，不是建議值。** 將增益調高到 85 以上時，系統會要求確認。媒體音量升高時，系統會降低實際增益，但過高增益仍可能造成破音或損壞聽筒。建議維持 67；若有雜音或發熱，請停止播放並恢復預設。

## 安裝前檢查

1. **確認環境。** 需已解鎖開機載入程式，並備妥相容的 TWRP。測試機使用 TWRP `3.3.1-20190801.00`，資料分割區未加密。若 TWRP 無法讀取資料，請先停止操作。
2. **備份到電腦。** 除了照片、下載項目、帳號與應用程式資料，請另存自己手機的 Boot、System 和 Recovery 備份。全新安裝會清除應用程式、帳號與設定。
3. **確認韌體。** 完整 ZIP 的安裝程式會檢查 `odin` 及數據機韌體時間戳記 `2019-06-13 09:40:23`。若檢查失敗，請勿移除檢查條件或強行刷入。
4. **核對檔案。** 在下載資料夾開啟 PowerShell，執行所選檔案對應的指令。核對 SHA-256 相符後，再將原檔複製到手機。

<details>
<summary>完整 ROM · ZIP · 940,577,590 位元組</summary>

```powershell
Get-FileHash .\PixelExperience_odin-10.0-20270101-1727-UNOFFICIAL.zip -Algorithm SHA256
```

```text
7CCAEF9E0F8DA0E9B2D44187FD69DAA2EA502C569BCAB49C4350C9089D901223
```

</details>

<details>
<summary>v1.1 專用 Boot 修補檔 · IMG · 11,539,752 位元組</summary>

```powershell
Get-FileHash .\PE10-odin-v1.1.1-60Hz-boot.img -Algorithm SHA256
```

```text
B17133B80552E4B47DCF8DE4FF08D18C132589E5F2E3E115B3D174B1B49BBDF4
```

</details>

## 刷入方式

兩種檔案都會覆寫 Boot，原有 Root 可能失效。若曾安裝本專案早期的手勢條或雙揚聲器 Magisk 模組（`odin_gesture`），請先停用並重新開機，避免舊檔覆蓋系統元件。

<a id="upgrade"></a>

### 保留資料升級

僅適用於本專案的 PE10。請先備份，**不要執行 Wipe 或 Format Data**。

1. 在 TWRP 選擇「安裝」（Install），選取 v1.1.3 完整 ZIP，滑動確認。
2. 確認安裝成功後，選擇「重新啟動 → 系統」。不要刷回舊版 Boot，否則會失去音訊修正。

<a id="clean"></a>

### 全新安裝

1. 在 TWRP 選擇「安裝」（Install），選取 v1.1.3 完整 ZIP，滑動確認。
2. **僅在安裝成功後**回到「清除」（Wipe），使用「滑動恢復原廠設定」（Swipe to Factory Reset）。若要保留內部儲存空間，請勿選擇 Format Data 或勾選 Internal Storage。
3. 選擇「重新啟動 → 系統」，完成初始設定。首次開機可能較久。

<a id="boot-fix"></a>

### 僅更新 Boot

限已安裝 v1.1（`95e39da94c`）的 OD103。此方式不會更新 Android 系統版本號。

1. 確認已備份目前的 Boot。在 TWRP 選擇「安裝 → 安裝映像檔」（Install Image）。
2. 選取 `PE10-odin-v1.1.1-60Hz-boot.img`，目標分割區**只選 Boot**，不要選 Recovery 或 System。
3. 刷入成功後重新啟動，不需清除資料。若無法開機，請從 TWRP 還原自己的 Boot 備份。

## 選用：Magisk、Zygisk Next 與 LSPosed

公開的 ZIP 和 IMG 都不包含 Root 或下列模組。**只需要雙揚聲器或隱藏手勢條的使用者可略過本節。**

以下是 OD103 在 v1.1 系統搭配音訊修正版核心的實測組合，並非完整 ZIP 的預裝環境。

| 元件 | 實測版本 | 重開機後的結果 |
| --- | --- | --- |
| [Magisk](https://github.com/topjohnwu/Magisk/releases/tag/v31.1) | 31.1（31100） | 已授權的 Shell 可取得 Root |
| [Zygisk Next](https://github.com/Dr-TSNG/ZygiskNext/releases/tag/v1.5.3) | 1.5.3（880） | 32 位元與 64 位元 Zygote 均已載入 |
| [LSPosed](https://github.com/LSPosed/LSPosed/releases/tag/v2.2.3) | 2.2.3（7982） | API 102，已連線至系統服務，未啟用其他 Xposed 模組 |

若要使用這組配置，先確認 Magisk 已正常運作。請使用與目前系統相符的 Boot，不要套用其他手機的 Root 映像檔。

1. 在 Magisk 設定中**關閉內建 Zygisk**。若剛變更設定，請先重新開機。
2. 在「Magisk → 模組 → 從本機安裝」依序選取 Zygisk Next 和 LSPosed 的 Release ZIP，安裝完成後重新開機。
3. 在「Magisk → 模組 → LSPosed」點選操作按鈕開啟管理員。若未啟用，先查看 Zygisk Next 的模組狀態，確認兩個 Zygote 都已載入。

<details>
<summary>使用 ADB 檢查實測環境（需授權 Shell 取得 Root）</summary>

```powershell
adb shell su -c id
adb shell 'su -c "/data/adb/modules/zygisk_lsposed/lspctl status"'
```

第一行應顯示 `uid=0(root)`。LSPosed 2.2.3 的狀態應包含 `System server: connected` 和 `Safe mode: no`。即使顯示 0 個已啟用模組，框架仍可正常運作。

</details>

## 驗證範圍與已知限制

| 項目 | 測試結果 |
| --- | --- |
| v1.1.3 完整 ZIP | OD103 從 v1.1.2（`176715c389`）保留資料升級至 `ff5bb45153`。重開機後手勢條底部預留為 0 px，Magisk、Zygisk Next 與 LSPosed 可正常運作（另行安裝）。 |
| 啟動時間 | 同機、同樣保留 Root，更新前後各測一次一般重開機。分割區掛載由 21.219 秒降為 0.853 秒。實際時間因儲存狀態與已安裝的應用程式而異。 |
| v1.1 升級 | OD103 從未加密的 PE10 `a3b58bedd7` 保留資料升級至 `95e39da94c`，可正常開機。 |
| 音訊修正 | 在 v1.1 搭配保留 Magisk 的修正版核心播放網易雲音樂，增益從 67 調至 0 後底部仍有聲音。重開機後以靜音音軌測試 0 → 67 → 0 → 45 → 0，輸出與時鐘狀態正常。 |
| 系統設定 | 已驗證增益調整、取消高增益、恢復預設、停止播放後關閉聽筒，以及隱藏手勢條與底部留白。 |
| 行動網路 | 已修正高通 CNE 的舊版 IMS 回呼及空卡槽錯誤。無 SIM 卡時服務可正常啟動，行動數據、通話與 VoLTE 尚待插卡測試。 |
| 其他功能 | 未提供 Motorola 臉部解鎖。Wi-Fi 可連線、藍牙可開啟；藍牙周邊配對、指紋辨識及 NFC 尚未完整驗證。 |

> **建議使用備用機。** 安全性修補程式停在 2020-12-05，SELinux 為寬容模式（Permissive），系統使用測試金鑰簽署。不建議作為主要通訊設備或用來處理敏感資料。

## 疑難排解與回報

- **安裝失敗**：先不要清除資料或重新開機。在 TWRP 中連接電腦，執行 `adb pull /tmp/recovery.log` 保存紀錄。
- **反覆重新開機**：回到 TWRP，使用先前備份還原。若只有刷入 Boot，優先還原自己的 Boot 備份。
- **增益歸零後底部仍無聲**：確認已安裝 v1.1.1 以上的完整 ZIP 或對應的修正版 Boot，並確認舊版 `odin_gesture` 模組已停用。若仍能重現，請記錄播放程式、媒體音量、調整前後的增益及是否剛切歌。
- **[提交問題](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/issues/new)**：附上機型、版本號、安裝方式、重現步驟及預期與實際結果。貼出紀錄前請移除序號、帳號、電話號碼等個人資訊。

## 原始碼與致謝

本機型由 YuNaiAFK 移植與打包。感謝 jhenrique09 與 PixelExperience 團隊。基於 [PixelExperience ten](https://github.com/PixelExperience/manifest/tree/ten)、[MoKee 裝置樹](https://github.com/MoKee/android_device_smartisan_odin/tree/mkq-mr1)、[MSM8953 共用裝置樹](https://github.com/MoKee/android_device_smartisan_msm8953-common/tree/mkq-mr1) 與 [MoKee Linux 3.18.124 核心](https://github.com/MoKee/android_kernel_smartisan_msm8953/commit/8e029b92a84269ee83eef8d4376917506dcc3c01)。感謝 AOSP、PixelExperience、MoKee、LineageOS 與 TWRP 社群。

[裝置樹、核心設定與移植修補檔](source/) · [核心原始碼（基底）](https://github.com/YuNaiAFK/Smartisan-Nut-Pro_odin-Pixel-Experience10-rom/releases/download/v1.0/odin-kernel-3.18.124-v1.0.tar.gz)

`UNOFFICIAL` 表示這是社群移植版本，並非 PixelExperience 團隊或錘子科技的官方發行版。
