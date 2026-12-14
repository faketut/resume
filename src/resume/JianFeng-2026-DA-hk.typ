#import "../template.typ": resume-defaults-cn, resume-header, gap, skills, subheading, project

#show: resume-defaults-cn

#resume-header("馮健", (
  link("mailto:jackfeng37@gmail.com")[jackfeng37\@gmail.com],
  link("tel:+16477660178")[647-766-0178],
  link("https://faketut.github.io/")[網站],
  link("https://www.linkedin.com/in/~fj")[linkedin/in/~fj],
  link("https://github.com/faketut")[github/faketut],
))

= 教育背景
#include "../sections/common/zh-hant/edu.typ"

= 核心技能
#skills((
  ("程式設計與 SQL", [Python、SQL、R、pandas]),
  ("數據科學", [scikit-learn、XGBoost、PyTorch、Hugging Face Transformers、LoRA、時間序列]),
  ("數據平台", [Airflow、dbt、BigQuery、PostgreSQL、MySQL、SQL Server]),
  ("分析與 BI", [統計分析、特徵工程、Excel、Power BI、Tableau、Looker Studio]),
  ("金融", [股票研究、DCF／IRR、投資組合分析、風險管理、因子投資、衍生工具、固定收益、信貸]),
))

= 工作經驗
#subheading("宏利金融 (Manulife Financial Corporation)", "軟件工程師", "2026年5月 – 2026年8月", "加拿大 多倫多")
- 與加拿大業務分部及技術團隊合作，優化供 *5,000+ 名開發人員* 使用的可重用 ServiceNow 工作流程，自動化 *每日 1,000+ 項操作*；並將 AKS 與憑證的實時檢查接入 *Foundry LLM 智能體*，以標記 GitOps 部署不一致的情況。
- 以 *GitHub App token 交換*（PyGithub）取代明文 GitHub 憑證，加入團隊範圍驗證、最小權限及審計軌跡。
#gap()
#subheading("滑鐵盧大學", "研究助理", "2026年1月 – 2026年4月", "加拿大 滑鐵盧")
- 以 LoRA 微調四個專用 *DeBERTa 安全檢測器*；中性語境訓練減少醫療及教育部門的誤報，於單張 T4 上推理時間 *低於 50 毫秒*。
- 構建可學習的逐軸聚合器，成效優於固定閾值融合（在留出的 Hugging Face 數據上 *F1 約 80%、端到端準確率 95%+*）；並以 *5,000 條提示* 對 Llama-3-8B 進行紅隊測試。
#gap()
#subheading("加拿大安大略省庫務委員會秘書處 (Ontario Treasury Board Secretariat)", "軟件開發工程師", "2025年9月 – 2025年12月", "加拿大 多倫多")
- 自動化清理 *5,000 家企業公共數據集* 中的重複及無效職位名稱，將人工處理時間減少 *85%*，並支援同業分組與治理分析。
- 在 Azure DevOps CI/CD 上將 *五個測試套件中的 30 項 Selenium 測試* 遷移至 Katalon；高層演示後促使另外兩個 QA 團隊採用該框架，並縮短其無代碼上手時間。
#gap()
#subheading("廣東至尚資產管理有限公司", "分析師", "2025年1月 – 2025年4月", "中國")
- 就盈利質量、護城河持續性及資本強度篩選 *500+ 隻上市公司股票*，將投資範圍濃縮為 *每週基金經理精選名單*。
- 支援公司盡職調查及三至五年預測；構建 DCF／IRR／MOIC 情景，並參與投資委員會材料及賣出／持有建議。
#gap()
#subheading("藍思醫學人工智能研究院", "數據分析師", "2024年5月 – 2024年12月", "遠程")
- 為國際 2 型糖尿病合作項目構建可重現的基因組 ETL 流水線，處理 *約 100GB 多組學數據*；並行預處理將運行時間縮短 *89%，由數天縮至數小時*。
- 在 *68 項研究的統合分析* 中應用 XGBoost 及 SMR/MR#super[2]，篩選證據並為已發表研究優先排序候選藥物靶點。

= 項目經驗
#include "../sections/projects/zh-hant/cfm301-efficient-portfolio.typ"
#gap()
#include "../sections/projects/zh-hant/cfm301-ey-factor.typ"
#gap()
#include "../sections/projects/zh-hant/CabStream_ETL.typ"

= 榮譽與活動
- 第12屆 SAF 投資研究挑戰賽第3名；第七屆 SAF 策略案例競賽決賽入圍；WorldQuant Brain 金級。
- 擔任俱乐部(用戶體驗研究中心)负责人，端到端負責社群增長與活動策劃：開展成員調研、邀請 Google UXR 客席講者（*約 50 人出席*、*新增約 50 名成員*），會員規模增長 *32 倍（10→318）*，並與執委會共同管理活動經費。