#import "../template.typ": resume-defaults-cn, resume-header, gap, skills, subheading, project

#show: resume-defaults-cn.with(
  bullet-spacing: 5.8pt,
  list-spacing-above: 5.2pt,
  section-spacing-above: 14pt,
  section-spacing-below: 5.5pt,
)

#resume-header("冯健", (
  link("mailto:j36feng@uwaterloo.ca")[j36feng\@uwaterloo.ca],
  link("https://faketut.github.io/")[博客],
  link("https://github.com/faketut")[github/faketut],
))
= 教育背景
#subheading("滑铁卢大学", "计算机科学、财务与统计学 学士学位", "2023年9月 – 2027年12月", "加拿大 滑铁卢")
= 核心技能
#skills((
  ("产品", [用户研究与需求发现、PRD、用户故事、路线图优先级排序、A/B 测试、漏斗与留存分析、创作者与社区项目、KPI 定义、UAT、GTM 上市策略]),
  ("工具与分析", [Jira/Atlassian、Figma、Confluence、Notion、ServiceNow、SQL、Power BI、Excel]),
  ("技术", [Python、Rust、TypeScript、C\#、REST API、Azure、AWS、GitHub Actions]),
  ("AI/ML", [LLM 智能体、LangChain、Hugging Face、XGBoost、SMR-MR、多组学数据分析]),
))
= 项目经历
#project("Legos | 产品负责人 | BTCUSDT 交易基础设施", url: "https://github.com/faketut/legos")
- 主导 BTC/USDT 现货与永续合约做市系统的产品规格——用户故事、验收标准、延迟 SLO 与硬性风控限额（持仓上限、回撤），并据此驱动 Rust 流水线设计。
- 端到端建模交易所机制——订单生命周期、资金费率/基差与费率档位——并以*1000 万条 tick、进程内 p99 延迟 70 ns*（不含网络 I/O）完成验证，覆盖数据、策略、风控与 Binance 测试网下单流程的 *88 项测试*。
#gap()
#project("Smart Handoff | 产品负责人 | Co-operators 设计马拉松")
- 负责产品探索，并在 Figma 中绘制「匿名访客 → 顾问接手」的完整用户旅程；定义按客户意图与顾问产能分配线索的方案并排定优先级。
- 提出分客群的全渠道上市策略与可量化成功标准——预计*合格线索获取量提升 25%*、*高意向客户流量增加 40%*，同时控制获客成本（设计马拉松估算值，非实测结果）。
= 工作经历
#subheading("宏利金融 (Manulife)", "软件产品工程师", "2026年5月 – 2026年8月", "加拿大 多伦多")
- 主导与加拿大业务条线干系人及工程团队的探索——组织需求工作坊，定义用户故事、验收标准与成功指标，并演示 ServiceNow 工作流以推动签字确认；自动化现每天承接 *1000+ 跨系统操作*，服务 *5000+ 开发者*，并消除了人工异常队列。
- 将访问控制与可审计性要求转化为*GitHub App token 交换*（PyGithub）方案，具备团队级校验、最小权限与审计日志，支撑目录自动化相关的合规审查。
- 与平台工程师协作接入 AKS 集群与证书检查，使 *Foundry LLM 智能体*能够将 GitOps PR 与集群实时状态比对，在生产前标记阻断发布的错误配置。
#gap()
#subheading("加拿大安大略省财政部秘书处 (Ontario Treasury Board Secretariat)", "软件开发工程师", "2025年9月 – 2025年12月", "加拿大多伦多")
- 主持与 QA 团队及高管的需求与 UAT 会议；将反馈转化为用户故事、演示功能并推动签字确认，把*五个测试套件中的 30 个 Selenium 测试*迁移至 Katalon——带动*两个 QA 团队*采用，并缩短新 QA 分析师的上手时间。
- 为*5000 家企业公共数据集*规划并排定职位名称标准化工作的优先级，将行政积压减少 *85%*，为同业分组与治理报告扫清障碍。
- 通过重建存储过程、增加索引并移除游标，将分析师报表加载时间改善 *30%*，提升治理分析师看板的响应速度。
#gap()
#subheading("广东至尚资产管理有限公司", "分析师", "2025年1月 – 2025年4月", "中国 广东")
- 从*500+ 北交所上市公司*中，基于盈利质量、护城河持续性与资本强度筛选出周度推荐清单，使投资经理的研究聚焦高确信度标的。
- 搭建奥迪威（*市值 35 亿元*）的三表与 DCF 模型，并与投资经理共同推演卖出/持有情景；该分析支撑了一笔 *1500 万元* pre-IPO 持仓在上市后以*约 5–6 倍*减持，并保留 *3000 万元以上*持仓。
#gap()
#subheading("蓝思医学人工智能研究院", "数据分析师", "2024年5月 – 2024年12月", "远程")
- 与国际 2 型糖尿病研究团队合作，独立负责*约 100GB 多组学数据*的基因组 ETL 流水线；并行预处理将运行时间缩短 *89%，由数天降至数小时*，并通过跨 *68 项研究*的 XGBoost/SMR-MR 筛选，为已发表论文优先排序候选药物靶点。
#gap()
#subheading("三阳科技有限公司", "软件工程师", "2024年6月 – 2024年11月", "中国 广东")
- 日常与业务分析师及 UX 干系人协作，将需求与演示转化为用户故事、验收标准，并落地 *.NET 对账模块*与 REST API 流水线，自动化月末核对并为实时销售看板提供数据。
= 荣誉与活动
- 作为俱乐部(UX Research Hub)负责人，端到端负责社区增长与活动策划：开展成员调研，争取到 Google UXR 客座分享（*约 50 人到场*、*新增约 50 名成员*），会员规模增长 *32 倍（10→318）*，并与执委会共同管理活动经费。
- Velocity 带薪实习问题奖（带薪实习队列中评分最高）；SAF 投资研究挑战赛第 3 名；SAF 战略案例竞赛决赛入围；Moonshot 黑客松冠军。
