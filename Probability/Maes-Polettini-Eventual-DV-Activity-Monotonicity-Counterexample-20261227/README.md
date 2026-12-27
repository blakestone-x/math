# Donsker–Varadhan activity need not become monotone at late times

An explicit 16-state Markov chain with strictly positive rational off-diagonal rates and uniform stationary law exhibits persistent, arbitrarily late increases and decreases of Donsker–Varadhan activity, alongside alternating entropy-curvature signs. This gives a candidate negative answer to the general late-time restoration question in [Polettini–Esposito §III.B](https://arxiv.org/pdf/1304.6262) and the related [Maes–Netočný–Wynants](https://arxiv.org/abs/1102.2690) expected eventual behavior; their conditional sufficient theorem is not contradicted. Exact dominant two-dimensional complex eigenspace and strict robust perturbation scope. No minimal-state-number claim here.

[Proof](paper.md) · [Independent audit A](audit-a.md) · [Independent audit B](audit-b.md). Both internal mathematical/source audits passed; priority provisional.

[Up to four states affirmative theorem](small-state-affirmative.md): every irreducible continuous-time Markov chain on ≤4 states and every nonstationary initial law eventually has entropy convexity and decreasing Donsker–Varadhan activity. In the three-state complex-eigenvalue case the quadratic entropy curvature form is positive definite, as suggested by the source numerical observation. Cycle-sector prior credited; exact minimum counterexample state number lies only between 5 and 16 in these packets. [Independent audit](small-state-audit-a.md) · [Complementary audit by large-N negative base author](small-state-audit-b.md). Two internal mathematical/source audits passed; same program, no extra named solve.

## Exact minimum: five states

[Five-state rational counterexample](minimum-five.md) gives persistent late-time sign changes for both entropy curvature and Donsker–Varadhan activity with every off-diagonal rate positive. Together with the independently audited ≤4-state affirmative theorem above, this proves the exact minimum number of states is **5** (for existence for either quantity or simultaneously). The exact arithmetic root-isolation and metric-margin certificate [JavaScript](Polettini-Esposito-Maes-FiveState-Minimal-Persistent-DV-Entropy-Exact-BigInt-Interval-Certificate-20261227.js) independently replayed; [root receipt](minimum-five-root-replay.txt) · [independent audit](minimum-five-audit-a.md) · [complementary audit by the older 16-state author](minimum-five-audit-b.md). Priority provisional; no claim of entropy itself increasing or minimum number of edges.

[Actual Lean spectral fixture of the earlier 16-state construction](Formal-16State/README.md): 67 fresh independent checks verify positivity, matrix, dominant plane and indefinite forms. Nonlinear late-time bridge is prose, and this is not a formalization of the 5-state minimum. 

## Five-state exact spectral certificate

[Lean modules, reproduction instructions and fresh independent replay](Formal-FiveState/README.md). 99 checks passed, standard axioms only; nonlinear asymptotic bridge and ≤4-state mathematical proof remain prose.
