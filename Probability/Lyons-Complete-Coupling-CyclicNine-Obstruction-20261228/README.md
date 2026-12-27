# Complete coupling of cyclic Fourier determinantal measures fails on Z/9

Negative answer to Russell Lyons's explicit 2003 §11 cyclic-group complete-coupling question. Already the two-mode union marginals contradict a deterministic triangle score inequality for the induced permutation. Inherits to every finite group with a cyclic-nine quotient, and gives positive pair-total-variation separation. The original negative proof did not assert minimality; separate disjoint-coupling question and nested monotone couplings unaffected. Two independent internal mathematical/source audits passed; priority provisional. Exact integer checker independently replayed for 5,184 normalized admissible permutations; analytic proof needs no enumeration.

[Proof](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md) · [Exact checker](check.js)

## Exact minimum cyclic order

[Algebraic full-union couplings for every cyclic order 1–8](minimum-nine.md), making 9 the exact smallest cyclic order without complete coupling. Source already reported computational existence through 7. Three independent internal audits ([A](minimum-audit-a.md), [B](minimum-audit-b.md), [C](minimum-audit-c.md)); [exact supplied checker](minimum-check.js) and [independent BigInt full-subset checker](minimum-full-subset-independent-check.js) with 17,576 full subset equations. Priority provisional.

## Elementary abelian binary groups

[Complete coupling holds exactly in dimensions 0–2](walsh.md); dimension 3 admits all simultaneous pair laws but not the required four-mode event, while higher dimensions fail already on pair support. Inherits to groups with (Z/2)^3 quotient. Prior polar/Gram rank obstruction credited. [Audit A](walsh-audit-a.md) · [Editorial audit A](walsh-editorial-audit-a.md) · [Audit B](walsh-audit-b.md).

## All finite groups of order at most eight

[Exact classification](all-groups-through-eight.md) · [Checker](groups-check.js) · [Audit A](groups-audit-a.md) · [Audit B](groups-audit-b.md). The minimum finite group order that fails is eight: C2³ and C4×C2 fail, whereas C8, D8 and Q8 pass; every smaller group passes. Quotient and one-nonlinear-block lifting are proved explicitly. Distinct from exact minimum cyclic order nine.

## Elementary abelian ternary groups

Complete coupling holds in ranks 0–1, fails for every rank ≥2. [Three-orbit exact certificate](ternary.md), independently strengthened by [direct zero-minor support obstruction and quantitative TV gap](ternary-zero-support.md); all 72 normalized pair-admissible permutations violate rank-four support. Exact pair laws are feasible. [Orbit checker](ternary-orbit-check.js) · [Orbit audit](ternary-orbit-audit.md) · [Zero-support checker](ternary-zero-check.js) · [Zero audit A](ternary-zero-audit-a.md) · [Zero audit B](ternary-zero-audit-b.md).

## Formal finite obstruction and quotient proof

[Three Lean modules, exact Fourier Gram masses, all finite cyclic-nine quotients, fresh independent replay](Formal-CyclicNine/README.md). 67 declarations checked twice, standard axioms only. General determinantal point-process measure interpretation remains prose.

## Ternary Fourier zero-support formalization

[Lean finite determinant and quantitative certificate](Formal-TernaryRankTwo/README.md): actual rank-four zero determinants and impossible coupling law, 33 checks in each of fresh module and importer replay. TV-to-event implication and complete representation interpretation remain prose.
