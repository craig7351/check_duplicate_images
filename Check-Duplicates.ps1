$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
if ([string]::IsNullOrEmpty($ScriptDir)) { $ScriptDir = Get-Location }
$InputFolder = Join-Path $ScriptDir "input"
$DuplicatesFolder = Join-Path $InputFolder "duplicates"
$ImageExtensions = @("*.jpg", "*.jpeg", "*.png", "*.gif", "*.bmp", "*.webp")
Write-Host "`n============================================================" -ForegroundColor Cyan
Write-Host "            重複照片搜尋器 (Duplicate Photo Finder)" -ForegroundColor Cyan
Write-Host "============================================================`n" -ForegroundColor Cyan
Write-Host "[步驟 1/4] 檢查資料夾..." -ForegroundColor Yellow
if (-Not (Test-Path $InputFolder)) { Write-Host "  X 錯誤: 找不到 input 資料夾!" -ForegroundColor Red; Read-Host "按 Enter 結束"; exit }
Write-Host "  OK 找到: $InputFolder" -ForegroundColor Green
Write-Host "`n[步驟 2/4] 掃描圖片中..." -ForegroundColor Yellow
$Files = Get-ChildItem -Path $InputFolder -Include $ImageExtensions -File -Recurse -EA SilentlyContinue | Where-Object { $_.DirectoryName -notlike "*duplicates*" }
if ($Files.Count -eq 0) { Write-Host "  X 找不到任何圖片!" -ForegroundColor Red; Read-Host "按 Enter 結束"; exit }
Write-Host "  OK 找到 $($Files.Count) 張圖片" -ForegroundColor Green
$HashTable = @{}; $i = 0
foreach ($f in $Files) { $i++; Write-Host "`r  處理中: $i/$($Files.Count) - $($f.Name)          " -NoNewline -ForegroundColor Gray; $h = (Get-FileHash $f.FullName -Algorithm MD5).Hash; if ($HashTable[$h]) { $HashTable[$h] += @($f) } else { $HashTable[$h] = @($f) } }
Write-Host ""
Write-Host "`n[步驟 3/4] 分析重複檔案..." -ForegroundColor Yellow
$DupGroups = $HashTable.GetEnumerator() | Where-Object { $_.Value.Count -gt 1 }
$TotalDup = ($DupGroups | ForEach-Object { $_.Value.Count - 1 } | Measure-Object -Sum).Sum
if ($TotalDup -eq 0 -or $null -eq $TotalDup) { Write-Host "  OK 太棒了! 沒有發現重複圖片!" -ForegroundColor Green; Read-Host "按 Enter 結束"; exit }
Write-Host "  !! 發現 $TotalDup 個重複檔案 (共 $($DupGroups.Count) 組)" -ForegroundColor Magenta
$n = 1; foreach ($g in $DupGroups) { Write-Host "`n  第 $n 組 (雜湊: $($g.Key.Substring(0,8))...)" -ForegroundColor Cyan; $first = $true; foreach ($f in $g.Value) { if ($first) { Write-Host "    [保留] $($f.Name)" -ForegroundColor Green; $first = $false } else { Write-Host "    [移動] $($f.Name)" -ForegroundColor Yellow } }; $n++ }
Write-Host "`n[步驟 4/4] 準備移動檔案..." -ForegroundColor Yellow
Write-Host "`n  即將把 $TotalDup 個重複檔案移動到 duplicates 資料夾" -ForegroundColor Yellow
$c = Read-Host "`n  是否繼續? (輸入 Y 確認)"
if ($c -ne "Y" -and $c -ne "y") { Write-Host "`n  X 已取消，沒有任何檔案被移動。" -ForegroundColor Red; Read-Host "按 Enter 結束"; exit }
if (-Not (Test-Path $DuplicatesFolder)) { New-Item -ItemType Directory -Path $DuplicatesFolder -Force | Out-Null }
$moved = 0
foreach ($g in $DupGroups) { $first = $true; foreach ($f in $g.Value) { if ($first) { $first = $false; continue }; $dest = Join-Path $DuplicatesFolder $f.Name; if (Test-Path $dest) { $dest = Join-Path $DuplicatesFolder "$([IO.Path]::GetFileNameWithoutExtension($f.Name))_$(Get-Date -f yyyyMMdd_HHmmss)$([IO.Path]::GetExtension($f.Name))" }; Move-Item $f.FullName $dest; $moved++; Write-Host "  -> 已移動: $($f.Name)" -ForegroundColor Gray } }
Write-Host "`n============================================================" -ForegroundColor Green
Write-Host "  OK 處理完成! 已移動 $moved 個檔案到:" -ForegroundColor Green
Write-Host "  $DuplicatesFolder" -ForegroundColor Cyan
Write-Host "============================================================`n" -ForegroundColor Green
Read-Host "按 Enter 結束"