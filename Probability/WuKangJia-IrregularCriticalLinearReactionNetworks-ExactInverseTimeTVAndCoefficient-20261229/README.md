# Exact inverse-time total variation relaxation in irregular critical linear reaction networks

Wu–Kang–Jia (arXiv:2610.11443v1, October 8, 2026) explicitly ask in Section 7 for quantitative subexponential total variation rates in the irregular critical regime. Their Proposition 8 and Theorem 8 proof already provide an inverse-time lower bound. Under their exact C1/C2 hypotheses we prove the matching upper bound and asymptotic equivalent C/t, with explicit coefficient and structural positivity criterion for every irregular initial state.

* [Manuscript (PDF)](manuscript.pdf)
* [LaTeX](manuscript.tex)
* [Verification and prior scope](VERIFICATION.md)

The method combines classical multitype critical survival with accounting for all first-entry seeds, followed by an erasure coupling whose retained process falls under the source's exponential convergence theorem. No claim of originality for classical branching survival. Nonlinear networks and divergent regimes are not addressed. Internally audited; external novelty provisional.

- [Exact W1 plateau and exponential approach](WassersteinPlateau/README.md): separately dual-audited short companion, previous lower bound credited.
- [Lean finite erasure transport and branching products](lean/README.md): 16 checked declarations, infinite-state stochastic asymptotics prose.
