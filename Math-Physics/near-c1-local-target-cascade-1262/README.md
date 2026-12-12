# A predetermined ladder of high dimensions: many successes or large scalar mass

The [intermediate scalar theorem, 1256](../near-c1-intermediate-scalar-mass-1256/README.md)
gives a local comparison at a chosen dimension unless an intermediate
band holds enough scalar mass. Iterating at **predetermined** targets
forces many successful comparisons under a bounded population at the
self-dual temperature, without a scalar gap. Without that bound the
alternative is an explicit lower bound on scalar mass, even in a
shrinking interval above zero.

## 1. Model and targets

Use the genus-one model of 1256. Put a=(c−1)/24 in (0,10⁻¹⁰⁰],
N=log₁₀(1/a). For τ=x+iy, y>0, write

    V(x,y)=|1−exp(2πiτ)|²,
    F(x,y)=V(x,y)+∫ exp(−2πyΔ+2πixp) dμ(Δ,p),
    H(τ)=exp(4πay) F(x,y),
    H(τ+1)=H(τ),    H(τ)=|τ|⁻¹ H(−1/τ).

Here p denotes spin. The measure μ is nonnegative on Δ>0, p integral,
Δ≥|p|, with absolute convergence for every y>0. There is no assumed
population bound, integrality of masses or lower gap in the theorem.

Choose integers Q≥2, K≥100N. Define

    C=Σ_{d|Q} φ(d)/d,    D=32 Q³ K N,    W=1/(2000 Q² K N a),

where φ is Euler's totient. Choose J≥1 an integer with D^(J−1)≤W.
Thus there are eligible choices iff W≥1, and then the largest J is
1+floor(log W/log D). Logs without subscripts are natural. For
j=0,…,J−1 set

    s_j=100 K a D^j,      X_j=K/(2πs_j)=1/(200πa D^j),
    h_j=2a+s_j/(16 Q K),  g_j=2 Q² s_j N,    b=4√(N/K).

The s_j increase and X_j decrease. The feasibility inequality is
exactly 100Ka≤s_j≤1/(20Q²N) for all j. The closed target bands
[(1−b)X_j,(1+b)X_j] are pairwise disjoint since b≤.4 and D>3.

Let μ_r count the dimension measure at spins congruent to r modulo Q.
For comparison ν_r uses any finite convex mixture of raw circle sums,
each radius R₀∈[1,3] contributing one term per (m,n)∈ℤ² at
dimension (m²/R₀²+n²R₀²)/2 and spin mn in the selected class. Set

    c_d(r)=Σ_{0≤l<d, gcd(l,d)=1} exp(−2πirl/d),
    A_r=Σ_{d|Q} c_d(r)/d,    B_r=Σ_{d|Q} c_d(r)/d³,
    δ_{j,r}=min(1,3B_r/(2A_r)) (a/s_j) X_j √(K/N).

Call j a **success** if for every residue r and every such reference
there exists a closed interval I, possibly depending on both, with

    X_j ∈ I ⊆ [(1−b)X_j,(1+b)X_j],
    μ_r(I) > ν_r(I extended by δ_{j,r} at both ends)
              + B_r K^(3/2) a/(2Q s_j²).                       (1)

One target works simultaneously, not necessarily one pair of endpoints.
The tests concern spin classes, not fixed spins.

## 2. Finite counting theorem

Let S be the number of successes. Put

    M=μ{p=0, 0<Δ<g_{J−1}},      R=1+1/(5 Q C),     κ=3/(2000 C).

**Theorem.** If S<J, then

    M ≥ κ D^(−S) R^(J−S−1).                                    (2)

In fact, if the failed indices in increasing order are
j₁<⋯<j_f, f=J−S, and L₀=μ{p=0, 0<Δ<h₀}, then

    M ≥ R^f L₀ + κ Σ_{i=1}^f D^(−j_i) R^(f−i).                  (3)

In particular if all J tests fail then

    M ≥ R^J L₀ + κ R^(J−1) (1−(DR)^(−J))/(1−(DR)^(−1)).

**Proof.** Let L_j be the scalar mass on (0,h_j) and m_j that on
[h_j,g_j). Write L_J=M for the final comparison. At any failure
some residue and reference fail (1), so 1256's common-band bound
applies regardless of which failed:

    m_j ≥ ((3/4) K a/s_j + L_j/Q)/(5C)
        = κ D^(−j) + (R−1)L_j.

This uses K a/s₀=1/100, not a/s₀=1/100. For j<J−1 the identity

    h_{j+1}=2a+g_j

gives L_{j+1}≥L_j+m_j. At j=J−1 the same inequality is equality
by definition; any atom exactly at g_{J−1} is excluded. Therefore a
failure gives L_{j+1}≥R L_j+κ D^(−j) and a success still gives
L_{j+1}≥L_j. Iteration proves (3), including arbitrary interspersed
successes. If f≥1 then j₁≤S, so just the first failure term gives
(2). Summing the geometric progression proves the all-failure case.

For a zero-class-only ladder, redefine success to require (1) only
for r=0 and replace

    D by 16 Q² K N,   h_j by 2a+s_j/(8K),
    R by 6/5,          κ by B₀/(500 C).

Use the corresponding targets and feasibility test. The same proof
works: A₀=C≥B₀, so 1256 gives m_j≥L_j/5+B₀ K a/(5Cs_j), and again
h_{j+1}=2a+g_j. The faster factor 6/5 here is **not** used for a
failure in an arbitrary class.

## 3. From one temperature to many simultaneous successes

If M≤M₊ for any positive M₊, (2) implies

    S ≥ min(J, ceil(((J−1) log R + log(κ/M₊))/log(DR))).          (4)

In particular M₊<κ R^(J−1) forces at least one success. A valid
choice is M₊=exp(π/5) F(0,1): the scalar mass in M contributes
at least exp(−2πg_{J−1}) M to F(0,1), which has nonnegative terms,
and g_{J−1}≤1/10. This is a bound at τ=i, not a scalar gap.

For a family at fixed Q with a→0, take K=ceil(N²) and fix
0<θ<1. For all sufficiently large N choose

    J=1+floor(θ log W/log D).

Then

    g_{J−1} ≤ W^(θ−1)/10 → 0,       X_{J−1} ≥ 1/(200πa W^θ) → ∞,
    b≤4/√N,     J ~ (θ log 10/3) N/log N.

Indeed D^(J−1)≤W^θ, log W=N log 10−3 log N+O_Q(1), and
log D=3 log N+O_Q(1). Let c₀=θ (log 10) (log R)/9>0.
If F(0,1) is uniformly bounded, (4) gives

    liminf S (log N)²/N ≥ c₀.

More generally this holds if log⁺ F(0,1)=o(N/log N), where
log⁺ x=max(0,log x). Without a population assumption, for any
fixed 0<ε<1, whenever S≤(1−ε)c₀ N/(log N)² along a subsequence,
(2) gives along it

    log M ≥ (3 ε c₀ + o(1)) N/log N.

This follows by taking logs in (2) and using log(DR)~3 log N;
S<J eventually in this case. Thus too few successes demand rapidly
growing scalar mass **below a cutoff tending to zero**. This does
not rule out such growth or assert existence of a physical family.
Nor does it prescribe which targets succeed.

Run `python3 verify.py` for exact finite recurrence and endpoint
checks. The asymptotic statement uses the inequalities above, not
numerical fitting.
