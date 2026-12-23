#!/usr/bin/env bash
# 用途：將知識庫打包成帶日期嘅 zip 快照，放到你指定嘅備份資料夾。
# 用法（喺倉庫根目錄執行）： ./tools/每月快照.sh ~/Backup/vault
# 預期輸出：備份資料夾出現 vault-YYYY-MM-DD.zip；唔會修改倉庫入面任何檔案。
set -euo pipefail
BACKUP_DIR="${1:?請提供備份資料夾路徑}"
mkdir -p "$BACKUP_DIR"
STAMP="$(date +%F)"
zip -r "$BACKUP_DIR/vault-$STAMP.zip" . -x ".git/*" >/dev/null
echo "完成：$BACKUP_DIR/vault-$STAMP.zip"
