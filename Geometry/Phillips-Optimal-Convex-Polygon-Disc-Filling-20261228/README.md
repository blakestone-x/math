# Exact optimal disk filling asymptotic for every convex polygon

**Status:** two independent mathematical/source audits. The continuum N^-2 deficit coefficient and predicted density/fractions from Phillips et al. 2012 are prior. Here exact global discrete optimum and every all-optimal medial-axis center measure are established including radius-zero corners and arbitrary overlaps, without assumed junction occupation. Both source papers and final PRL printed cot(full angle); exact geometry gives cot(half-angle) if θ is full internal angle. This convex proof itself does not resolve source Conjectures 1–4; see the separate nonconvex counterexample below. Priority provisional.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Source](https://arxiv.org/abs/1208.5752)

## All simple polygonal domains, including holes

[Sharp true discrete global deficit and all-optimal center distribution for three medial cases](All-Simple-Polygons-And-Holes-Exact-Asymptotic.md), finite reflex radial coverage and zero point-point allocation asymptotically. Two cold [audit A](All-Simple-Audit-A.md) and [audit B](All-Simple-Audit-B.md). Source continuum coefficients prior; mathematical proof of true global discrete limit. No local optimum or finite junction claim in that companion.

## Conjectures 3 and 4: both false

[Exact fixed nine-vertex counterexample](Conjectures-3-4-Nine-Vertex-Counterexample.md), every sufficiently large global optimal filling omits a genuine central junction. Six required off-junction disks cover the entire central maximal disk, so occupying it would waste a disk and admit strict area improvement. [Audit A](Junction-Audit-A.md) · [Audit B](Junction-Audit-B.md). Correct source all-filling definition distinguished from maximality; global optima automatically all-filling by replacement. Hole-free nonconvex counterexample, not a convex-only statement. [Illustration](junction-counterexample.svg) shows the exact-coordinate construction.

## All dimensions: convex polytopes

[Sharp global Zador deficit and all optimal center allocations](All-Convex-Polytopes-Exact-Zador-Law.md). Uncovered volume scales as \(N^{-2/(d-1)}\) with explicit weighted medial-sheet coefficient; classical quantization and Phillips's dissertation special cases credited. For a three-dimensional cube the asymptotic uncovered volume fraction is \(320/(9\sqrt3 N)\). [Audit A](All-Convex-Polytopes-Audit-A.md) · [Audit B](All-Convex-Polytopes-Audit-B.md). No microscopic lattice crystallization claim.

### Machine-checked geometric core

[Actual Lean 4 six-disk containment and central disk redundancy](Formal-ThreeReflex/), separately replayed with 46 declarations and standard axioms only. The global variational/topological conclusion is prose, not fully formalized.
