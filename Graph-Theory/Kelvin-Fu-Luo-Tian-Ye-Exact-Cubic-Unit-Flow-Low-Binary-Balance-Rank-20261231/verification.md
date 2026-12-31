# Verification

Author proof frozen and two independent cold analytical PASS reviews, Dec. 31, 2026. This is not external peer review or formal proof-assistant verification.

Root checked: matrix rank reduction; signed cubic triples and distinct antipodal labels; singleton-XOR exclusion by norm geometry; full ≤3/4 triple coloring case split; rank-three construction via 3 even color-pair subgraphs; strict-convex rank-two bipartiteness; endpoint rank-bound converse. Binary-rank refinement follows directly from the same proof.

Primary source sole v1, Dec. 29, 2026 23:46:35 UTC, Definition 3.1, Theorem 1.4, Corollary 2.2, Theorem 3.3, Lemma 4.3. Direct earlier Houdrouge–Miraftab–Morin arXiv:2602.21526, Li et al. 2601.12036, Thomassen 2014 and Wang et al. 2015 scope screened; rolling 90-day and older exact-term searches did not locate the same rank-three cubic theorem. No absolute priority claim. Exact original source ID had no canonical search hit at screening; final category gate handled by parent.

No numerical simulation or solver is necessary for the mathematical theorem. PDF compiled twice and visually inspected before staging.

**Second cold independent audit:** reconstructed A–D including the binary-rank refinement, signed-label uniqueness and norm geometry, all support-triple cases, exact rank-three normalized palette, strict-convex midpoint and sign bipartition, and general endpoint rank-two converse. Full PASS.

**Independent exact enumeration supplement:** a V8 implementation enumerated multisets of all nonempty label-incidence patterns on k labeled support triples, each row of size 3, discarding repeated triples. For k=1,2,3,4 respectively it found 1,3,29,666 distinct pattern multisets; filtering to binary rank at most 3 gave 1,3,29,10; the singleton-XOR test excluded 0,0,4,0. The remaining 1,3,25,10 patterns all admit a rainbow coloring by exact recursive color assignment with per-row bitmasks. Zero failures. This independently corroborates the complete analytic case split; theorem validity does not rely on finite testing.
