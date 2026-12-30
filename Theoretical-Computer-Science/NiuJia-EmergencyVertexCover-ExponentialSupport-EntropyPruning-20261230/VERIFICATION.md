# Verification

The proof uses the residual graph after removing edges serviced exclusively by a largest station, with local budgets inherited unchanged. A single enlarged largest station can absorb all chosen residual components with cost determined by their maximum mass. The selected residual masses decrease geometrically, bounding local entropy; weighted edge entropy telescopes over deferred frontier paths. Disjoint largest-budget charges bound the total mass of processed internal nodes. The deferred mass is at most one quarter of phase input mass, so doubling the tolerance preserves the target error and permits an exponential-in-inverse-accuracy station bound.

`python verify.py` checks coverage and total budget on 500 random finite weighted rational instances (including strict support reductions), exact tail and terminal cases, and exact abstract deferred-frontier inequalities. The script is a reproducibility diagnostic, not a substitute for the proof.

Sources: Niu–Jia arXiv:2610.19537v1, Lemmas 5–6 and fixed-support enumeration; Angel et al. ISAAC 2026; earlier own support-compression PTAS at snapshot 21ccc318. The stronger entropy-based support guarantee is compared to that earlier manuscript rather than described as a first PTAS.
