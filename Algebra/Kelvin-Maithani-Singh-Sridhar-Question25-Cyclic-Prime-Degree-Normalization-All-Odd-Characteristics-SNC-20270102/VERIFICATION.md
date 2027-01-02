# Verification

## Exact scope and primary sources

- Direct primary [arXiv:2511.19800v3](https://arxiv.org/html/2511.19800v3), July 9, 2026, lines 119–127, Question 2.5 and Remark 2.6: cyclic degree-(p) normalization over a regular local ring of characteristic (p), affirmative (p=2), affirmative squarefree denominator. Source examples have degree (p^2); source credits mixed-characteristic cubic Koh Example 2.4 (not our equal-characteristic construction).
- Direct primary Cossec–Dolgachev–Liedtke, [Enriques Surfaces I, posted April 19, 2024 draft](https://sites.lsa.umich.edu/idolga/wp-content/uploads/sites/1334/2024/08/EnriquesOne.pdf), pp. 42–43, Proposition 0.2.23(1), lines 3016–3081. Definition is finite degree-(p) morphism with quotient equal to regular separated base. The claim of flatness and invertible successive quotients has no dimension qualifier. Theorem's normalization gives exact invariant ring; explicit cubic coefficient ideal (Py(x,y)) is nonprincipal. Scope is that dated version only; a later Springer second edition exists and is not quoted.
- [Takeda (1989)](https://doi.org/10.2969/jmsj/04130415), Prop 1.1, expressly concerns algebraic surfaces.
- [Zhukov (2002)](https://arxiv.org/abs/math/0209183), Lemma 3.2 and Cor 3.2.1, credits classical local reduced-pole alternatives and surface crossing result. Stacks tags 0BMB and 0A3J support purity and Artin–Schreier sequence.
- Repository nonduplication gate: main pinned at 73ae3e8dba11e262e0dfbf56b13406ede1506d3f, full untruncated Algebra tree 3968 entries and Algebraic-Geometry 479 entries, archived Kelvin indices, research/release catalogs. No existing matching source scope identified at that gate. Rolling 90-day (Oct 3, 2026–Jan 2, 2027) and older prior search on exact source, cyclic equal-characteristic CM normalization, wild covers, determinant obstruction and normal-crossing/weak-normal positive cases did not surface the equal-characteristic odd-prime counterexample or same all-dimensional positive criterion. Search cannot establish universal novelty. External priority and acceptance remain provisional.

## Independent mathematical checks
- Independent root reconstruction: PASS all-p lattice at linear prime and y after translation; normalized determinant unit by valuations; exact specialization without x-denominator; top row divisibility; semilocal CM criterion; full cubic module/depth; source-specific filtration correction.
- Independent Binary reviewer: PASS exact all-p proof, 6,446 bytes; independent p=3 proof, 6,911 bytes (recomputed shifted congruences and cubes); positive SNC/weak-normal/branch proof, 13,551 bytes.
- Independent Jordan reviewer: FULL mathematical fidelity PASS on combined manuscript (22,849-byte first freeze), all-p, cubic, positive SNC and precise 2024 draft scope. Independent Binary reviewer also FULL final fidelity PASS on the same mathematical manuscript. The only subsequent edits were correcting a missing word and reducing margins from 1.1 to 1 inch; final exact source 22,850 bytes preserves every proof.
- Original author checked all theorem statements and full integrated proof. Independent external refereeing and Lean formalization have not been performed.

## Reproducible diagnostics and build

Python/SymPy check.py ran 4,082 exact symbolic and integer checks across primes 3–43, including the cubic cube identities and degree-two coaction coefficients. The initial check compared expanded and unexpanded symbolic expressions structurally; after correcting that diagnostic to compare expanded differences, a clean run passed. See check.log. The proof itself is uniform in all odd primes and does not depend on these bounded checks.

The LaTeX manuscript compiled in two passes with pdfTeX using a local TeX Live format, halt-on-error. The final second-pass log reported no warnings or overfull/underfull lines. Seven pages rendered and visually inspected. No uncompiled or truncated proof sections. The manifest records file hashes.

