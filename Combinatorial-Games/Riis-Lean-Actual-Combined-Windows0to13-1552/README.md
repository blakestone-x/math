# Lean: actual combined numerical certificate family, windows 0–13

**Scope:** exact local Lean kernel PASS, independently reviewed source and author receipt; independent clean replay of this full archive and public CI are not yet completed. The precise theorem (a dependent definition) is
`RiisCombined49Actual.combinedWindows0to13 (j : Nat) (hj : j ≤ 13) : CombinedWindow j`.
The actual typed `CombinedWindow` requires raw-band row coverage, decoded tagged representatives, sorted rows and the complete swept pair predicate; it is stronger than earlier original root-only assertions. The dispatcher uses exact slabs 0–5, 6–11 and 12–13. The last slab certificate master has all 95 local prefix checks. The original Riis Q2 reduction continues to require windows 14–40, practical and global analytic interfaces. No full Q2 theorem, external acceptance, or unsupported novelty claim is made here.

This package contains the **complete 1826-module research source closure** for the typed dispatcher, no private dependency archive or research .olean required. This source-only archive is deterministically split into four parts. `build-order.txt` is an import-topological order; `source-SHA256SUMS` locks the exact source for each module. The historical author object hashes and selected matching successful compiler blocks (not every historic module has an individual retained transcript) are gzip files. The separate exact selected .lean files are byte-identical excerpts already present in the archive. The independent scope audit is a semantic source review and exact local receipt verification, not a second kernel replay.

Reproduce on x86_64 Linux with official Lean 4.19.0 (commit 6caaee842e94) and Lake, pinned mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b and locked transitive dependencies from lake-manifest.json:
`bash build.sh`.
This checks every file manifest, concatenated archive hash, source lock, builds a new research object directory in dependency order using upstream Mathlib cache, and gates on the exact final standard-axiom set. It is a substantial resource-intensive serial build; plan sufficient time/RAM (last author typed wrapper peak ~5.2 GB RSS). No cached local research objects are reused. This new reproduction script has been checked for source closure and shell syntax, not run as a fresh clean build. To inspect without compiling:
`gzip -dc author-kernel-replay.txt.gz | grep -A6 '### RiisCombined49ActualWindows0to13Formal'`.

Final source b30af863b19574ffeff8a365848bdde32410cd8aaacee383a604540f4e5a72c2, local author object c4b8172f0a4eb4cfb8d095cf1b54b92217e34dfb688f7b0b0dab274c3a90a6ec, PASS 2026-12-23T15:50:56 UTC; [propext, Classical.choice, Quot.sound].
