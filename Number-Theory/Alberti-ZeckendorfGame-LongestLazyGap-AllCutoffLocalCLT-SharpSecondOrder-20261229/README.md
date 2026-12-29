# Local Gaussian law for the longest–lazy Zeckendorf game gap

Addresses the asymptotic questions in Section 3 of Alberti et al. on the longest Zeckendorf game. Uniform random integer up to every cutoff N: lattice local central limit theorem, mean and variance with bounded errors, explicit coefficients, and the full deterministic second-order limit set [1/4,1/2] for the longest-game deficit relative to φ²n. The earlier φ² bound and Fibonacci-minus-one subsequence are credited to Cusenza et al.; Brown's uniqueness and the exact run formula are also credited. This is not a claim of first leading-order asymptotics.

[Manuscript](manuscript.pdf) | [TeX](manuscript.tex) | [Exact checker](verify.py) | [Replay](verify.log)

Two independent internal mathematical audits of the frozen main and stronger local-limit arguments passed; Python replay checks finite composition identities, not the asymptotic proof. No external peer review or full formalization of the probabilistic theorem. Priority provisional. Substantial AI assistance disclosed.


[Actual Lean core](lean/README.md): 39 declarations, independently compiled module and importer (78 standard-only-or-fewer axiom reports). Formalizes discrete run structure, deterministic envelope and exact rational constants; LLT and game/Fibonacci bridge remain prose.
