#import "../../../template.typ": project

#project("MiniKV | Go", url: "https://github.com/faketut/MiniKV")
- Built an LSM key-value store from scratch with a CRC32C WAL, skip-list MemTable, compressed SSTables, sparse indexes, and Bloom filters, plus snapshot reads, serializable optimistic concurrency, and async HTTP/gRPC replication with crash recovery.
