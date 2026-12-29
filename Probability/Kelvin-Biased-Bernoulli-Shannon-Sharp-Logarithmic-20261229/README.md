# Sharp logarithmic bias dependence for Shannon entropy of weighted Bernoulli sums

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

For any finite weighted sum S of independent Bernoulli variables in an arbitrary abelian group, with all success probabilities in [δ,1−δ], 0<δ≤1/2, Shannon entropy satisfies

```
H(S) ≤ h(δ) / [2δ(1−1/√2)] · H∞(S),
```

where h is the binary entropy and H∞ is min-entropy (natural logarithms). The bias dependence is **optimal in order** as δ→0: a single Bernoulli bit requires a ratio asymptotic to log(1/δ), while the upper bound is approximately 1.7071 log(1/δ). The exact leading constant is not established.

The proof combines the prior fair-bit comparison, known equal-capacity binary-erasure-channel dominance, standard self-bounding concentration, and a new Shannon entropy estimate for a randomly thinned fair-bit sum. It applies to arbitrary abelian groups, including torsion and noninjective weights.

Earlier December 2026 work by He, sniper and Schubr already established the biased dimension-independent comparison; this work specifically improves the **Shannon** dependence from reciprocal to logarithmic bias. No first solution of Li's biased extension is claimed, and no lower-order Rényi or support-entropy extension is established.

Two independent internal mathematical audits passed, including exact scalar derivative-ratio bounds and numerical group fixtures. The theorem is analytical, not based on the floating-log checks. No Lean or external peer-review claim.
