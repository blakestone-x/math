# Independent verification — 29 December 2026

**Referee 1:** Independent span-based binary and orbit-reduced search: 840 bases, 51 second-basis reps, 221 second orders, 44,750 third attempts, 395,830 placements, 100,971 valid normal tuples, 44,580 witness successes, 267,480 direct pair checks, all final 51×840 pairs passed. Also independently reconstructed arbitrary extension via original witness reverse Hall elimination and descending-grade square-block transfer. PASS.

**Referee 2:** Independent alternate exact search: 840/51 reps, 401,702 candidate placements, 43,669 successful third checks over attempted prefixes, 259 rejected second permutations, final 42,840 pairs pass; rank-three 28 bases and 69 placements. Analytic prefix witnesses and flag transfer PASS.

**Root reproduction:** Shipped standalone checker rerun entire 42,840 pair certificate and 12,549,689 candidate placements, 685,185 valid independent normals, no failures, plus rank-three 28/69/28. Six-page LaTeX compiled and inspected.

For a missing singleton grade-one block use an actual earlier adapted-row grade element (n=1 trivial), incorporated in paper. Earlier rank≤3, fixed-binary online and block transfer prior credited. The proof is a finite exhaustive certificate plus general analytic transfer, not a formal Lean result or unrestricted Rota solution. No external review.