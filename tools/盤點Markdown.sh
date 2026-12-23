#!/usr/bin/env bash
# 用途：盤點一個資料夾入面所有 .md 檔案，輸出清單，唔會搬動或修改任何檔案。
# 用法： ./盤點Markdown.sh ~/Notes
# 預期輸出：當前目錄生成 markdown-inventory.csv
set -euo pipefail
DIR="${1:-.}"
echo "path,size_bytes,modified" > markdown-inventory.csv
find "$DIR" -type f -name "*.md" -printf "%p,%s,%TY-%Tm-%Td %TH:%TM\n" >> markdown-inventory.csv
echo "完成：markdown-inventory.csv"
