# Breaking the 2ⁿ barrier for offensive and powerful alliances

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

**Result.** A deterministic ((2-arepsilon)^n n^{O(1)})-time algorithm, for some constant (arepsilon>0), for nonglobal Offensive Alliance. The algorithm also counts exact solutions, finds witnesses, and minimizes cardinality.

This answers the question stated in §6 of Satyabrata Jana, [*Breaking the 2ⁿ Barrier for Defensive Alliance* (FSTTCS 2026)](https://doi.org/10.4230/LIPIcs.FSTTCS.2026.36). The missing local dominance encoding uses two directional threshold guards for each vertex. It requires no guess of which outside vertices are dominated.

The result also handles vertex-dependent thresholds, arbitrary offensive-r thresholds, nonnegative rational edge weights and vertex costs, powerful alliances, and neighborhood constraints whose allowable counts are ([0,h]cup[t,u]) for a fixed bound on (h). These extensions concatenate guarded coordinates and retain a constant dimension-to-log-list-size ratio.

The exact dominance-counting algorithm is credited to Chan, and the geometric split-and-list framework to Kozma–Tan and Jana. Different variants can have different constants (arepsilon); no common numerical base is asserted.
