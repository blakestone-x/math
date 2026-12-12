# Cooling exposes the fractional ground-state weight at fixed Newton order

Let μ_a be the nonvacuum real-weight modular spectra of [1344](../near-c1-first-negative-order-1344/README.md), with its fixed mesh and coefficient choices, and a ↓ 0. Use inverse temperature β in the convention exp(−βΔ) (so the imaginary modular parameter is β/(2π)). Set d_a = 1/2+2a and write the weight at d_a as 4+η_a, where η_a = Θ(a)>0 by 1344 §2. Normalize the coefficient at order k by multiplying it by exp(βk d_a); this preserves its sign. Denote the normalized coefficient by E_k(a,β).

**Theorem.** At a temperature varying with a, the negative test need not go to high order. At β = log(1/η_a)+b with fixed real b,
    
    E_6(a,β)/η_a → 15 exp(−b) − 1/30.

Orders 1 through 5 are positive for sufficiently small a. Thus, if b > log 450, the first failed test is exactly order six; if b < log 450, order six passes. This does not decide the equality b = log 450, uniqueness of a crossing, or integrality of a general modular spectrum.

More generally, for fixed k>4 let S_k be the sum of the k−4 smallest **positive** energy gaps Δ−1/2, counted with multiplicity in the reference spectrum μ_0 of 1344. Let M_k be the number of ways to choose these lowest k−4 indexed copies with total gap S_k (only a tie at the last level can give M_k>1). Then

    β = (log(1/η_a)+b)/S_k   ⇒   E_k(a,β)/η_a → M_k exp(−b) + c_k,
    c_k = (−1)^(k−5) 24 (k−5)! / k!.

In particular every fixed even k≥6 changes limiting sign at b = log(M_k/|c_k|). This is a statement about this family at zero spin tilt, not a universal obstruction or a physical CFT result.

## Proof

The generating function after moving the lowest Boltzmann weight to one factors as

    G_a(z;β) = (1+z)^(4+η_a) H_a(z;β),
    log H_a(z;β) = ∫_(Δ>d_a) log(1+z exp(−β(Δ−d_a))) dμ_a(Δ,J).

Use d_0 = 1/2 and η_0 = 0. In the comparison at a=0 the four lowest copies are removed, so H_0 is a product over the remaining integer copies. As in 1344 §2 there is a fixed h>0 separating the remaining energies from the bottom at a=0 and a>0. For |z|≤1 and β≥2, the logarithm and its derivative in the gap u≥h are bounded, respectively, by C_h exp(−βu) and C_h β exp(−βu), by the absolute margin from z exp(−βu) = −1.

A quantitative estimate as β grows is

    sup_(|z|≤1) |H_a(z;β)−H_0(z;β)| = O(a(1+β) exp(−(β−1)h)).

To see this, compare sources as in 1344 §2, but separate the suppression exp(−(β−1)h) on the residual support. After source transport, the continuum contribution has O(a) mass weighted by exp(−u): the pretransport density estimate at fixed height 1/(2π) is O(a), and transport changes energies by at most one. The same estimate holds for the removed and redistributed high circle tail, since its fixed-temperature mass is O(exp(−R/2)) = o(a), also after transport. The remainder of the circle has identical normalized energies (the common 2a shift cancels) and weights changed by O(a) times its summable fixed-temperature counting measure. Its four lowest copies are omitted on both sides. The finitely many separate signed adjustments in 1340 §2 retain their coefficients, with normalized gaps moved by O(a) from the corresponding terms at a=0. On the connecting segments the gaps stay ≥h, reducing h if needed. The derivative bound gives their O(aβ exp(−βh)) contribution. Applying these estimates to the logarithms and using their uniform boundedness gives the assertion. Also H_0→1 uniformly on the disk by its positive gap and fixed-temperature summability.

For every fixed k and β→∞, finite coefficient convolution now gives

    E_k(a,β) = E_k(0,β) + η_a c_k + o(η_a)       (k>4).

Indeed the coefficients through order k of the difference H_a−H_0 are o(a)=o(η_a). For the remaining difference expand (1+z)^(4+η_a) to first order in η_a at each of the finitely many orders ≤k and use H_0→1. The linear term at k is the derivative of the generalized binomial at 4. Its one zero factor, with the remaining factors multiplied explicitly, yields the displayed c_k.

At a=0 the coefficient is a sum of products of k indexed copy weights; the minimum total energy gap uses the four zero-gap copies and then the lowest k−4 positive gaps. This minimum S_k is attained M_k times. The reference gaps are half-integers, so all other selections cost at least S_k+1/2. Their total weight at β≥1 is O_k(exp(−β(S_k+1/2))) by separating the finite sum of all product weights at β=1 (finite by thermal summability). Consequently E_k(0,β)=M_k exp(−β S_k)(1+o(1)), which proves the limit.

The first positive gap is 1/2, with six copies: four at circle vectors (±1,±1), plus the two spin-one additions in the limiting measure of 1344. Thus S_6=1 and M_6=15. For j=1,…,4 the normalized coefficients tend to the positive binomial coefficients of (1+z)^4 since H_a→1. At order five, E_5(a,β)=E_5(0,β)+η_a/5+o(η_a)>0. This proves the first-failure statement.

Run `python3 verify.py` for exact low-shell, degeneracy and derivative checks. The asymptotic proof does not depend on numerics.
