# metis-git-history-secret

METIS 的版本控制洩密實戰關卡映像：模擬工程師誤將測試金鑰提交進 Git 倉庫後再刪除，玩家以 `student` 登入 Linux 主機，透過檢視 Git 提交歷史紀錄找出遺留的 Flag。

## 映像

`ghcr.io/linsolving85/metis-git-history-secret:v1.0.0`

推 `v*` tag 時由 GitHub Actions 建置並推到 GHCR，完成後請確認 Packages 可見性設為 Public。

## 在關卡編輯器怎麼填

| 欄位 | 填什麼 |
| :--- | :--- |
| 目標 → 類型 | Linux 主機 |
| 映像 | `ghcr.io/linsolving85/metis-git-history-secret:v1.0.0` |
| 登入使用者 | `student`（預設） |
| shell | `/bin/bash`（預設） |
| 難度／預估時間 | `easy`／`10m` |

### 題目設定

- **題目標題**：Git 歷史紀錄裡的秘密：刪掉的密碼其實還在？
- **題目說明**：
  專案資料夾 `/home/student/project` 曾誤存一組測試金鑰設定，雖然目前工作目錄中的檔案已被移除，但版本控制紀錄仍保留先前的變更歷程。打開目標主機終端機，檢視專案的 Git 提交歷史，找出當時外洩的 Flag。
- **答案**：`metis{...}`（請依容器內 `/home/student/project` 歷史紀錄實際值填入，建議取消勾選「忽略大小寫」）
- **提示**：
  1. 先進入 `/home/student/project` 並用 `git log` 查看歷史提交紀錄，找出曾新增或刪除設定檔的紀錄。（扣分 `0.1`）
  2. 使用 `git show <commit_id>` 或 `git log -p` 檢視該次提交的詳細變更內容，找出裡面的 Flag。（扣分 `0.3`）

## 映像裡有什麼

| 路徑 | 擁有者／權限 | 用途 |
| :--- | :--- | :--- |
| `/home/student/notes.txt` | `student` / `644` | 給玩家的任務背景與提示說明 |
| `/home/student/project/` | `student` / `755` | 內含完整 `.git` 歷史紀錄的示範專案目錄，早期 commit 留有敏感設定 |
