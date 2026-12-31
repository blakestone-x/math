# Uniform higher homology of polynomial density tensors over the positive Witt algebra

**Affirmative answer to the qualitative uniformity part of the higher-homology question** in [Chen–Su–Wu–Xiao, arXiv:2612.48643v1, Open questions](https://arxiv.org/html/2612.48643v1).

For every fixed number of density factors $r$ and homological degree $q$, the highest possible internal degree of nonzero homology is finite uniformly over the entire space of density weights, including exceptional weights. The stronger proposed estimate $b_q(r)=O_q(r^2)$ remains open.

This is proved through a relative Noetherian theorem: a tensor product of polynomial density modules, with weights in an arbitrary finite-type characteristic-zero coefficient algebra and fixed scalar shift parameters, is a Noetherian module. The universal Chevalley–Eilenberg homology becomes a finitely generated module over the weight-parameter algebra. A derived base-change spectral sequence then controls the degree support of every fiber, including nongeneric weights.

For fixed $r,q$, there are additionally finitely many determinantal strata on which the whole collection of graded homology dimensions through homological degree $q$ is constant. The fixed-shift hypothesis is necessary: allowing an independent shift parameter already destroys uniform finiteness in degree zero for one variable.

## Files

- `paper.tex` — full analytic proof, exact statement, and references
- `VERIFICATION.md` — audit scope and prior-art record

## Prior and status

The original [Feigin–Kanel-Belov–Khoroshkin, arXiv:2211.08510v4](https://arxiv.org/html/2211.08510v4) establishes the fixed-field Noetherian and homology finiteness mechanisms. We explicitly use their degenerate-form reduction, multiplication-operator construction, normalization, and field-level comparison of invariant-module spans. The new relative step keeps all parameter specializations in one finite-type base, and uses a finite scalar denominator, Artin–Rees, induction on the base dimension, and Tor base change. We do not claim an effective quadratic degree bound, nor arbitrary nonintegral pairwise twists.

Two independent internal analytic checks passed. No Lean formalization or external peer review is claimed.


[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

