# Technical check and source comparison

Three mathematical audits (lead plus two independent cold reviewers) reconstructed the 11,282-byte proof freeze. The exact source arXiv:2612.48755v1, final section VII and Eqs. (38b), (53), (55), was inspected. The paper's question about inverse-square corrections, its inverse-time bound and the nonextremal baseline condition are directly addressed. Classical convex optimization, prior low-dissipation near-peak and arbitrary-power results, and thermodynamic geometric time allocation are credited. The scoped current, historical and repository prior screen found no match for this common-limit/Bregman/counterexample theorem.

The rational check reproduces the maximum-power stationarity, positivity, efficiency, Hessian, and strict comparison:
- 112266/122875: squared retained fraction limit;
- 32/33: squared original lower bound.

Replay with python check_counterexample.py; the output is in certificate.txt. Both LaTeX passes were warning-free, and all five PDF pages were rendered and inspected.

Scope: idealized two-contact model, fixed temperatures and entropy transfer, positive C³ decreasing strictly convex loss laws with the indicated endpoints. The small-correction theorem preserves the upper bound on gain forgone for a fixed nonextremal baseline; it is not an exhaustive characterization or assertion of a strictly positive cost for every perturbed engine.
