#import "../../../template.typ": project

#project("MiniKV | Go", url: "https://github.com/faketut/MiniKV")
- Built an LSM key-value store from scratch with a CRC32C write-ahead log, skip-list MemTable, compressed SSTables, sparse indexes, and Bloom filters, so reads hit memory first and skip any SSTable that cannot hold the key.
- Added snapshot reads, serializable optimistic concurrency, and asynchronous HTTP/gRPC replication with sequence-based crash recovery, keeping the store consistent across replicas.
