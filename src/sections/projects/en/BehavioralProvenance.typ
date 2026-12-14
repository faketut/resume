#import "../../../template.typ": project

#project("Behavioral Provenance | Python", url: "https://github.com/faketut/Behavioral-Provenance")
- Built an AST analyzer that tracks sources, sinks, sanitizers, and inter-procedural reachability, then emits Ed25519-signed behavioral manifests per package.
- Added policy evaluation, tamper detection, and SQLite/MongoDB cross-package reachability queries, covered by 31 tests over the core flows.
