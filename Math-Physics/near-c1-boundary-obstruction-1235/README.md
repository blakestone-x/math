# Why boundary convergence alone cannot supply the spinning-cluster hypothesis

**Scope.** The exact modular examples below are at **c=1**, not above
one. A second family at c>1 has exact T and a sharp linear **failure**
of S. In particular it is not a counterexample to any exact modular gap
theorem. The obstruction is to an argument from compactness, knowledge
of the limiting radii, and even S up to an O(c−1) error on compact
sets. It applies simultaneously to every integer peak of
[1229](../near-c1-spinning-clusters-1229/README.md) and
[1230](../near-c1-spinning-log-gap-1230/README.md), not only a chosen
finite list.

## 1. Two families and the precise obstruction

Let N≥100 be an **integer**, R=2+√2/N and a=10^(−N). For integers
|p|<q write j=|p|, b=gcd(j,q), L=(q²−p²)/b, and

    D = (p²+q²)/2,     η = b(q−j)/(1000 q L² N³).

The test counts nonvacuum long terms of spin pq with |Δ−D|≤η, with
multiplicities; it adds one only for (p,q)=(0,2). We use the same
windows at c=1 with N as a sequence index, **not** as a logarithm of
a zero shift. At c=1+24a the normalization N=log₁₀(1/a) is literal.

* At c=1 there are exact S,T-invariant, parity-symmetric genus-one
  spectra with positive integral nonvacuum Fock coefficients after
  removing the ordinary vacuum, scalar gap >1/10, and **adjusted
  count exactly two at every such peak**, even without an upper bound
  on q. They converge to the equal mixture of radii 1 and 2, whose
  adjusted central multiplicity is four at every even q with p=0.
* At c=1+24a one can keep a count of **at most two** at every peak
  (exactly two throughout q≤10^(N/100)), a scalar gap >1/10, parity
  and integrality, and also make both nonvacuum weights strictly
  positive. T holds exactly. The reduced S error is
  O(a) on each compact subset of the upper half-plane, including any
  fixed finite orders of differentiation, but already exceeds 4πa at
  the imaginary point 2i.

Consequently an argument valid also for these approximate S solutions
cannot force the adjusted count ≥4. The example also shows why passing
to a half-integer limiting pair, however accurately classified, is not
by itself a shrinking-window estimate. It does **not** show that every
possible proof must use estimates sharper than O(a).

## 2. Exact boundary data and recombination

Suppress the eta denominators. A circle sum F_T at radius T>0 has
one term for each (m,n) in ℤ², with weights

    h=(m/T+nT)²/4,        h̄=(m/T−nT)²/4,
    Δ=(m²/T²+n²T²)/2,     spin=mn.

On τ=x+iy it is the sum of exp(−2πyΔ+2πix mn). T-invariance
under τ↦τ+1 is immediate. The Gaussian matrix for the (m,n)
sum is

    [ y/T²   −ix  ]
    [ −ix    yT²  ].

Its determinant is |τ|²; its inverse after swapping the two indices
is the matrix at −1/τ. Poisson summation gives
F_T(τ)=|τ|⁻¹ F_T(−1/τ), the required reduced S identity.
Parity follows by reversing n. Use

    F_N^* = (F_1+F_R)/2,     V = |1−exp(2πiτ)|²,
    P_N = F_N^*−V.

The origin of the average has coefficient one. Every other folded
weight pair has integer coefficient because (m,n) and (−m,−n) are
distinct there and contribute equally within each circle. Removing V
removes the origin, increases the coefficients at (1,0),(0,1) by one
each, and decreases the coefficient at (1,1) by one. At (1,1) the
radius-1 circle already supplies four vectors (±2,0),(0,±2), hence
two units in the average. So P_N is nonnegative integral with no
origin. Every term has Δ≥1/(2R²)>1/10 since 2<R<2.02. Some terms
have a zero chiral weight, which is allowed in this boundary argument.

For clarity, the count is in the **Fock decomposition after removing
V**, not the number of irreducible Virasoro primaries at c=1. Restoring
eta, write f_P(z)=z^(P²)/η_Dedekind for a chiral Fock character,
z=exp(2πiτ). By [Eberhardt–Levine, (8)–(10)](https://arxiv.org/html/2609.16111v1),
f_P is the irreducible character for nonnegative P outside ½ℤ; at
P in ½ℤ it telescopes as

    f_P = Σ_{r≥0} χ^Vir_{P+r},       χ^Vir_U=f_U−f_{U+1}.

This includes P=0. Apply this separately on both sides of each term
of P_N; coefficients stay nonnegative integers, dimensions cannot
decrease, and shifting by an integer r changes P² by an integer.
The V term itself gives precisely the irreducible vacuum pair.
Thus the recombined spectrum has a unique vacuum. Local finiteness
and absolute thermal convergence follow from Gaussian decay and the
telescoping expansion (use positive real thermal arguments). No
statement about existence of a physical CFT or its operator products
is required.

At c=1+24a keep the ordinary vacuum V with its central shift and
replace every pair (h,h̄) in P_N by (h+a,h̄+a) with the same coefficient.
These are positive-weight long terms; dimensions increase by 2a and
spins are unchanged. The reduced partition sum is exactly

    H_N = exp(4πay) V + P_N = F_N^* + (exp(4πay)−1)V.            (1)

This second construction is **not** S-invariant; see §4.

## 3. Uniform separation, including unbounded spins

As b≤q−j, we have q≤L≤q² and

    1/(1000 q⁵ N³) ≤ η ≤ 1/(1000 q N³).

For the radius-1 circle every dimension is half-integral. At exact
spin pq and dimension D, the unordered absolute values of (m,n)
must be j,q, since their squares have the prescribed sum and product.
There are four signed ordered solutions, including when p=0. Thus
the circle contributes two units after averaging. For unbounded q
the width η can be **smaller** than 2a. This matters if the two
radius-1 units are also shifted: at those q their adjusted count may
drop to zero. We account for this below.

For the moving circle R, put R′=2−√2/N. For integers u>0,v≥0,

    |u²R²−v²| ≥ |uR−v| |uR′−v|
               = |N²(2u−v)²−2u²|/N² ≥ 1/N²,                (2)

using conjugation, |uR′−v|≤uR+v, and irrationality of √2.
Consider any of its states at spin pq. If p=0, either n=0 or m=0,
so (2) directly gives |Δ−D|≥1/(2R²N²)>1/(18N²)
(the origin is harmless too). For p nonzero, write

    |n|=r k,   q=s k,   gcd(r,s)=1,
    |m|=s ℓ,   j=r ℓ

using |mn|=jq. All four parameters are positive integers. Factoring,

    2R²(Δ−D)=(r²R²−s²)(k²R²−ℓ²).

Hence |Δ−D|>1/(18N⁴) by (2). A second estimate handles the wider
small-q windows. Put X=n²R²>0. Then

    2 X |Δ−D|=|X−j²| |X−q²|.

Both factors are at least 1/N² by (2), and one is at least
(q²−j²)/2≥q/2. If X≤4q² this gives |Δ−D|≥1/(16 q N²).
If X>4q² then Δ≥X/2>2q² and D≤q². Combining these cases
with the scalar estimate yields for **every q**

    |Δ−D| ≥ max(1/(18 N⁴), 1/(18 q N²)) > 2a + η.             (3)

Indeed 2a<1/(36N⁴) for N≥100 and η<1/(36qN²).
Thus the moving circle contributes nothing even after shifting.

The extra long terms at (1,0),(0,1) have spins ±1, not pq when
|p|<q. The subtracted (1,1) unit and adjusted +1 cancel at (0,2)
in the unshifted test, and again in the shifted test since 2a<η
there. Consequently the boundary count is exactly two for all q.
In the shifted family it is exactly two if 2a≤η, and zero otherwise:
the radius-1 off-centre points stay too far by half-integrality. In
particular it is exactly two throughout the full 1229 range
q≤10^(N/100), by the lower bound on η. Outside that range the
upper bound of two is all that is claimed.

## 4. A fixed thermal point detects the defect

Write 𝒟H(τ)=H(τ)−|τ|⁻¹H(−1/τ). By (1), 𝒟H_N=O(a)
with all fixed derivatives on compact sets by elementary differentiation.
At 2i it equals

    (exp(8πa)−1)(1−exp(−4π))²
       − ½ (exp(2πa)−1)(1−exp(−π))² > 4πa.

Indeed (1−exp(−4π))²>7/8 and exp(2πa)−1≤3·2πa. This is a
linear error in an actual S equation, not an unresolved residual of
a numerical search. In particular even a single exact thermal S test
rejects the second family.

## 5. The missing implication

The radius R tends to 2. Gaussian domination on compact sets, uniform
for radii in [1,2.02], proves convergence of both reduced sums with
every fixed derivative to (F_1+F_2)/2. At each fixed even q and
p=0 the radius-2 circle supplies four vectors with |m|=2q,n=0 or
m=0,|n|=q/2. Its half-weight contribution of two restores the
adjusted count to four **in the limit**. Fixed windows with endpoints
away from limiting atoms preserve counts eventually, but the widths
here are O(N⁻³) at fixed peaks; the moving radius changes by order 1/N.
Convergence alone guarantees no rate for these shrinking windows.

[Benjamin et al.](https://arxiv.org/html/2611.07011v1) study numerical
bounds under parity with integrality tests on scalar or spin-one
windows. [Huang, Theorem 5.21](https://hexagonmath.org/pdf/2611.00300v1)
concerns **limiting** radii of hypothetical exact admissible sequences
above c=1 with a fixed gap, not arbitrary boundary data at each N.
Our limiting radii 1 and 2 are both half-integers. The example neither
uses nor contradicts Huang's claimed qualitative closure in the
parity-symmetric integral class. The missing ingredient for deriving
an unconditional quantitative bound from 1229/1230 remains a
finite-c consequence of **exact** S that forces enough mass on the
required scale, or a different exclusion argument. No physical c=1
classification is assumed.

Run `python3 verify.py` for exact checks of the window and norm
estimates and sample folded counts. The infinite statements follow
from the proof, not from enumeration.
