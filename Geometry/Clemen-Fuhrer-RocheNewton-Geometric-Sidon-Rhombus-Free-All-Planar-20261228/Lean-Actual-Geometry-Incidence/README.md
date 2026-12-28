# Actual rhombus geometry and finite incidence core in Lean

Six proof modules and standalone importer, fresh independently replayed against pinned Lean 4.30.0-rc1 and exact Mathlib/dependency commits. 51 names, 102 reports all standard propext, Classical.choice, Quot.sound; no warnings/errors/admissions. Root replay SHA-256 `0435e04f123f8f6154f08f9f3189ddd4baea5b0031486f271138b8ee94caac99`.

- Literal real-coordinate cyclic four distinct vertices with equal squared distances imply parallelogram and fixed diagonal-plus-adjacent vertex uniqueness.
- Exact common-triple codegree Γ≤2 for arbitrary finite family of unordered actual rhombus completions, and Δ3≤3. Equilateral two-root realization proved from squared distances; no assumed geometry lemmas.
- Canonical affine lines, exact incidence count ≤|P|+choose(|L|,2) for finite line family and points. Exact bad-rhombus count ≤|P|(|P|+choose(|L|,2)) by explicit injection. Finite alteration by one deletion per forbidden edge.

The Szemerédi–Trotter bound, source circle pruning and quantitative Δ2, Guo–Warnke pseudorandom theorem and final Ω(n^(2/3)) result are still prose. No claim the entire analytic/asymptotic theorem is formalized, no external peer-review claim. Main statements `gamma_le_two`, `delta3_le_three`, `bad_rich_incidence_bound`, `alteration`.

Build with `bash build.sh`, exact dependency pins in script; independently replayed from fresh object folder. [Author log](author-build.log) · [Root replay](root-build.log).
