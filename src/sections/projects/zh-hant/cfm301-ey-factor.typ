#import "../../../template.typ": project

#project("盈餘收益率因子 | CRSP/Compustat", url: "https://github.com/faketut/course/tree/main/cfm301/projects/project2-factor")
- 基於 CRSP/Compustat 構建時點（point-in-time）滯後 E/P 因子（*130 萬個股票月度*，2001–2024）；等權重 Q5–Q1 組合年化回報 *18.7%*（Sharpe 1.03，Newey–West t = 4.13）。
- 經 FF5 因子解釋後仍留有 *每年 14.9% 的阿爾法*（t = 5.11，R#super[2] = 0.50）；按市值加權則溢價減半至 9.5%（t = 1.80）。
