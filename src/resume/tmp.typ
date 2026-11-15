// Winter 2027 co-op application — questions 2–6.
// TODO before submitting: confirm NOVA's actual scope in §5 (see the marked sentence).

#set page(paper: "us-letter", margin: (x: 2.2cm, y: 2cm), fill: white)
#set text(font: "Libertinus Serif", size: 10.2pt)
#set par(justify: true, leading: 0.62em)
#set list(indent: 1.1em, body-indent: 0.5em, spacing: 0.45em)
#show heading.where(level: 2): it => block(above: 1.4em, below: 0.7em)[
  #set text(size: 12.5pt, weight: "bold")
  #smallcaps(it.body)
  #v(-0.55em)
  #line(length: 100%, stroke: 0.5pt)
]

#text(size: 18pt, weight: "bold")[Jian Feng]
#v(-0.2em)
#text(size: 9.5pt)[
  #link("mailto:jackfeng37@gmail.com")[jackfeng37\@gmail.com] ·
  #link("tel:+16477660178")[647-766-0178] ·
  #link("https://github.com/faketut")[github.com/faketut] ·
  #link("https://faketut.github.io/")[faketut.github.io] ·
  #link("https://www.linkedin.com/in/~fj")[linkedin.com/in/~fj]
]
#v(0.4em)

== 2. Personal Technical Portfolio

*GitHub profile:* #link("https://github.com/faketut")[github.com/faketut] — 30+ public
repositories spanning systems programming, backend services, full-stack web, LLM
applications, and quantitative tooling. *Personal site / project index:*
#link("https://faketut.github.io/")[faketut.github.io]

=== Project 1 — MiniKV: a crash-safe LSM key-value storage engine (Go)

#link("https://github.com/faketut/MiniKV")[github.com/faketut/MiniKV]

*Objective and functionality.* MiniKV is a single-node, embedded key-value store
built on a log-structured merge (LSM) tree: it exposes `Put`/`Get`/`Delete`,
per-key TTLs, atomic write batches, serializable optimistic transactions,
consistent snapshots, and ordered range scans over an HTTP/JSON and gRPC API,
with leader/follower replication (asynchronous or synchronous-quorum) and an
optional Raft mode with automatic leader election.

*My contribution.* Solo project — architecture, implementation, tests, CI, and
documentation. Roughly 5k lines of Go plus a protobuf schema and GitHub Actions
workflow.

*Languages, frameworks, technologies.* Go, Protocol Buffers/gRPC, net/http,
snappy compression, `hashicorp/raft`, GitHub Actions CI (`go test -race`,
`go vet`, `golangci-lint`).

*Architecture and design decisions.* (a) The on-disk SSTable format is
block-structured: ~4 KiB data blocks with per-block CRC32C, prefix-compressed
keys with restart points, a sparse block index for binary search, and a
file-level Bloom filter so negative lookups never touch disk. (b) Compaction is
behind a strategy interface, so leveled and size-tiered share one k-way merge
that resolves duplicates by sequence number and only drops tombstones and
expired TTL entries at the bottom level. (c) A MANIFEST log of `VersionEdit`
records makes every flush and compaction an atomic metadata commit, so startup
replays a log instead of trusting a directory scan. (d) The WAL has an explicit
durability knob (`SyncAlways` vs. `SyncNone`) rather than one hidden default.

*Most challenging problem.* Making crash consistency and concurrent reads
coexist with background compaction. Compaction deletes SSTable files that
in-flight `Get` calls or open snapshots may still be reading. I solved it with
refcounted snapshot pinning — compaction defers file deletion until the last
reader releases a table — plus a read path that copies SSTable metadata under a
short read lock and then does I/O without holding it. Getting this wrong
produced intermittent "file not found" panics that only appeared under load.

*Testing and validation.* Unit, recovery, TTL, snapshot, batch, and compaction
tests run under `go test -race` in CI; a separate fault-injection suite spawns
the real binary, drives it over HTTP, `SIGKILL`s it mid-write, and asserts every
acknowledged write survives restart — including with concurrent writers.
Raft failover and leadership transfer have dedicated cluster tests. Benchmarks
(1 KiB values, Apple M2 Pro): ~25 MB/s single-op `Put`, ~220 MB/s batched writes,
~65 MB/s random-hit reads, sub-microsecond Bloom-filter misses.

=== Project 2 — Legos: a zero-overhead HFT system in Rust

#link("https://github.com/faketut/legos")[github.com/faketut/legos]

*Objective and functionality.* A backtest-to-live trading pipeline in which every
component — market-data feed, message bus, order book, strategy, pre-trade risk,
execution gateway — is a compile-time interchangeable "brick". The same
`Pipeline` compiles into a historical CSV backtest, a testnet paper-trading run,
or a live-configuration build by changing generic parameters only.

*My contribution.* Solo project: the trait boundaries, nine-crate workspace,
lock-free transport, order books, ITCH/FIX adapters, strategies, risk layer,
benchmark harness, and latency measurement tooling.

*Languages, frameworks, technologies.* Rust (generics, traits, const generics,
`MaybeUninit`, atomics, FFI to POSIX `shm_open`/`mmap`), Criterion benchmarks,
Python helper scripts for market-data ingestion, NASDAQ ITCH 5.0 and FIX 4.4
protocols.

*Architecture and design decisions.* Static dispatch over dynamic dispatch:
the six components are traits, and the `Pipeline<F, B, Bk, S, R, G>` main loop
monomorphizes them into one straight-line function, eliminating vtable
indirection and hot-path heap allocation. Data structures are fixed-size and
`Copy` (a 32-byte `MarketTick`), the bus is a hand-written SPSC ring buffer, and
the L2 book keeps price levels in a flat array for cache locality. The main loop
is pinned to a physical core via `core_affinity`.

*Most challenging problem.* Measuring the pipeline honestly. A per-tick
stopwatch measures the clock, not the system, so I built a TSC-based harness
that calibrates frequency against `sleep`, pins the thread, warms up, and
subtracts the `rdtsc` floor from every sample; I also had to separate genuine
tail latency from VM scheduling noise. Related, the lock-free SPSC buffer had to
be proven safe — unsafe `MaybeUninit` slot management with release/acquire
ordering — or it silently corrupted ticks under producer/consumer contention.

*Testing and validation.* 88 workspace tests, including multi-threaded SPSC
stress tests and order-state-machine invariant checks; Criterion benchmarks for
queue push/pop (~17 ns), L2 book updates (~22 ns), and full-pipeline ticks
(~48 ns); a 10M-tick tail-latency run (p50 30 ns, p99 70 ns, p999 170 ns,
in-process compute only); a replay of 478,532 real Binance BTCUSDT ticks with a
zero-loss assertion through every stage; and documented testnet paper trading
against Binance with hard risk limits.

=== Additional project — WLP4 compiler (C++17)

#link("https://github.com/faketut/C-class-compiler")[github.com/faketut/C-class-compiler] —
a multi-pass compiler with scanning, LR parsing, semantic/type checking, and
ARM64 code generation for control flow, procedures, pointers, and arrays.
Generated executables were 79.6% smaller than the reference compiler's across 65
benchmark programs, with byte-identical runtime output verified by regression
tests.

== 3. Previous Development Experience

I have completed full design → implementation → testing cycles both in
professional co-op roles and independently.

- *Manulife Financial — Software Engineer (co-op), May–Aug 2026, Toronto.* Ship
  reusable ServiceNow workflows for an internal platform used by 5K+ developers,
  automating 1K+ cross-system operations per day. Integrated live AKS and
  certificate checks into a Foundry LLM agent to flag GitOps deployment
  mismatches, and replaced plaintext GitHub credentials with GitHub App token
  exchange (PyGithub) including team-scoped validation, least-privilege
  permissions, and audit trails. Iterated validation rules from an initial
  version that rejected legitimate edge cases to one reaching a 99% operation
  success rate.
- *University of Waterloo — Research Assistant, Jan–Apr 2026.* Trained four
  DeBERTa expert models and co-designed the aggregation layer; neutral-context
  training reduced medical/education false positives at sub-50 ms inference on a
  T4. Evaluated the ensemble against fixed-threshold fusion and industry models
  (~80% F1, 95%+ end-to-end accuracy) and red-teamed it against Llama-3-8B on
  5K prompts.
- *Treasury Board Secretariat — Software Developer (co-op), Sep–Dec 2025,
  Toronto.* Automated duplicate/invalid job-title cleanup across a 5K-firm
  dataset (85% less manual processing), tuned SQL procedures and indexes for a
  30% report-load improvement, and migrated 30 Selenium tests across five suites
  to Katalon on Azure DevOps CI/CD.
- *Sanyang Technology — Software Engineer, Jun–Nov 2024, Guangdong, China.*
  Translated business requirements into a design and delivered a Java/Spring
  job-shop scheduling algorithm with APIs and an interactive Gantt front end
  end-to-end; demoed it to secure team sign-off and validated it against
  production data.
- *Waterloo Aerial Robotics Group — Autonomy, Jan–Apr 2025.* Rebuilt UAV
  ground-station telemetry (React/TypeScript, Python WebSockets, ROS) across
  five dashboard panels and added session record/replay for ~4.2 hours of flight
  logs within a 64 MiB memory bound.
- *Lansi Institute of AI in Medicine — Data Analyst, May–Dec 2024.* Parallelized
  preprocessing of ~100 GB of multi-omics data with per-sample multiprocessing,
  cutting runtime 89% (days to hours).
- *Independent and open-source work.* The projects in §2 were self-directed:
  requirements, architecture, implementation, and test strategy were mine, and
  each repository ends in a working, measured artifact rather than a prototype.

== 4. Technical Skills Summary

#set list(indent: 0.5em, body-indent: 0.5em, spacing: 0.4em)
- *Python and JavaScript/TypeScript (strong).* Python: data pipelines,
  multiprocessing (~100 GB multi-omics preprocessing), PyTorch/Hugging Face
  model training and evaluation, FastAPI services, automation scripts. TypeScript:
  React front ends (UAV ground-station console, WARG telemetry), Chrome MV3
  extensions, Node.js tooling.
- *Full-stack application development (strong).* React/TypeScript clients over
  FastAPI, Node.js, and Spring Boot services; PostgreSQL/MySQL/MongoDB/Redis;
  Docker and cloud deployment on Azure/AWS/GCP.
- *C and C++ (working).* C++17 multi-pass compiler with ARM64 code generation;
  coursework in systems programming, memory management, and concurrency;
  comfort reading and writing low-level code.
- *AI/ML and LLM integration (strong).* DeBERTa ensembles and red-teaming
  research; Foundry LLM agents wired into live infrastructure signals at
  Manulife; RAG/agent tooling (Nemotron/SWE-agent benchmarks, Gemini Vision,
  multi-provider ASR/LLM pipelines).
- *Backend services, databases, and APIs (strong).* Storage-engine internals
  (LSM, WAL, compaction), gRPC/REST service design, replication and Raft,
  transactional semantics, schema and index tuning.
- *Windows and desktop software (working).* A real-time Windows desktop overlay
  application (invisible overlay, global hotkeys, screenshot vision pipeline)
  built with a JS/TS desktop stack; PowerShell and Windows tooling for
  day-to-day development.
- *Embedded hardware, robotics, and CAD (exposure).* ROS-based UAV autonomy and
  ground-station work with the Waterloo Aerial Robotics Group, including
  telemetry limits on constrained hardware. I have hands-on electronics only at
  the hobby level and basic 3D modelling/printing experience, not professional
  CAD or prototype engineering.

== 5. Short Project Interest Statement

ZiyuTNE Technologies interests me because NOVA is the kind of product where the
engineering itself is the differentiator: correctness and responsiveness have to
hold up under real use while the system keeps evolving. That is the environment
where I do my best work, and it is the reason my side projects have gravitated
toward the hard substrate — a crash-safe storage engine and a latency-bounded
trading pipeline — instead of tutorial-scale demos.

// TODO: replace the sentence below with NOVA's concrete scope from the posting.
The part of NOVA that best matches my skills is the low-level and backend layer:
data structures and storage, service and API design, performance profiling and
latency work, and the reliability behaviours (crash recovery, concurrency,
replication) that users only notice when they are absent. I would also be glad
to contribute on the AI-integration side, where I have shipped LLM agents into a
production platform used by thousands of developers, and on desktop-facing work,
having built a real-time Windows overlay application.

During the work term I would like to own features end to end — from design
discussion through implementation, tests, and documentation — and to leave behind
measurable improvements: benchmarks that make performance regressions visible,
integration tests that make failures reproducible, and short design notes that
let the next person move quickly. I am equally comfortable working from a
detailed spec or from a vague problem that needs to be decomposed first, and I
would rather raise an ambiguity early than discover it in review.

== 6. Language and Availability

- *Languages.* I collaborate professionally in English (fluent; all of my
  coursework, co-op work in Canada, and technical writing are in English) and
  Mandarin Chinese (native). I have also worked in Mandarin-speaking engineering
  teams (Sanyang Technology, Guangdong).
- *Availability.* I am available for a full-time remote co-op placement for the
  Winter 2027 term (January–April 2027), and I am able to work one work term in
  that period. I am based in Waterloo/Toronto, Ontario, Canada, and set up for
  remote collaboration across time zones.
- *Work authorization.* Canadian co-op student at the University of Waterloo
  (Bachelor of Computer Science, Finance and Statistics, Sep 2023 – Aug 2027).

// ── Earlier answers, kept for reference ─────────────────────────────────────
// 1. preferred office: either
// 2. available for one work term
// 3. shipped project: ServiceNow workflow automation at Manulife
//    At Manulife, I built and shipped reusable ServiceNow workflows for a
//    platform used by 5K+ developers, automating 1K+ cross-system operations
//    each day. My first validation rules were too strict and rejected
//    legitimate edge cases. I refined the checks to catch invalid requests
//    without blocking valid ones, while keeping failures visible for
//    follow-up. That iteration helped the workflows reach a 99% operation
//    success rate.
// 4. personal website: faketut.github.io