# hills 接入協議

架構：本地 Obsidian（家用機＋公司機）做管理，GitHub 私人倉庫做雲端同步同版本歷史，4TB 硬碟做定期快照備份。hills 經 GitHub 連接器存取，只揀呢一個知識庫倉庫。

## 輸入：kinrie → hills

1. **即時任務（最常用）**：喺 Muse 對話直接講，例如「睇我 10-Projects/分選系統 嘅筆記，整理未決問題」。hills 用搜尋同讀檔工具讀倉庫內容，唔使你貼全文。前提：你本地改完要先 commit＋push，hills 睇到嘅係 GitHub 上嘅版本。
2. **任務佇列（唔急嘅嘢）**：喺 `80-AI/俾hills嘅任務/` 開一頁，用 `90-Templates/AI任務包模板.md`，寫明範圍（邊啲資料夾／檔案）、要乜輸出、放邊度，frontmatter `status: pending`。hills 唔會自動監察倉庫； either 喺對話講一聲叫 hills 去睇，或者日後設定期檢查。
3. **每週回顧**：你寫完 `02-Weekly/` 週結並 push 之後，叫 hills 讀今週新增／修改嘅筆記，生成回顧草稿同下週待辦建議。

## 輸出：hills → kinrie

1. **預設寫入 `80-AI/hills輸出/`**，一律新開檔案，frontmatter 標明 `source: hills`、`status: draft`、日期同引用來源。你喺本地 pull 之後喺 Obsidian 睇，審核完自己搬去正式位置或者改 `status: reviewed`。
2. **唔直接覆寫你嘅原文**。要改現有筆記時，hills 開 branch＋Pull Request，你睇 diff 批准先合併；或者交一份修訂副本俾你對照。
3. 每次寫入 GitHub 都要經你批准（連接器寫入審批），hills 唔可以靜雞雞改倉庫。
4. 對話入面會同時俾摘要同檔案路徑，唔使你自己搵。

## 防衝突規則

- 開工前 pull，收工後 push（可用 Obsidian Git 插件自動化，但先手動熟習）。
- hills 只寫 `80-AI/hills輸出/` 同 PR branch，唔掂你正在編輯嘅檔案，衝突機會好低。
- 一個倉庫只用 Git 一種同步，唔好再加網盤／Syncthing 同步同一個資料夾。

## 安全邊界

- 倉庫必須係 private，GitHub App 只授權呢一個倉庫。
- 公司資料、密碼、Token、證件號碼唔入庫。
- 4TB 硬碟快照：每週保留 8 份、每月 24 份、每年永久；外置碟備份完拔走唔好長插。
