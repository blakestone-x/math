# Rigorous hierarchical mirror central limit theorem and marginal conductance law

For the exact hierarchical Lorentz mirror pairing model of [Lefevere–Tasaki](https://arxiv.org/abs/2602.07988), we prove two distinct results:

- In d=2 with sufficiently large fixed positive even seed, mean conductance μ_n∼n/12 (logarithmic in spatial scale), variance v_n∼n/18, universal ratio 2/3 and Gaussian W₂ CLT. A fourth-moment outlier bootstrap establishes positive growth without a Gaussian closure assumption; small seed is not classified.
- In every d≥3 with **any positive even seed**, the centered normalized conductance converges to the Gaussian in W₂. This is the CLT explicitly left open in the newer Lefevere–Madrid preprint.

**Mandatory prior** [Lefevere–Madrid arXiv:2612.17868](https://arxiv.org/abs/2612.17868) already proves exact d≥3 all-seed 2/3 law, leading geometric mean and additive correction; their size-biased moment estimates and positive growth are essential for the all-seed CLT. No first claim for those prior results, and no original nonhierarchical lattice, experimental apparatus, or universality assertion. See [full prior-aware proof](Proof.md) · [original audit](Audit-Prior-Original.md) · [final audit](Audit-Prior-Final.md) · [director audit](Audit-Director.md). Two independent internal mathematical/source audits passed with updated source and prior credit; historical priority provisional, no Lean or external review claim.

## Exact third and fourth cumulants

For d≥3 all positive even seeds and d=2 sufficiently large even seeds, the actual cumulants satisfy κ₃/μ→4/15 and κ₄/μ→−8/105. These constants were predicted by LT and the limiting SCGF of LM; their actual derivative convergence is explicitly left open in LM §2.2. Proof uses all-moment concentration, exact conditional hypergeometric differential equation, joint Gaussian half-pool limits, and a fifth-cumulant contraction κ₅=o(μ²) to eliminate a mixed remainder without requiring rates of CLT. No linear fifth cumulant or all-order claim. [Proof](Third-Fourth-Cumulants.md) · [Prior audit](Audit-Cumulants-Prior.md) · [Director audit](Audit-Cumulants-Director.md). Two independent internal mathematical/source audits passed.
