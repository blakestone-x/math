# FPT integrated uniform-simplex Gaussian window — actual author Lean verification

Verified 2026-12-25 08:07 UTC; independent fresh source rebuild pending, compiler exclusive slot handed to Recovery4. All 26 modern geometry modules (25 predecessors plus final) compiled in dependency order under the same Lean 4.30.0-rc1 and pinned Mathlib commit. The earlier four modern CLT modules independently replayed in the same exact toolchain; exact variance V4 author-compiled, pending independent replay. Original separately clean-public Lean 4.19.0 27-module sharp first-order proof unchanged.

## Exact sources and receipt

25 predecessor manifest: FPT-Modern-Integrated-Geometry-25-Verified-Predecessors-20261225.md (exact source names, sizes, hashes, durable note paths, dependency order). Four modern CLT manifest: FPT-Gaussian-Barrier-Modern-Four-Module-Author-Manifest-20261225.md. Fifth variance module: FPTGaussianVariance430V4-Lean-Verified-20261225.lean, 17383 bytes SHA256 5d4460f96225b30f1e577917225ed8ce67fa97735040c2ff724457e4a5918c51. Final window source FPTGaussianHullWindow-Lean-Verified-20261225.lean 17330 bytes, SHA256 65ac79a82090a5b8ba237fb1f48bbf53eb96b0c66f8c1b17256c4f353a8de96d; author .olean SHA256 3e72b3f5f1fa50aa04b90e047c2f647551f8db2dce1c4c44cb88024ff2ef88cb. All 74 axiom reports across 26 modern geometry compile logs are standard only.

Observed shell receipt:
```
Lean (version 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release)
a090f46da78e9af11fee348cd7ee47bf8dd219d2
8408367773df76d57a990760a33d8bd0eca15ed17419c85c4047191348a25f89  [local replay path]
f4d29a5820089f0b7918782ebbf8b89c0abb220b65aa99e22ae32c17b5dedb7d  [local replay path]
a1bb35a175ce378103f1ac45faacc1f21dfa15c864181f32d49fd8df46a30521  [local replay path]
29fa65c74961227e793590497c4e8c5eac614c364aa8f9b74220799f20c015ac  [local replay path]
5d4460f96225b30f1e577917225ed8ce67fa97735040c2ff724457e4a5918c51  [local replay path]
297:theorem uniform_chart_expected_missing_gaussian_window (N : ℕ→ℕ) (t : ℝ)
'FPT.normalized_exp_hull_gaussian_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.uniform_chart_expected_missing_gaussian_window' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Exact mathematical scope

For intrinsic uniform probability on dimension-d simplex (d+1 barycentric coordinates), if N(m) lies eventually between exp(γm+(t−ε)√m) and exp(γm+(t+ε)√m) for every ε>0, the expected relative missing volume for N(d+1) independent uniform samples tends to 1−Φ_{0,π²/6−1}(t). This is the actual uniform measure, hull, and sample law, not an abstract assumption about barrier/depth. Using m=d+1 is equivalent to the usual d asymptotic window by negligible fixed center shift and √(d+1)−√d; the exact Lean statement is in m. Also proves raw normalized exponential expected hit tends to Φ. No almost-sure random volume convergence, concentration rate, external human review, or independent rebuild is claimed in this receipt. The manuscript may contain broader prose results not yet formalized.

Proof dependencies: actual reverse Chernoff depth lower and exact optimized exponential depth upper; finite grid strip capture and high barrier union; exact intrinsic volume transport; quantitative exp-window errors; iid unit exponential log-barrier CLT; exact Γ-derived variance; continuous CDF sandwich. No external proof code copied; dependency framework Mathlib only.

## Build instructions (same toolchain)
Stage each exact frozen source under the original basename in fresh object directory; the manifests list dependency order. Compile first four CLT modules, then variance V4, then all 25 geometry modules, final FPTGaussianHullWindow.lean last. Reusing the four independently rebuilt CLT objects is allowed for the next independent replay, but must be explicitly documented with exact source and object identities. Dependency cache points to pinned Mathlib and Lake packages; no fresh dependency downloads claimed. Use `set -euo pipefail` and `lean -j1 --root="$build" -o "$f.olean" "$f.lean"`, LEAN_PATH="$build:$independently_replayed_clt_objects:<each .lake/packages/*/.lake/build/lib/lean>". Use only one compiler process at a time. After all pass run a fresh import-only file importing FPTGaussianHullWindow and #check/#print axioms for both final declarations. Author source compile exit0; recovery4 is now performing independent fresh-object replay. No public edits yet.
