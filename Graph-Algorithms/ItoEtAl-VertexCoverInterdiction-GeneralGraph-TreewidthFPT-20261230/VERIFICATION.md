# Verification

The frozen mathematical proof was independently reconstructed and passed by two reviewers: the research director and the prior-art reviewer. Both checked the local truncation against a global optimum, the normalized-profile dominance rule, joins and reconstruction, and the bipartite degree-state DP.

The independent exact finite diagnostic `python3 verify.py` checks 1,390 random small general graphs against exhaustive forbidden-set and cover enumeration, across independently generated nice decomposition instances. See checker.log for the actual output. The diagnostic corroborates the proof rather than proving the universal theorem.

Primary sources: Ito et al., ISAAC 2026.40 / arXiv:2609.24624v1 (bipartite interdiction and general minimum-cover hardness); Grüne–Wulf, IPCO 2025 (general hardness). Gima arXiv:2608.20175v1 is adjacent quantified optimization, with a different optimality setting. Focused current and historical indexed searches plus the direct WRS catalogue (14,045 records) found no matching general-treewidth-only FPT theorem. Priority remains provisional.

Two successful clean LaTeX passes; all five pages visually checked. No Lean formalization or external peer review is claimed.
