# CIRFE A5 exact masked component rank: author source and fresh pinned wrapper PASS

Formal lane Recovery4. Freeze 2026-12-25. This is a formal proof of the actual weighted finite graph component-rank characterization (Theorem 1 in audited CIRFE source), not an abstract assumed kernel. The source stochastic CLT, projection dynamics, Hall generic rank and minimal augmentation are not formalized here. No public independent replay yet.

## Imported exact final proposition
```
CIRFEA5.masked_cirfe_a5_whitening_iff.{u_1, u_2, u_4, u_5} {ι : Type u_1} {ρ : Type u_2} [Fintype ι] [Fintype ρ]
  {A : Type u_4} {R : Type u_5} [DecidableEq R] [DecidableEq ρ] (G : SimpleGraph A) (w : A → A → ℝ)
  (hw : ∀ (i j : A), 0 ≤ w i j) (hedge : ∀ (i j : A), G.Adj i j ↔ 0 < w i j) (b : ℝ) (hb : 0 < b) (agent : ι → A)
  (coord : ι → R) (T : Matrix ρ ρ ℝ) (hT : IsUnit T.det) (H : Matrix ρ ι ℝ) :
  (∃ a,
      0 < a ∧
        ∀ (x : ι → ℝ), a * CIRFEA5.sqNorm x ≤ CIRFEA5.totalEnergy (CIRFEA5.maskedWeight w b agent coord) (T * H) x) ↔
    (CIRFEA5.compress H (CIRFEA5.maskedGraph G agent coord).connectedComponentMk).rank =
      Fintype.card (CIRFEA5.maskedGraph G agent coord).ConnectedComponent
```
Finite ι active slots and ρ observation rows, A ordinary node indices, R coordinate labels. The actual masked graph keeps exactly edges of G with equal coordinate label; its actual Mathlib ConnectedComponent quotient is used, with no connectedness premise. Weighted ordered-pair energy sums w_ij (x_i−x_j)^2 (choose each orientation half undirected mean weight to reproduce standard Laplacian); mask and b>0 encode coordinate-dependent restriction and initial positive gain ratio. The sensing energy is sum of squares of matrix multiplication (T H)x, where T invertible; positivity lower bound on sum of squares is the exact finite-dimensional uniform coercivity condition, not merely vector nonzero positivity. The right side tests ordinary real rank of unwhitened H times the component indicator matrix. Arbitrary positive definite source observation weighting admits an invertible whitening T by classical factorization; that factorization and zero-padding isometry are the remaining source-to-active-coordinates algebraic identifications (not a separate stochastic formal claim). All graph, rank and coercivity content in active coordinates is actually formalized.

## Proof mechanism and source match
- Nonnegative edge energy zero iff equality along every edge; actual walk induction transports equality to reachable vertices; exact component label lift, actual quotient obtained without supplying labeling.
- Exact matrix compression product identity H Z and multiplication on lifted vector. Total zero energy iff lift of nullspace of compressed sensing matrix. Rank-nullity gives zero kernel iff ordinary full column rank.
- Compact Euclidean unit quadratic sphere, closed subset of finite product cube, positive continuous total energy on sphere iff trivial kernel yields uniform positive minimum; exact scalar homogeneity and normalized square-root scaling yield coercivity, including degenerate dimension. This proves both directions of actual A5.
- Masked graph component preserves coordinate by actual walk induction. Under injective slot map (agent,coord) and row support on row's agent, compressed matrix entry is exactly that slot's H coefficient if a matching slot belongs to component, else zero. This recovers source Eq(5), not a generic arbitrary projection. Whitening rank invariance proved using actual invertibility determinant rank identity and compression factorization.
- Source manuscript `the corresponding research note` SHAbd1a75b28088f6467e015eeb6ee89ce783ba52288763e4dca0559d628ac3f; cold receipt `the corresponding research note`. Formal scope limited to abstract finite matrix graph energy, no physical application.

## Immutable source files
Every durable note was read back and exact SHA/byte count recalculated. Common note prefix `the corresponding research note`, then filename plus suffix `-20261225`.

| Filename | Bytes | SHA256 |
|---|---:|---|
| CIRFEA5.lean |21376|b9103f5b2454c419fe66fd3e3dad84fd6249c5490a44de74b8744bce1e0d182f|
| Check.lean |548|ab2301a1bcffced8d2716e25cdd9ad5aa6d5a9732d7362a01a1c1ca05b4e2436|
| build.sh |1624|19456e52c7b62fe8b79e41f7414b987fab79d2bc6ce3334950611f82ea3dd3c5|
| lean-toolchain |29|1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76|
| lakefile.lean |237|604e6f15cfd7a50f9cd53d0c236f598a56075db69978d7049120394957679f77|
| lake-manifest.json |3186|81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0|

## Actual verification
Local workspace `the local working directory`. Lean 4.30.0-rc1 official release commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; all nine dependency git pins validated by wrapper. Actual fresh build:
```bash
ROOT=$(dirname "$PWD")
CIRFE_A5_DEPS="$ROOT/simplex-pegden-cold/.lake/packages" \
 LEAN_BIN="$ROOT/lean-4.30.0-rc1-linux/bin/lean" bash build.sh
```
Fresh proof object directory the fresh proof directory Exact module compiled EXIT0; standalone importer Check.lean EXIT0, wrapper exit0. Source emits 14 standard axiom reports, importer 6, totaling 20; every report [propext, Classical.choice, Quot.sound]. Text scan no sorry/admit/axiom declaration. Linter warnings solely unused section variables and unused edge argument names, no proof errors or sorryAx. The importer uses modern module/public import, six exact result proposition checks and axiom reports.
Fresh object SHA:
- CIRFEA5.olean 021a0b0ff9661e0cc66bb42dc3726d6c4414ba70676432f39f38190a4e49bf20
- CIRFEA5.olean.private 8b99b1290f628006019b441899f38774764dfa059691275a11dfc3b98172a3bc
- CIRFEA5.olean.server 5d0ec6a484e0f0e5b4d8fe6496296b6817942022bb1f2d516e04d6a041216235

Independent replay from public exact source remains to be done by a separate worker. Dependency pins and wrapper permit clean checkout build via lake cache fetch, or a separately validated pinned dependency cache. No copying proof objects. These are meaningful formal components of already audited abstract source, not a separate new solve count.
