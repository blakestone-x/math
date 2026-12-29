# Lean verification of the exact exponential counter trace and binary code alignment facts

33 actual declarations, 66 axiom reports in fresh module and independent importer (20 standard triplet, 12 propext/Quot.sound, 26 propext-only, eight axiom-free); author also compiled exact file via stdin. Actual n-bit least-significant-first carry encoding and increment modulo 2^n, local carry/transition predicates, exact 2^n minimum structured trace from all-zero to all-one and explicit attaining trace, literal framed word and seven-bit binary code exact length 7[1+(n+1)2^n], same bit-offset equation and code delimiter properties are checked. Arbitrary unparsed forbidden-language grammar, DFA decoder/state count and PSPACE proof remain prose. No full automata theorem Lean claim; zero warnings/errors/admissions.

## Reproduce
Lean 4.30.0-rc1 with pinned Mathlib/dependency compiled caches as listed in `build.sh`. Run `CLONECHAIN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh` to check pins and compile the actual theorem module and standalone importer. [Fresh replay log](root-replay.log). No sorry/admit/native_decide.
