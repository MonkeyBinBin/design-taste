# Skills

給 coding agent（Claude Code、Codex 等支援 `SKILL.md` 的工具）用的 agent skills。

| Skill | 用途 |
|---|---|
| [design-taste](skills/design-taste/) | 讓 agent 像設計師一樣做視覺產出：簡報、網頁、landing page、dashboard、報告、海報、社群圖、履歷 |

## 安裝

用 [Skills CLI](https://skills.sh)：

```bash
npx skills add MonkeyBinBin/skills
```

或手動複製（或 symlink）到 agent 讀取 skill 的資料夾，例如 Claude Code：

```bash
git clone https://github.com/MonkeyBinBin/skills.git
```

```bash
cp -R skills/skills/design-taste ~/.claude/skills/
```

## design-taste

流程是先理解 brief、上網找參考並累積成素材庫、用設計原理推導出這一份的方向（方向卡），再排版、渲染截圖自評，直到工藝清單全部通過。每份產出的樣子從內容和參考推導出來，所以不同的 brief 會長得不一樣，不會變成同一套模板。

- [SKILL.md](skills/design-taste/SKILL.md)：主流程與工藝清單
- [principles.md](skills/design-taste/principles.md)：從 brief 推導概念、構圖、字體、色彩，以及方向卡格式
- [research.md](skills/design-taste/research.md)：蒐集參考與本機素材庫
- [brand.md](skills/design-taste/brand.md)：有 design system 時怎麼讀它、補缺漏
- [media/](skills/design-taste/media/)：簡報、網頁、報告的媒介規則
- [taste.md](skills/design-taste/taste.md)：使用者個人偏好，第一次使用時由 agent 帶你校準，之後依回饋持續更新
- [references/](skills/design-taste/references/)：十份範例成品，附方向卡與渲染截圖

### 需求

- Chrome、Chromium 或 Edge：渲染截圖用（找不到時設 `CHROME=/path/to/chrome`）
- Python 3：逐頁截圖與範例的 `build.py`
- 圖片處理：macOS 內建的 `sips`；其他系統需要 ImageMagick（`magick`）或 Python Pillow
- 生圖能力（選用）：agent 內建的生圖工具或生圖用的 skill／MCP。沒有時改用圖解、純排版或 placeholder

### 個人化

- **偏好**：`taste.md` 出廠是空白模板。第一次使用時 agent 會做一輪 A/B 校準，之後你的評語會寫回這個檔案。想保留自己的版本又能更新 skill，可以 fork 這個 repo
- **素材庫**：參考截圖存在 `${DESIGN_TASTE_LIBRARY:-~/.design-taste/library}`，不會進 repo。截圖是別人的作品，只供私下學習

## License

[MIT](LICENSE)。範例作品中的品牌、數據與人物皆為虛構。
