# Finite-level rigidity for the cyclic short-chord form factor

## 1. What is tested

[Cheung and Remmen, arXiv:2505.05553v2](https://arxiv.org/pdf/2505.05553v2)
(CR), after Eq. (130), ask whether higher-level multipositivity
forces the single function in Eq. (124) to vanish.
[Basile, Remmen and Staudt, arXiv:2603.04485v2](https://arxiv.org/pdf/2603.04485v2)
(BRS), §III C, Eqs. (30)–(36), remove the symmetric part in a
large-level analysis and discuss the remaining odd part. We give
a finite-jet implication for the **literal cyclic sum** in CR (124)
and BRS (30), with the **mixed-level** inequalities CR (55)–(63)
as explicit hypotheses. It covers both parities under these assumptions.

Write f for the real function denoted by a tilde and subscript 4,
and g(x)=x(1−x)f(x). Use exactly

    P_N = exp( Σ_{k=1}^N g(u_{k,k+2}) ),                       (1)

indices cyclic modulo N. This counts repeated chords at N=4 and
uses only cyclic short chords for N≥6. We specify the coefficients
and positivity below so that the statement is independent of any
interpretation of a worldsheet model. In particular the proof does
**not** invoke the low-level determinant evaluations in CR (125)–(130);
see the [convention check](conventions.md).

**Theorem.** Let L≥1 be an integer. Take the endpoint Taylor jets
of g through order L, with g(0)=g(1)=0. Under the coefficient and
positivity tests below using levels 0,…,L and multiplicities N≤10,
these jets vanish through order L at **both** endpoints. In fact:

* The test at level 1 uses only levels 0 and 1 and N≤10.
* For each n≥2, if the two jets through order n−1 are zero, the
  tests at just the two **positive** levels 1 and n and N=4,5,6
  force order n to vanish at both ends.

Thus if f is continuous at both endpoints and f(0)=f(1)=0
(or both are genuine formal constant jet terms), the higher-jet
implication alone suffices; it uses no level zero. If all levels
pass and f is real analytic on a neighborhood of [0,1], then
f vanishes identically there on its connected component containing
the interval. Indeed multiplication by x(1−x) shifts the vanishing
order by one at either endpoint, then analytic continuation applies.
Finite jets can equally be treated formally. The jet argument does
not rule out smooth functions flat at the endpoints, and says
nothing about other independent higher-point form factors.

## 2. Coefficient model and source mapping

Let m=N−3, variables x₁,…,x_m, and x₀=x_{m+1}=0. Define

    W_i = x_i (1−x_{i−1})(1−x_{i+1})
             / ((1−x_{i−1}x_i)(1−x_i x_{i+1})),   1≤i≤m,
    P_N = exp( g(x₁)+g(x_m)+g(1−x₁⋯x_m)+Σ_i g(1−W_i) ),
    R_{k₁,…,k_m} = [x₁^k₁ ⋯ x_m^k_m] P_N ∏_{i=1}^m (1−x_i)^(−1).   (2)

These formulas define the algebraic tests. Reversing the list of
indices preserves R. Truncating each variable at degree L suffices
for every coefficient used: W_i is divisible by x_i and all other
arguments approach their indicated endpoint by a monomial.

To derive (2) from CR (99)–(100), fix real ordered punctures
z₁=0, z_{N−1}=1, z_N=∞, and set x_i=z_{i+1}/z_{i+2}.
The fan cross ratios u_{1,i+2} equal x_i. In the cyclic list
of (1), the terms k=1,N−1,N give x₁,x_m,1−x₁⋯x_m.
For k=i+1, the cross ratio is

    (1−x_{i−1}x_i x_{i+1})(1−x_i)
      / ((1−x_{i−1}x_i)(1−x_i x_{i+1})) = 1−W_i,

by direct substitution, including both ends. The ordered
gauge-fixed measure is

    dz₂⋯dz_{N−2} / (z₂ ∏_{i=1}^m (z_{i+2}−z_{i+1}))
       = ∏_{i=1}^m dx_i/(x_i(1−x_i)).

Indeed the Jacobian is ∏ z_{i+2} and z₂=∏ x_i; the normalization
is the one with undeformed forward residues equal to one. At zero
transfers all nonfan exponents are zero. The remaining factors are
∏ x_i^(−s_i); extracting the coefficients of ∏(k_i−s_i)^(−1)
at the fan poles gives exactly (2) by local Mellin expansion.
Equivalently take the local Taylor residue prescription at the
simultaneous fan corner. No claim about other integration regions,
regular terms or a full S-matrix is needed for the theorem.

## 3. Mixed-level positivity hypothesis

For real v and real symmetric σ on the two selected levels define

    M_N = Σ_{k₁,…,k_m} R_{k₁,…,k_m} v_{k₁} v_{k_m}
                       σ_{k₁k₂} ⋯ σ_{k_{m−1}k_m}.                (3)

For m=1 the product is empty, so M₄=Σ R_k v_k². Require

    ( M_{4+i+j} )_{0≤i,j≤3}  positive semidefinite              (4)

on the levels 0,1 and only its leading 2×2 block on each pair
1,n with 2≤n≤L. Only particular weights below are needed.
This is the rank-one specialization ρ=vvᵀ of CR (55), (59),
(60), (63) at zero transfer, with no derivatives. Such ρ is
positive semidefinite; a positive normalization of ρ would scale
the entire matrix harmlessly. The σ in CR (56) is Hermitian,
**not** required to be positive semidefinite. Our matrices are real
symmetric and extended by zero outside the selected levels. These
are the mixed-level tests discussed after CR (69), not just
same-level soft tests. We assume the inequalities; we do not
independently derive their physical kinematics or unitarity.

## 4. The higher-jet step

Suppose n≥2 and, modulo higher orders,

    g(x)=a x^n + O(x^(n+1)),     g(1−x)=b x^n + O(x^(n+1)).

Put j=1, so j<n. In (2) a variable with exponent below n
cannot supply its own exponent term g(1−W_i), but may enter
that of a neighbor. For the list (n,j,n) only the first and
last sites can supply terms: the global product term vanishes
because j<n. At site 1 the factor from the exponential, truncated
at degree n in x₁, is

    1 + x₁^n (a+b(1−x₂)^n),

since denominators of W₁ affect only higher x₁ degrees. The
other endpoint works the same way. Thus, putting c=1+a+(1−n)b,

    R_{n,j}=R_{n,j,j}=c,
    R_{n,j,n}=[x] (1+a+b(1−x)^n)²/(1−x)
             =(1+a)²+2(1+a)(1−n)b+(1−2n)b²
             =c²−n²b².                                        (5)

Here [x] means coefficient of x¹. The all-j residues at N=4,5,6
are one. At N=4, R_n=1+2a+2b because of the repeated terms.
For R_{j,n,j}, only b(1−x₁)^n(1−x₃)^n can contribute in
addition to the base term, so R_{j,n,j}=1+b(1−n)².

In the level order (n,j), for any ε>0 take

    v=(1,ε)ᵀ,       σ = ((0,1),(1,−c/ε)).

Expanding (3) gives

    M₄=1+2a+2b+ε²,    M₅=ε c,
    M₆=R_{n,j,n}−2c R_{n,j,j}+c² R_{j,j,j}+ε² R_{j,n,j}
       =−n² b² + ε² R_{j,n,j}.                                 (6)

Each choice of ε uses finite weights. Nonnegativity of M₆ for
arbitrarily small positive ε forces b=0. With b=0 we have
M₆=ε², c=1+a and

    M₄ M₆−M₅² = ε²(ε²−a²).

Thus a=0 by letting ε decrease to zero after division by ε². This proves the second assertion of the theorem
without any use of the first.

## 5. Base case from a Hankel block

Now n=1, a=g'(0), b=−g'(1). In level order (0,1) take

    v=(1,0)ᵀ,      σ=((0,1),(1,T)),      T>0.

For N≥6 the endpoints in (3) have level zero and the first and
last transitions must be off-diagonal. Thus M_N has degree at
most N−6 in T, with coefficient of T^(N−6) equal to

    w_{N−5}=R_{0,1,…,1,0}

where N−5 interior indices are one. Indeed this is the unique
path taking the level-1 diagonal at every interior transition.
Take the principal block of (4) indexed by 1,2,3. Congruence by
diag(1,T^(−1),T^(−2)) gives entries T^(−i−j) M_{6+i+j} for
0≤i,j≤2. As T→∞ this converges to the positive semidefinite
matrix (w_{1+i+j})_{0≤i,j≤2}.

To compute w_l set the two end variables to zero in (2).
The global term and both a terms disappear. Rename the l
interior variables y_i with y₀=y_{l+1}=0. Modulo y_i²=0 the
form factor is

    ∏_{i=1}^l (1+b y_i(1−y_{i−1})(1−y_{i+1})).

Choose the b term on a subset of sites. Each selected site has its
variable already supplied, while at an unselected site with k
selected neighbors the required coefficient is
[y](1−y)^(k−1)=1−k, including the factor in (2). Thus a nonempty
contributing subset must include both ends and can omit only
isolated interior sites, gaining −1 for each omission. The empty
subset contributes one. Writing w_l=1+p_l, this gives

    p₁=b,    p₂=b²,    p_l=b(p_{l−1}−p_{l−2})   (l≥3),

according as the penultimate site is selected or omitted. Direct
expansion gives

    det (w_{1+i+j})_{0≤i,j≤1}=b−3b²,
    det (w_{1+i+j})_{0≤i,j≤2}=−b³.

Nonnegativity of the first requires 0≤b≤1/3; the second
requires b≤0. Hence b=0.

Finally use the weights of §4 with (n,j)=(1,0), c=1+a.
Since b=0, the truncated form factor for N=5,6 is just
(1+a x₁)(1+a x_m). Thus R_{1,0}=R_{1,0,0}=1+a,
R_{1,0,1}=(1+a)², R_{0,1,0}=1 and R₁=1+2a.
The same determinant ε²(ε²−a²) forces a=0 as ε decreases to zero. This completes the
base and the induction.

The result is an implication of the stated coefficient and positivity
assumptions, not a classification of all physical satellite
constructions or a claim about string theory as a whole.
Run `python3 verify.py` for exact checks.
