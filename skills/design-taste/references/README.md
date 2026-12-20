# 範例作品

用本 skill 做出來、驗證過的成品，用來對標**完成度**，不是可以套用的風格。品牌、數據與人物都是虛構的。用完整流程做的作品各附 `direction.md`，示範方向卡的寫法；其中的參考 id 指向作者本機的素材庫，截圖不隨 repo 發布（見 [../research.md](../research.md)）。

| 資料夾 | 媒介 | 概念 |
|---|---|---|
| [q3-bento/](q3-bento/) | 簡報 | 暖色工作桌（共用 [warm-bento/](warm-bento/) 方向卡） |
| [tanuki-landing/](tanuki-landing/) | 網頁 | 同上，延伸到 landing page |
| [sec-casefile/](sec-casefile/) | 簡報 | 事故調查卷宗 |
| [zine-fest/](zine-fest/) | 網頁 | 雙色套印海報 |
| [coffee-swatch/](coffee-swatch/) | 社群圖 | 風味色票 |
| [cycling-report/](cycling-report/) | A4 報告 | 單車節點路網 |
| [build-pitstop/](build-pitstop/) | 多頁簡報 | 進站換胎 |
| [solar-almanac/](solar-almanac/) | dashboard | 太陽曆書 |
| [tide-plate/](tide-plate/) | 海報 | 圖鑑圖版 |
| [resume-datasheet/](resume-datasheet/) | A4 履歷 | 元件規格書 |

## 各作品重點

- **Q3 營收成長**（q3-bento）：300px 的「40%」當主角，百分號用強調色；黏土 3D 柱狀物站在 bento 卡片上；深色圖表卡只把最後一根柱子塗成強調色；三張分類色卡片加上編號
- **Tanuki Flow landing page**（tanuki-landing）：同一套語言延伸到網頁。兩行巨大主張搭配黏土機械手臂，手臂站在 bento 證據區上；深色大卡是執行紀錄 mock；其後依序是步驟區、深色宣言區、強調色 CTA 區
- **資安年度回顧：釣魚攔截**（sec-casefile）：左右分割，左邊是信號紅的窄體數字和明體結論句，右邊是證物郵件與分類帳，底部是細線資料格。圓角和多色偏好依概念例外，方向卡寫了理由
- **台北小誌節活動頁**（zine-fest）：只用 riso 螢光粉和 riso 藍兩色油墨；首屏是巨大的套印標題、直排日期和 riso 插畫，之後是票根數字列、三欄時刻表、攤位目錄和滿版申請區
- **新豆上架 IG 貼文**（coffee-swatch）：滿版主色票上放巨大的楷體豆名，四條風味色條照杯中出現的順序由亮到暗，寫實去背的咖啡果實壓在色票交界。色彩來自產品風味；跨媒介參考是油漆色卡
- **單車通勤年度報告**（cycling-report）：六個發現是六個綠底圓形編號牌，一條綠色路線貫穿每一頁左側，最後一頁走到「終」點。色彩來自交通標誌系統；圖表是靜態 SVG，強調色只給單車那一條
- **建置時間技術分享**（build-pitstop）：16:9 六頁。每個時間都用計時表格式，翻牌數字當主視覺，瀝青黑底上的紫、綠、黃計時色只給資料，並附文字標籤
- **家用太陽能 dashboard**（solar-almanac）：dashboard 是農民曆撕下的一頁，巨大的自給率當主角，宜忌寫成用電建議，十二時辰依發電與用電標吉凶；右側是 24 小時日光帶與三張證據卡
- **冬候鳥觀察季海報**（tide-plate）：等身大的手工上色銅版畫黑面琵鷺當主角，帶圈數字標出辨識要點；下緣是十六天潮汐曲線，鳥站在水線上，曲線標出六場導覽的滿潮
- **元件規格書履歷**（resume-datasheet）：把人寫成一顆 IC，首頁是巨大的主數字加導入前後的量測表與「絕對最大額定」；第二頁是技能接腳圖、時序圖式經歷與應用筆記

## 程式產生的範例

附 `build.py` 的作品示範用程式產出版面裡需要精算的部分：

- `cycling-report/`、`build-pitstop/`：用程式算好座標，輸出靜態 SVG 圖表
- `solar-almanac/`：用模擬資料注入 `template.html`，圖表在頁面裡互動繪製
- `tide-plate/`：把生成插圖和資料圖表疊成同一張圖版，編號引線的座標由程式依插圖比例算出
- `resume-datasheet/`：用 `template.html` 加程式畫的接腳圖與時序圖
