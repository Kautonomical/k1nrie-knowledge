# 用途：將知識庫打包成帶日期嘅 zip 快照，放到你指定嘅備份資料夾（網盤同步資料夾或外置硬碟）。
# 用法（PowerShell，喺倉庫根目錄執行）： .\tools\每月快照.ps1 -BackupDir "D:\Backup\vault"
# 預期輸出：備份資料夾出現 vault-YYYY-MM-DD.zip；唔會修改倉庫入面任何檔案。
param([Parameter(Mandatory=$true)][string]$BackupDir)
New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null
$stamp = Get-Date -Format "yyyy-MM-dd"
$dest = Join-Path $BackupDir "vault-$stamp.zip"
Compress-Archive -Path ".\*" -DestinationPath $dest -Force
Write-Host "完成：$dest"
