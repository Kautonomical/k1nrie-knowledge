# 用途：盤點一個資料夾入面所有 .md 檔案，輸出 CSV 清單，唔會搬動或修改任何檔案。
# 用法（PowerShell）： .\盤點Markdown.ps1 -Path "D:\Notes"
# 預期輸出：當前目錄生成 markdown-inventory.csv，列出路徑、大小、最後修改日期。
param([string]$Path = ".")
Get-ChildItem -Path $Path -Recurse -Filter *.md -File |
  Select-Object FullName, Length, LastWriteTime |
  Export-Csv -Path "markdown-inventory.csv" -NoTypeInformation -Encoding UTF8
Write-Host "完成：markdown-inventory.csv"
