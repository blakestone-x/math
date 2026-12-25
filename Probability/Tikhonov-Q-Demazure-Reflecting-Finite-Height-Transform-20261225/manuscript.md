# Exact finite reflecting-triangle height transform for q-Demazure permutations

Supplementary mathematical candidate, 25 December 2026. Borodin–Gorin [2, Theorem 3.1, equations (31)–(33)] established the stochastic four-point relation for exponentiated six-vertex height in the quadrant with arbitrary boundary data; Section 4 also solves the associated discrete telegraph equation. We do not claim their exact local relation or continuum telegraph limit as new. We apply that local relation in Tikhonov's [1] deterministic reflecting staircase, solve its particular diagonal-boundary equation by antisymmetric extension, and obtain an explicit finite binomial series for the first q-exponential height moment (and the ordinary first moment when q=1). This supplies an alternative short derivation of the reviewed finite critical permuton law [3]. It is not a claim of a full finite height distribution or new fixed-parameter limit. Priority provisional; independent audit required.

## Exact finite theorem

Consider the triangular wire model from [1, §2] with pair vertices (s,y), 1≤y<s≤n. This version allows arbitrary deterministic initial binary bits b_1,…,b_n∈{0,1} on the straight wire labels, not just high-color rainbow thresholds. At a vertex the incoming horizontal/vertical bits h,v are transformed by the independent uniform seed: swap if u≤1−p, comparator (min,max) if 1−p<u≤1−pq, and identity otherwise. Thus for (h,v)=(1,0) a turn has probability 1−pq; for (0,1) it has probability 1−p. Diagonal nodes reflect the horizontal wire to its own vertical segment deterministically. Let A_s=Σ_(i≤s)b_i, and let V_{s,j} be the vertical output bit in column j after row s, with V_{s,s} the reflected horizontal bit at the row's end. Define

    U_{s,y}=A_s−Σ_(j=1)^y V_{s,j},    0≤y≤s≤n.                            (1)

Thus U_{s,0}=A_s, U_{s,s}=0 by conservation of bits on wires 1,…,s. It is a nonnegative integer height. At threshold b_i=1{i≤floor(nx)}, top row height U_{n,y} is the high-color count outside the prefix of length y, as in [3].

For 0<p≤1, 0<q<1, set

    κ = (1−p)(1−pq)/(p²q),
    g(s) = p^−s (q^−A_s−1).

For q=1 use instead κ=(1−p)²/p² and g(s)=p^−s A_s. Define J_d^0g(s)=g(s), J_d g(s)=Σ_(i=0)^(s−1)g(i) and for k≥1 the equivalent

    J_d^k g(s)=Σ_(i=0)^(s−k) binom(s−i−1,k−1) g(i).                       (2)

Empty sums are zero. Then the explicit finite formula is

    W(s,y)=Σ_(k=0)^y κ^k [ binom(y,k) J_d^k g(s)
                                  −binom(s,k) J_d^k g(y) ],               (3)
    E[q^−U_{s,y}−1]=p^s(pq)^y W(s,y)           (q<1),
    E[U_{s,y}]=p^(s+y) W(s,y)                  (q=1).                     (4)

All sums are finite; the formula covers p=1 directly. We do not assert q=0 or p=0 in this expression, where denominators degenerate.

## Proof

At vertex (s,y), U_0=U_{s−1,y−1}; the incoming bits are

    h=U_{s,y−1}−U_0,     v=U_0−U_{s−1,y}.

Indeed conservation gives U_{s,y−1}−U_{s−1,y−1} as the current horizontal bit before the vertex, and the vertical incoming bit is V_{s−1,y}. The outgoing height is U_{s,y}=U_0−v+h', where h' is the horizontal bit after update. If h=v, height equals U_0. If h=1,v=0, height equals U_0+1 at probability pq and U_0 otherwise. If h=0,v=1 it equals U_0−1 at probability p and U_0 otherwise. Given the past (all necessary lower-layer seeds), this gives the exact identity

    E[q^−U_{s,y} | past] =
        pq q^−U_{s,y−1} + p q^−U_{s−1,y}
                   + (1−p−pq) q^−U_0.                                  (5)

For equal bits 1,1 use pq/q+p q+1−p−pq=1; for 0,0 it is immediate. For unequal bits the coefficients reproduce exactly the two probabilities just stated. This is the Borodin–Gorin four-point relation [2, Thm3.1] in the present orientation and sign convention. Its mean-zero residual formulation holds on this triangle because the vertex seed is fresh conditional on the earlier layers. We include the elementary four-case proof to match conventions and do not claim (5) as new.

Taking expectations, subtracting the constant solution 1 and multiplying by p^−s(pq)^−y gives

    W(s,y)−W(s−1,y)−W(s,y−1)+W(s−1,y−1) = κ W(s−1,y−1).                 (6)

The boundary conditions are W(s,0)=g(s) and W(s,s)=0. At q=1 define W=p^−s(pq)^−y E U with q=1; the same recurrence follows by dividing the equation for E[q^−U−1] by log(1/q) and taking q↑1 at fixed n,p. Indeed the finite law is polynomial in q and bounded U≤n, giving the ordinary first moment in that limit. Equivalently when q=1 evaluate conditional E U directly from the h/v cases and obtain the identical linear relation without division. The coefficients and boundary g have the stated finite limits.

Summing (6) over the rectangle y+1≤u≤s,1≤v≤y (all stochastic vertices inside the triangle), using diagonal value zero, gives

    W(s,y)=g(s)−g(y)+κ Σ_(u=y)^(s−1) Σ_(v=0)^(y−1) W(u,v).              (7)

Extend W to the full integer square by W(s,y)=−W(y,s) below the other side. The sum of W over [0,y−1]² is zero by antisymmetry. Thus (7) for s≥y is equivalent to the full-square identity W(s,y)=g(s)−g(y)+κ I_d W(s,y), where

    I_d f(s,y)=Σ_(i=0)^(s−1)Σ_(j=0)^(y−1) f(i,j).

The equation on s<y follows by antisymmetry, and on s=y both sides are zero. This is a nilpotent Volterra operator: I_d^k f(s,y)=0 if k>min(s,y). Iteration yields the unique solution W=Σ κ^k I_d^k[g(s)−g(y)]. Because I_d is the product of the two separate prefix-sum operators, I_d^k[g(s)−g(y)] = binom(y,k) J_d^k g(s)−binom(s,k) J_d^k g(y). Equation (2) itself follows by counting strictly increasing sequences of k summation indices, or iterated hockey-stick identity. This proves (3)–(4) exactly.

## Alternative derivation of the finite critical limit

Let a_n^*=n(1−p_n)→a and η_n^*=n p_n(1−q_n)→η finite, b=a+η, and take b_i=1{i≤x n}. Eventually p_n,q_n>0. Normalize the height transform by

    t_n=n log(1/q_n),    Φ_n(u)=(e^(t_n u)−1)/t_n,   Φ_n(u)=u if t_n=0.

Then t_n→η and for scaled integer height H_n=U/n the same finite recurrence holds for EΦ_n(H_n) with boundary g_n(s)=p_n^−s Φ_n(A_s/n), including q_n=1. Uniformly for s=0,…,n,

    g_n(s)=g̃_x(s/n)+o(1),
    g̃_x(r)=e^(ar) (e^(η min(r,x))−1)/η,

with continuous zero-η interpretation e^(ar)min(r,x). Indeed A_s/n=min(s/n,floor(nx)/n) and all factors are bounded with uniform exponential convergence. Also n²κ_n→ab. For each fixed k, n^−k J_d^k g_n(s) converges uniformly as a function of s/n to J^k g̃_x(s/n), where J is the ordinary integral 0 to s. This follows from uniform Riemann approximation by induction, using continuous g̃_x, or directly from (2). And n^−k binom(s,k) approaches (s/n)^k/k! uniformly. The uniform bound ∥I_d^k∥≤ n^(2k)/(k!)² yields absolute summable domination for κ_n^k I_d^k for all large n because n²κ_n is bounded. Consequently the finite normalized transform converges uniformly over the triangle to

    EΦ_n(H_n(s,y)) → e^(−as−by)
                    Σ_(k≥0) (ab)^k I^k[g̃_x(s)−g̃_x(y)],                 (8)

where s,y on the right are scaled coordinates and I is the continuum double integral. 

The height always belongs to [0,1] after division by n and is a constant minus a normalized sum of wire bits after processing the row-major diagram up to the relevant vertex. Changing one seed changes at most two bits, and all subsequent binary maps are Hamming nonexpansive. As in [3, (7)], the Doob conditional variance sum is O(1/n) uniformly because a vertex seed differs from identity on an interval of length b_n=1−p_n q_n=O(1/n). Thus H_n uniformly concentrates around E H_n (even simultaneously for all n² triangle points and n thresholds), with probability e^(−c_t n) for fixed tolerance t. This is true for the row-major prefix at a given observation and need not identify states at different layer times. Φ_n has uniformly bounded derivatives on [0,1] since t_n bounded, and Φ_n'≥1. In particular EΦ_n(H_n)−Φ_n(E H_n)=O(Var(H_n))=O(1/n) uniformly, by Taylor, with the exact q=1 interpretation. Taking inverse of Φ_n, whose derivative inverse bounded by one, (8) gives the deterministic limit U_x(s,y), uniformly for fixed x. The right side of (8) gives exactly parent (2)–(4) after multiplying by η and adding one. Top-row identity (1) then gives its permuton rectangle formula and previous concentration gives the same a.s. convergence. Thus this is a shorter alternate proof of the already reviewed finite critical LLN, not a second named result.

## Exact checker and priority

Supplementary exact rational checker `Tikhonov-Q-Demazure-Reflecting-Triangle-Exact-Height-Transform-Rational-Checker-20261225.js`, 2,199 UTF-8 bytes, SHA-256 d98fa0c4bc6cf852cf39caedcc3bccfc3b8fd0ffb4b91cf4830f2390a33758a2. It enumerates binary state probabilities by exact BigInt rational arithmetic, for all initial binary inputs n=1,…,6, four rational (p,q) choices including p=1 and q=1, and every intermediate triangle height. Actual replay: 504 models, 10,752 exact equality checks, all passed. This corroborates all coefficients and boundary indices independently of the limiting arguments.

[1] M. Tikhonov, *Random permutations from q-Demazure products*, arXiv:2604.06532v1, April 2026, https://arxiv.org/html/2604.06532v1 . Credited exact colored triangle representation and earlier fixed-p,q limiting theorem.

[2] A. Borodin and V. Gorin, *A stochastic telegraph equation from the six-vertex model*, Annals of Probability 47 (2019), 4137–4194, DOI 10.1214/19-AOP1356, arXiv:1803.09137v3, https://arxiv.org/pdf/1803.09137v3 . Theorem 3.1, Eq.31–33 explicitly proves the stochastic four-point relation and conditional variance for arbitrary boundary data in the quadrant; Theorem 4.7 gives discrete Riemann solution. Their law of large numbers and Gaussian stochastic telegraph fluctuation theorem (Theorem 6.1) concern that quadrant. Our finite triangular expression uses their relation with a particular deterministic reflecting boundary which yields a different antisymmetric solution. The general four-point identity, discrete telegraph solution principle and exponential transform are prior.

[3] *Joint rare-elbow and rare-reduction crossover for q-Demazure pipe dreams: exact kinetic permuton and linear integral solution*, reviewed prior-corrected v3, exact SHA-256 85ba51f589ea24ea21043bcaffb72a5bcc2dd4106e4a130f3f262141a3ab8c82. Its earlier kinetic and sparse-ancestry proof is independent of (3)–(4). The present finite identity and alternate proof are additive, not a new count of its theorem.

Conventional searches for reflecting triangle q-Demazure exact q-moments/telegraph and moving-parameter fluctuations returned the adjacent Borodin–Gorin quadrant theory, fixed-weight Tikhonov, and half-space six-vertex literature (different boundary condition); no matching finite antisymmetric staircase series identified. The parent direct exact-source and internal searches returned zero. Supplemental direct prior gate pending, mathematical priority remains provisional. No external expert acceptance claimed.
