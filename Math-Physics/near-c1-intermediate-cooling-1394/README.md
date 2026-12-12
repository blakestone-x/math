# The Newton failure scale at intermediate inverse temperatures

Use exactly the real-weight near-one modular examples of
[1344](../near-c1-first-negative-order-1344/README.md), or equivalently
the family used in [1392](../near-c1-sixth-order-cooling-1392/README.md).
Let a ↓ 0, write the least nonvacuum dimension as d_a=1/2+2a and its
weight as 4+η_a, η_a=Θ(a)>0. In the convention exp(−βΔ) for inverse
temperature β put L=log(1/η_a). Test at zero spin tilt. Let k_*(a,β)
be the least negative normalized Newton coefficient, with the same
positive gap normalization as in 1392.

**Theorem.** Along every path with β≥β_min>0 and β=o(L),

    k_*(a,β) ~ sqrt(4π L/β).

For β fixed at 2π this recovers the zero-tilt result of 1344. When
β is proportional to L the theorem no longer applies, and 1392's
separate fixed-order thresholds describe that regime instead. Neither
result concerns an arbitrary modular spectrum or a physical CFT.

## 1. Uniform perturbation with the bottom atom removed

Write the normalized generating functions as

    G_a(z;β)=(1+z)^(4+η_a) H_a(z;β),     G_0(z;β)=(1+z)^4 H_0(z;β).

For a fixed ρ satisfying 1<ρ<exp(β_min h), where h>0 is the fixed
residual gap in 1392, one has, uniformly for β≥β_min,

    sup_(|z|≤ρ) |H_a−H_0| = O(a),     sup_(|z|≤ρ) (|H_a|+|H_0|)=O(1),
    inf_(β≥β_min) H_0(−1;β)>0.                                       (1)

Here is the detail for the larger disk. The logarithmic integrands
are analytic there, and |z exp(−βu)|≤ρ exp(−β_min h)<1 on all
residual support and finite adjustment segments. Thus the log is
bounded by a fixed multiple of exp(−βu), and its gap derivative by
a fixed multiple of β exp(−βu). Use the same positive sources and
signed finite adjustments as in 1392, now at fixed inverse
temperature β_min/2. The transported density contributes O(a)
in that thermal norm; the removed and redistributed high circle
tail is o(a), and the remaining circle has its weight changed by
O(a) with its gaps unchanged. The finite signed adjustment shifts
are O(a), and sup_(β≥β_min) β exp(−βh) is finite. Applying these
estimates to the log and exponentiating proves the first two bounds.
Finally H_0(−1;β) is the convergent product of the positive factors
1−exp(−βu) over the reference copies with positive gaps. Every
factor is increasing in β, and the product at β_min is positive
by summability, which proves the last bound.

On |z|≤1/2 it follows similarly that |G_a−G_0|=O(a), but bounding
coefficients from that disk alone costs 2^k. To avoid that factor,
take the boundary |z|=1: (1+z)^4[(1+z)^η_a−1] is uniformly O(a)
there, with value zero at z=−1. Indeed its derivative in the
exponent is (1+z)^(4+t) log(1+z), uniformly bounded for 0≤t≤1/2,
including its continuous limit at −1. Cauchy on radii increasing
to one now gives |[z^k](G_a−G_0)|=O(a) for every k.

## 2. Uniform large-order negative term

For k→∞ and η_a log k→0, uniformly for β≥β_min, the following
signed expansion holds:

    [z^k](G_a−G_0)
      = (−1)^(k−5) 24 η_a k^(−5) (H_0(−1;β)+o(1)).                  (2)

Indeed the term (1+z)^4(H_a−H_0) has coefficient O(a ρ^(−k))
by (1). Write B_j(η)=[z^j]((1+z)^(4+η)−(1+z)^4).
The binomial product in 1344 §4 gives |B_j|≤Cη(j+1)^(−5)
at every j and, for each fixed i,

    B_(k−i)(η_a) / [(−1)^(k−5) 24η_a k^(−5)] → (−1)^i.

Convolve with [z^i]H_a, which is uniformly O(ρ^(−i)).
For i≤k/2 the normalized ratios are bounded independently of i.
The sum with i>k/2 is O(k^5 ρ^(−k/2)), and for i≤k/2 one first
fixes a finite initial segment and then bounds the geometric tail.
This yields H_a(−1;β)+o(1) uniformly; by (1) it can be replaced
by H_0(−1;β)+o(1). That reference factor need not converge as β
varies, but it stays bounded below by a positive constant.

## 3. The reference coefficient and the first failure

Write u_j for the nonnegative normalized reference gaps including
the four zeros. By the lattice count of 1344 §3, the number through
u is 2πu+O(1+sqrt(u)). Therefore the sum of the lowest k gaps is
k²/(4π)+O(1+k^(3/2)). Selecting these copies gives

    log [z^k]G_0 ≥ −β k²/(4π) − O(β(1+k^(3/2))).

For the upper bound put t=k/(2π) and bound the coefficient using
positivity and G_0(exp(βt);β).
Each term of the log product through t exceeds β(t−u_j) by at
most log 2, and the terms after t contribute O(1+t) by grouping
gaps into unit intervals and using β≥β_min. Thus

    log G_0(exp(βt);β) = β∫_0^t (2πu+O(1+sqrt(u))) du + O(1+t),
    log [z^k]G_0 ≤ −β k²/(4π) + O(β(1+k^(3/2))).

All constants are uniform in β≥β_min. Set K=sqrt(4π L/β);
then K→∞. For all 1≤k≤(1−ε)K, the reference lower bound
uniformly dominates a, because the error is O(L/sqrt(K))=o(L).
The unit-disk comparison makes every such coefficient positive.
At an even k=(1+ε)K+O(1), the reference upper bound is
o(η_a k^(−5)); indeed log k=O(log L) and the main exponent is
−(1+ε)^2 L+o(L). Here η_a log k→0, so (2), its negative sign
at even order, and its uniform positive reference factor prove
that the coefficient is negative. Taking ε↓0 proves the theorem.
