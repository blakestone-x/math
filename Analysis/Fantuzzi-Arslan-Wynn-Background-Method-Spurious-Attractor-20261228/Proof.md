# A strictly attracting spurious background-method computation despite everywhere simple spectrum

Independent internal mathematical and source audits passed; external priority provisional. Explicit finite-dimensional constant-field instance of the precise abstract background-method equations, with bounded actual dynamics, finite feasible SDP, and hyperbolically stable spurious stationary point of the full timestepping system at the conjectured rank parameter. Not a counterexample for any particular Navier–Stokes, Rayleigh–Bénard, Couette or porous-media flow; no physical-device claim.

## 1. Source and exact scope

Giovanni Fantuzzi, Ali Arslan, Andrew Wynn, *The background method: Theory and computations*, Phil. Trans. R. Soc. A DOI10.1098/rsta.2021.0038, latest arXiv2107.11206v2 Oct23 2021 https://arxiv.org/abs/2107.11206 and https://arxiv.org/pdf/2107.11206. Source §2 Eq2.1 and A1–A4 physical pp4–5 allow a linear U within Hilbert V embedded in L², pressure space P, bounded bilinear/trilinear forms, existence of linear subspaces M of symmetric balance matrices with b(Λu,u,u)=0 and M0⊆M annihilating pressure term. Eq2.5 p6 allows arbitrary bounded bilinear observable Φ not necessarily symmetric or positive. Eq3.6 p9 defines q=b(v,u,u)−a(Λu,u)−Φ(u,u), l=(a(v,u)−<f,Λu>)/2. Eq3.10 spectral problem has operator twice symmetric matrix Q. Source Eq4.7 and 4.9 pp19–20 gives simultaneous steepest descent in v,Λ, ascent in u_r with extra rho critical fields (r=1,...,rho). Eq4.10 exact projected version. Remark5 p20 says rho must ensure only stationary attractors are legitimate saddle points; credits fixed-Λ specific-flow proofs in [35]. Section4.3 physical p22 explicitly conjectures taking rho equal to maximum possible multiplicity of the eigenvalue problem (3.10) suffices to optimize background fields correctly, based on principal eigenvalue multiplicity discussion. Our example has *every* eigenvalue simple for all background fields and rho=1, yet an attracting equilibrium at which Q is indefinite, violating source spectral constraint.

The original source already cites Burer–Monteiro factorization, Boumal–Voroninski–Bandeira CPAM73(2020)581–608 DOI10.1002/cpa.21830 deterministic generic guarantees; Waldspurger–Waters SIAM J Optim30(2020)2577–2602 DOI10.1137/19M1255318 low-rank spurious generic SDP limitation, and Pataki 1998 rank bounds. We explicitly credit this general prior, as source itself does. Distinct contribution is an actual instance of the source abstract A,B,C,Φ and exact simultaneous gradient timestepping, not arbitrary SDP or a generic rank-constrained minimization counterexample. No claim on all algorithms, all rank choices, or specific fluid mechanics. Fixed balance parameter Λ=0 is allowed by the literal A3/A4 linear spaces; source general assertion includes fixed parameters (Remark5 notes prior special cases). Actual evolution globally bounded for all initial data, so auxiliary-function premise nonvacuous. Full constant-field space and Galerkin basis coincide: no approximation mismatch.

Current primary exact source and conventional targeted searches on source title, timestepping conjecture, principal multiplicity and spurious stationary solutions found source, prior specific-flow convergence and general Burer–Monteiro counterexamples, no exact abstract construction. Indexed specialty searches WRS/LTS/AIProofWatch/Hexagon/certXiv/aiXiv exact source ID/title no matching proof in pass; full direct registry completeness not established. Live repo exact query 2107.11206 zero before work. Priority provisional, no external acceptance.

## 2. Underlying legitimate abstract dynamical system

Use any domain Ω of volume1, V=U the constant vector functions Ω→R^9 with Euclidean Hilbert inner product, P={0}, C=0. All linear algebra acts pointwise via order-zero operators. The actual state is u=(q,p) with q∈R^5 and p∈R^4; p here denotes four state coordinates, not pressure (pressure absent). Background v=(v_q,v_p)∈same R^9. Full discrete basis U_h=V_h=R^9 of constants, standard orthonormal mass matrices.

We define A,B,f,Φ explicitly below. All bounded multilinear forms as required by A1–A4, with a(v,u)=v^T A u, b(v,u,w)=v^T B(u,w), c≡0. Take M=span{diag(I_5,0_4)}, nonzero: B has output only in four p coordinates, so b(Λu,u,u)=0 for all u and Λ∈M. Take M0={0} as the allowed subspace in A4; pressure absent, A4 satisfied. Equivalently fixed balance parameter Λ=0, included in the source. No variable lambda in (4.9b), because its basis empty. We do not claim stability when other balance variables are instead added.

### 2a. Exact base matrix and directions

On q's first three coordinates let

    H3 = [[1, -1, 0],
          [-1, 2/5, 3/5],
          [0, 3/5, -3/5]].

Its orthonormal eigenvectors, extended by zeros in other coordinates, are

    e_-=(1,2,-3)/sqrt14, eigenvalue -1;
    e_0=(1,1,1)/sqrt3,  eigenvalue 0;
    e_+=(5,-4,-1)/sqrt42, eigenvalue 9/5.

Check direct multiplication and orthogonality. Denote standard q coordinates4,5 by e4,e5, and p coordinates p1,...,p4. Define the base nine-dimensional symmetric tridiagonal matrix

    Q_* = H3 ⊕ diag(2,3,4,5,6,7),

in order q1,q2,q3,q4,q5,p1,p2,p3,p4. Eigenbasis above followed by standard coordinates. It has one negative eigenvalue, simple zero and positive remainder, all distinct.

Define diagonal matrices D_i (9×9). D2=D4=0. D3=diag(I5,0_4). D1 is supported in the first three diagonal positions, with its diagonal vector there exactly 2sqrt3(e_-+e_+), viewed in physical first3 coordinates. Thus

    2 D1 e_0 = 4(e_-+e_+),    2 D3 e_0=2e_0.

All other D_i entries zero. Norm ||D1||≤2sqrt6<5, ||D3||=1.

### 2b. Actual dissipative dynamics, not the optimization dynamics

Set gamma=delta=1/10. Define A block form

    A = [[-gamma I5, 0],
         [F,        -delta I4]],

where rows of F (q-coordinate functionals) are respectively

    0,
    4(e_-+e_+)^T,
    2 e4^T,
    2(e_0+e5)^T.

Define symmetric bilinear B(u,w) with zero q-output and four p-output coordinates u^T D_i w (i=1,2,3,4). Name Q0 a small perturb of Q_* specified in §5; choose its unit null vector w_* near e_0. Set external force f=-B(w_*,w_*), thus f_q=0 and p force f_i=−w_*^T D_i w_*. Set observable Φ(u,w)=−u^T Q0 w, a bounded symmetric bilinear form allowed by source Eq2.5.

The actual dynamical equation (2.1) is u'=A u+B(u,u)+f. Its q equation is q'=-gamma q with q(t)=e^(−gamma t)q(0). Its p equation is p'=Fq−delta p + (q^T D_i^{(q)} q)_i+f_p, a stable first-order forced system with bounded, exponentially decaying q terms plus constant. Hence every initial condition gives a unique global bounded solution and p(t)→f_p/delta, q(t)→0. Thus Φ's actual infinite-time mean is finite and independent of initial state. This excludes spurious underlying flow blowup and ensures bounded auxiliary functions on every trajectory.

By exact source Eq3.6 at Λ=0, q(v;u,u)=u^T Q(v)u, 2l(v;u)=v^T A u, with

    Q(v) = Q0 + sum_{i=1}^4 v_{p_i} D_i
          = Q0 + v_{p1}D1 + v_{p3}D3.

No q-background component changes Q; all nine v variables remain free in timestepping.

## 3. Source optimization ODE and spurious equilibrium

For rho=1 choose u0,u1∈R9. Source Eq4.7 gives the precise Lagrangian

    L(v,u0,u1)=−v^T f−v^T A u0−u0^T Q(v)u0−u1^T Q(v)u1.

Here no pressure term or λ variables. Simultaneous descent in v and ascent in u0,u1, as in source Eq4.9 and identical Eq4.10 with unit mass, is

    v'  = f+A u0+B(u0,u0)+B(u1,u1),
    u0' = −A^T v−2 Q(v)u0,
    u1' = −2 Q(v)u1.                                    (3.1)

The factor2 is exact: q=u^T Q u, source F(v) =2Q symmetric, and 2l derivative is A^Tv. At v=0,u0=0,u1=w_* where Q0w_*=0, forcing chosen above ensures all three derivatives vanish. It is an equilibrium with nonzero critical field. Q0 has a negative eigenvalue, hence source (3.9) spectral condition violated; in original unaugmented min-sup (3.8b) the supremum over u is infinite at v=0 by that eigenvector. Thus no valid upper-bound saddle at this v.

The SDP itself is feasible with finite objective: v_{p1}=0, v_{p3} large positive, other v entries zero. Q(v)=Q0+v_{p3} D3 has fixed p-block positive definite (small perturb of diag4,5,6,7), and q-block shifted by scalar identity. The block Schur complement shows Q(v) positive definite for sufficiently large v_{p3}. For that v sup original quadratic L finite, attainable by solving strictly concave quadratic. Its optimized inf is bounded below by the actual finite trajectory average via the source auxiliary function criterion (actual trajectories bounded). Thus this is not a case of fundamentally infeasible optimization. Claim is no valid saddle at the attracting point, not that some finite spurious value matches a true upper bound.

## 4. Exact Hurwitz certificate for base equilibrium

First take Q0=Q_* and w_*=e_0 (temporary base, spectrum may be repeated for some v; repaired in §5). For perturbations v,x0,x1, set Y=(x0,x1). Linearization J_* of (3.1) has skew coupling and damping:

    v' = C Y,
    Y' = −C^T v−D Y,
    D = diag(2Q_*,2Q_*).

The row map C is A on x0 plus output p_i 2(D_i e_0)^T x1 (zero q rows from B). We use the orthonormal eigenbasis of Q_* in both u variables, and e_-,e_0,e_+,e4,e5 for q part of v. In that basis full 27-dimensional linearization splits into four independent subsystems plus six damped modes. Denote a generic subsystem x'=C_s y, y'=−C_s^T x−D_s y.

### Group I (4 dimensions)
x=v_p1; y=(u1 e_-,u1 e_+,u0 p1).
    C_I=[4,4,−delta], D_I=diag(−2,18/5,8).
Characteristic polynomial
    p_I(z)=z(z−2)(z+18/5)(z+8)
       +16(z+18/5)(z+8)+16(z−2)(z+8)
       +delta²(z−2)(z+18/5).
At delta=1/10 its descending coefficients are
    [1, 48/5, 3761/100, 28002/125, 25591/125].
Exact Routh first column
    [1, 48/5, 571/40, 6162198/71375, 25591/125].
All strictly positive, hence Hurwitz.

### Group II (6 dimensions)
x=(v_p2,v_q−,v_q+); y=(u0 e_-,u0 e_+,u0 p2).
    C_II=[[4,4,−delta],[-gamma,0,0],[0,−gamma,0]],
    D_II=diag(−2,18/5,10).
For square C the characteristic polynomial is det(z²I+zD+C^TC) by eliminating x for z≠0 and polynomial continuation. Write A_z=z²−2z+16+gamma², B_z=z²+(18/5)z+16+gamma², E_z=z²+10z+delta². Then
    p_II(z)=(A_z B_z−256)E_z−16 delta²(A_z+B_z−32).
At gamma=delta=1/10 descending coefficients:
    [1,58/5,4083/100,34229/125,2564083/10000,80029/25000,1/1000000].
Exact Routh first column:
    [1,58/5,49949/2900,126533568/1248725,
     5053201369487/19770870000,
     404402517232384/126330034237175,1/1000000].
All positive. Reproduce either by rational table below or direct determinant and Routh–Hurwitz.

### Group III (5 dimensions)
x=(v_p3,v_q4); y=(u1 e_0,u0 e4,u0 p3).
    C_III=[[2,2,−delta],[0,−gamma,0]],
    D_III=diag(0,4,12).

### Group IV (6 dimensions)
x=(v_p4,v_q0,v_q5); y=(u0 e_0,u0 e5,u0 p4).
    C_IV=[[2,2,−delta],[-gamma,0,0],[0,−gamma,0]],
    D_IV=diag(0,6,14).

Both groups III and IV have D≥0, C full row rank, and C e_1≠0 where e_1 spans ker D. Energy identity for eigenvectors gives Re z(||x||²+||y||²)=−y*D y ≤0, so any eigenvalue with Re z≥0 must be imaginary and y∈ker D. For z=0, C y=0 forces y=0 then C^T x=0 forces x=0, not an eigenvector. For z=iω nonzero, equations imply C^T C y=ω² y, but e_1 is not eigenvector because offdiagonal (1,2) of C^TC is 4. If y=0, z x=0 also impossible. Thus no Re z≥0, groups Hurwitz. This uses full row rank (group III gamma>0, group IV gamma,delta>0) and works exactly, not a numerical damping heuristic.

Remaining six modes are u1 e4,e5 and u1 p1,p2,p3,p4, with eigenvalues −4,−6,−8,−10,−12,−14 respectively, because D_i e0 has no component there. The dimensions sum 4+6+5+6+6=27, every variable included, no discarded background q directions. Thus full J_* strictly Hurwitz.

### Routh table reproduction

For monic descending polynomial coefficients c0,...,cn, form rows R0=(c0,c2,c4,...), R1=(c1,c3,c5,...) padded zeros. For i≥2 use
    R_i[j] = (R_(i−1)[0] R_(i−2)[j+1]−R_(i−2)[0] R_(i−1)[j+1])/R_(i−1)[0].
For out-of-range j+1 use0. This exactly generates the first columns above with integer fractions; all pivots nonzero. No floating-point spectral estimate.

## 5. Make the spectrum simple everywhere without losing attraction

At the base Q_* some fixed off-diagonal links vanish (between q3 and q4 and onward), hence repeated eigenvalues for some background fields possible. We repair globally by fixed arbitrarily small nonzero Jacobi links. Let H be the symmetric tridiagonal 9×9 matrix with unit entry on each missing nearest-neighbor link of Q_* (links 3–4 through 8–9) and zero otherwise, including diagonal. Then ||H||≤2 by row sums. For small τ>0 choose the unique eigenvalue μ(τ) near0 of Q_*+τH (the second smallest), and its normalized eigenvector w_* with positive inner product with e0. Define

    Q0=Q_*+τ H−μ(τ) I.

This is an irreducible real symmetric tridiagonal matrix: original first two offdiagonals −1,3/5 nonzero, all remaining τ>0. Its zero eigenvalue simple, with w_*, one negative eigenvalue remains using Weyl bound and base gap. For *every* real background v, Q(v)=Q0+v_p1 D1+v_p3 D3 changes only diagonal entries. All matrices are irreducible real symmetric tridiagonal, hence all eigenvalues simple: a fixed eigenvalue and first coordinate determine eigenvector recursively from first through last row using nonzero offdiagonal; first coordinate cannot vanish for nonzero eigenvector. Symmetry gives geometric=algebraic multiplicity1. Therefore maximum possible multiplicity of source Eq3.10 (Q scaled by2) is exactly1, even if interpreted over all eigenvalues, not only principal. This is global over unbounded v, not just local.

We now specify a constructive exact small τ rule rather than rely on unchecked numerical perturbation. Let P_* be the unique symmetric positive definite solution of
    J_*^T P_*+P_* J_* = −I.
Existence by convergent integral ∫_0∞ e^(tJ_*^T)e^(tJ_*)dt because J_* Hurwitz, positive definite and unique by differentiating along stable semigroup. It is computable exactly by solving finite linear equations over real algebraic entries (J_* specified above). Put N=ceil(tr P_*)+1 (exact algebraic comparison) and choose
    τ=1/(1000 N)>0.
This is a completely specified rational rule, τ≤1/1000, no unknown stability margin.

Weyl ||τH||≤2τ gives |μ|≤2τ and ||Q0−Q_*||≤4τ. The distance from zero to all other base eigenvalues is1. From Q_* w_*=(μI−τH)w_*, its projection perpendicular to e0 has norm ≤4τ since Q_* invertible there with inverse norm1. Choosing orientation as above gives ||w_*−e0||≤sqrt2·4τ≤6τ. These estimates also show negative eigenvalue remains (base −1 plus perturb ≤4τ), p-block positive (base diag≥4, perturb ≤4τ), and zero unique.

At perturbed equilibrium J_τ differs from J_* only via Q0 damping and B coupling evaluated at w_* rather than e0 (forcing alters equilibrium but not Jacobian). D difference ≤8τ. Coupling difference has only p1,p3 rows in u1 block, Frobenius norm ≤2 sqrt(||D1||²+||D3||²)||w_*−e0||≤2sqrt26·6τ<72τ. Corresponding skew block operator norm is exactly the norm of coupling difference; triangle yields ||J_τ−J_*||≤100τ safely. Hence

    J_τ^T P_*+P_* J_τ
      =−I + (J_τ−J_*)^T P_*+P_*(J_τ−J_*)
      ≤−[1−200τ tr P_*]I ≤−(4/5)I.

Thus J_τ strictly Hurwitz by positive definite Lyapunov criterion, with exact rational τ choice. Same explicit model §2 with f=−B(w_*,w_*), Φ=−Q0 now fixed. This is constructive real-algebraic data, all operations finite and exact, no external floating point certificate needed.

The vector field (3.1) polynomial. A Hurwitz linearization at equilibrium implies local exponential asymptotic stability: with deviation ξ and quadratic Lyapunov ξ^T P_* ξ, nonlinear residual O(||ξ||²), derivative ≤−c||ξ||² on sufficiently small ball, yields attraction with open basin. In particular the basin is not confined to initial zero critical fields, nor to u0=0; arbitrarily generic nearby nonzero initialization converges. Discrete explicit Euler for small positive step h has linearization I+h J_τ, spectral radius<1 since every Re eigenvalue<0 and finite spectrum; C¹ map then locally attracting (equivalently Lyapunov difference h times negative definite plus O(h²)). Thus actual standard timestepping can converge to spurious equilibrium, not just stationary equations or unfortunate exactly invariant initialization. No claim every integration method or every step size fails.

## 6. Conclusion and scope

Source conjecture chooses rho=1 because all eigenvalues of its spectral problem are simple everywhere. Our full abstract model, and exact Galerkin discretization of that same finite constant-field space, have a locally exponentially attracting equilibrium at rho=1 with negative spectral eigenvalue and no valid upper-bound saddle there, while feasible positive-definite background exists and actual underlying dynamics globally bounded. Thus the claimed sufficient multiplicity criterion fails at the stated general abstraction, even for fixed balance parameter and exact simple Jacobi family. A posteriori spectral check advocated by source detects this failure; it is not a critique of certification via solving spectral constraint. Specific Navier–Stokes or other PDE subclasses may still satisfy stronger structural hypotheses (e.g. particular energy conservation or balance constraints), not addressed. We choose M0={0} explicitly as permitted subset; no variable balance claim in this example, no implication for nonzero prescribed balance or arbitrary fixed-Λ structure. Source partial fixed-Λ convergence for specific fluids remains credited. No new generic SDP limitation claim (prior Waldspurger–Waters), no physical inference, no external review or publication.