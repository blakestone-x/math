# Verification and provenance

## Status
Two independent nonauthor analytic reviews PASS, with one correction incorporated before publication. No numerical experiment is needed for this abstract proof; no Lean formalization or external peer review is claimed.

## Independent checks
- Root reviewer, 2026-12-31, independently rebuilt finite-cover patching (annihilation denominator clearing and finite-generator openness), Frobenius power filtration without flatness, Fekete/interpolation, attained maximum and fixed-cover upper bound, nilpotent finite-characteristic reduction, the completion polynomial witness, and finite-normal-extension/splinter descent.
- Discrete referee, 2026-12-31, independently rebuilt all of the above; found and corrected the initial ordinary-power lower constant. In a four-dimensional regular local ring of characteristic 2, ordinary maximal-ideal powers have length asymptotic to t^4/24, so t^4/16 is not a valid bound. The correct lower bound for ordinary powers is (t/(dp))^s, where d is the number of specified ideal generators. The generator-power bound (t/p)^s is unchanged. For t≥d, choose p^e≤t/d<p^{e+1} and use I^t⊂I^{dp^e}⊂I_{p^e}; for t<d, the length of a proper quotient is ≥1. Both reviewers confirm the corrected argument. Neither growth-limit nor local-global conclusions depend on the discarded constant.
- Completion proof checks: fixed finite equation system admits exact Artin approximation in a henselian G-ring; for nonhenselian prime-characteristic splinters, the finite extension depends on a fixed chosen exponent, but is fixed during all later asymptotics, so no unjustified uniform-degree assumption. Integral closure finite by excellence; Galois conjugacy justified by norm and prime avoidance; R-linear projection induces the required quotient map.

## Primary source and prior work
- Jiang arXiv:2612.47833v1, Definition 3.2, Remark 3.6, Lemma 3.9, nilpotent reduction Lemma 3.12/Thm 3.14 (already gives size invariance), Question 4.1(2),(3), source lines 294–308. Explicitly scoped answers; no integrality or presentation invariance claim.
- Hochster–Huneke 2009, [direct primary manuscript](https://sites.lsa.umich.edu/hochster/wp-content/uploads/sites/1337/2024/09/ql2b.pdf), Theorem 3.9 proof pp18–19 supplies the Frobenius iteration; Theorem 2.8 proof supplies finite split-extension length comparison. Both are established ingredients, credited explicitly.
- [Artin–Popescu theorem, Stacks Tag 07QY](https://stacks.math.columbia.edu/tag/07QY) supplies exact solution lifting for henselian G-rings; normalization and Zariski Main are standard.
- Source author cites upcoming Hochster–Jiang work; [Hochster bibliography](https://sites.lsa.umich.edu/hochster/bibliography-2/) lists related work in preparation. Unpublished work was not inspected. Originality remains provisional.
- Prior-art rolling 90-day and older targeted checks on Jiang size/quasilength localization/completion found no accessible exact proof. At pinned canonical main bdb66b56186d49bd7bb5f42f3aedc76581029784, exact source ID and terminology code searches and commit searches were empty, as was private-lane source search. Publication does not imply exhaustive priority clearance.

