#import "../../../template.typ": project

#project("Earnings Yield Factor | CRSP/Compustat", url: "https://github.com/faketut/course/tree/main/cfm301/projects/project2-factor")
- Built a point-in-time trailing E/P factor over *1.3M stock-months* (2001–2024); the equal-weighted Q5–Q1 portfolio earned *18.7%/yr* (Sharpe 1.03, Newey–West t = 4.13).
- Retained *14.9%/yr of alpha* after FF5 spanning (t = 5.11, R#super[2] = 0.50), with value-weighting halving the premium to 9.5% (t = 1.80).
