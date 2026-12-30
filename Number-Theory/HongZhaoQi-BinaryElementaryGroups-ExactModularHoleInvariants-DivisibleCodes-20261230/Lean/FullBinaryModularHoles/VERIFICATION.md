# Integrated source and importer replay

Root reconstructed the exact frozen module and importer from seven source chunks, verifying file sizes and SHA256 hashes. The independent replay used a fresh build directory, the actual previously published nonzero source/importer at commit 439b71178760630e03b73e707ed70e3217fc2a69, Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. No custom library overlays. Both module source builds and fresh importer checks succeeded; 73+112=185 declarations and 370 matching source/import axiom reports. Only standard Lean axioms propext, Classical.choice, Quot.sound or no axioms, no warnings or admissions. The actual statement `Forces` quantifies all length-N sequences in `Fin r → ZMod 2` and all nonempty zero-sum index subsets. The higher-power result is the exact threshold via the unknown shortest divisible-code length, not a formula for it.

Exact SHA256:
d96957e5ab5d8362c990b9eec49074b1018e7ea54609c64cce7452d91f66f21b  HongZhao.lean
ec46e8a2a6acf4022644457a823ae5031ac8131f175a6485f00602a30ecae919  Check.lean
b43e09a57bb6beffa4a988e7a85368b4baf84198748973698e5ad2f65bdf60fa  HongZhaoZero.lean
a914469c1bf1dff3088a9b380299e0482804fe9567c6972b1e451c69132a7fcf  CheckZero.lean
5457bd786269ee8e8dc05eefc7cf16945ac78369cf6b77693cc9800c9bc537cf  build.sh
ac4ad34a5974ee5e61626754a9b2e8c411205294c700d8afc86cd925785d6f91  replay.log

The clean build script checks the toolchain and Mathlib pin, compiles both named modules into a fresh temporary directory, imports each module independently, compares complete axiom reports, rejects warnings/errors/admissions and unexpected axioms, and checks declaration counts. No claim of GitHub Actions or external peer review is implied by this local replay.
