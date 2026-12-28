# Lean: exact finite radix butterfly reachability loss

Source: Florian Hörsch, *Maximum Reachability Orientation of Mixed Graphs*, STACS 2026 Article 53, DOI 10.4230/LIPIcs.STACS.2026.53, Section 5 Q2. Source Q2 asks for universal constant fraction of optimistic weighted reachability, not approximation to optimum Q1. Exact 17312-byte mathematical manuscript and independent cold receipt establish connected mixed-acyclic physical star graphs, all-unit extension and matching spectral exponent. This module independently proves the mathematical terminal-only port-route theorem sufficient for Q2 negative once the elementary physical graph identification in that manuscript is applied.

## Actual checked scope

For arbitrary integer r≥2 and positive depth k=d+1, actual wire space is Fin(d+1)→Fin r. At each coordinate stage the formal chart is a genuine bijection into (Fin d→Fin r) × Fin r, whose first component is exactly the labels outside that coordinate. Each group may choose an arbitrary finite subset of inward ports. Formal step is identity/stay or move from an inward port to an outward port in that very group. Formal route is the existence of intermediate wire labels obeying these steps; optimistic mixed route only requires that the outside coordinates agree.

`Butterfly.optimistic_pairs_exact` proves exactly r^(2k) optimistic terminal pairs: explicit intermediate labels agree with the target on the first k processed coordinates, and each adjacent pair differs only in its designated coordinate. `Butterfly.butterfly_terminal_upper` proves every orientation's directed route count ≤r^k α_r^k where α_r=(√(floor(r²/4)+4)+√floor(r²/4))/2. `Butterfly.butterfly_ratio_upper` gives ratio ≤(α_r/r)^k. `Butterfly.no_constant_retention` proves for every r≥2 and ε>0, there exists d so that **every** collection of inward subsets in this actual finite radix butterfly has retained fraction <ε. It establishes α_r<r and ordinary geometric decay, not a numerical finite-radius proxy.

Proof uses exact shear energy identity, finite Cauchy inequalities for inward/outward sums, sharp nonnegative-product cap |I||Iᶜ|≤floor(r²/4), arbitrary parallel-block stages via equivalences, repeated norm inequality, and Cauchy on terminal sum. The path count recursion is explicitly linked to the stage vector; existence of a route contributes at least one path. No uniqueness assumption is needed for the upper bound. No desired spectral inequality is assumed.

The physical graph includes source/sink layers, star-center vertices and fixed arcs. The elementary graph interpretation (terminal path iff the defined port route, graph connectedness/mixed acyclicity/degree bound, weighted self-term zero with terminal 0/1 weights) is in the cold-audited prose but not represented as a separate SimpleGraph/digraph theorem in this file. The all-unit weighted strengthening (intermediate endpoint maps) and matching lower residue–Perron growth are not claimed as formally checked here. No Q1 or algorithmic-complexity result.

## Reproduction

Pinned source files:
- Butterfly.lean 19650 bytes; SHA256 0f7f629be62db21b25b9cbaadf5798ffbaff9d21620b35e6743830238ad9e7db.
- Check.lean 1973 bytes; SHA256 00b3f24be46771971678948ea93c0bd7c353656c6abf363cdceb04d740de50b1.
- build.sh 1628 bytes; SHA256 8bf1708e579d709d2da95ab735751fc1aa2028ab04f750dfac23253509914bf2.

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The script checks all nine dependency pins. Set BUTTERFLY_DEPS and LEAN_BIN to the prebuilt pinned package directory and compiler path; bash build.sh creates an isolated temporary object build and separate importer process. Author clean exact replay EXIT0, 27 distinct axiom reports twice (54), every report std propext, Classical.choice, Quot.sound, no warnings/errors/placeholders/custom axioms. Independent second fresh object and importer replay also passed on 28 December 2026 (54 standard-only axiom reports, no warnings/errors). See [replay log](root-replay.log). This is not a claim of public CI or external acceptance.
