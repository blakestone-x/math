# Real symmetric counterexamples to the Bapat–Lal q-permanent monotonicity conjecture: a rank-three spherical ordered-wedge construction

## Abstract

The Bapat–Lal monotonicity conjecture asks whether the q-permanent of a non-diagonal positive definite matrix is strictly increasing on [-1,1]. Kitamura's 2026 formal complex rank-two counterexample explicitly leaves the real symmetric restriction undecided; recent real counterexamples of da Fonseca and Goyal concern the separate extension beyond q=1. We prove the remaining real symmetric assertion false. There exists a real positive semidefinite Gram matrix of rank three at which the derivative at q=1 is strictly negative, and hence a real positive definite counterexample. The Gram factor may have rational entries, so positive integer scaling gives a real symmetric positive definite integer counterexample. The construction extends Kitamura's endpoint derivative identity to a vector-valued wedge polynomial, and uses Laplace concentration of the Fischer norm for repeated rows. Uniform spherical real rows, ordered by a real Cauchy-coordinate ratio with respect to a circular complex direction, have a strictly supercritical normalized wedge. A polar truncation plus a small equatorial mass makes precisely that circular plane the product-maximizing direction, without poles near the maxima. We prove a strictly sufficient Gini-mean-difference estimate by exact rational arithmetic on a 100-term elementary integral bound. The argument is existential in the eventual finite matrix order; it is not a minimal-dimension or rank-two result.

## 1. The exact question and source boundary

For a square real or complex matrix H of order n define
\[
 P_q(H)=\sum_{\sigma\in S_n}q^{\operatorname{inv}(\sigma)}
                       \prod_{i=1}^n H_{i,\sigma(i)}.
\]
Here inv counts pairs i<j with σ(i)>σ(j). In particular $P_{-1}=\det$, $P_0$ is the product of diagonal entries, and $P_1=\operatorname{per}$.

**Theorem 1.** There is an integer n and a real n by 3 rational matrix V of rank three such that $H=VV^T$ satisfies
\[
 P'_1(H)<0. \qquad\text{(1)}
\]
Consequently there is a real symmetric positive definite integer matrix A, not diagonal, for which $P_q(A)$ strictly decreases on some nontrivial subinterval of [-1,1]. Counterexamples exist in every sufficiently large order. No assertion about their smallest order or about rank two is made.

The original Bapat–Lal question [1] has been studied in [2,3]. The public Kitamura formalization [4], pinned at commit 4200da4fc1a132d69c23fb877795b5b72089544b, directly proves the original complex Hermitian statement false using a 144 by 144 complex Gram matrix of rank two and a positive diagonal perturbation. Its actual README, “Status boundary,” expressly states that the proof does not give a counterexample restricted to real symmetric matrices. We use its “Lemma 2 (endpoint derivative)” and wedge-polynomial idea, extending the identity to any real Gram rank in §2. We do not claim the complex question or that identity's rank-two case as new. Da Fonseca and Goyal [5], actual arXiv:2611.14694, explicitly distinguish the real [-1,1] case from their disproof of the separate extension to r>1; the latter is not the question here. The structured arbitrary-labelled forest and bipartite Stieltjes result [6] does not cover the construction here. Chalmers's real Bapat–Sunder eigenvalue counterexample [7] concerns a distinct permanent conjecture and is not a dependency.

The proof of Theorem 1 is entirely real at the level of the matrix entries. Complex vectors enter only as variables in the Fischer polynomial norm. That is essential: restricting those polynomial variables to the real sphere would not give the correct norm.

## 2. Exact wedge identity for every real Gram rank

Let r≥2, let $v_1,\ldots,v_n$ be real vectors in $\mathbb R^r$, and $H_{ij}=v_i^T v_j$. In complex polynomial variables $z=(z_1,\ldots,z_r)$ put
\[
 \ell_i(z)=v_i^Tz,\quad p(z)=\prod_{i=1}^n\ell_i(z),\qquad
 p_{-ij}(z)=\prod_{k\notin\{i,j\}}\ell_k(z).
\]
Use the homogeneous Fischer inner product
\[
 \langle f,g\rangle_F=\sum_{|\alpha|=d}\alpha!\,\overline{f_\alpha}g_\alpha
\]
on degree d polynomials in r variables. Expanding products by monomials gives
\[
 \left\langle\prod_{i=1}^d a_i^Tz,\prod_{j=1}^d b_j^Tz\right\rangle_F
   =\operatorname{per}[(a_i^Tb_j)_{i,j=1}^d] \qquad\text{(2)}
\]
for real $a_i,b_j$. Indeed the coefficient products sum over all choices of coordinate for each of the d factors. For any two choices with matching multiplicity vector α, the number of permutations matching the chosen coordinates is exactly α!, giving (2). In particular $\|p\|_F^2=\operatorname{per}H$.

For 1≤a<b≤r define the degree n−2 wedge component
\[
 F_{ab}(z)=\sum_{1\le i<j\le n}
 (v_{ia}v_{jb}-v_{ib}v_{ja})p_{-ij}(z). \qquad\text{(3)}
\]
Then
\[
 2P'_1(H)=\binom n2\|p\|_F^2-\sum_{a<b}\|F_{ab}\|_F^2. \qquad\text{(4)}
\]

To prove this identity, fix i<j and k<l. The difference of the sum of permutation products for σ(i)=k,σ(j)=l and the sum for σ(i)=l,σ(j)=k is
\[
 (H_{ik}H_{jl}-H_{il}H_{jk})
  \operatorname{per}H[\{i,j\}^{c},\{k,l\}^{c}].
\]
Summing over k<l and then i<j, each permutation product occurs with coefficient equal to its number of non-inversions minus its number of inversions, namely $\binom n2-2\operatorname{inv}(\sigma)$. This is the left side of the equivalent identity before rearrangement. The two by two determinant of the Gram entries expands exactly as
\[
 H_{ik}H_{jl}-H_{il}H_{jk}
 =\sum_{a<b}
    (v_{ia}v_{jb}-v_{ib}v_{ja})(v_{ka}v_{lb}-v_{kb}v_{la}).
\]
Applying (2) to the complementary factor products and summing yields precisely the squared Fischer norms in (4). All sums are finite and real, so no issue of conjugation or ordering of a complex quantity arises.

## 3. From the Fischer norm to an ordered spherical wedge

Let $m_r$ denote normalized rotation-invariant measure on the complex unit sphere
\[
 \mathcal S_r=\{z\in\mathbb C^r:\|z\|_2=1\}.
\]
The elementary complex Gaussian moment formula gives, for homogeneous degree d,
\[
 \|f\|_F^2=\frac{(d+r-1)!}{(r-1)!}
             \int_{\mathcal S_r}|f(z)|^2\,dm_r(z). \qquad\text{(5)}
\]
For completeness, standard complex Gaussian coordinates with density $\pi^{-1}e^{-|z|^2}$ have moments $E[Z^k \bar Z^l]=\delta_{kl}k!$. Their radial variable is independent of the uniform complex sphere variable, and its 2d moment is (d+r−1)!/(r−1)!, as follows by integrating the normalized Gamma(r,1) density of the squared radius. Expanding f proves (5).

Where all $\ell_i(z)$ are nonzero, write $w_i(z)=v_i/\ell_i(z)$, and define the complex two-vector
\[
 W_n(z)=\frac1{n^2}\sum_{i<j}w_i(z)\wedge w_j(z)\in
                 \bigwedge\nolimits^2\mathbb C^r. \qquad\text{(6)}
\]
The basis $e_a\wedge e_b$, a<b, is orthonormal for its Hermitian norm. Formula (3) gives $F_{ab}/p=n^2(W_n)_{ab}$. Thus whenever no $v_i$ is zero,
\[
 \frac{\sum_{a<b}\|F_{ab}\|_F^2}{\|p\|_F^2}
 =\frac{n^4}{(n+r-1)(n+r-2)}
   \frac{\int_{\mathcal S_r}\|W_n(z)\|^2|p(z)|^2\,dm_r(z)}
        {\int_{\mathcal S_r}|p(z)|^2\,dm_r(z)}. \qquad\text{(7)}
\]
The denominators vanish only on a finite union of complex hyperplanes, a sphere-null set. The integrand in the numerator, with any value assigned on that null set, equals the sum of polynomial squares divided by $n^4$. It is integrable; no bound on $W_n$ at its poles is assumed.

Here is a useful contraction of (6). Regard z as the complex linear covector $x\mapsto z^T x$, of norm one, and define
\[
 \iota_z(u\wedge v)=(z^Tu)v-(z^Tv)u.
\]
The induced map from the Hermitian exterior-square space to $\mathbb C^r$ has norm at most one: by choosing a unitary basis whose first vector is $\bar z$, it simply keeps the coordinates of two-vectors having one index equal to the first basis direction. Since $z^T w_i=1$,
\[
 \iota_z W_n
 =\frac1{n^2}\sum_{i<j}(w_j-w_i)
 =\frac1{n^2}\sum_{i=1}^n(2i-n-1)w_i. \qquad\text{(8)}
\]

We shall arrange the sequence of rows so that this contraction already has one coordinate of magnitude strictly greater than $1/\sqrt2$ near all product-maximizing complex directions. Equations (4) and (7) will then imply a negative endpoint derivative for large repeated-row realizations.

## 4. A strict elementary Gini estimate for real spherical rows

From now on r=3. Fix
\[
 z_*=(1,i,0)^T/\sqrt2.
\]
Let σ denote normalized surface measure on the real sphere $S^2$. For v with $(v_1,v_2)\ne(0,0)$ put
\[
 X(v)=\operatorname{Re}\frac{v_3}{v^Tz_*}
     =\frac{\sqrt2v_3v_1}{v_1^2+v_2^2}. \qquad\text{(9)}
\]
The two excluded poles have σ-measure zero. Since uniform spherical vectors are obtained by normalizing three independent real standard Gaussians $G_1,G_2,G_3$, the random variable X has the same law as
\[
 \frac{\sqrt2G_3G_1}{G_1^2+G_2^2}
   =\sqrt2\frac{G_3}{R}\cos\Theta,
\]
where $R=(G_1^2+G_2^2)^{1/2}$ has the Rayleigh distribution, Θ is uniform on [0,2π), and both are independent of $G_3$.

**Lemma 2.** For independent v,v' of law σ,
\[
 \frac12\mathbb E|X(v)-X(v')|>\frac1{\sqrt2}. \qquad\text{(10)}
\]

We give an elementary strict certificate rather than a numerical approximation. First
\[
 \mathbb E|X|
 =\sqrt2\mathbb E|G_3|\,\mathbb E(1/R)\,
                         \mathbb E|\cos\Theta|
 =\frac{2\sqrt2}{\pi}, \qquad\text{(11)}
\]
using $E|G_3|=\sqrt{2/\pi}$, $E(1/R)=\sqrt{\pi/2}$ and $E|\cos\Theta|=2/\pi$. Thus X has finite first moment. It is symmetric about zero.

Write T=|X| and $p_0(x)=\Pr(T>x)$, x≥0. Since
\[
 \Pr(|G_3|/R>t)=1-t/\sqrt{1+t^2}
\]
for t≥0 (condition on $G_3$, use the Rayleigh distribution function, and integrate the ordinary Gaussian density), we have
\[
 p_0(x)=\mathbb E_\Theta\left[1-\frac{x}
              {\sqrt{x^2+2\cos^2\Theta}}\right]\quad(x>0). \qquad\text{(12)}
\]
By symmetry, conditionally on the absolute values of two copies, their signs are independent unbiased signs, so
\[
 \mathbb E|X-X'|=\mathbb E\max(T,T')
 =2\mathbb E T-\int_0^\infty p_0(x)^2\,dx. \qquad\text{(13)}
\]
Here the last equality follows by integrating the tail of the maximum.

For x>0, the function $f_x(a)=1-x/\sqrt{x^2+a}$ is increasing and concave on a≥0. By symmetry of cos²Θ it suffices to average over [0,π/2]. Divide that interval into four equal intervals of length π/8. The conditional means of a=2cos²Θ on the four intervals are
\[
 a_1=1+\frac{2\sqrt2}{\pi},\quad
 a_2=1+\frac{4-2\sqrt2}{\pi},\quad
 a_3=1-\frac{4-2\sqrt2}{\pi},\quad
 a_4=1-\frac{2\sqrt2}{\pi}.
\]
This follows by integrating 1+cos2Θ on each interval. All four are bounded strictly above, respectively, by
\[
 (1901,1374,628,101)/1000. \qquad\text{(14)}
\]
For example the rational bounds 3.141<π<3.143 and $1.414<\sqrt2<1.415$ suffice to check all four by direct rational comparison. The stated elementary π bounds follow, for example, from Machin's identity 16 arctan(1/5)−4 arctan(1/239) and alternating truncation of the arctan series.

Jensen's inequality in each bin, followed by (14), bounds $p_0(x)$ above by the decreasing function
\[
 \bar p(x)=1-\frac14\sum_{A\in\{1901,1374,628,101\}}
                      \frac{x}{\sqrt{x^2+A/1000}}. \qquad\text{(15)}
\]
Also Jensen with the full mean E a=1 and the elementary tangent bound $(1+y)^{-1/2}\ge1-y/2$ give
\[
 p_0(x)\le1-\frac{x}{\sqrt{x^2+1}}\le\frac1{2x^2},\quad x>0. \qquad\text{(16)}
\]
Hence the tail integral from 5 to infinity is at most 1/1500.

An exact upper left Riemann sum proves
\[
 \int_0^5p_0(x)^2\,dx
 \le \frac1{20}\sum_{i=0}^{99}\bar p(i/20)^2
 <\frac{379}{1000}-\frac1{1500}. \qquad\text{(17)}
\]
We supply the finite integer certificate to make the strict inequality completely reproducible. Set L=1,000,000 and for each i,A let
\[
 k_{i,A}=\left\lfloor
 \sqrt{\left\lfloor\frac{5L^2 i^2}{5 i^2+2A}\right\rfloor}
 \right\rfloor,\qquad
 b_i=4L-\sum_A k_{i,A}.
\]
Exactly
\[
 0\le\bar p(i/20)\le b_i/(4L),
 \qquad
 S:=\sum_{i=0}^{99}b_i^2=120847802175966.
\]
The first relation uses x²/(x²+A/1000)=5i²/(5i²+2A) at the grid point. Integer square root and all integer divisions are floors. The following short Python 3 code uses no floating point and reproduces the equality and the needed comparison:

    from math import isqrt
    L = 10**6
    S = sum((4*L-sum(isqrt(5*L*L*i*i//(5*i*i+2*A))
                     for A in (1901,1374,628,101)))**2
            for i in range(100))
    D = 20*16*L*L
    assert S == 120847802175966
    assert (1500*S + D)*1000 < 379*1500*D

Thus (17) and (16) yield $\int_0^\infty p_0^2<379/1000$. Equation (11) and the same crude rational π,√2 bounds give E T>899/1000. Consequently (13) gives
\[
 \frac12\mathbb E|X-X'|
 >\frac{899}{1000}-\frac{379}{2000}
 =\frac{1419}{2000}>\frac1{\sqrt2};
\]
the last comparison follows by squaring both positive sides (1419²>2,000,000). This proves Lemma 2. No large-rank permanent computation is used in this estimate.

## 5. Selecting the maximizing plane without allowing poles

The measures in §4 are real. Their polynomial log potentials will be considered on the complex sphere $\mathcal S_3$. For a probability or finite positive measure ν on $S^2$, define
\[
 U_\nu(z)=\int_{S^2}\log|v^Tz|^2\,d\nu(v),\quad \|z\|_2=1,
\]
where log 0=−∞. Every integrand is at most zero. The function is upper semicontinuous, since it is a decreasing limit of the continuous potentials for the kernels $\max(\log|v^Tz|^2,-M)$. We write σ for the uniform spherical probability measure and η for the uniform probability measure on the horizontal real equator.

**Lemma 3.** For arbitrarily small ε>0 there exists a probability measure ν supported in a compact set K⊂$S^2$ disjoint from the two vertical poles, such that
\[
 \frac12\int\!\!\int |X(v)-X(v')|\,d\nu(v)d\nu(v')>1/\sqrt2, \qquad\text{(18)}
\]
and the only maxima of $U_\nu$ on $\mathcal S_3$ are the two circles
\[
 \mathcal M=\{e^{i\gamma}z_*:\gamma\in\mathbb R\}
       \cup\{e^{i\gamma}\overline{z_*}:\gamma\in\mathbb R\}. \qquad\text{(19)}
\]

To prove this, first observe that $U_\sigma$ is maximized at every circular direction z of the form $(a+ib)/\sqrt2$, with a,b real orthonormal vectors. Writing z=u+iv with real u,v, the real matrix $Q=uu^T+vv^T$ is positive semidefinite, of rank at most two and trace one. Its two possibly nonzero eigenvalues can be written t,1−t. Orthogonal invariance of σ gives
\[
 U_\sigma(z)=\int_{S^2}\log(t x_1^2+(1-t)x_2^2)\,d\sigma(x).
\]
This finite integral is a symmetric concave function of t∈[0,1], so it is maximized at t=1/2. Finiteness even at an endpoint follows from integrability of the logarithm of the square of a single coordinate; the rank-two cases also follow by comparison with a positive multiple of the square of a coordinate in one eigenvector direction. In particular $U_\sigma(z)\le U_\sigma(z_*)$.

For 0<ε<1/4 let $C_\epsilon$ be the two polar caps $|v_3|>1-\epsilon$. Their total σ-mass is exactly ε, since $v_3$ is uniform on [-1,1]. Define the finite positive measure
\[
 \tilde\nu_\epsilon=\sigma|_{S^2\setminus C_\epsilon}+2\epsilon\eta,
 \qquad
 \nu_\epsilon=\tilde\nu_\epsilon/(1+\epsilon). \qquad\text{(20)}
\]
Its support $K_\epsilon$ lies in $|v_3|\le1-\epsilon$. The function X in (9) is continuous and bounded on $K_\epsilon$. By (11), X∈L¹(σ), and dominated convergence in the two-fold integral of |X(v)−X(v')| shows that its expectation for σ restricted outside $C_\epsilon$ tends to the full spherical expectation as ε→0. The equator has X=0, so the added cross terms have absolute integral bounded by a constant times $\epsilon E_\sigma|X|$, and the normalizing factor tends to one. Thus (18) holds for every sufficiently small ε by the strict margin in Lemma 2. Fix any such ε.

We now prove the exact maximum property for every fixed 0<ε<1/4, not just perturbatively. For $z=(z_1,z_2,z_3)\in\mathcal S_3$ write
\[
 A=(z_1-iz_2)/2,\quad B=(z_1+iz_2)/2,\quad C=z_3,\qquad
 D=\max(|A|,|B|).
\]
The identity $|A|^2+|B|^2=(|z_1|^2+|z_2|^2)/2$ implies $D\le1/\sqrt2$, with equality precisely for the directions in $\mathcal M$. For a real spherical vector with height s=$v_3$, angular parameter θ gives
\[
 v^Tz=\sqrt{1-s^2}\,(Ae^{i\theta}+Be^{-i\theta})+sC. \qquad\text{(21)}
\]
Under σ, conditionally on s, θ is uniform. If D=0 then $U_\eta(z)=-\infty$ and hence $U_{\tilde\nu_\epsilon}(z)=-\infty$, so such z cannot maximize. For D>0 reverse θ if necessary so |A|=D. Jensen's formula for a quadratic on the unit circle, applied to (21) multiplied by $e^{i\theta}$, gives
\[
 \frac1{2\pi}\int_0^{2\pi}\log|v^Tz|^2\,d\theta
 \ \ge\ \log((1-s^2)D^2) \quad (|s|<1). \qquad\text{(22)}
\]
Indeed the quadratic leading coefficient is $\sqrt{1-s^2} A$, and the average logarithm is its squared-modulus logarithm plus the nonnegative sum of $2\log^+$ of its root moduli. Zeros on the circle are integrable logarithmic singularities; the formula remains valid in that case. At $z_*$, equality holds in (22) and D²=1/2. Integrating (22) over the polar caps therefore yields the lower bound
\[
 U_{\sigma|_{C_\epsilon}}(z)-U_{\sigma|_{C_\epsilon}}(z_*)
       \ge\epsilon\log(2D^2). \qquad\text{(23)}
\]
All quantities in (23) are finite because the right side and the cap integral at $z_*$ are finite and $\log|v^Tz|^2\le0$. For the equator s=0, the same formula applied to $Ae^{2i\theta}+B$ is exact since |B|≤|A|; hence
\[
 U_\eta(z)-U_\eta(z_*)=\log(2D^2). \qquad\text{(24)}
\]
Combining $U_\sigma(z)\le U_\sigma(z_*)$, (23), and (24) in (20) gives
\[
 U_{\tilde\nu_\epsilon}(z)-U_{\tilde\nu_\epsilon}(z_*)
 \le\epsilon\log(2D^2)\le0. \qquad\text{(25)}
\]
The inequality is strict unless $D=1/\sqrt2$, namely $z\in\mathcal M$. Phase invariance and real conjugation invariance give equal potential on all of $\mathcal M$. Dividing by 1+ε proves Lemma 3.

Notice the purpose of subtracting the polar caps before adding the equator: every support point now has a fixed positive minimum $|v^Tz_*|\ge\sqrt{(1-(1-\epsilon)^2)/2}$, but the global maximum location is still forced exactly by the elementary Jensen inequality, even for complex variables of arbitrary phase.

## 6. Finite real rows, exact order, and Laplace concentration

Fix the compact support K=$K_\epsilon$ and $\nu=\nu_\epsilon$ from Lemma 3. Let
\[
 G=\frac12\int\!\!\int |X(v)-X(v')|\,d\nu(v)d\nu(v')>1/\sqrt2.
\]
Choose real constants b,a with $1/\sqrt2<b<a<G$. We select a fixed open neighborhood O of $\mathcal M$ in the complex sphere, close enough that for every v∈K, the ratio $v/(v^Tz)$ is well defined there. More precisely, if $z=e^{i\gamma}z_*$ or $e^{i\gamma}\bar z_*$ then $|v^Tz|\ge d_\epsilon>0$ uniformly in v. If $\|z-z_0\|<d_\epsilon/2$ for some $z_0\in\mathcal M$, then $|v^Tz|\ge d_\epsilon/2$. On this neighborhood, the third coordinate $w_3(v,z)=v_3/(v^Tz)$ obeys
\[
 |w_3(v,z)-w_3(v,z_0)|
       \le2||z-z_0||/d_\epsilon^2. \qquad\text{(26)}
\]
This follows by subtracting the two fractions, using ||v||=1. We may make O smaller, independent of any number of rows, so that the right side is less than a−b whenever z lies in O and $z_0\in\mathcal M$ is a nearest direction. Compactness of $\mathcal M$ gives the nearest direction.

Take empirical probabilities
\[
 \nu_m=m^{-1}\sum_{j=1}^{m}\delta_{v_j},\qquad v_j\in K,
\]
converging weakly to ν. Such a sequence exists by finite partitions of K into cells of arbitrarily small diameter, approximating the cell measures by integer multiples of 1/m and choosing representatives, or by an ordinary law of large numbers for independent rows. We shall select one sufficiently large finite m and fix it for the rest of the proof.

Because X is continuous and bounded on K, weak convergence on the compact metric space K implies product weak convergence and
\[
 G_m=\frac1{2m^2}\sum_{i,j=1}^m|X(v_i)-X(v_j)|\longrightarrow G.
\]
The product convergence follows, for example, by uniformly approximating continuous functions on K×K by finite linear combinations of products of continuous functions. In particular $G_m>a$ for large m.

We also need **all maxima** of $U_{\nu_m}$ to lie in O for sufficiently large m. Set $U_*=U_\nu(z_*)$, which is finite. By the exact maximum characterization and upper semicontinuity, the supremum on the closed complement of O is strictly less than $U_*$ (if the complement is empty the conclusion is automatic). Let the gap be larger than 3δ>0. For L>0 define the truncated continuous kernel
\[
 h_L(v,z)=\max(\log|v^Tz|^2,-L).
\]
On K×$\mathcal S_3$ this is continuous with the prescribed value −L at zero. The potentials $U_{\nu,L}$ decrease pointwise to $U_\nu$ as L→∞ by monotone convergence applied to the negatives. There exists a fixed L such that
\[
 \sup_{z\notin O}U_{\nu,L}(z)<U_*-2\delta. \qquad\text{(27)}
\]
Indeed, otherwise for every integer L the closed nonempty sets of z outside O with $U_{\nu,L}(z)\ge U_*-2\delta$ are nested; compactness gives a point in their intersection, contradicting the gap. For this fixed L, weak convergence on K and uniform continuity of $h_L$ on the compact product imply uniform convergence $U_{\nu_m,L}\to U_{\nu,L}$ on $\mathcal S_3$ (use a finite z-net of any sufficiently fine mesh). Since $U_{\nu_m}\le U_{\nu_m,L}$, (27) gives a strict upper bound $U_*-\delta$ on the complement of O for large m. At $z_*$ the untruncated kernel is bounded continuous on K, so $U_{\nu_m}(z_*)\to U_*$. Thus all maxima are in O, separated by a positive gap from the closed complement. We have used no uniform convergence of untruncated logarithms at their poles.

Choose such a finite multiset of m points that also spans $\mathbb R^3$. This last property can be imposed without losing the strict inequalities: σ restricted outside the caps gives positive mass to arbitrarily small neighborhoods of three linearly independent real points, so weak convergence implies that all three neighborhoods meet the empirical support for large m.

Order the m types by increasing X, breaking ties arbitrarily. For a positive integer L repeat each row L times, and put the resulting $n=mL$ rows in this same sorted order, with each type's copies consecutive. For every z with all denominators nonzero let $W_n(z)$ be defined by (6). At $z_*$ formula (8) gives exactly
\[
 \operatorname{Re}(\iota_{z_*} W_n)_3
 =\frac1{n^2}\sum_{i<j}(X(v_j)-X(v_i))
 =\frac1{2n^2}\sum_{i,j}|X(v_i)-X(v_j)|
 =G_m>a. \qquad\text{(28)}
\]
Repeating each type equally does not change the empirical probability. At $e^{i\gamma}z_*$ the contraction coordinates scale by $e^{-i\gamma}$; at the conjugate circle they conjugate and then scale, since all rows are real. Thus the magnitude of the third coordinate is >a at every direction in $\mathcal M$. More directly, this coordinate is the weighted sum (8), whose absolute coefficients sum to at most one:
\[
 \frac1{n^2}\sum_{i=1}^n|2i-n-1|\le1.
\]
Therefore (26) and the choice of O imply for every z∈O, uniformly for every repetition count L,
\[
 \|W_n(z)\|\ \ge\ |(\iota_z W_n)_3|>b>1/\sqrt2. \qquad\text{(29)}
\]
The inequality follows from the contraction operator norm established in §3. The order is fixed once per finite empirical multiset; no choice depending on z in the integral is made.

Let $p_L$ denote the product of the linear forms over the repeated rows. Its squared modulus is exactly
\[
 |p_L(z)|^2=\exp(n U_{\nu_m}(z)).
\]
Since $U_{\nu_m}$ has its finite maximum M inside O with positive gap to the closed complement, normalized integration on the complex sphere against $|p_L|^2$ concentrates on O as L→∞. Explicitly choose $\delta_m>0$ with $\sup_{z\notin O}U_{\nu_m}(z)\le M-2\delta_m$. A maximum point has no zero denominator (its value M is finite), so $U_{\nu_m}$ is continuous near that point. There is a nonempty open sphere neighborhood inside O on which $U_{\nu_m}>M-\delta_m$; its sphere measure is positive. The ratio of the weight outside O to the total weight is at most the reciprocal of that positive measure times $e^{-n\delta_m}$. Thus this ratio tends to zero.

Combine this with (7) and (29), for r=3:
\[
 \liminf_{L\to\infty}\frac1{n^2}
  \frac{\sum_{a<b}\|F_{ab}\|_F^2}{\|p_L\|_F^2}
 \ge b^2>\frac12. \qquad\text{(30)}
\]
Indeed n²/((n+2)(n+1))→1, and the sphere-weighted expectation in (7) is bounded below by b² times its probability of O. We need no upper bound outside O, since the integrand is nonnegative. All polynomial norms involved are finite, and $\|p_L\|_F^2>0$ because the product of nonzero linear forms is nonzero.

Since $\binom n2/n^2\to1/2$, (30) and the identity (4) imply $P'_1(H)<0$ for every sufficiently large L, where H is the real Gram matrix of the finite repeated rows. This proves existence at rank three because the fixed type multiset spans $\mathbb R^3$. Rational approximations of the finitely many real row vectors preserve this span and the strict inequality $P'_1(VV^T)<0$ by continuity of a real polynomial in their coordinates. We may approximate the fixed finite type multiset after fixing one successful L, retaining its repetition pattern and order. Hence V can be rational, as asserted.

## 7. Passage to positive definite integer matrices and exact scope

The real symmetric Gram matrix H has rank three, and is positive semidefinite. The strict derivative inequality is open in matrix entries. For sufficiently small rational t>0 the real symmetric matrix $A_0=H+tI$ is positive definite and still satisfies $P'_1(A_0)<0$. Choose a positive common integer denominator D so that $A=DA_0$ has integer entries. Scaling by D preserves positive definiteness and multiplies the q-permanent and its derivative by $D^n$, preserving the negative sign. A cannot be diagonal, since a diagonal q-permanent is constant. The polynomial derivative is continuous in q; strict negativity at q=1 therefore gives $P'_q(A)<0$ on some interval [1−δ,1] with δ>0, smaller than 2 if needed. The q-permanent is strictly decreasing there. This is the negative answer to the real symmetric Bapat–Lal assertion, not merely a failure of strict increase due to a constant example.

Appending an identity block to A preserves its q-permanent exactly: all nonzero permutation products fix the added identity coordinates and have the same inversion number when the block is appended at the end, with no cross inversions. Thus the real positive definite integer counterexample exists in every order at least the successful order. This is distinct from a global minimal-order claim.

There is no hidden numerical extrapolation. The strict supercritical margin was established before the finite approximation by the 100-term rational integral bound. The finite empirical sphere approximation, uniform upper log bound, and repeated-row Laplace concentration are existence arguments with explicit inequalities, rather than a numerical search for the final matrix. The proof does not furnish a small explicit order, though its finite selection and repetition procedures can in principle be implemented. The real rank-two case, the minimal counterexample order, and an efficient way to obtain concrete low-order witnesses are not addressed.

## References and attribution

[1] R. B. Bapat and A. K. Lal, *Inequalities for the q-permanent*, Linear Algebra Appl. 197/198 (1994), 397–409, DOI:10.1016/0024-3795(94)90497-9.

[2] C. M. da Fonseca, *The μ-permanent revisited*, Linear Multilinear Algebra 67 (2019), 1713–1714, arXiv:1804.02231, §4.

[3] L. Mitchell, *A note on Bapat's q-permanent conjecture*, Oper. Matrices 14 (2020), 915–919, DOI:10.7153/oam-2020-14-56.

[4] K. Kitamura, *A Lean disproof of the Bapat–Lal q-permanent monotonicity conjecture*, public formalization, actual README and certificate pinned at https://github.com/KitaKen1/bapat-lal-q-permanent-lean/tree/4200da4fc1a132d69c23fb877795b5b72089544b . The directly readable README is https://raw.githubusercontent.com/KitaKen1/bapat-lal-q-permanent-lean/4200da4fc1a132d69c23fb877795b5b72089544b/README.md . It proves the complex original and explicitly excludes the real restriction, and gives the rank-two wedge endpoint derivative mechanism used here. Our result does not reproduce the complex counterexample.

[5] C. M. da Fonseca and D. D. Goyal, *Real positive definite counterexamples to a monotonicity conjecture for the q-permanent*, actual arXiv:2611.14694 (2026), abstract and introduction. Their extension disproof is at r>1; they distinguish the original real [-1,1] problem.

[6] Same-repository *Bapat–Lal–Mitchell / da Fonseca–Goyal: q-permanent monotonicity for arbitrary-labelled forests and bipartite Stieltjes matrices*, 2027-01-01. Structured positive results, not unrestricted real monotonicity. The complex prior [4] is credited in the corrected public manuscript.

[7] L. R. Chalmers, *The Bapat–Sunder eigenvalue conjecture fails over the reals*, arXiv:2611.23269v1 (2026). A separate conjecture involving permanental minors and the largest eigenvalue, not the q-permanent monotonicity question; it motivates seeking real fixed-rank witnesses but is not used.

The ordinary Gaussian moments, Fischer inner products, Jensen's formula, weak convergence on compact spaces and elementary Laplace principle are classical ingredients. The new proof strategy is the strictly supercritical ordered real spherical contraction (Lemma 2), exact pole-free maximum selector (Lemma 3), and their transfer to the finite repeated-row wedge polynomial via (4)–(30). 

## Verification receipt (2027-01-02 UTC)

- The complete 28,826-byte mathematical version was independently cold reconstructed by the director, the combinatorial lane, the geometry lane, and the dedicated prior-audit lane. Each reported no gap. All checked the exact wedge/inversion counting identity, Gaussian radial norm factor, Gini tail and Jensen bins, cap/equator global maximum, finite empirical truncation argument, sorted contraction uniformity and repeated-row Laplace limit. The director and geometry lane independently replayed the integer certificate S=120847802175966. The current version has only bibliographic and explanatory editorial changes after those reviews; the mathematical content is unchanged.
- Standalone exact arithmetic replay: BapatLalRealRankThree-ExactGiniIntegralCertificate-20270102.js, 683 bytes; exact integer sum and strict comparisons reproduced without floating-point. This is a certificate for the integral bound, not a certificate for a specific matrix order.
- The actual pinned Kitamura README directly read (not merely a search snippet), lines 177–189: complex 144-order rank-two result, real symmetric restriction expressly not covered. Actual da Fonseca–Goyal arXiv:2611.14694v1 abstract and introduction directly checked: separate real r>1 extension. The primary source authors are Carlos M. da Fonseca and Dev D. Goyal.
- Fresh current targeted real-case screening returned no exact match; prior-audit lane confirmed live WRS 14,045 and AIRR 5,299 records, broad q/μ-permanent and Bapat–Lal exact aliases with zero matching prior for the real [-1,1] negative conclusion. The own repository broad Bapat/Lal/q-permanent gate at commit 069130720e3e12e1b111084cd34154a1dde1384e found only the explicitly credited arbitrary-labelled forest and bipartite Stieltjes structured result. These scoped checks do not assert historical priority beyond the searched sources.

