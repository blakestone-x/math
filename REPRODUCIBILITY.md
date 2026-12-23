# Reproduce selected results

This guide describes the exact checks associated with selected result packages. It is not an assertion that every mathematical manuscript has a Lean formalization, or that a successful finite checker proves a universal theorem.

## Choose the exact revision

The examples below can be run from repository commit [fd8f74808f7ef6f1af20266f37b25d44e2c79ce9](https://github.com/blakestone-x/math/commit/fd8f74808f7ef6f1af20266f37b25d44e2c79ce9), which contains all packages linked here. To reproduce that revision rather than a moving branch:

```sh
git init math-replay
cd math-replay
git remote add origin https://github.com/blakestone-x/math.git
git fetch --depth 1 origin fd8f74808f7ef6f1af20266f37b25d44e2c79ce9
git checkout --detach FETCH_HEAD
git rev-parse HEAD
```

The last command should print `fd8f74808f7ef6f1af20266f37b25d44e2c79ce9`. Later revisions can change filenames, dependencies or results. The commands below are run from this checkout, in the indicated package directory.

## Machine-checked theorem examples

### Even-palette dual-DP maximum, exact count and canonical rigidity

[Package](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/Graph-Coloring/Dual-DP-Even-Palette-Lean-Canonical-Rigidity-0106/README.md) · [rigidity declaration](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/Graph-Coloring/Dual-DP-Even-Palette-Lean-Canonical-Rigidity-0106/DualDP-Canonical-Finite-Palette-Rigidity-Formal-0106.lean) · [exact recorded replay](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/Graph-Coloring/Dual-DP-Even-Palette-Lean-Canonical-Rigidity-0106/lean-verification.txt).

Install Elan and use the package's pinned Lean 4.19.0 and Mathlib dependency lockfile. With the dependency cache installed, compile:

```sh
cd Graph-Coloring/Dual-DP-Even-Palette-Lean-Canonical-Rigidity-0106
lake exe cache get
bash check.sh
```

The package script compiles the concrete count and rigidity modules and checks `DualDPRigidity.finite_palette_canonical_rigidity`. The recorded axiom report for the final theorem uses only `propext`, `Classical.choice`, and `Quot.sound`. The [companion exact formula](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/Graph-Coloring/Dual-DP-Even-Palette-Lean-Closed-Formula-0054/README.md) has its own build instructions. The exact maximum and formula cover complete graphs of every positive order with positive even palette; the canonical rigidity theorem covers at least four vertices. No finite odd-palette claim.

### OEIS A217280: exact base-five digit classification

[Package](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A217280/README.md) · [complete statement](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A217280/Proof.lean) · [recorded build](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A217280/verification.txt).

```sh
cd A217280
lake exe cache get
lake build
```

Lean 4.19.0; Mathlib commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Expected declarations include `A217280.conjecture`, `one_iff`, and `divisible_iff`. The theorem is about the literal weighted binomial sum at every index, not merely a recurrence tested on initial terms.

### OEIS A389524: weighted triangle row equals literal orphan count

[Package](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A389524Weighted/README.md) · [Lean sources](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A389524Weighted/Weighted.lean) · [recorded build](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A389524Weighted/verification.txt).

```sh
cd A389524Weighted
lake exe cache get
lake build
```

Same Lean/Mathlib versions as A217280. The target `A389524Weighted.original_conjecture` states the original reversed row ordering and literal orphan count for every positive integer n. The build includes four source modules. The recorded axiom report contains only the standard three axioms above.

### OEIS A289629: classification of nine proposed square-divisibility patterns

[Package](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A289629/README.md) · [Lean source](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A289629/Proof.lean).

```sh
cd A289629
lake exe cache get
lake build
```

Checks eight true patterns, one false pattern, its squarefree counterexample, and corrected odd-multiplier restriction. This does not assert the least eligible k that defines the sequence. Four true patterns were previously known.

## Exact computational checks, not universal formalizations

### Cheng Question 6.16: mixed beta-divisor intersection numbers

[Manuscript and proof package](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/Matroid-Theory/Cheng-Mixed-Beta-Intersection-Formula-0057/README.md) · [recorded replay](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/Matroid-Theory/Cheng-Mixed-Beta-Intersection-Formula-0057/independent-replay.txt).

With Node.js:
```sh
cd Matroid-Theory/Cheng-Mixed-Beta-Intersection-Formula-0057
node cheng-mixed-beta-positive-formula-exact-checker-0057.js
```

Expected summary: 5,600 comparisons, 4,464 distinct cases, 4,098 nonzero comparisons, maximum 10. The checker compares independent formulas on finite examples; the universal proof is the flag/minor argument in the manuscript.

### Eight-direction tomography: exact rank and projection certificate

[Package](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/Discrete-Tomography/Alpers-Gritzmann-Eight-Directions-Minimum-12-2104/README.md) · [recorded output](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/Discrete-Tomography/Alpers-Gritzmann-Eight-Directions-Minimum-12-2104/checker-output.txt).

```sh
cd Discrete-Tomography/Alpers-Gritzmann-Eight-Directions-Minimum-12-2104
node discrete-tomography-octic-catalecticant-checker-st-2060.js
```

Expected output begins `PASS 4324 rank cases; 12 + 12 points; 8 directions`. Read the analytic reduction in the accompanying manuscript to see why the finite rank cases certify the required step. The older twelve-point construction is credited to its original author.

### OEIS A355255: finite necklace residue certificate

[Package](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A355255/README.md) · [Lean residue certificate](https://github.com/blakestone-x/math/blob/5559715bb508d67154c72529663b06545b703236/A355255/Certificate.lean).

```sh
cd A355255
python3 verify.py
lean Certificate.lean
```

Requires Python 3.10+ and Lean 4.19.0. Checks exact length-37 residue class and minimality tests; the analytic doubling argument is in the accompanying proof, not fully formalized by this certificate.

### Riis: exact practical p=1/16 cutoff

[Proof package](https://github.com/blakestone-x/math/blob/fd8f74808f7ef6f1af20266f37b25d44e2c79ce9/Combinatorial-Games/Riis-p16-Practical-Cutoff-0112/README.md). These two independent integer/rational checks establish the 56-bit full-weight cutoff for every common-composition comparison. The separate prior three-one exclusion yields the practical n≥434 corollary.

```sh
cd Combinatorial-Games/Riis-p16-Practical-Cutoff-0112
python3 riis-p16-log-lattice-contraction-full-checker-games-0110.py
python3 riis-p16-residual-modular-dfs-checker-games-0110.py
```

Expected results: stable log-lattice contraction at 3677, then 10,171 top compositions, 9,383 overlaps, 198,587 recursive nodes, 11,752 modular rejections, zero near nonzero leaves, and `CERTIFICATE TOTALS PASS`. The proofs of complete descriptor coverage and mean/kernel separation are in the manuscript. This is not a complete finite exclusion of the remaining lengths, and the checkers are not yet fully formalized in Lean.

### Riis's complete p=1/16 equal-length exclusion

This package was published after the pinned earlier examples above. Use [the full proof package](Combinatorial-Games/Riis-One-Sixteenth-Full-Q2-0119/README.md) and check out a revision containing it; record the exact commit with `git rev-parse HEAD`. From the repository root:

```sh
cd Combinatorial-Games/Riis-One-Sixteenth-Full-Q2-0119
python3 riis-p16-full-finite-exclusion-checker-games-0117.py
python3 riis-p16-known-unequal-triangle-checker-games-0120.py
```

The complete finite certificate regenerates the catalog: 5,343 overlaps, 70,640 nodes, 36 valid residual pairs, 1,980 immediate parents and unique shared extensions, 594 strict corrected-rank checks and zero direct score tests. Expected final line `FULL FINITE EXCLUSION PASS`. The supplementary replay verifies the three strict wins in Riis's known unequal-length example. Read the proof and its cutoff dependencies; these are exact computational and internally audited analytic proofs, not a fully Lean-formalized theorem.

## Interpret verification status correctly

- **Complete Lean theorem:** the original or explicitly equivalent precise proposition is checked, with standard axioms identified. Scope is the actual declaration.
- **Lean lemma/certificate:** only named supporting steps or finite arithmetic assertions are checked. This does not imply a complete formal proof of the manuscript.
- **Exact computational certificate:** deterministic finite computation and coverage reduction should be inspected together. Regression cases alone are evidence, not a universal proof.
- **Independent internal mathematical audit:** separate AI-assisted reconstruction/referee attempt and recorded checks. This is distinct from external peer review.
- **External review/publication:** not asserted by the above statuses. Novelty and priority remain subject to literature and expert review.

For each package, read the precise theorem statement and original cited problem, inspect edge cases and assumptions, compare its exact dependencies, and use the package's own instructions. A compiler transcript is recorded evidence of a prior run, not a promise that a different environment or modified source reproduces it.

The repository's [license](LICENSE) covers its original proofs and code; cited works and source sequence data retain their own terms.
