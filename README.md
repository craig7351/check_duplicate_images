# 重複照片搜尋器 (Duplicate Photo Finder)

使用 PowerShell 腳本尋找資料夾內重複的圖片，並將它們移動到獨立資料夾。

## ✨ 功能特色

- 🔍 使用 MD5 雜湊值比對圖片內容（不依賴檔名）
- 🎨 彩色終端機輸出，清晰易讀
- ✅ 執行移動前需使用者確認 (輸入 Y)
- 📁 自動建立 `duplicates` 資料夾存放重複檔案

## 📋 使用方式

### 方法一：右鍵執行
1. 將圖片放入 `input` 資料夾
2. 右鍵點擊 `Check-Duplicates.ps1`
3. 選擇「**使用 PowerShell 執行**」

### 方法二：終端機執行
```powershell
cd c:\0_CODE\check_duplicate_images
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
