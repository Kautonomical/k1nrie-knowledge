# GitHub 入門（知識庫專用版）

先分清三樣嘢：

- **Git**：裝喺你電腦嘅工具，負責記錄資料夾每一次改動（版本歷史）。
- **GitHub**：雲端網站，放你倉庫嘅遠端副本，家用機同公司機靠佢同步；hills 亦經佢讀寫。
- **倉庫（repository / repo）**：一個被 Git 管理嘅資料夾。知識庫就係一個 private repo。

## 五個核心動作

| 動作 | 意思 | 幾時做 |
|---|---|---|
| clone | 將 GitHub 倉庫複製落本地電腦 | 每部機第一次 |
| pull | 將 GitHub 最新版本拉落本地 | 每次開工前 |
| commit | 喺本地影一張「快照」，附一句說明 | 寫完一個段落 |
| push | 將本地 commit 上傳去 GitHub | 收工前 |
| status | 睇本地有咩未 commit | 唔肯定嗰陣 |

記住節奏：**開工 pull，收工 commit＋push**。commit 只係本地快照，未 push 之前 GitHub 同 hills 都睇唔到。

## 第一課：帳號同私人倉庫

1. 去 github.com 註冊帳號，驗證電郵，開雙重驗證（Settings → Password and authentication）。
2. 右上角 `+` → New repository。
3. 名稱建議 `kinrie-knowledge`，揀 **Private**。
4. 「Add a README file」唔好勾：我哋會將本地起步包推上去，空倉庫先唔會衝突。
5. Create repository 之後，頁面會顯示倉庫網址，形如 `https://github.com/你嘅用戶名/kinrie-knowledge.git`，留返第二課用。

## 第二課：本地第一次 push（Windows，PowerShell）

先安裝 Git for Windows（git-scm.com），安裝時大部分選項用預設即可。然後解壓起步包，喺資料夾入面開 PowerShell，逐句執行：

```powershell
git init
```
將呢個資料夾變成 Git 倉庫（多咗一個隱藏 `.git` 資料夾放歷史）。預期輸出：`Initialized empty Git repository...`

```powershell
git add .
```
將所有檔案放入「準備影快照」嘅清單（staging）。`.` 代表目前資料夾全部。冇輸出即係成功。

```powershell
git commit -m "知識庫起步包"
```
正式影第一張快照，`-m` 後面係說明文字。預期輸出會列出新增咗幾多個檔案。

```powershell
git branch -M main
```
將主分支命名為 `main`（GitHub 預設名）。冇輸出即係成功。

```powershell
git remote add origin https://github.com/你嘅用戶名/kinrie-knowledge.git
```
話俾本地知：遠端倉庫喺邊，代號叫 `origin`。網址換成你自己嗰個。冇輸出即係成功。

```powershell
git push -u origin main
```
將本地 `main` 分支上傳去 `origin`；`-u` 係記住對應關係，以後打 `git push` 就夠。第一次會彈出登入視窗，用瀏覽器登入 GitHub 授權。預期輸出最後有 `branch 'main' set up to track 'origin/main'`。

完成之後去 GitHub 網頁 refresh，應該見到成個知識庫目錄。呢個就係第一個里程碑。

## 第三課：第二部機 clone

喺公司機裝 Git 之後，喺想放知識庫嘅位置開 PowerShell：

```powershell
git clone https://github.com/你嘅用戶名/kinrie-knowledge.git
```
將成個倉庫複製落嚟，連歷史。預期輸出：`Cloning into 'kinrie-knowledge'... done.` 之後用 Obsidian 開呢個資料夾即可。

## 第四課：日常節奏

```powershell
git pull          # 開工前：攞最新版本
git status        # 睇改咗咩未 commit
git add .         # 全部放入快照清單
git commit -m "週結同待辦更新"
git push          # 收工前上傳
```

唔想打指令可以用 GitHub Desktop（圖形介面）或者 VSCode 左邊 Source Control 面板，動作完全一樣。熟習之後先考慮 Obsidian Git 插件自動 commit／push。

## 常見錯誤

- **push 被拒（rejected）**：通常係 GitHub 有你本地未有嘅新 commit（例如另一部機推咗）。先 `git pull` 合併，再 push。
- **改同一檔案兩邊都改**：pull 時可能出現衝突標記 `<<<<<<<`，手動揀保留邊段，刪走標記再 commit。hills 只寫 `80-AI/hills輸出/`，同你撞檔案嘅機會好低。
- **唔小心 commit 咗密碼／公司資料**：即刻同 hills 講，唔好再 push，要處理歷史，唔係刪檔案就得。
