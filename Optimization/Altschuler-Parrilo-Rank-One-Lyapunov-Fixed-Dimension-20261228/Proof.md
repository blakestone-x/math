# Fixed ambient dimension removes the rank-one i.i.d. Lyapunov design hardness barrier

Independent internal mathematical and source audits passed; external priority provisional. Abstract finite-matrix optimization only.

## Source and precise novelty scope

J. Altschuler and P. Parrilo, Lyapunov Exponent of Rank-One Matrices: Ergodic Formula and Inapproximability of the Optimal Distribution, SIAM J. Control Optim. 58 (2020), DOI 10.1137/19M1264072, https://arxiv.org/abs/1905.07531, direct latest v1 PDF https://arxiv.org/pdf/1905.07531. Theorem 2.1 gives the quadratic form for the i.i.d. rank-one design problem, Theorem 4.1 shows the exact stabilization decision is NP-hard even for symmetric rank-one matrices when the ambient dimension varies, Theorem 4.4 establishes inapproximability in that setting, and §4.2 Theorem 4.5 gives a PTAS under a well-conditioned normalized symmetric hypothesis. In particular the source explicitly states runtime need not be polynomial in accuracy or overlap conditioning. Here we prove a dimension-dependent bound on the exact support of an optimal distribution, and additive optimization polynomial in input size and precision bits for every fixed ambient dimension, with no overlap lower bound beyond nonzero. This is a structural and algorithmic complement to the source, not an asserted solution of its separate fixed-rank-above-one or Markov-control questions and not exact zero-gap decision in the Turing model.

Classical kernel mechanism credited: I. J. Schoenberg, Metric Spaces and Positive Definite Functions, Trans. AMS 44 (1938), 522–536, Theorem 1 and Hilbert-space characterization, DOI 10.1090/S0002-9947-1938-1501980-0, direct https://pages.stat.wisc.edu/~wahba/stat860public/pdf1/schoenberg.1938.pdf. The conditional-positive-to-Gaussian transformation is classical, not itself claimed new. The distinct application is extracting exact support via finite tensor feature positive index at a simplex minimizer.

Conventional title/ID and mechanism searches (Altschuler–Parrilo fixed dimension support, sparse optimizer, Schoenberg Lyapunov rank-one, rank-one Lyapunov fixed-dimension algorithm) returned the original source and unrelated kernel/continuity and Lyapunov-computation work, no exact support theorem. Indexed WRS/Hexagon/AIProofWatch/LTS searches likewise no exact match; direct full specialty catalog search not guaranteed. Live repository source ID 1905.07531 query had zero at scouting, repeat before publication. Priority provisional; no claim of external acceptance.

## 1. Main theorem

Let A_1,...,A_n be any finite family of real d×d matrices of rank at most one, d≥1, n≥1. For p in the n-simplex let λ(p) be the source i.i.d. Lyapunov exponent, with −∞ admitted. Write D=d(d+1)/2 and K=D(D+1)/2.

(i) There is a global minimizer with support at most K; also at most n trivially. If a zero matrix or zero consecutive overlap is present, support at most two suffices (for d=1 any zero overlap means a zero matrix, so support one).

(ii) For symmetric rank-one matrices (not necessarily positive semidefinite), support at most D suffices, including the zero-overlap alternatives except d=1 where any nonzero symmetric scalar overlaps are nonzero. More generally if every product of the two directed overlaps for i,j is positive, support at most D suffices.

(iii) For symmetric A_i=±a_i a_i^T, if the a_i can be signed so that every a_i·a_j>0, support at most d suffices.

(iv) Provided rational input matrices and fixed d, an algorithm either reports minimum −∞ exactly and gives a supporting distribution, or returns a rational distribution q and rational m with

    |m−min_p λ(p)|≤ε,     λ(q)≤min_p λ(p)+ε

for any specified rational ε>0, in time polynomial in input bit length and log(1/ε) (use max(1,log(1/ε)) for ε≥1). No conditioning bound on the magnitudes of nonzero overlaps. The algorithm can return support ≤K, or ≤D in case (ii), ≤d in case (iii) if the corresponding condition is supplied or verified. In particular fixed-d stabilization under a promise gap η>0 is decidable in polynomial bit complexity in log(1/η). In exact real arithmetic with a logarithm oracle, the same enumeration yields an exact minimizer and value; no oracle-free exact-sign decision for arbitrary transcendental logarithm combinations is claimed.

## 2. Zero products and simplex formula

If an A_i=0, put all mass there. Otherwise factor A_i=u_i v_i^T, u_i,v_i nonzero. In the chosen product convention, A_j A_i=u_j (v_j·u_i) v_i^T. If a directed overlap vanishes, i.e. some v_j·u_i=0, choose the distribution uniform on {i,j} (a point mass if i=j). Consecutive independent disjoint pairs then have positive probability of producing the zero matrix, and eventually do almost surely. Hence all sufficiently long products vanish almost surely, and the expectation of log norm is −∞ for every sufficiently large length. This is an exact minimizing distribution. These cases are immediately detected in rational arithmetic.

Otherwise every overlap is nonzero. Theorem 2.1 of the source yields

    λ(p)=p^T M p,
    M_ij=(log|v_j·u_i|+log|v_i·u_j|)/2.

Indeed product norm is the product of the intermediate absolute overlaps times endpoint factors (for Euclidean norm); averaging, dividing by length, those finite endpoint terms vanish. Stationary pairs have frequencies p_i p_j also almost surely. This finite real symmetric M is unchanged in its symmetrization by rank-one factor rescalings. The objective is continuous on the compact simplex, so global minimizers exist.

Select a global minimizer p having least support S among all minimizers. Let m=|S|; restrict to this face. For any real z∈R^m with sum z=0, p+t z is feasible for all sufficiently small |t|. Expanding the exact quadratic at p gives

    z^T M_S p=0,      z^T M_S z≥0.

In fact the second inequality is strict for z≠0: if zero, the objective is constant along the entire feasible chord in direction z, which has a finite endpoint with strictly smaller support. This contradicts choice. Therefore M_S is conditionally positive definite on the zero-sum space (the sign is positive for minimizing, not maximizing). No definiteness assumed on the whole matrix.

## 3. Gaussian strict positivity on the optimal support

Let H=I−11^T/m. B=H M_S H≥0 and is strictly positive on 1-perp. Choose real vectors w_i with B as their Gram matrix (e.g. square root of B). For distinct i,j,

    ||w_i−w_j||²=(e_i−e_j)^T M_S(e_i−e_j)
               =M_ii+M_jj−2M_ij>0.

For every t>0, entrywise exponentiation gives the identity

    exp(t M_ij)=exp(t M_ii/2) exp(t M_jj/2)
               exp(−t ||w_i−w_j||²/2).

The last matrix is strictly positive definite for distinct Euclidean points. One short proof is Fourier Gaussian: its quadratic form at a real vector q is a positive constant times

    integral exp(−||ξ||²/(2t)) |sum_i q_i exp(i ξ·w_i)|² dξ.

A zero integral forces the continuous sum to vanish everywhere. Choose a line direction outside the finitely many orthogonality hyperplanes of point differences, so all scalar projections are distinct. The exponential functions along this line are linearly independent (differentiate at zero to obtain an invertible Vandermonde system), hence q=0. For singleton support strict positivity holds immediately. Thus for every t>0 the entrywise exponential of t M_S is positive definite and has rank m. This is a finite-support consequence of the classical Schoenberg kernel principle, with strictness from minimal support.

## 4. Symmetric and indefinite tensor feature bounds

### Symmetric case

For any nonzero symmetric rank-one A_i, express it as ±a_i a_i^T with real nonzero a_i. This is possible by its single nonzero real eigenvalue. Then the symmetric log-overlap formula is M_ij=log|a_i·a_j|. Take t=2:

    exp(2M_ij)=(a_i·a_j)²=<a_i⊗a_i,a_j⊗a_j>.

These vectors lie in Sym²(R^d), real dimension D. The restricted matrix is strictly positive definite yet has rank≤D; consequently m≤D. If pairwise dots can all be oriented strictly positive, take t=1, giving ordinary Gram rank≤d. Zero-overlap exceptional support 2≤D for d≥2; in d=1 only support one is needed in the exceptional case.

The D bound is exactly attained in dimensions admitting D real equiangular lines (e.g. d=2 with three equally spaced projective lines, d=3 with six icosahedral lines). For unit representatives with common absolute off-diagonal dot c∈(0,1), set A_i=a_i a_i^T. Then λ(p)=log c (1−sum_i p_i²). Strict convexity of sum p_i² and log c<0 give a unique optimum uniform on all D indices. For each d≥2 a regular simplex gives d+1 equiangular lines with c=1/d, hence support d+1 genuinely necessary in general. No claim D sharp in all dimensions.

### Arbitrary real rank-one case

Take t=4. The positive-definite entrywise exponential is

    exp(4M_ij)=(v_j·u_i)²(v_i·u_j)².

Let E=Sym²(R^d), dim E=D, and b_i=(u_i⊗u_i)⊗(v_i⊗v_i)∈E⊗E. Let J swap tensor factors, a self-adjoint orthogonal involution. Then exp(4M_ij)=<b_i,J b_j>. The positive eigenspace of J is Sym²(E), dimension K=D(D+1)/2; negative eigenspace dimension D(D−1)/2. If a linear combination of the b_i vanishes, its Gram quadratic form for J vanishes, impossible unless all coefficients zero by strict positivity. Their linear span V therefore has dimension m and <b,Jb>>0 for all nonzero b∈V. Projection from V onto the positive eigenspace must be injective: a nonzero vector in its kernel lies in the negative eigenspace and has negative quadratic form. Hence m≤K. No assertion that the full n×n exponential is positive; positivity is proved only on the least-support optimal face.

If (v_j·u_i)(v_i·u_j)>0 for every i,j, take t=2 instead, since exp(2M_ij)=|(v_j·u_i)(v_i·u_j)| equals this product. Use b_i=u_i⊗v_i∈R^d⊗R^d and the same swap argument; positive eigenspace dimension D. This pairwise sign hypothesis is invariant under factor rescalings. For d=1 nonzero overlaps always satisfy it; the exceptional zero-product case has support one.

## 5. Certified high-precision bit algorithm

For nonzero rational rank-one A choose a nonzero column u, choose row r with u_r≠0, and define v as row r divided by u_r. Then A=u v^T exactly; the factors and pair overlaps are rational with bit length polynomial in input size. Test zero matrices and overlaps exactly. In the finite-value case approximate each log absolute overlap by a rational to absolute error δ; symmetrize to get symmetric rational M̃ with |M̃_ij−M_ij|≤δ. This approximation is polynomial in input sizes and log(1/δ): for positive rational x=2^k y with 1≤y<2, |k| bounded by bit size, use

    log y=2 sum_{j≥0} ((y−1)/(y+1))^(2j+1)/(2j+1),

with geometric tail since the ratio ≤1/3, likewise log 2. Use enough terms to approximate log 2 to δ/(2(|k|+1)) and log y to δ/2. Rational arithmetic on these polynomially many terms has polynomial bit size (naive denominator products already polynomial). This controls even very tiny nonzero overlaps without a numeric conditioning assumption.

Let k be the known support bound, e.g. K. On the union of simplex faces of size≤k, minimize the rational quadratic exactly by enumerating all such subsets S. For each S solve the linear feasibility problem

    M̃_S q = eta 1,     sum q_i=1,     q_i≥0.

Eta is an auxiliary scalar. Feasibility and a rational point can be found by rational LP (or constant-size vertex enumeration, with eta bounded by the largest absolute matrix entry). All feasible points on this stationary system share the same objective eta: if q,r solve, symmetry gives q^T M̃_S r=eta_r=eta_q. Some faces may have no solution or stationary maxima/saddles; this causes no harm. Every enumerated point is feasible globally on the restricted union; an actual minimizer of that union lies in the relative interior of its own support face, and satisfies the displayed stationarity equations by differentiation. Therefore selecting the least eta among feasible systems yields the exact global minimum of the rational quadratic on the restricted union and a rational minimizing q. Singular systems, boundary-only solutions and tied values are included without requiring numerical Hessian tests or matrix inverses.

For every probability vector x,

    |x^T(M−M̃)x|≤δ (sum x_i)²=δ.

Since the original optimum is attained on a support≤k, the restricted rational optimum m differs from the original unrestricted optimum by ≤δ. And the returned q satisfies λ(q)≤m+δ≤min λ+2δ. Take δ≤ε/2, so all guarantees follow. Enumeration uses at most sum_{j≤k} binom(n,j)=O(n^k) for fixed d, each LP polynomial in rational bit size. Thus runtime polynomial in input bits and requested precision bits, albeit high degree in fixed d. To decide a promised optimum ≤−η or ≥η, use δ<η/2 and inspect sign of m. Exact real-arithmetic algorithm repeats the same support enumeration and linear feasibility over exact logarithms; no exact Turing sign claim.

This result is an unconditional additive high-precision guarantee for the source finite rank-one design, not the source's unrestricted dimension-increasing NP-hard problem. It does not produce a polynomial exponent independent of d, settle higher matrix rank, or address non-i.i.d. switching.
