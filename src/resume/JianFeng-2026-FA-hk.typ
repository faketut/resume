#import "../template.typ": resume-defaults-cn, resume-header, gap, skills, subheading, project

#show: resume-defaults-cn

#resume-header("馮健", (
  link("mailto:jackfeng37@gmail.com")[jackfeng37\@gmail.com],
  link("https://faketut.github.io/")[網站],
  link("https://www.linkedin.com/in/~fj")[linkedin/in/~fj],
  link("https://github.com/faketut")[github/faketut],
))

= 教育背景
#include "../sections/common/zh-hant/edu.typ"

= 核心技能
#skills((
  ("市場與研究", [股票研究、公司及行業盡職調查、財務報表分析、估值、DCF、IRR／MOIC]),
  ("市場相關課程", [固定收益、衍生工具、環球市場]),
  ("工具", [進階 Excel、VBA／巨集、Bloomberg Terminal、Python、R、SQL、Power BI]),
))
= 工作經驗
#subheading("宏利金融 (Manulife Financial Corporation)", "軟件工程師", "2026年5月 – 2026年8月", "加拿大 多倫多")
- 為服務數千名開發人員的內部金融服務平台提升營運可靠性；透過請求前置驗證及故障處理，以 *99% 成功率* 自動化 *每日 1,000+ 項跨系統操作*，並突顯罕見邊界個案以作跟進。
- 以 *GitHub App token 交換* 及團隊範圍權限取代明文憑證，強化平台整合的安全性；並將 AKS 與憑證的實時檢查接入 Foundry 智能體，以標記 GitOps 部署不一致的情況。
#gap()
#subheading("加拿大安大略省庫務委員會秘書處 (Ontario Treasury Board Secretariat)", "軟件開發工程師", "2025年9月 – 2025年12月", "加拿大 多倫多")
- 自動化清理 *5,000 家企業公共數據集* 中的重複及無效職位名稱，將人工處理時間減少 *85%*，並支援同業分組與治理分析。
- 優化分析師報表查詢，將載入時間縮短 *30%*；將 *五個測試套件中的 30 項測試* 遷移至 Katalon，經演示後獲 *兩個 QA 團隊* 採用。
#gap()
#subheading("廣東至尚資產管理有限公司", "分析師", "2025年1月 – 2025年4月", "中國")
- 從項目來源清單、數據庫、研究報告及創辦人路演材料中篩選 *100–300+ 家公司*，並將 *20–50 家* 推進至初步商業模式評估、創辦人訪談及項目簡介。
- 支援對 *3–8 家公司* 及 *1–3 個投委會階段機會* 的深入盡職調查，分析行業及競爭格局、群組與留存數據，以及三至五年 DCF／IRR／MOIC 情景；參與投委會材料及賣出／持有建議，包括一項保留持股方案。
#gap()
#subheading("藍思醫學人工智能研究院", "數據分析師", "2024年5月 – 2024年12月", "遠程")
- 為國際研究合作項目構建可重現的分析流水線，處理 *約 100GB 多組學數據*，將預處理時間縮短 *89%，由數天縮至數小時*。
- 在 *68 項研究的統合分析* 中應用 XGBoost 及 SMR/MR#super[2]，篩選證據並收窄候選藥物靶點，用於已發表研究。

= 項目經驗
#include "../sections/projects/zh-hant/cfm301-efficient-portfolio.typ"
#gap()
#include "../sections/projects/zh-hant/cfm301-ey-factor.typ"
#gap()
#project("雪球定價器 | 籃子自動贖回期權", url: "https://github.com/faketut/snowball-pricer")
- 為籃子自動贖回期權構建由市場數據到定價的完整流水線：期權鏈數據 → SSVI 隱含波動率曲面 → Dupire 局部波動率蒙地卡羅定價及希臘值。
- 為抽樣、過期市場數據及模型與交易商定價差異定義模型誤差預算；預設 yfinance 數據源為延遲數據，並可選用 Questrade L1 作為實時數據源。
#gap()
#project("自主股票及 ETF 投資 | moomoo、Wealthsimple")
- 於 2025 年約一年主動交易期間，券商顯示的賬戶回報為 *+30%（模擬）*（moomoo）及 *+25%（實盤）*（Wealthsimple），計算方式為（期末價值 − 期初價值）／期初價值。
- 回報為賬戶層面且未經基準調整；持倉參考 Morningstar 研究及主要新聞。

= 榮譽與活動
- 第12屆 SAF 投資研究挑戰賽第3名；第七屆 SAF 策略案例競賽決賽入圍；WorldQuant Brain 金級。
- 擔任俱乐部(用戶體驗研究中心)负责人，端到端負責社群增長與活動策劃：開展成員調研、邀請 Google UXR 客席講者（*約 50 人出席*、*新增約 50 名成員*），會員規模增長 *32 倍（10→318）*，並與執委會共同管理活動經費。
