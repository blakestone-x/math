# All-diagonal variant: an exact finite-level positivity criterion

## 1. A separate convention

Consider **one copy of every unoriented diagonal**, with no sides,
in the exponential

    P_N = exp( Σ_{diagonals (i,j)} g(u_{i,j}) ),    g(0)=g(1)=0.    (1)

This is a separate model, **not** the displayed cyclic short-chord
sum (124) of [Cheung–Remmen](https://arxiv.org/pdf/2505.05553v2)
(CR) or (30) of [Basile–Remmen–Staudt](https://arxiv.org/pdf/2603.04485v2).
It counts each diagonal just once at four points and includes
long diagonals starting at six points. It is useful because it
splits on a separating fan boundary, as shown below. We make no
attribution about an intended convention or a physical realization.

For an integer L≥1 use real Taylor jets of g at the two ends through
order L, and put

    A_k = [x^k] exp(g(x))/(1−x),       0≤k≤L.

**Theorem.** The zero-transfer mixed-level coefficient tests below
are positive semidefinite for all multiplicities and all real
weights supported on levels 0,…,L **if and only if**

    g(1−x)=O(x^(L+1)) as a formal jet,     A_k≥0 for 0≤k≤L.      (2)

For necessity one needs multiplicities at most eight and weights
supported on at most two levels at a time. For sufficiency the
weights may even be complex Hermitian as specified below. In
particular, passing the tests at every level forces an analytic g
to vanish identically on a connected neighborhood of [0,1] on
which it is real analytic, by its Taylor series at **one** end.
This applies also to g(x)=x(1−x)f(x) with analytic f. At finite
level, it is the expansion at 1 that is forced flat; the expansion
at 0 need not vanish.

## 2. Coefficients, coordinates and tests

Let m=N−3, x₀=x_{m+1}=0. In the ordered gauge z₁=0, z_{N−1}=1,
z_N=∞, use x_i=z_{i+1}/z_{i+2} for 1≤i≤m. With z_{i,j}=z_i−z_j
the cross ratios of CR (100) are
u_{i,j}=z_{i−1,j} z_{i,j−1}/(z_{i,j} z_{i−1,j−1}) with cyclic indices.
The m fan diagonals u_{1,i+2} equal x_i. The remaining diagonals
are indexed once each by 1≤i≤j≤m. Substitution gives

    X_{ij}=x_i⋯x_j,
    u_{i+1,j+3} = (1−x_{i−1} X_{ij} x_{j+1})(1−X_{ij})
                     / ((1−x_{i−1} X_{ij})(1−X_{ij} x_{j+1}))
                = 1−V_{ij},
    V_{ij}= X_{ij}(1−x_{i−1})(1−x_{j+1})
                     / ((1−x_{i−1} X_{ij})(1−X_{ij} x_{j+1})).

Indeed z_{i+1}/z_{j+2}=X_{ij}; the zero conventions implement
both outer ends. Hence (1) is

    P_N=exp(Σ_i g(x_i) + Σ_{i≤j} g(1−V_{ij})).                  (3)

Setting x_k=0 deletes its fan term and every interval containing
k. All others then depend only on the variables to the left or
only on those to the right, with the same zero-end conventions.
Thus P_N splits into P_{k+2} times P_{N−k} on this boundary,
with P₃=1.

Use the following local coefficient definition:

    R_{k₁,…,k_m}=[x₁^k₁⋯x_m^k_m] P_N ∏_i (1−x_i)^(−1).        (4)

For the measure of CR (99), gauge fixing leaves the denominator
z₂ ∏_{i=1}^m(z_{i+2}−z_{i+1}) and Jacobian ∏_{i=1}^m z_{i+2}.
The resulting positive measure ∏ dx_i/(x_i(1−x_i)), with fan
powers ∏ x_i^(−s_i) and all other exponents zero, gives (4) as
the local coefficient of the poles ∏(k_i−s_i)^(−1). Only this
coefficient prescription, not global analytic continuation of an
integrated amplitude, is used.

For positive semidefinite real symmetric ρ and arbitrary real
symmetric σ on the selected levels, define the moments

    M_N = Σ_{k₁,…,k_m} R_{k₁,…,k_m} ρ_{k_m,k₁}
                    σ_{k₁,k₂} ⋯ σ_{k_{m−1},k_m}.             (5)

For N=4 the σ product is empty. Require all finite blocks of the
Hankel matrix (M_{4+i+j})_{i,j≥0} to be positive semidefinite.
These are the algebraic inequalities in the form CR (55)–(63)
at zero transfer, used here as hypotheses. No derivation from
unitarity or physical kinematics is asserted.

## 3. Necessity: the first level

Write g(x)=a x+O(x²), g(1−x)=b x+O(x²), H=1+a+b. Modulo each
individual x_i², (3) becomes

    ∏_i(1+a x_i) ∏_{i≤j}(1+b X_{ij}(1−x_{i−1})(1−x_{j+1})).

Indeed V_{ij} is divisible by every x from i to j. For the
all-ones residue at m=1,2,3, selection of disjoint intervals gives

    R₁        = H,
    R_{1,1}   = (1+a)² + (1+2a)b + b² = H²−b,
    R_{1,1,1} = (1+a)³ + (1+4a+3a²)b + (1+3a)b² + b³ = H³−2bH.

For example, each uncovered site with k neighboring selected
intervals contributes [x](1+a x)(1−x)^(k−1)=1+a−k. For m=3,
selecting one interval therefore contributes in total
2a(1+a)+a²+2a+1 times b; selecting two contributes
2a+(a−1)+2 times b². Taking ρ=σ=(1) on level 1 gives

    M₄ M₆−M₅² = −b²,

so b=0. This first determinant agrees with the expression
in CR (125) if g(x)=x(1−x)f(x), but does not identify the models.

## 4. Necessity: one higher coefficient at a time

Suppose n≥2, g(1−x)=b x^n+O(x^(n+1)). Do **not** assume any
vanishing of the other endpoint beyond the constant term.
Write U=A₁ and V=A_n. Here R₁=U≥0 by the N=4 test. Put

    F(x)=exp(g(x))/(1−x),       C=VU+b(U−n).

For the word (n,1,n) every interval containing its middle site
has vanishing contribution in (3). Only the two singleton end
intervals can contribute, giving

    R_{n,1,n} = [x] F(x) (V+b(1−x)^n)²
              = V²U+2Vb(U−n)+b²(U−2n).
    R_{n,1,1} = R_{1,1,n} = CU,     R_{1,1,1}=U³.

Indeed extracting x_i^n at an end gives its fan coefficient V
plus the order-n singleton term b(1−x)^n, since F(0)=1. Similarly
for (1,n,1) only the middle singleton can contribute, giving

    R_{1,n,1}= U²V + b(U−n)².                                  (6)

If U>0, choose levels in order (n,1), v=(1,ε)ᵀ and ρ=vvᵀ.
Take σ=((0,1),(1,−λ/ε)) with λ=C/U² and ε>0. In (5) this gives

    M₆ = R_{n,1,n} − 2λCU + λ²U³ + ε² R_{1,n,1}
       = R_{n,1,n} − C²/U + ε² R_{1,n,1}
       = −n²b²/U + ε² R_{1,n,1}.

Nonnegativity for all ε>0 forces b=0. If U=0, take ρ concentrated
on level 1 and σ flipping 1 and n. Then M₄=0 and by (6)
M₆=n²b. The principal minor M₄M₈−M₆²≥0 forces b=0 without
division. This proves the induction through L.

Now every interval term in (3) is invisible through the coordinate
cutoffs L. Thus R_k=A_k and each is nonnegative by the one-level
four-point test.

## 5. Sufficiency

Under (2), (3)–(4) yield R_{k₁,…,k_m}=∏ A_{k_i}. Write
D=diag(√A_k), B=DσD, Z=DρD. Then

    M_N=tr(Z B^(N−4)).

This holds also for complex Hermitian weights with ρ positive
semidefinite. The spectral theorem expresses these moments as a
finite sum of powers of real eigenvalues, with nonnegative weights
given by the corresponding diagonal entries of Z in the eigenbasis.
Every finite principal Hankel block is therefore positive semidefinite, proving
sufficiency even if some A_k vanish.

Run `python3 verify.py` for independent coefficient checks in
triangular coordinates, including both branches at U=0 and U>0.
