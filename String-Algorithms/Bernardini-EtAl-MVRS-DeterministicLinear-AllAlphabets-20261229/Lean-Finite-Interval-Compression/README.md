# Lean verification of finite MVRS interval-compression, exact reverse reachability and scan accounting

34 actual declarations, 68 axiom reports in fresh module and standalone importer (six standard triplet, 42 propext/Quot.sound, 14 propext-only, six axiom-free), plus author stdin kernel pass. Formalizes half-open child-complement gaps, exact deepest-marked-target partition and linear interval count, safe/forbidden override and exact compressed vs dense reverse paths, scan/deletion-query accounting. Actual suffix-tree construction, Gabow–Tarjan word-RAM implementation/runtime and full MVRS algorithm remain prose. No whole algorithm formal claim.

## Reproduce
Lean 4.30.0-rc1 and pinned dependency compiled caches listed in `build.sh`. Run `CLONECHAIN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Checks pins and builds the actual theorem module and separate importer. [Fresh full-source replay log](root-replay.log). No sorry/admit/native_decide. The earlier truncated transport copy was discarded; full frozen source was restored and compiled independently.
