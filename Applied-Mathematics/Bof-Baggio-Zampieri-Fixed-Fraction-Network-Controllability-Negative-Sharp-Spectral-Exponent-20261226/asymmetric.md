# Asymmetric weighted random walks: fixed-fraction control obstruction without reversibility

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `83b5a274ed7e8bb1ee9991fb44af4af19aede18ae5f49f1f55e1adcf5ea02c58`. 


Internally audited companion to exact parent 15658 bytes SHA6abdd57ff7730432df2621c6c09a1c780c3e04e6853d05e7e7e010ed43a580a5. Same program and source, no new named-result count. Independent internal mathematical audits passed.

## Source

Bof–Baggio–Zampieri arXiv:1509.04154v2, https://arxiv.org/pdf/1509.04154, Remark5 (printed p7) explicitly notes that symmetry of C was necessary for their analysis of Examples1–2, and asks how crucial it is; numerical asymmetric weights support practical difficulty but no mathematical estimate was provided. Their Example2 takes undirected E-R graph p=c log n/n, fixed c>1, and assigned positive weights in [a,b] independently over each edge; Remark5 allows nonsymmetric weights. Figure3 uses C≠C^T, α=1/2, p=4 log n/n. Their SectionVI p8 fixed-proportion question is as in the parent. We resolve the E-R nonsymmetric case in the same discrete-time column-stochastic lazy normalization, not the BA nonsymmetric case. The exact mechanism is quotient by the stationary constant eigenvector of the adjoint, retaining a small nonnormal remainder in operator norm. Prior Krylov-rank technique and Bandeira–van Handel matrix norm bounds credited in parent. Direct same-author followup and conventional prior search as in parent; no exact asymmetric fixed-fraction estimate located, priority provisional.

## 1. Deterministic nonnormal quotient theorem

Let A be any real n×n column-stochastic matrix (nonnegative, column sums1); define u=1/√n and P=uu^T. The adjoint fixes u: A^T u=u. Write in the orthogonal decomposition Ru⊕u⊥
    A^T = [1  h^T ; 0  R],
where h∈u⊥ is the off-diagonal functional vector and R=(I−P)A^T|_{u⊥}. Suppose ||R||_2≤ε≤1/2. Let α∈[0,1) fixed, A_α=αI+(1−α)A, and B_K standard actuator matrix for |K|=m<n. Set r=floor((n−2)/m). Then uniformly every set K and finite horizon T,
    λ_min W_{K,T}(A_α) ≤ (1+4||h||²) C_{α,r} ε^{2r},             (1)
where C_{α,r} is the same constant in parent theorem:
     C_{α,r}=(1−α)^{2r} ∑_{k≥0} binom(k+r,r)^2 [(1+α)/2]^{2k}.
In particular if ||A||_2=O(1), ||R||→0, and m/n→a∈(0,1), then Λ(A_α,m)→0, no reversibility or normality required. The same claim works for general real A with A^T u=u for a unit vector u and with B_K standard, not necessarily column-stochastic.

Proof: since ||R||≤1/2, I−R invertible. Define the linear lifting map L:u⊥→R^n by
    Lz = z − u h^T (I−R)^{-1} z.
Then ||Lz||²=||z||²+|h^T(I−R)^{-1}z|², hence
    ||z||≤||Lz||≤√(1+4||h||²)||z||.
It intertwines: A^T Lz=L Rz. Indeed the coefficient of u on the left is h^T z−h^T(I−R)^{-1}z = −h^T(I−R)^{-1}Rz (R commutes with resolvent), exactly LRz. Consequently
    (A_α^T)^t Lz = L [αI+(1−α)R]^t z.
Choose unit z∈u⊥ that annihilates B_K^T L R^j z for j=0,…,r−1 (≤rm≤n−2 linear equations in dimension n−1). Use x=Lz as test vector. For t<r the observation vanishes. For t≥r, ordinary binomial expansion in R (no self-adjointness required) gives
    ||B_K^T (A_α^T)^t x||
      ≤ ||L|| binom(t,r)[(1−α)ε]^r [α+(1−α)ε]^{t−r}.
This uses ||B_K^T||≤1 and exactly parent inequality by marking r selected factors. Sum squares in Gramian Rayleigh numerator and divide by ||x||²≥1 to obtain (1). ε=0 and r≥1 directly means all observations vanish, exact singularity. r=0 still gives a finite bound by a test direction transverse to constant mode. All choices K can depend on A. No stationary-vector regularity assumption or condition-number of eigenbasis involved.

## 2. Exact random asymmetric weights on undirected E-R support

Fix c>1, p≥c log n/n, a_0>0,b_0≥a_0. Independently for each unordered vertex pair {i,j}, include undirected edge with probability p. On present edge choose C_ij,C_ji∈[a_0,b_0] from a common fixed weight law (they may be independent conditional on edge, as in the intended source asymmetric variant; we allow arbitrary dependence within the pair with common marginal). Distinct unordered pairs independent. Absent edge weights both zero, no loops. Let D=diag(d_j), d_j=∑_i C_ij, and A=C D^{-1}. This is the source column normalization. Conditional on connected support, all degrees positive; A irreducible and its lazy version primitive. The graph is connected whp by standard ER threshold. Then
      ||(I−P) A^T (I−P)|| ≤ C /√(np) whp,
      ||A|| ≤ C whp.                                           (2)
Constants may depend on c,a_0,b_0, not n or p. The second condition controls h in (1).

Proof: as in parent Chernoff bounds for counts give deg_min≥c_1 np, deg_max≤c_2 np whp for c>1 (choose lower fraction with c times lower-tail rate >1, upper fraction similarly). Both row and column weighted sums lie in [a_0 deg_i,b_0 deg_i] for associated vertex. In particular d_min≥a_0 deg_min; column stochastic norm ||A||_1=1 and max row sum ||A||_∞≤ b_0 deg_max/(a_0 deg_min). Thus ||A||_2≤√(||A||_1||A||_∞)≤C whp. 

Write μ=E W and X=C−μp(J−I). Split X=X_++X_- into strict upper- and strict lower-triangular parts. Entries within either of these triangular matrices are independent because unordered pairs are independent; each is centered, bounded in magnitude by b_0, variance≤b_0²p. The two triangular matrices need not be independent of each other, and we do not assume that. For either Y=X_+ or X_-, apply direct Bandeira–van Handel arXiv1408.6185 Cor3.12/Remark3.13 to its symmetric dilation
       M(Y)=[0 Y; Y^T 0].
Independent centered bounded variables on/above its diagonal consist of entries of Y and deterministic zeros; row variance sum≤n b_0²p, uniform bound b_0. Its spectral norm equals ||Y||. Hence with probability tending to one simultaneously ||X_+||,||X_-||≤C√(np), by choosing t proportional b_0√log n in the tail bound. Triangle gives ||X||≤C√(np), without requiring independence between the two parts.

Now A^T=D^{-1} C^T = μp D^{-1} J + D^{-1}(X^T−μpI). The rank-one term has right factor 1^T and therefore vanishes on u⊥. Consequently
    ||(I−P)A^T(I−P)|| ≤ ||D^{-1}|| (||X||+μp)
                     ≤ C (np)^{-1/2}
on the whp degree and matrix events. This is exactly (2). In contrast to a reversible PF reduction it does not require spectral or singular vector estimates for the stationary distribution. Direct quotient norm is sufficient.

For every deterministic m=m_n with m/n→a∈(0,1), the same exact source controller metric thus obeys
      Λ(A_α,m) = O((np)^−r_n) whp, 
      r_n=floor((n−2)/m_n),                                     (3)
with α fixed. Because r_n bounded and eventually≥1, Λ→0. When p=c log n/n this is at least inverse logarithmic, stronger when r_n≥2. Conditional on connected support the same assertion holds because connectivity probability tends to one. This is uniform all K,T including optimal actuator choices based on graph and weights. Worst-case control energy diverges accordingly. No lower bound for the random Gramian asserted. The sharpness over positive reversible systems from the parent remains a fortiori a universal exponent obstruction for this nonnormal extension. 

In particular source Figure3's independent asymmetric uniform weights and fixed laziness regime is rigorously covered, now for every fixed actuator proportion <1 rather than only simulations or sublinear actuator counts. No claim about BA asymmetric graphs, no claim all asymmetry harmless, no experimental verification or physical deployment.
