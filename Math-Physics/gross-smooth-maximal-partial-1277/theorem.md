# Smooth cyclic form factors: what maximal cuts miss and one partial cut detects

## 1. Statements and scope

Use the **literal cyclic short-chord sum**
of [Cheung–Remmen, arXiv:2505.05553v2](https://arxiv.org/pdf/2505.05553v2)
(CR), Eqs. (99), (100), (124), and
[Basile–Remmen–Staudt, arXiv:2603.04485v2](https://arxiv.org/pdf/2603.04485v2)
(BRS), Eq. (30):

    P_N = exp(Σ_{k=1}^N g(u_{k,k+2})),       g(0)=g(1)=0.        (1)

Indices wrap modulo N, including the repetitions at N=4. Take g
real and C∞ on [0,1]; the original parameterization is
g(x)=x(1−x)f(x). Flat means that all one-sided derivatives,
including the value, vanish at **both** endpoints. We investigate
smooth functions as an extension, not as a counterexample to any
assumption of analyticity. We use the independent planar exponents
in the integral, not a restriction to real on-shell momentum data.

**Results.**

1. All finite-weight mixed-level maximal-cut moment tests of CR
   (55)–(63) at the one-transfer specialization (35)–(36), with
   mixed levels as in (68)–(69), for
   every t≥0 and every derivative order, hold **if and only if**
   g is flat. Indeed any flat g has exactly the undeformed maximal
   fan residues even at arbitrary fixed nonfan exponents, not just
   the one-transfer specialization. This includes evaluations along
   t=nz at each finite level n. No limit argument restores the
   missing information from those identical coefficients.
2. For flat g, a **single** level-one pole at five points, leaving
   the second fan variable p uncut and fixing three nonfan exponents,
   has an entire coefficient R(p). If it vanishes at all positive
   integers p, or if it is polynomially bounded on Re p≤0, then
   g=0. We compute the exact exponential growth rate along left
   vertical lines for any nonzero flat g.
3. The [separate boundary test](boundary.md) gives a six-to-five
   single-channel identity that would force g=0 even without the
   maximal-cut inequalities.

The single-channel bounds and boundary identity are **additional
hypotheses**, not consequences we assume from unitarity. CR discuss
Regge assumptions for partial residues after Eq. (76); the polynomial
bound below is stated directly for our particular coefficient.
[Qu Cao, arXiv:2610.01101](https://arxiv.org/abs/2610.01101)
studies reconstruction under different joint assumptions including
complex Regge decay. No general amplitude classification or claim of
physical realizability of a smooth flat deformation is made here.

## 2. Local cuts and a positivity equivalence

Let m=N−3. In the ordered gauge z₁=0, z_{N−1}=1, z_N=∞ use
x_i=z_{i+1}/z_{i+2}, i=1,…,m. Write x₀=x_{m+1}=0. The fan cross
ratios u_{1,i+2}=x_i have exponents −s_i. The other diagonals have
cross ratios

    U_{ij}=u_{i+1,j+3}
      =(1−x_{i−1}Y x_{j+1})(1−Y)/((1−x_{i−1}Y)(1−Y x_{j+1})),
    Y=x_i⋯x_j,      1≤i≤j≤m,

with exponents λ_{ij}. This follows by substitution into
u_{a,b}=z_{a−1,b} z_{a,b−1}/(z_{a,b} z_{a−1,b−1}) with
z_{a,b}=z_a−z_b. The ordered measure is ∏ dx_i/(x_i(1−x_i)):
the Jacobian ∏ z_{i+2} cancels against the gaps in the gauge-fixed
denominator z₂ ∏ (z_{i+2}−z_{i+1}), since z₂=∏ x_i. See also
[the finite-jet derivation, 1272](../gross-cyclic-finite-jet-1272/theorem.md).

For fixed λ and a word k of m nonnegative integer levels, the
maximal fan coefficient is

    R_k(λ) = [x₁^k₁⋯x_m^k_m] P_N ∏_i(1−x_i)^(−1) ∏_{i≤j} U_{ij}^{λ_{ij}}.   (2)

Brackets mean a finite Taylor coefficient at zero even for smooth
data. This convention extracts ∏(k_i−s_i)^(−1), not the signed
complex residues in s_i. Indeed integrating x_i^(k_i−s_i−1)
from 0 to η gives η^(k_i−s_i)/(k_i−s_i). Repeated Taylor
subtraction on a small corner box justifies extraction to any
finite order: a remainder in one coordinate has an extra power
there and lacks that coordinate's pole. We use these **local**
maximal residues; we do not need a global contour representation
of every deformed integral at arbitrary transfers.

Every fan cross ratio tends to 0 and every nonfan one to 1 at
the corner. All are smooth there; nonfan complex powers use the
logarithm near 1. For flat g the multivariate jet of P_N is the
constant one. Thus (2) and all derivatives in λ are unchanged.
This applies to each word, so also to any finite matrix built
from these residues.

For completeness we prove the stronger positivity statement rather
than just the equality of jets. At the CR one-transfer kinematics,
λ_{1m}=−t with t=t_{2,N−1}=−X_{2,N}, all other λ zero, and
U_{1m}=1−x₁⋯x_m. Therefore for flat g

    R_k(t)=Σ_{l=0}^{min k_i} c_l(t),
    c₀=1,      c_l(t)=t(t+1)⋯(t+l−1)/l!   (l>0).                (3)

Every derivative of every c_l is nonnegative on t≥0.
For any finite set of levels take Hermitian ρ≥0 and Hermitian σ,
not necessarily positive. The weighted moments CR (63) are

    M_N(t)=Σ_k R_k(t) ρ_{k_m,k₁} σ_{k₁,k₂}⋯σ_{k_{m−1},k_m},

with the empty product at N=4. Let ρ_l,σ_l be their principal
compressions to the selected levels ≥l. From (3),

    M_N(t)=Σ_l c_l(t) tr(ρ_l σ_l^(N−4)).

The sum is finite. Diagonalizing each σ_l expresses its trace term
as a moment on the real eigenvalues with nonnegative weights, the
diagonal entries of ρ_l in that basis. Hence for any derivative
order r≥0 and t≥0 the Hankel matrix
(∂_t^r M_{4+i+j}(t))_{i,j≥0} is positive semidefinite on every
finite principal block. Here **the same derivative order r and transfer t**
are used in every entry: each fixed derivative is a nonnegative
linear combination of whole threshold moment sequences. There
is no assertion about independently assigning derivative orders
to different entries. Conversely these tests contain the r=0, t=0 tests
of 1272 at every finite level, so every endpoint jet vanishes.
This proves the equivalence. In particular, the analytic conclusion
of 1272 cannot be extended to all smooth g by these tests alone.

## 3. A single five-point pole with one uncut exponent

Set x=x₁,y=x₂. Write the planar exponents as

    X₁₃=−s,   X₁₄=p,   X₂₄=X₃₅=1,   X₂₅=2.

We vary p independently, keeping the other nonfan exponents fixed.
The last three ratios are

    u₂₄=(1−x)/(1−xy),   u₃₅=(1−y)/(1−xy),   u₂₅=1−xy.

Their indicated powers multiply to (1−x)(1−y). This cancels
both remaining measure denominators, so for Re s<0, Re p>0,

    A₅(s,p)=∫₀¹∫₀¹ x^(−s−1) y^(p−1) P₅(x,y) dx dy,
    log P₅=g(x)+g(y)+g(u₂₄)+g(u₃₅)+g(u₂₅).                   (4)

Define R(p)=lim_{s→1}(1−s)A₅(s,p) by continuation in s, the
positive pole-coefficient convention of CR (9), (33). In the
ordinary complex-residue convention at s=1 it is minus that
residue. For x≤1/2 the denominators stay ≥1/2, so the Taylor
expansion through x¹ has a uniform O(x²) remainder for all y.
The part x≥1/2 is entire in s by boundedness of P₅ on the open
square. Thus subtraction in x justifies the pole coefficient in
(4). At x=0 the three x derivatives of u₂₄,u₃₅,u₂₅ are
y−1, y(1−y), −y. Under flatness this gives

    R(p)=∫₀¹ y^(p−1) h(y) dy,
    h(y)=exp(g(y)+g(1−y)) y(1−y) g'(1−y).                     (5)

The undeformed answer is zero. The function h is smooth and
flat at both ends, so the integral defines an entire function
by locally uniform domination, also after differentiation in p.
This explains how the partial pole can be nonzero even though
taking a further pole in p detects nothing.

If R vanishes at every positive integer p, h integrates to zero
against every polynomial. Approximate h uniformly by polynomials
to see ∫h²=0. Hence g' vanishes on (0,1), so g=0. Alternatively
R is bounded on Re p≥0 by ∫₀¹ |h(y)|/y dy. A bound
|R(p)|≤C(1+|p|)^d on Re p≤0, d≥0, would make the entire function
a polynomial by Cauchy estimates. Since R(p)→0 as p→+∞ on
the real axis by dominated convergence, this again forces R=0.

A concrete antisymmetric example is

    g(x)=(1−2x) exp(−1/(x(1−x)))     (0<x<1),

extended by zero. Every differentiated term is exponentially
suppressed at either end against rational powers, so g is flat,
and f=g/(x(1−x)) also extends smoothly. Here g(1−y)=−g(y),
g'(1−y)=g'(y), and integration by parts gives

    R(1)=−∫₀¹ (1−2y)² exp(−1/(y(1−y))) dy < 0.

Even the **full four-point form factor** is identically one for
this example, while this five-point partial residue differs.

## 4. Exact growth obstruction

For nonzero flat g define

    S = sup{−log y : 0<y<1, g'(1−y)≠0} ∈ (0,∞].

For any fixed d≥0 and real X→+∞,

    lim (1/X) log( sup_{t real} (|R(−X+it)|/(1+|t|)^d) ) = S.    (6)

Indeed setting r=−log y gives R(−X+it) as the Fourier transform
of exp(Xr) H(r), H(r)=h(exp(−r)) on r≥0 and zero otherwise.
The latter H is integrable and decays faster than any exponential
at infinity; every supremum is finite. If S<∞, the upper bound
is exp(XS)∫|H|. For any 0<α<S choose a compact subinterval of
(α,∞) on which H is nonzero and of one sign. Let ψ be a
nonnegative nonzero smooth test function supported there. Fourier
inversion on ψ gives, writing U_X for the supremum in (6),

    exp(Xα)∫ |H| ψ ≤ |∫ exp(Xr) H(r) ψ(r) dr|
                    ≤ U_X/(2π) ∫ (1+|t|)^d |ψ̂(−t)| dt.

The last integral is finite by repeated integration by parts;
all interchanges are absolutely justified. This gives the lower
bound α on the limiting lower rate, for every α<S, proving
(6) also for S=∞. This is a supremum over a full vertical line,
not an asserted growth estimate along every ray.

Run `python3 verify.py` for exact checks of the rational identities,
coefficient formulas and sample compressions. The smooth and growth
statements use the analytic arguments above.
