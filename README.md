# 重複照片搜尋器 (Duplicate Photo Finder)

使用 PowerShell 腳本尋找資料夾內重複的圖片，並將它們移動到獨立資料夾。

## ✨ 功能特色

- 🔍 使用 MD5 雜湊值比對圖片內容（不依賴檔名）
- 🎨 彩色終端機輸出，清晰易讀
- ✅ 執行移動前需使用者確認 (輸入 Y)
- 📁 自動建立 `duplicates` 資料夾存放重複檔案

## 🚀 首次執行設定

從 GitHub 下載後，**第一次執行前**需要進行以下設定：

### 步驟 1：解除封鎖檔案

Windows 會將從網路下載的檔案標記為「封鎖」，需要手動解除：

1. 對 `Check-Duplicates.ps1` 點**右鍵** → 選擇「**內容**」
2. 在視窗底部找到「安全性」區塊
3. 勾選「**解除封鎖**」
4. 點「**確定**」

### 步驟 2：設定 PowerShell 執行原則

開啟 **PowerShell**，執行以下命令（只需執行一次）：

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
```

> **說明**：此命令允許執行本機腳本，同時保持安全防護。設定只影響你的使用者帳戶。

---

## 📋 使用方式

### 方法一：右鍵執行
1. 將圖片放入 `input` 資料夾
2. 右鍵點擊 `Check-Duplicates.ps1`
3. 選擇「**使用 PowerShell 執行**」

### 方法二：終端機執行
```powershell
cd "你的專案資料夾路徑"
.\Check-Duplicates.ps1
```

## 📂 資料夾結構

```
check_duplicate_images/
├── Check-Duplicates.ps1  # 主程式
├── README.md             # 說明文件
└── input/                # 放入待檢查的圖片
    └── duplicates/       # 重複的圖片會被移到這裡
```

## 🖼️ 支援的圖片格式

- JPG / JPEG
- PNG
- GIF
- BMP
- WebP

## ⚠️ 注意事項

- 程式會保留每組重複圖片中的「第一個」，其餘會被移動
- 移動前會顯示完整清單並等待您確認
- 若不輸入 `Y`，程式將直接結束，不會有任何變更
