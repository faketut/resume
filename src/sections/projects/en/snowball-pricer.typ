#import "../../../template.typ": project

#project("Snowball Pricer | Basket Autocallable Options", url: "https://github.com/faketut/snowball-pricer")
- Built an end-to-end pricing pipeline for basket autocallables: option-chain ingestion, SSVI implied-volatility surfaces, Dupire local-volatility Monte Carlo, and Greeks.
// - Quantified the error budget across sampling noise, stale quotes, and model-versus-dealer differences, shipping a delayed yfinance feed by default and optional Questrade L1 real-time quotes.
