#import "../../../template.typ": project

#project("Legos | Rust HFT Trading System", url: "https://github.com/faketut/legos")
- Designed a compile-time-generic Rust trading pipeline with swappable market feeds, message buses, order books, strategies, risk checks, and execution gateways, run end to end against the Binance testnet.
- Sustained *10M in-process ticks at 70 ns p99 latency* using low-allocation market-data structures, excluding network I/O.
