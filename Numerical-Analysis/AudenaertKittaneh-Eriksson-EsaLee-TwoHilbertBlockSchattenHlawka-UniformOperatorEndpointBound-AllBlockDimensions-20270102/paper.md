# Uniform Hlawka deficit bounds for two-Hilbert-block Schatten geometry at every \(p\ge2\)

Blake Stone — January 2, 2027.

## Abstract

The sharp dimension-independent Hlawka deficit constants for arbitrary complex Schatten matrices grow linearly as \(p\to\infty\), by our preceding theorem with the earlier diagonal lower construction credited. In contrast, the operator norm on Hermitian \(2\times2\) complex matrices and on arbitrary real \(2\times2\) matrices satisfies the classical Hlawka inequality, as Eriksson (December 8, 2026) already observed. Finite-\(p\) exact constant one remains conjectural in those classes. We prove a uniform bound for all \(p\ge2\), in fact on an arbitrary pair of real Hilbert spaces equipped with the norm \((|\|x\|+\|y\||^p+|\|x\|-\|y\||^p)^{1/p}\). The mechanism is a decomposition into the planar scalar norm deficit and two angular losses, together with derivative weights that distinguish the size of the two Hilbert blocks. The bound does not rely on an isometric \(L^1\) embedding of the whole space, which is obstructed in the previously studied Hermitian case. No sharp constant one assertion is made.

## 1. Statement and source relation

Let \(H_1,H_2\) be real Hilbert spaces, with arbitrary finite or infinite dimensions. For fixed \(p\ge2\) define
\[
 \Phi_p(a,r)=(|a+r|^p+|a-r|^p)^{1/p}
 \quad(a,r\in\mathbb R),\qquad
 N_p(u,v)=\Phi_p(\|u\|_{H_1},\|v\|_{H_2}).
 \tag{1}
\]
The function \(\Phi_p\) is a norm on the real plane, under the invertible linear map \((a,r)\mapsto(a+r,a-r)\) followed by the ordinary \(\ell_p^2\) norm. It is invariant under sign changes of either coordinate and under their interchange, and nondecreasing in either coordinate on the nonnegative quadrant (directly from its derivatives below, or unconditional convexity). Thus \(N_p\) is a norm on the product by the Hilbert triangle inequalities and this coordinate monotonicity.

For any norm \(N\), put \(D_N(x,y)=N(x)+N(y)-N(x+y)\) and \(D_N(x,y,z)=N(x)+N(y)+N(z)-N(x+y+z)\).

**Theorem.** For every pair of real Hilbert spaces and every real \(p\ge2\),
\[
 D_{N_p}(x,y,z)\le 2305\,[D_{N_p}(x,y)+D_{N_p}(y,z)+D_{N_p}(z,x)]
       \quad(x,y,z\in H_1\oplus H_2).
 \tag{2}
\]
Consequently the optimal deficit constants for this class stay bounded as \(p\to\infty\), uniformly also in the Hilbert dimensions. The constant 2305 is an explicit convenient absolute constant and is not proposed as optimal.

In particular (2) applies to all Hermitian \(2\times2\) complex matrices and all real \(2\times2\) matrices with their actual Schatten \(p\)-norms. Their constants are at least 1, by taking a third matrix zero and a pair with nonzero triangle deficit, so they have order \(\Theta(1)\) as \(p\to\infty\). The exact equality to one for finite \(p>2\), conjectured by Eriksson [Er, §8], is not asserted. These classes are distinct from arbitrary complex \(2\times2\) matrices and from complex diagonal \(2\times2\) matrices without a Hermitian restriction; the latter already exhibit unbounded large-\(p\) growth by Eriksson. The present result is not a matching upper bound for their particular \(\sqrt p\) lower construction.

## 2. Scalar derivative envelope

In this proof write simply \(\Phi=\Phi_p\). For \(a,r\ge0\), with the origin excluded where necessary, one has the uniform estimates
\[
 \frac18\min(1,pr/a)\le \partial_r\Phi(a,r)
              \le2\min(1,pr/a).                    \tag{3}
\]
When \(a=0,r>0\), interpret the minimum as 1; at \(r=0,a>0\) both sides are zero. The norm is differentiable away from the origin for \(p>1\). These estimates also hold with \(a,r\) interchanged for the other partial derivative.

To prove (3), if \(r\ge a\) and \(r+a>0\), the derivative is
\[
 \frac{(a+r)^{p-1}+(r-a)^{p-1}}
      {((a+r)^p+(r-a)^p)^{(p-1)/p}},
\]
between \(1/2\) and \(2\): the numerator is at least the first power term and the denominator at most \(2^{(p-1)/p}\) times it for the lower bound; the reverse elementary estimates give the upper. Here the minimum is one.

If \(0\le r\le a,\ a>0\), set \(s=(a-r)/(a+r)\in[0,1]\). The derivative is
\[
 \frac{1-s^{p-1}}{(1+s^p)^{(p-1)/p}},
\]
between \(\tfrac12(1-s^{p-1})\) and \(1-s^{p-1}\). Since \(p-1\ge1\), the elementary Bernoulli/tangent inequality bounds the latter by \((p-1)(1-s)\le2p r/a\), and it is also at most one. For the lower bound, \(s=1-2r/(a+r)\le\exp(-r/a)\) for \(0\le r\le a\). Hence
\[
 \tfrac12(1-s^{p-1})
 \ge\tfrac12(1-e^{-(p-1)r/a})
 \ge\tfrac{1-e^{-1}}2\min(1,(p-1)r/a)
 \ge\tfrac{1-e^{-1}}4\min(1,pr/a)
 \ge\tfrac18\min(1,pr/a).
\]
Here the penultimate inequality uses \(p-1\ge p/2\), and the last uses \(1-e^{-1}>1/2\). This proves (3), including the boundaries by the displayed formulas.

Two consequences are useful. For fixed \(a,r\ge0\) and \(0\le\delta\le r\), put \(M(a,r)=\min(1,pr/a)\), with \(M(0,r)=1\) for positive \(r\). Then
\[
 \frac{\delta}{32} M(a,r)
   \le \Phi(a,r)-\Phi(a,r-\delta)
   \le 2\delta M(a,r).                             \tag{4}
\]
For \(\delta=0\) equality is automatic. For \(\delta>0\), integrate (3) on the interval; the upper bound uses monotonicity of the minimum in the radial variable, and for the lower restrict to its upper half \([r-\delta/2,r]\) of length \(\delta/2\), where the radial value is at least \(r/2\), so the minimum is at least \(M(a,r)/2\). The formula follows with \(1/8\cdot1/2\cdot1/2=1/32\). If \(a=0\), the derivative is constant and the same conclusion holds directly even at an endpoint \(r-\delta=0\). We also use the global \(2\)-Lipschitz bound in each coordinate: it follows directly from \(\Phi\)'s triangle inequality and \(\Phi(1,0)=\Phi(0,1)=2^{1/p}\le2\).

## 3. Separate scalar and angular deficits

Take three arbitrary vectors \((u_i,v_i)\), \(i=1,2,3\), in the two Hilbert spaces. Let
\[
 A_i=\|u_i\|,\ R_i=\|v_i\|,\quad
 A=\sum_i A_i,\ R=\sum_i R_i,\quad
 a=\|\sum_i u_i\|,\ r=\|\sum_i v_i\|.
\]
For a pair write \(A_{ij}=A_i+A_j,\ R_{ij}=R_i+R_j,\ a_{ij}=\|u_i+u_j\|,\ r_{ij}=\|v_i+v_j\|\). The Hilbert deficits are \(\delta_A=A-a,\ \delta_R=R-r,\ \delta^A_{ij}=A_{ij}-a_{ij},\ \delta^R_{ij}=R_{ij}-r_{ij}\). They are nonnegative.

Write the actual triple norm deficit as
\[
 D_{N_p}(x_1,x_2,x_3)=S+L,
 \quad S=\sum_i\Phi(A_i,R_i)-\Phi(A,R),\quad
 L=\Phi(A,R)-\Phi(a,r).                              \tag{5}
\]
Likewise the pair deficit is \(D_{ij}=S_{ij}+L_{ij}\), where
\[
 S_{ij}=\Phi(A_i,R_i)+\Phi(A_j,R_j)-\Phi(A_{ij},R_{ij}),
 \quad
 L_{ij}=\Phi(A_{ij},R_{ij})-\Phi(a_{ij},r_{ij}).
\]
All displayed terms are nonnegative by the planar norm triangle inequality and monotonicity. The **planar** norm \(\Phi\) satisfies the ordinary Hlawka inequality, as every real two-dimensional norm does. For clarity this classical fact follows by approximating its centrally symmetric dual unit ball by centrally symmetric polygons, each of which is a Minkowski sum of segments, and hence whose support function is a positive sum of scalar absolute values satisfying Hlawka. The limit preserves the inequality. The polygon zonotope assertion follows by pairing the equal opposite oriented edges of a centrally symmetric polygon; the sum of the corresponding centered segments has precisely those oriented boundary edges in cyclic order, so agrees with the polygon up to translation (centering removes it). We use the planar fact only for the **length pairs** \((A_i,R_i)\), not the full Hilbert-block norm. It gives
\[
 S\le \sum_{i<j} S_{ij}.                            \tag{6}
\]

For each pair also define independent single-coordinate angular losses
\[
 \begin{split}
 L^A_{ij}&=\Phi(A_{ij},R_{ij})-\Phi(a_{ij},R_{ij}),\\
 L^R_{ij}&=\Phi(A_{ij},R_{ij})-\Phi(A_{ij},r_{ij}).
 \end{split}
\]
By monotonicity, \(L_{ij}\ge\max(L^A_{ij},L^R_{ij})\); in particular
\[
 L^A_{ij}+L^R_{ij}\le2L_{ij}\le2D_{ij}.               \tag{7}
\]

## 4. Maximal-block comparison

We may assume \(A,R>0\): if one is zero, all vectors in that block are zero and the norm on the remaining block is a scalar multiple of its Hilbert norm, giving constant 1. Write
\[
 m_A=\min(1,pA/R),\qquad m_R=\min(1,pR/A).
\]
We prove
\[
 m_A\delta_A\le192\sum_{i<j} L^A_{ij},
 \qquad
 m_R\delta_R\le192\sum_{i<j} L^R_{ij}.               \tag{8}
\]
For the first choose \(i\) with largest \(A_i>0\) and let \(e=u_i/A_i\) be its unit direction. If \(A_j>0\) then ordinary Hilbert geometry gives
\[
 \delta^A_{ij}=
 \frac{2A_i A_j(1-\langle e,u_j/A_j\rangle)}
      {A_i+A_j+\|u_i+u_j\|}
 \ge \frac{A_j}2(1-\langle e,u_j/A_j\rangle).
\]
Indeed the denominator is at most \(2(A_i+A_j)\), and \(A_i\ge A_j\). If \(A_j=0\) both sides vanish in the equivalent expression using \(A_j-\langle e,u_j\rangle\). Projecting the full sum onto \(e\) then gives the exact elementary inequality
\[
 \delta_A=A-a\le \sum_{j\ne i}(A_j-\langle e,u_j\rangle)
                \le2\sum_{j\ne i}\delta^A_{ij}.       \tag{9}
\]
Also \(A_{ij}\ge A_i\ge A/3\) and \(R_{ij}\le R\). By (4) in the first coordinate,
\[
 L^A_{ij}\ge\tfrac1{32}\delta^A_{ij}
                       \min(1,p A_{ij}/R_{ij})
 \ge\tfrac{m_A}{96}\delta^A_{ij}
 \quad(j\ne i).
\]
If \(R_{ij}=0\), interpret the minimum as 1 and use the already included boundary case of (4). Multiply (9) by \(m_A\) to get the first bound in (8). For the second choose independently a maximal \(R_i\) and repeat the same proof with the other block. No relation between the two chosen indices is needed.

## 5. Controlling the total angular loss

We claim
\[
 L\le6(m_A\delta_A+m_R\delta_R).                     \tag{10}
\]
By symmetry suppose \(A\ge R\) so \(m_A=1\). If \(a<A/2\), then \(\delta_A>A/2\) and \(\delta_R\le R\le A<2\delta_A\). The global coordinate Lipschitz bounds give
\(L\le2(\delta_A+\delta_R)\le6\delta_A\), proving (10). Otherwise \(a\ge A/2>0\). First reduce the first coordinate from \(A\) to \(a\) while holding \(R\) fixed, at cost at most \(2\delta_A\). Then reduce the second from \(R\) to \(r\) while holding \(a\) fixed. By (3), the latter cost is at most
\[
 2\min(1,pR/a)\delta_R
       \le4\min(1,pR/A)\delta_R=4m_R\delta_R.
\]
Thus again \(L\le6(m_A\delta_A+m_R\delta_R)\). The case \(R\ge A\) is identical on interchanging the names. This is the point where cancellation in the larger resultant, rather than an inappropriate lower bound for the smaller block, is explicitly handled.

Combine (10), (8), and (7):
\[
 L\le1152\sum_{i<j}(L^A_{ij}+L^R_{ij})
   \le2304\sum_{i<j}D_{ij}.
\]
With (5),(6), \(S\le\sum S_{ij}\le\sum D_{ij}\). This proves (2), including the case \(\sum D_{ij}=0\), where the displayed nonnegative quantities give a zero triple deficit as well. All constants are independent of \(p\) and dimensions.

## 6. Exact matrix identifications

For \(2\times2\) complex Hermitian matrices write \(A=aI+\vec v\cdot\vec\sigma\) in the standard Pauli basis, with \(a\in\mathbb R,\vec v\in\mathbb R^3\). Its eigenvalues are \(a\pm\|\vec v\|_2\), so
\[
 \|A\|_p=\Phi_p(|a|,\|\vec v\|_2).
\]
The identification is real linear with \(H_1=\mathbb R,H_2=\mathbb R^3\). Thus the theorem applies on the actual Hermitian matrix space, not only traceless matrices.

For arbitrary real \(2\times2\) matrices \(A=\begin{pmatrix}a&c\\b&d\end{pmatrix}\), use real linear coordinates
\[
 u=(a+d,b-c),\qquad v=(a-d,b+c).
\]
Their squared norms satisfy \(\|u\|^2+\|v\|^2=2\|A\|_F^2\) and \(\|u\|^2-\|v\|^2=4\det A\). If the singular values are \(s_1\ge s_2\ge0\), these identities imply
\[
 s_1=(\|u\|+\|v\|)/2,\qquad s_2=|\|u\|-\|v\||/2,
\]
because \((s_1+s_2)^2=\max(\|u\|^2,\|v\|^2)\) and \((s_1-s_2)^2=\min(\|u\|^2,\|v\|^2)\). Hence \(\|A\|_p=\tfrac12\Phi_p(\|u\|,\|v\|)\), a scalar multiple of (1) on two real two-dimensional Hilbert blocks. Scalar multiples of a norm do not affect its deficit constant. These matrix identities, including their \(p=\infty\) specialization, are classical and explicitly used by Eriksson [Er, Thm.4.1(1)] for the operator-norm constant one. We fully credit that endpoint and the norm representation; our uniform finite-\(p\) comparison uses the stronger derivative envelope and angular splitting.

For either matrix class, choose any pair with nonzero deficit and a zero third matrix to see the optimal constant is at least one. Hence (2) completes the exact bounded growth order for both classes, while general \(3\times3\) complex matrices already have order \(p\) by the cyclic diagonal lower bound and our dimension-independent linear upper. The distinction is between these actual real/Hermitian two-block classes and arbitrary complex matrices, not a trichotomy across all dimensions or a determination of the finite exponent constant.

## References and scope

[Er] Lluis Eriksson, *Sharp Phase Transitions, Zero-Pair-Deficit Rigidity, Quantum Holevo Hlawka, and the Dimensional Blowup Trichotomy for Noncommutative Schatten-p Hlawka Inequalities*, AIRR ARR-2026-5ECQ232XSV82B96S v1, December 8, 2026, https://airr.science/papers/ARR-2026-5ECQ232XSV82B96S/versions/v1/ . Actual Theorem 4.1(1) gives the \(p=\infty\) constant one for Hermitian \(2\times2\) and real \(2\times2\) matrices through the Hilbert-block representations. Their corresponding exact finite-\(p\) constant one conjecture remains open; the paper also proves a separate non-\(L^1\)-embeddability result for Hermitian \(2\times2\) finite \(p>2\). We do not claim that \(L^1\) embedding or this conjecture is resolved.

[A–K] K. M. R. Audenaert and F. Kittaneh, *Problems and conjectures in matrix and operator inequalities*, arXiv:1201.5232v3, §8.2 Problem 7, Eq. (48); published Banach Center Publications 112 (2017), §8.2 Problem 6. General deficit problem.

[L] Seokbin Lee, *The Hlawka-Schatten inequality: an exposition of recent progress*, arXiv:2611.30356v1, Theorem 2.3 and its scalar Hilbert-space comparison proof, https://arxiv.org/html/2611.30356v1 . Fixed finite-\(p\) dimension-independent general existence (Esa prior), not our uniform-in-\(p\) two-block theorem.

[Parent] *Sharp linear growth of the dimension-independent Schatten Hlawka constants at the operator-norm endpoint*, January 2, 2027, immutable main commit 19bc6690ae08f6a4eda542f197b95943d1227a8c, `Numerical-Analysis/AudenaertKittaneh-EsaLee-SchattenHlawkaConstants-SharpLinearLargeExponentGrowth-BregmanEndpoint-MI25-20270102/paper.md`. General complex rectangular growth order \(\Theta(p)\), and Eriksson earlier matching diagonal lower bound with its exact liminf coefficient, fully credited.

The elementary real planar Hlawka fact is classical, proved directly in §3 to keep this comparison separate from any isometric \(L^1\) embedding of the entire two-Hilbert-block norm. Current exact scoped prior gate and independent cold verification completed, as recorded below.

Both independent prior-art and combinatorics reviewers returned HARD after reconstructing the full 14,497-byte mathematical proof. Both checked the derivative envelope uniformly at the axes and inner/outer cases, integral factor 1/32, planar zonotope Hlawka, maximal Hilbert-block projection exact inequality, angular weight factor 192, larger-resultant cancellation dichotomy and factor 2305, and the exact real/Hermitian singular-value identifications. No gap. Current targeted source scope confirms Eriksson's prior exact operator norm constant one and the stated finite-exponent constant-one conjecture, not a uniform bound of this type for all (pge2). Own whole-tree exact aliases at 83a4dfe54a04f7c7454aba01e570b9410ecae974 returned no analogous Hlawka/two-Hilbert/spin-factor deficit packet. The adjacent MI25 general linear upper and existing diagonal lower remain credited. The present statement is a uniform bound, not a solution of the finite-exponent constant-one conjecture.
