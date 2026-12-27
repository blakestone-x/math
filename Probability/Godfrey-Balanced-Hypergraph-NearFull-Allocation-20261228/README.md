# Godfrey's near-full collision-free hypergraph allocation conjecture

**Status:** independently internally audited; priority provisional. [Godfrey SODA 2008 §5](https://pbg.cs.illinois.edu/papers/ballsnbins.pdf) conjectures near saturation when logarithmically many independent scheduled choices are near-balanced. Sharp universal load fraction 1/β from below is proved for per-step one-sided balance, with d≥Cδ⁻² log n and explicit two-sided balanced lower examples at threshold, even offline. Independent nonhomogeneous deletion-envelope coupling; prior concentration, Markov, and Berenbrink et al constant-factor results credited. Not adaptive or averaged-only/reused choices, no numerical optimal constant or deployed performance claim.

[Proof](Proof.md) · [audit A](Audit-A.md) · [audit B](Audit-B.md).

## Sharp threshold for the weaker averaged-balance model

[Proof](Averaged-Balance-Sharp-Threshold.md) · [audit A](Averaged-Audit-A.md) · [audit B](Averaged-Audit-B.md). For independent scheduled laws under cumulative expected exposure ≤βm/n, the strict universal success/failure threshold is 1/(eβ), rather than 1/β for per-step balance. Uniform below threshold, deterministic hierarchy counterexamples above including exact cumulative balance and source-uniform fixed-size sets along subsequences. Equality remains open; no runs/adaptive claim. Prior Berenbrink et al order n/Θ(β) credited, its exact constants not fully available for priority review.
