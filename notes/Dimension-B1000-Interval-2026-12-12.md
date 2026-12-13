# A certified interval of dimension separation near budget 1000 · 12 December 2026

[Theorem note](../stochastic-wall-transport/dimension/b1000-interval/Interval-Theorem.pdf) · [Editable source](../stochastic-wall-transport/dimension/b1000-interval/Interval-Theorem.tex) · [Exact package and reviews](../stochastic-wall-transport/dimension/b1000-interval/README.md)

**Status.** Internally reviewed computer-assisted theorem. Two fresh exact
endpoint reconstructions and an adversarial review passed. External specialist
review and formal verification remain outstanding.

For the periodic slab model and notation of the dimension paper, the fixed
certificates prove, for every real

$$
B\in\left[\frac{1999993}{2000},\frac{2000007}{2000}\right]
=[999.9965,1000.0035],
$$

that

$$
\boxed{N_4(B)-N_3(B)>\frac{47}{500000}=0.000094.}
$$

The proof is an exact endpoint enclosure. The public nine-shell planar dual
is independent of $B$ and its objective increases with $B$, so its upper bound
is evaluated only at $B_+$. The four-dimensional physical trial is scaled once
to $B_-$ and stays feasible at every larger budget. Exact arithmetic proves

$$
N_3(B)\le U_3(B_+)
<\frac{135862713}{500000}
<\frac{3396569}{12500}
<L_4(B_-)\le N_4(B).
$$

One clean-room implementation reconstructs the two endpoint fractions without
importing the interval checker. A second objection review reruns the complete
1,845-form planar spectral cover and checks the monotonicity, scaling and closed
endpoints. Falsification tests show these fixed witnesses still separate at
half-width $0.00360$ and fail at $0.00362$; the theorem uses the conservative
half-width $0.00350$.

The result does not prove optimizer continuity, uniqueness, support stability,
shell necessity, minimum real-driver rank or maximality of the interval.
