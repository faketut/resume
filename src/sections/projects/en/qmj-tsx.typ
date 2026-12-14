#import "../../../template.typ": project

#project("QMJ on TSX Small-Caps | Python", url: "https://github.com/faketut/qmj-tsx")
- Reproduced the QMJ-Canada factor and tested a price-derived quality proxy on *109 TSX small caps* where free-source fundamentals were too sparse to score directly.
- Built a reproducible Parquet pipeline with Newey–West regressions and robustness checks; the proxy earned near-zero factor return and had no benchmark correlation, so it was rejected rather than shipped.
