# The trace-class spectral variation endpoint for arbitrary rank-one perturbations and Hansmann's Cauchy-transform conjecture

## Abstract

Hansmann's spectral variation estimate for compact nonselfadjoint perturbations of bounded selfadjoint operators holds with Schatten exponent \(p>1\). The endpoint \(p=1\) was left open, including in his 2015 AIM problem. We establish the endpoint for **every rank-one perturbation**, with no normality, reality, sign or common-phase assumption, and allow the unperturbed selfadjoint operator to be unbounded. In a complementary interval of the original real spectrum, a Whitney partition permits a division of the determinant zeros into a near-real paired family, a near-real leftover family, and a family whose imaginary parts pay for the distance. A bounded rational product constructed from pairs of zeros extracts their total distance cost by a single residue identity; at most one leftover per Whitney cell is controlled by classical weak-\((1,1)\) estimates for the maximal and Hilbert transforms of the complex spectral measure. This proves an endpoint zero-distance bound for \(1\) minus the Cauchy transform of an arbitrary finite complex measure on a closed real set. By an exact Cayley transformation, it also proves the full zero-distance Blaschke conjecture stated in Hansmann's 2013 article, Eq. (31), and its proper-support extension to all finite zeros of the analytic continuation, even if the complex measure has total mass zero. It does not resolve the operator endpoint for arbitrary trace-class perturbations.

## 1. Main theorem and source scope

**Theorem 1.** There is an absolute constant \(C<\infty\) such that, for every densely defined selfadjoint operator \(A\) on a complex Hilbert space and every bounded rank-one operator \(K\),
\[
 \sum_{\lambda\in \sigma_d(A+K)} {\rm dist}(\lambda,\sigma(A))
 \le C\|K\|_1. \tag{1}
\]
Here \(A+K\) has domain \(D(A)\), \(\sigma_d\) consists of isolated eigenvalues of finite algebraic multiplicity, and the sum repeats each eigenvalue according to that multiplicity. There is no bound on the norm of \(A\), no compact-resolvent hypothesis, and no requirement that \(K\) be normal. The case \(K=0\) is immediate.

**Theorem 2 (complex Cauchy-transform endpoint).** Let \(S\ne\varnothing\) be a closed subset of \(\mathbb R\), and let \(\mu\) be any finite complex Borel measure supported on \(S\). On \(\mathbb C\setminus S\) put
\[
 F(z)=1-\int_S\frac{d\mu(a)}{z-a}. \tag{2}
\]
Then, with multiplicity,
\[
 \sum_{F(z)=0,\ z\notin S} {\rm dist}(z,S)\le C\,|\mu|(\mathbb R). \tag{3}
\]
In particular the constant is independent of every gap length and of the number of components of \(S\). The conclusion holds when \(S\) is merely a containing closed real set, not necessarily the exact support of \(\mu\).

The direct primary antecedent is M. Hansmann [1], introduction and Corollary 1: for bounded selfadjoint \(A\), \(B-A\in S_p\), \(p>1\), the sum of \(p\)-powers of the distances to \(\sigma(A)\) is bounded by an \(A,B\)-independent multiple of \(\|B-A\|_p^p\). The constants there deteriorate at the endpoint. His 2015 AIM contribution [2] explicitly asks for exponent \(1\) under trace-class perturbation. The result here is a complete endpoint statement on the whole rank-one stratum, not the answer for general trace class. For selfadjoint pairs, the classical endpoint is due to Kato [3] with constant one. A separate same-day proof for normal rank-one perturbations used a scalar phase and one far-centered eigenvalue per suitable gap. Here those restrictions are removed by a different rational-pairing argument. The present manuscript is self-contained and supersedes the narrower theorem; no separate publication of that preliminary proof is claimed.

We first prove (3) for finite real sets and atomic measures, then for arbitrary closed real sets, and conclude by the exact rank-one resolvent formula.

## 2. Finite atomic data and an imaginary-part budget

Let
\[
 S=\{a_1,\ldots,a_N\},\qquad
 F(z)=1-\sum_{j=1}^N\frac{c_j}{z-a_j},\qquad M=\sum_{j=1}^N |c_j|, \tag{4}
\]
where the \(a_j\) are distinct real numbers and \(c_j\) are arbitrary complex numbers (including zero). For \(M=0\), there are no zeros. Otherwise choose vectors \(u,v\in\mathbb C^N\) with
\[
 u_j\overline{v_j}=c_j,\quad |u_j|=|v_j|=|c_j|^{1/2}.
\]
For instance take \(v_j=|c_j|^{1/2}\), and \(u_j=c_j/v_j\) when \(c_j\ne0\), and set both to zero when \(c_j=0\). Define \(A_0={\rm diag}(a_1,\ldots,a_N)\) and \(B_0=A_0+uv^*\). The determinant lemma gives exactly
\[
 \det(zI-B_0)=\det(zI-A_0)F(z). \tag{5}
\]
Thus all zeros of \(F\) away from \(S\) are eigenvalues of \(B_0\), with their polynomial algebraic multiplicities. Zeros or cancellations at a point of \(S\) need not be included. We have \(\|uv^*\|_1=\|u\|\|v\|=M\).

Under a unitary Schur triangularization of \(B_0\), the imaginary parts of its diagonal entries are the diagonal entries of the Hermitian matrix \({\rm Im}(B_0)\) in that same orthonormal basis. For any selfadjoint matrix \(H\), \(|\langle e,H e\rangle|\le\langle e,|H|e\rangle\) for a unit vector \(e\). Consequently
\[
 \sum_{F(b)=0,\ b\notin S}|{\rm Im}\,b|
 \le \sum_{\beta\in\sigma(B_0)}|{\rm Im}\,\beta|
 \le \|{\rm Im}(uv^*)\|_1
 \le M. \tag{6}
\]
The Schur eigenvalue sum includes algebraic multiplicity. This bound uses neither a spectral sign nor a common residue phase.

Write \(b=x+iy\), \(d(x)={\rm dist}(x,S)\). Always
\[
 {\rm dist}(b,S)=\sqrt{d(x)^2+y^2}\le d(x)+|y|. \tag{7}
\]
Hence it suffices to control the sum of the horizontal distances \(d(x)\). Zeros with \(x\in S\) need no horizontal estimate.

## 3. A Whitney partition of every real gap

Each bounded component \((a,b)\) of \(\mathbb R\setminus S\), with length \(L=b-a\), is partitioned into two families of intervals of lengths \(\ell_j=L/2^{j+2}\), \(j=0,1,\ldots\). The left family has endpoints \(a+\ell_j\), \(a+2\ell_j\), and the right family is its reflection across the midpoint. Shared endpoints, including the midpoint, are assigned to just one adjacent interval. Each exterior ray is partitioned by distances \([2^j,2^{j+1})\), \(j\in\mathbb Z\), from its finite endpoint (with the corresponding reflection for a left ray). The cells have disjoint interiors and their union is \(\mathbb R\setminus S\). For a cell \(I\) of length \(\ell>0\), every point of its closure satisfies
\[
 \ell\le d(x)\le 2\ell. \tag{8}
\]
In fact the bounded-gap cells lie within their respective half gaps, and the exterior-ray distances are immediate. This elementary partition includes the case \(N=1\), in which there are only the two exterior rays.

Assign each zero with real part in a cell \(I\) to the cell, retaining its multiplicity. If \(|y|\ge\ell/8\), call it a **high zero** in this cell. By (8),
\[
 \sum_{\text{high zeros}}d(x)\le
 16\sum_{\text{high zeros}}|y|\le16M. \tag{9}
\]
Call the remaining zeros in the cells **low zeros**, so \(|y|<\ell/8\). Pair low zeros arbitrarily within each cell, including repeated copies of the same zero if appropriate. Take all possible disjoint pairs. Because the number of zeros is finite, there remain at most one unpaired low zero per cell. We estimate the paired zeros collectively, not by summing a separate bound dependent on the number of gaps.

## 4. The rational-pairing lemma

Consider a pair \(b_j=x_j+iy_j\), \(j=1,2\), of low zeros from the same cell \(I\) of length \(\ell\). Define
\[
 m=\frac{x_1+x_2}2,\qquad
 \delta=\frac{x_1-x_2}2,\qquad
 s=\frac{\ell}2 .
\]
Then \(|\delta|\le\ell/2\), \(m\in\overline I\), and \(|y_j|<\ell/8\). Define the normalized rational factor
\[
 R_{b_1,b_2}(z)=
 \frac{(z-m)^2-\delta^2-s^2+i s(z-m)}
 {(z-b_1)(z-b_2)}. \tag{10}
\]
Its only possible poles are the two indicated zeros, with multiplicity as in the denominator. No point of the real set \(S\) is a pole. We claim
\[
 |R_{b_1,b_2}(t)|\le1\quad (t\in S),\qquad
 R_{b_1,b_2}(z)=1+\frac{i(s+y_1+y_2)}{z}+O(z^{-2}), \tag{11}
\]
and
\[
 s+y_1+y_2>\frac\ell4. \tag{12}
\]

Indeed, for real \(t\in S\) put \(w=t-m\), \(Q=w^2-\delta^2\). By (8), \(|w|\ge\ell\) and \(Q>0\). Since
\[
 |(t-b_1)(t-b_2)|^2=
 \big((t-x_1)^2+y_1^2\big)
 \big((t-x_2)^2+y_2^2\big)\ge Q^2,
\]
while
\[
 \begin{aligned}
 |Q-s^2+i s w|^2
 &=Q^2+s^2(-w^2+2\delta^2+s^2)\\
 &\le Q^2
 \end{aligned} \tag{13}
\]
because \(2\delta^2+s^2\le3\ell^2/4\), the first assertion follows. The coefficient of \(z\) in the monic quadratic numerator is \(-2m+i s\); in the monic denominator it is \(-2m-i(y_1+y_2)\). Their difference proves the expansion in (11). Finally \(|y_1+y_2|<\ell/4\), yielding (12).

Let \(R\) be the finite product of (10) over **all** the disjoint low-zero pairs in all cells. If there are no pairs, \(R=1\). Put \(g(z)=R(z)-1\). By (11),
\[
 |g(t)|\le2\quad(t\in S),\qquad
 g(z)=\frac{iP}{z}+O(z^{-2}),\qquad
 P=\sum_{\rm pairs}(s+y_1+y_2)\ge
 \frac14\sum_{\rm pairs}\ell. \tag{14}
\]
All summands of \(P\) are positive. Crucially, each potential pole of \(g\) is a selected zero of \(F\), and its order is at most the number of times that zero was used in the disjoint pairing. This is at most its order as a zero of \(F\). Thus the product \(Fg\) has removable singularities at all such points, even if the same zero was used in more than one pair or the two members of a pair coincide. Its only possible finite poles are now the original \(a_j\), each at most simple, with residue
\[
 {\rm Res}_{z=a_j}(Fg)=-c_j\,g(a_j). \tag{15}
\]
This formula also covers zero residues or cancelled poles. At infinity \(F=1+O(z^{-1})\), so \(Fg=iP/z+O(z^{-2})\). Summing the finite residues, equivalently comparing the \(1/z\) coefficient of the partial fractions, gives
\[
 iP=-\sum_{j=1}^N c_j\,g(a_j). \tag{16}
\]
The orientation is explicit: the residue of \(F\) at \(a_j\) is \(-c_j\), the expansion coefficient at infinity is the sum of the finite residues, not its negative. Because \(|g(a_j)|\le2\), (14)–(16) imply
\[
 P\le2M,\qquad \sum_{\rm pairs}\ell\le8M. \tag{17}
\]
The two horizontal distances in each pair are at most \(4\ell\) in total. Therefore
\[
 \sum_{\text{paired low zeros}} d(x)\le32M. \tag{18}
\]

The estimate is global, dimension-free and insensitive to repeated roots. It does not rely on a determinant-phase monotonicity or a bound on the number of roots in a gap. The use of a quadratic factor, rather than a single linear pole, permits a nonzero purely imaginary \(1/z\) coefficient while retaining norm at most one on both real sides of the gap.

## 5. The leftover zeros: a weak-type estimate on disjoint cells

We write \(\nu=|\mu|=\sum_j |c_j|\delta_{a_j}\). Define the centered maximal function
\[
 {\cal M}\nu(t)=\sup_{r>0}\frac{\nu((t-r,t+r))}{2r}.
\]
The use of closed intervals rather than open intervals in this supremum gives the same value by approaching a radius from above. We also write \({\cal C}\mu(t)=\sum_j c_j/(t-a_j)\) for \(t\notin S\). The usual weak-\((1,1)\) inequalities on the real line give universal constants \(C_M,C_C\) such that
\[
 |\{t:{\cal M}\nu(t)>q\}|\le C_M M/q,\qquad
 |\{t\notin S:|{\cal C}\mu(t)|>q\}|
 \le C_C M/q \quad(q>0). \tag{19}
\]
Here \(|\cdot|\) on sets denotes Lebesgue measure. For the second inequality we use the Hilbert transform in the normalization without \(1/\pi\) in its kernel. One can deduce exactly the atomic complex version in (19) from the usual \(L^1\)-to-weak-\(L^1\) Hilbert transform estimate: convolve the finite measure with nonnegative smooth approximate identities, whose \(L^1\) norms are bounded by \(M\); their transforms converge at every point outside the finite support since for sufficiently small smoothing the integral remains separated from that point. For a complex density use real and imaginary parts and the elementary union bound; the resulting constant is still universal. Taking Fatou on a strictly lower threshold and then increasing it to \(q\) proves (19). The first inequality is the usual maximal estimate for finite positive measures (or follows by the interval covering proof directly). These are classical singular-integral inputs, not new weak-type inequalities.

Suppose one low zero \(b=x+iy\) remains unpaired in a cell \(I\) of length \(\ell\). Fix any \(t\in I\). Since \(x,t\in\overline I\) and \(|y|<\ell/8\),
\[
 |b-t|\le\frac98\ell. \tag{20}
\]
For every \(a\in S\) we have \(|x-a|\ge\ell\), \(|t-a|\ge\ell\), and \(|x-t|\le\ell\). Thus \(|b-a|\ge|x-a|\ge |t-a|/2\). To see the last inequality, when \(|t-a|\le2\ell\) use \(|x-a|\ge\ell\); when \(|t-a|>2\ell\) use \(|x-a|\ge |t-a|-\ell\). Since \(F(b)=0\), \({\cal C}\mu(b)=1\). Subtracting the two Cauchy kernels yields
\[
 |1-{\cal C}\mu(t)|
 \le\frac94\ell\int_S\frac{d\nu(a)}{|t-a|^2}. \tag{21}
\]
All support points are at distance at least \(\ell\) from \(t\). Dividing them into shells \(2^k\ell\le|t-a|<2^{k+1}\ell\), \(k\ge0\), gives
\[
 \begin{aligned}
 \int_S|t-a|^{-2}d\nu(a)
 &\le\sum_{k=0}^{\infty}(2^k\ell)^{-2}
       (2^{k+2}\ell){\cal M}\nu(t)\\
 &=\frac8\ell {\cal M}\nu(t).
 \end{aligned} \tag{22}
\]
Consequently every such \(t\) satisfies
\[
 1\le |{\cal C}\mu(t)|+18{\cal M}\nu(t). \tag{23}
\]
If both \(|{\cal C}\mu(t)|\le 1/3\) and \({\cal M}\nu(t)\le1/54\), the right side is at most \(2/3\); hence (23) places the **entire cell** in
\[
 E=\{t\notin S:|{\cal C}\mu(t)|>1/3\}
   \cup\{t:{\cal M}\nu(t)>1/54\}. \tag{24}
\]
By (19), \(|E|\le(3C_C+54 C_M)M\).

There is at most one unpaired low zero per cell, and the cells have disjoint interiors. Their lengths therefore sum to at most \(|E|\). By (8),
\[
 \sum_{\text{unpaired low zeros}}d(x)
 \le2|E|\le(6C_C+108C_M)M. \tag{25}
\]
This also covers the exterior rays and cells sharing endpoints: endpoint assignments do not affect lengths or the inequalities on closed cells.

## 6. The finite endpoint estimate and arbitrary real measures

Equations (6)–(9), (18), (25) give
\[
 \sum_{F(z)=0,\ z\notin S}{\rm dist}(z,S)
 \le (49+6C_C+108C_M)M. \tag{26}
\]
Hence \(C=49+6C_C+108C_M\) suffices for finite real sets. We do not claim optimality of this constant.

Now let \(S\) be any nonempty closed real set and \(\mu\) any finite complex Borel measure supported there. Construct finite atomic measures \(\mu_n\) by restricting \(\mu\) to \(S\cap[-n,n]\), partitioning that set into finitely many Borel cells of diameter at most \(1/n\), and for each nonempty cell choosing a point of the cell in \(S\) and assigning it the complex mass of that cell. Discard empty cells. Then \(|\mu_n|(\mathbb R)\le|\mu|(\mathbb R)\), their finite supporting sets \(S_n\) are subsets of \(S\), and for any compact \(L\subset\mathbb C\setminus S\), writing \(\eta={\rm dist}(L,S)>0\),
\[
 \begin{aligned}
 \sup_{z\in L}\left|
 \int\frac{d\mu(a)}{z-a}-\int\frac{d\mu_n(a)}{z-a}\right|
 &\le \frac{|\mu|(\mathbb R)}{n\eta^2}
   +\frac{|\mu|(\mathbb R\setminus[-n,n])}{\eta}\\
 &\longrightarrow0.
 \end{aligned} \tag{27}
\]
The first bound is simply the difference of the two separated Cauchy kernels. If no nonempty cell occurs, the finite transform is zero; such an approximation has no zeros. In particular \(F_n\to F\) locally uniformly on \(\mathbb C\setminus S\).

There is no component on which \(F\) is identically zero. Indeed it tends to 1 as \(z=\pm iY\) with \(Y\to\infty\), and each component of the complement of a closed real set contains an upper or a lower half-plane, or both. Every point off the real line lies in one of those half-planes; a real point outside \(S\) has an open disk joining the two half-planes. Thus its zeros in the complement are isolated, each of finite order.

Fix a finite collection of distinct zeros of \(F\) off \(S\), with orders \(m_j\). Choose disjoint closed disks centered at them, lying in the complement of \(S\), with boundaries free of zeros of \(F\), and containing no other zeros of \(F\). Uniform convergence (27) and Rouché's theorem give exactly \(m_j\) zeros of \(F_n\) inside each disk for sufficiently large \(n\), counted with multiplicity. Since \(S_n\subset S\), any such zero \(w\) satisfies
\[
 {\rm dist}(w,S_n)\ge{\rm dist}(w,S)
 \ge{\rm dist}(z_j,S)-|w-z_j|. \tag{28}
\]
The finite estimate (26), applied with the finite containing set \(S_n\), then bounds the sum of the \(m_j\) times the distances, after shrinking the disks. All finite collections are permitted, and there are only countably many isolated zeros in this open planar domain. Taking the supremum over the finite collections proves (3). This argument requires neither boundedness of \(S\) nor finite measure support.

## 7. Operator interpretation and algebraic multiplicities

Let \(A\) be any densely defined selfadjoint operator. Write \(K=uv^*\) with nonzero vectors \(u,v\) (so \(\|K\|_1=\|u\|\|v\|\)). Let \(P_A\) be the projection-valued spectral measure of \(A\), and define the finite complex Borel measure by
\[
 \mu(E)=v^*P_A(E)u.
\]
For any finite Borel partition into disjoint sets \(E_j\),
\[
 \sum_j|\mu(E_j)|
 \le\left(\sum_j\|P_A(E_j)u\|^2\right)^{1/2}
     \left(\sum_j\|P_A(E_j)v\|^2\right)^{1/2}
 \le\|u\|\|v\|. \tag{29}
\]
The measure is supported on \(S=\sigma(A)\subset\mathbb R\). The spectral theorem gives the determinant (2) as
\[
 F(z)=1-v^*(z-A)^{-1}u,\qquad z\in\rho(A).
\]
By the exact rank-one inverse formula \(z-A-K\) is invertible if \(F(z)\ne0\), with
\[
 (z-A-K)^{-1}=(z-A)^{-1}
 +\frac{(z-A)^{-1}u\,v^*(z-A)^{-1}}{F(z)}. \tag{30}
\]
This formula is valid also for unbounded \(A\): the inverse factors through \(D(A)\), and multiplication by \(z-A-K\) on the left and the right verifies the formula on the proper domains. If \(F(z)=0\), then \((z-A)^{-1}u\ne0\) is an eigenvector of \(A+K\) with eigenvalue \(z\). The zeros are isolated off \(S\) as shown above; their algebraic multiplicities equal their orders. For completeness, if \(z_0\) is a zero of order \(m\), take a small contour in \(\rho(A)\) enclosing only \(z_0\). The second term of (30) is meromorphic, and its Laurent coefficient of order \(-1\) is finite rank, since its analytic numerator is a rank-one product of two analytic vector factors and only finitely many Taylor terms enter that coefficient. The integral of the first term is zero. Thus the Riesz projection of \(A+K\) there is finite rank. By the derivative formula for the resolvent,
\[
 F'(z)=v^*(z-A)^{-2}u ,
\]
and the trace of the resolvent difference (30) is \(F'(z)/F(z)\). The trace of the Riesz projection is consequently
\[
 \frac1{2\pi i}\int_{\Gamma} \frac{F'(z)}{F(z)}\,dz=m. \tag{31}
\]
The rank-one numerator on the compact contour is trace-norm continuous, so the trace and contour integral commute. A finite-rank projection has trace equal to its rank, even if it is not orthogonal. This proves the algebraic multiplicity assertion.

An isolated eigenvalue of \(A+K\) that lies in \(\sigma(A)\) contributes zero distance and need not be analyzed. By Theorem 2, (29), and (31), the sum of the nonzero distances, with algebraic multiplicity, is at most \(C|\mu|(\mathbb R)\le C\|K\|_1\). This proves Theorem 1.

## 8. Resolution of Hansmann's Cauchy-transform zero-distance conjecture

There is a second, literal open question in Hansmann [1, §5, Eq. (31), printed p. 12 of arXiv:1202.1118v2]. For a Cauchy transform of a finite complex Borel measure on the unit circle, replacing the usual Blaschke weight \(1-|w|\) by the distance to the actual support was conjectured. Theorem 3 of [1] gives a \(p>1\) result when the support is proper and the total measure is nonzero, and the accompanying Remark 5(ii) explicitly discusses exponent one. We now obtain (31) **in full**, and obtain the proper-support version of Theorem 3 at exponent one even without the nonzero-total-mass assumption.

**Theorem 3 (Hansmann's zero-distance conjecture).** Let \(\omega\) be a finite complex Borel measure on \(\mathbb T\), \(S=\operatorname{supp}\omega\), and
\[
 H(w)=\int_{\mathbb T}\frac{d\omega(\xi)}{1-\overline{\xi}w},
 \qquad |w|<1. \tag{32}
\]
Assume \(H\) is not identically zero on the disk. Then
\[
 \sum_{H(w)=0,\ |w|<1}{\rm dist}(w,S)<\infty, \tag{33}
\]
counting orders of zeros. If \(S\ne\mathbb T\), the same sum over **all finite zeros** of the analytic extension of \(H\) in \(\mathbb C\setminus S\) is finite.

If \(S=\mathbb T\), (33) is exactly the classical Blaschke condition, since Cauchy transforms of finite complex circle measures belong to \(H^q(\mathbb D)\) for \(0<q<1\); this is the classical input quoted in [1, §5, pp. 11–12] and in [7].

Suppose \(S\subsetneq\mathbb T\). Formula (32), equivalently \(H(w)=\int \xi/(\xi-w)d\omega(\xi)\), defines an analytic function on \(\mathbb C\setminus S\). This domain is connected: the inside and outside of the circle can be joined through a missing open arc, and every point of the circle outside \(S\) likewise connects with both regions. It follows by the identity theorem that \(H\) is nonzero as an analytic function on this domain. In particular there exists
\[
 a\in\mathbb T\setminus S,\quad H(a)\ne0,
\]
since otherwise the zeros along an open arc in its domain would have an accumulation point there. Define the Cayley coordinates
\[
 t=\phi(w)=i\frac{a+w}{a-w},\qquad
 t_\xi=\phi(\xi)\in\mathbb R\quad(\xi\in S). \tag{34}
\]
The image \(S'=\phi(S)\) is a compact real set because \(a\) has positive distance to the compact set \(S\). Algebraic inversion gives \(w=a(t-i)/(t+i)\) and \(\xi=a(t_\xi-i)/(t_\xi+i)\). Thus for \(w\ne a\) off \(S\),
\[
 \frac{\xi}{\xi-w}
 =-\frac{t_\xi-i}{2i}
  -\frac{t_\xi^2+1}{2i(t-t_\xi)}. \tag{35}
\]
The constant term is exactly \(\xi/(\xi-a)\). Integrating and dividing by \(H(a)\) proves
\[
 \frac{H(\phi^{-1}(t))}{H(a)}
 =1-\int_{S'}\frac{d\mu(t_\xi)}{t-t_\xi},\qquad
 \mu=\phi_*\left[\frac{t_\xi^2+1}{2iH(a)}\,\omega\right], \tag{36}
\]
where \(\mu\) is finite because the weighting function is bounded on \(S\). The formula extends analytically at \(t=-i\), corresponding to \(w=\infty\). Any finite zero \(w\) of \(H\) lies outside \(S\) and differs from \(a\). Its image under \(\phi\) is a zero of (36) of the same order, since \(\phi\) is biholomorphic near this point. The identities for differences of Cayley coordinates give
\[
 |\phi(w)-\phi(\xi)|
 =\frac{2|w-\xi|}{|a-w|\,|a-\xi|}
 \ge\frac{|w-\xi|}{|a-w|}. \tag{37}
\]
The inequality uses \(a,\xi\in\mathbb T\). Taking the infimum over \(\xi\in S\) and applying Theorem 2 to (36) shows in fact
\[
 \sum_{H(w)=0,\ w\in\mathbb C\setminus S}
 \frac{{\rm dist}(w,S)}{|a-w|}
 \le
 \frac{C}{2|H(a)|}
 \int_S\big(1+|\phi(\xi)|^2\big)d|\omega|(\xi). \tag{38}
\]
All finite zeros are included; if the right side's Cauchy transform has an additional zero at \(t=-i\), discarding it only strengthens this bound.

Finally, \(H\) is analytic at infinity (as a function of \(1/w\)) and vanishes there. Indeed for \(|w|>1\) its series is \(-\sum_{k\ge1}w^{-k}\int \xi^k\,d\omega(\xi)\), which is absolutely convergent. It is not identically zero in a neighborhood of infinity, since the connected-domain identity theorem would then contradict the hypothesis. Hence this germ has a finite order at infinity and there is a finite radius \(R\) such that \(H\) has no finite zeros with \(|w|>R\). For the zeros in (38), \(|a-w|\le 1+R\), which proves the all-zero finite-distance statement. No assumption that \(\omega(\mathbb T)\ne0\) was needed. For disk zeros alone, one may take \(|a-w|\le2\) directly in (38). This proves the exact conjecture of [1, Eq. (31)].

**Corollary 4 (rank-one unitary Cayley estimate).** In the setting of [1, Theorem 2], assume the perturbation has rank one. More explicitly, let \(U\) be unitary, \(V-U\) of rank at most one, and \(a\in\mathbb T\cap\rho(U)\cap\rho(V)\). Then
\[
 \sum_{\lambda\in\sigma_d(V)}
 \frac{{\rm dist}(\lambda,\sigma(U))}{|a-\lambda|}
 \le 2C\|(a-V)^{-1}-(a-U)^{-1}\|_1. \tag{39}
\]
Indeed the bounded inverse Cayley transforms \(A=\phi(U)\), \(B=\phi(V)\) of (34) satisfy \(A=A^*\) by unitary spectral calculus and \(B-A=2ai[(a-V)^{-1}-(a-U)^{-1}]\) is rank at most one by the resolvent identity. The Möbius spectral mapping preserves isolated points of finite algebraic multiplicity. Inequality (37) holds for any \(\xi\in\sigma(U)\). Theorem 1 transfers immediately to (39). The Cayley-transfer mechanism is exactly Hansmann's original proof of his \(p>1\) Theorem 2; the new input is the rank-one endpoint (1). This is not an unrestricted unitary perturbation estimate without the indicated common resolvent point and distance denominator.

## 9. Scope, comparison, and the exact limitation

The proof is not a comparison of ordered eigenvalue lists. In particular, it makes no assertion about a matching distance, which is a stronger requirement than nearest-set distance. It allows arbitrary complex residues, arbitrary cell occupancy, arbitrary algebraic multiplicities, and unbounded spectral support.

The essential use of rank one is that the perturbation determinant (2) has only simple poles in a finite atomic model and their residue total variation is at most the trace norm. This is precisely what bounds the product test (16). For higher rank, the determinant of a matrix-valued Cauchy transform can have higher-order poles and mixed coefficients, so (16) does not give an analogous trace-norm bound. The rank-one theorem therefore does not by itself imply the trace-class endpoint through a singular-value decomposition or a succession of rank-one perturbations: after the first perturbation the base operator is generally not selfadjoint. No claim of such an implication is made.

The unitary analogue in [1] has different hypotheses and, in particular, cannot be replaced by a naive unrestricted estimate on the unit circle for arbitrary perturbations. For example, deleting one cyclic link of the \(N\)-dimensional cyclic shift is a rank-one perturbation of trace norm one, and produces the nilpotent shift with eigenvalue zero of multiplicity \(N\). This simple observation is only a scope warning and not an answer to the distinct Cauchy-transform question formulated there.

## References

[1] M. Hansmann, *Variation of discrete spectra for non-selfadjoint perturbations of selfadjoint operators*, Integr. Equ. Oper. Theory 76 (2013), 163–178, actual version arXiv:1202.1118v2, introduction, Theorem 1 and Corollary 1. https://arxiv.org/pdf/1202.1118

[2] M. Hansmann, *Tensor trick for perturbed operators*, 2015 AIM workshop problem, page 1. https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-13/2015-13_AIM_Hansmann.pdf

[3] T. Kato, *Variation of discrete spectra*, Commun. Math. Phys. 111 (1987), 501–504. The selfadjoint trace-class endpoint is classical and is credited in [1].

[4] Preliminary private same-day normal rank-one argument (not a dependency; superseded by the complete theorem here).

[5] See the actual direct/inverse rank-one spectral treatment O. Dobosevych and R. Hryniv, *Direct and inverse spectral problems for rank-one perturbations of self-adjoint operators*, Integr. Equ. Oper. Theory 93 (2021), article 18, DOI:10.1007/s00020-021-02630-y. We use the determinant and resolvent formulas directly and do not claim those classical identities as new.

[6] Standard real-variable singular-integral theory: centered Hardy–Littlewood maximal weak-\((1,1)\) inequality and Hilbert transform weak-\((1,1)\) inequality. For the finite complex atomic measure use the approximation argument in §5. A standard source is E. M. Stein, *Singular Integrals and Differentiability Properties of Functions*, Princeton University Press (1970), Chapters I–II.

[7] J. A. Cima, A. L. Matheson, W. T. Ross, *The Cauchy Transform*, Mathematical Surveys and Monographs 125, AMS (2006). Classical Hardy-class and Blaschke statements credited.

[8] M. Hansmann and G. Katriel, *From spectral theory to bounds on zeros of holomorphic functions*, Bull. Lond. Math. Soc. 45 (2013), 103–110, arXiv:1103.1487v3, Theorems 1–2 and end of §3. Their unit-circle zero inequality uses distance to the numerical range, and their real-line estimate concerns imaginary directions; these are important antecedents but different from the horizontal distances to arbitrary real spectral gaps proved here. https://arxiv.org/abs/1103.1487

[9] D. Kmita and C. Lizama, *Rank-one perturbations and the spectral detection of invariant subspaces*, actual arXiv:2612.03694v1 (2026), §8.4 p. 34. The article records Hansmann's \(p>1\) bounded selfadjoint base/rank-one result, and the numerical-range estimate for \(p\ge1\), but not the endpoint to the spectrum. https://hexagonmath.org/pdf/2612.03694v1

Independent cold reviews of the full real-support and operator proof were completed by the director and the prior, discovery, and combinatorial lanes, all reconstructing the paired factor, residue, weak-type, atomic limit and multiplicity arguments. The direct primary and contemporary prior screen for the arbitrary rank-one real-support theorem gave no exact match in the screened literature or live WRS (14,045 records) and AIRR (5,298 records) registries; the own repository tree at commit 069130720e3e12e1b111084cd34154a1dde1384e gave no exact earlier alias. The director and discovery lane independently reconstructed the circle-corollary delta, and the prior lane checked the direct Eq. (31) source, the Cayley formula and its proper-support/infinity argument, and completed a current exact target search with no matching resolution in the screened literature. The direct source's own Cayley-transformation proof and the classical full-circle Blaschke result are expressly credited. An accompanying exact-arithmetic diagnostic `check-whitney-pairing.py` verifies four finite global residue identities and 31 pointwise contractions, including coincident zeros, mixed imaginary signs, exterior gaps and cancelled original poles; the analytic proof is independent of this diagnostic. No priority is claimed for the classical determinant lemma, Schur imaginary-part estimate, real Whitney covering, or weak-type inputs. The decisive argument is the use of the contractive rational two-zero factors in (10), the single global residue identity (16), and the leftover-cell estimate to establish the entire nonnormal rank-one endpoint.

