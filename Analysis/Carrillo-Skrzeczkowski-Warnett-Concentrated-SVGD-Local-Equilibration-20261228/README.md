# Long-time Gibbs convergence for the unweighted concentrated-SVGD local limit

**Status:** internally independently audited qualitative convergence theorem answering the source's unweighted local-limit open question in its natural weak topology. Not quantitative KL decay or instantaneous total variation convergence, particle approximation, or algorithm speed. External priority provisional.

Every weak solution satisfying the source's global score dissipation, local regularity and uniform entropy bound converges to equilibrium at every time in narrow and weak L1 topology, with strong L1 convergence averaged over any fixed sliding interval. Wasserstein convergence follows with appropriate target tails. Proof uses local Poincaré, entropy tightness and good-time-to-all-time flux estimate; no global coercivity or restart entropy monotonicity assumption.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Original question](https://arxiv.org/abs/2605.03627)
