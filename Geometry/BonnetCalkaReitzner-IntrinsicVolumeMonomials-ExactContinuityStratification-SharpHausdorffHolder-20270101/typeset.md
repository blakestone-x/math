# Sharp Hausdorff continuity of intrinsic-volume ratios and the complete monomial collapse classification

Blake Stone — January 1, 2027

## Abstract

Bonnet, Calka and Reitzner (2016, published 2018) identified uniform continuity of isoperimetric intrinsic-volume ratios in the Hausdorff metric as an open question, proving a weaker one-sided estimate in their Lemma 3.5. For \(1\le i<j\le d\) we prove full symmetric continuity with the optimal global Hölder exponent
\[
\min\left\{\frac1i-\frac1j,\frac1j\right\}.
\]
The result is a special case of an exact classification for every real homogeneous intrinsic-volume monomial \(P(K)=\prod_{m=1}^M V_m(K)^{a_m}\), where \(a_M\ne0\), \(\sum_{m=1}^M ma_m=0\). Define the collapse exponents \(s_k=\sum_{m=k+1}^M(m-k)a_m\). The monomial is globally bounded precisely when every \(s_k\ge0\); it has a finite continuous extension to all nonpoint compact convex sets precisely when every \(s_k>0\) for \(k<M\). In this case its sharp global Hausdorff Hölder exponent is \(\min(1,\min_k s_k)\) in the normalized metric. We also give the exact pointwise continuity criterion at every rank \(k\), including unbounded and path-dependent singularities. The mechanism is the factorization into successive John-ellipsoid axis ratios.

## 1. The historical uniform continuity question and the general functional

Let \(\mathcal K^d\) denote the nonempty compact convex sets in \(\mathbb R^d\), allowing lower-dimensional sets. The intrinsic volumes \(V_m\) use the Steiner normalization
\[
\operatorname{vol}_d(K+tB^d)=\sum_{m=0}^d\kappa_{d-m}V_m(K)t^{d-m},\qquad t\ge0,
\tag{1}
\]
where \(B^d\) is the closed Euclidean unit ball and \(\kappa_\ell\) is its \(\ell\)-dimensional volume, with \(\kappa_0=1\). Thus \(V_0(K)=1\), each \(V_m\) is monotone under inclusion and continuous in the Hausdorff metric, \(m\)-homogeneous, invariant under Euclidean motions, and \(V_m(K)>0\) iff \(\dim K\ge m\). In particular \(V_1(K)>0\) exactly when \(K\) is not a singleton.

The early source is G. Bonnet, P. Calka and M. Reitzner, *Cells with many facets in a Poisson hyperplane tessellation*, arXiv:1608.07979v1 (August 29, 2016), pp. 14–15, immediately before Lemma 3.5, https://arxiv.org/pdf/1608.07979, and its published version, Advances in Mathematics 324 (2018), 203–240, DOI 10.1016/j.aim.2017.11.016, https://doi.org/10.1016/j.aim.2017.11.016. The source explicitly identifies uniform continuity of
\[
R_{i,j}(K)=V_j(K)^{1/j}V_i(K)^{-1/i}
\tag{2}
\]
as an apparently open problem. Their partial Lemma 3.5 assumes \(K\subset L\), \(d_H(K,L)<\delta V_1(K)\), and bounds the increase of (2) by \(C\delta^{(j-i)/(ij(j-1))}\). The printed arXiv formula at p.15 has the denominator \(ij(j-1)\). We establish the full optimal two-sided bound, not just this enlargement estimate.

Our proof deals at once with every real monomial. Fix \(M\le d\) and real numbers \(a_1,\ldots,a_M\) such that \(a_M\ne0\) and
\[
\sum_{m=1}^M m a_m=0.
\tag{3}
\]
The nontriviality assumption and (3) imply \(M\ge2\). For \(K\) with \(\dim K\ge M\) put
\[
P(K)=\prod_{m=1}^M V_m(K)^{a_m}>0,\qquad
s_k=\sum_{m=k+1}^M(m-k)a_m,\quad 1\le k<M .
\tag{4}
\]
The exponents may be arbitrary real numbers. If every coefficient is zero the monomial is simply the constant one and is omitted from the nontrivial classification. Positive dimensional compact sets are the natural enlarged domain: because \(P\) is scale invariant, no nonconstant such functional could extend continuously to a point.

Write \(F\asymp G\) for inequalities with positive multiplicative constants depending only on \(d\) and the fixed exponents (or on intrinsic-volume indices in statements which do not involve the \(a_m\)). Our normalized Hausdorff estimate means an estimate in terms of the scale-invariant relative distance
\[
\Delta(K,L)=\frac{d_H(K,L)}{\min(V_1(K),V_1(L))}.
\tag{5}
\]
Equivalently one can take \(V_1(K)=V_1(L)=1\) and use the ordinary Hausdorff distance.

## 2. Main theorem

**Theorem 1.** For the monomial (4):

(i) \(P\) is bounded on its domain \(\{\dim K\ge M\}\) if and only if
\[
s_k\ge0\quad(1\le k<M).
\tag{6}
\]

(ii) Let \(K_0\) have dimension \(k\ge1\). If \(k\ge M\), \(P\) is well defined and locally Lipschitz at \(K_0\). If \(k<M\), then as sets \(L\) with \(\dim L\ge M\) converge to \(K_0\), a finite path-independent limit exists if and only if
\[
s_k>0,\qquad s_\ell\ge0\quad(k<\ell<M).
\tag{7}
\]
In that case the limit equals zero and the sharp pointwise power of \(d_H(L,K_0)\) is \(s_k\). More precisely there is \(C(K_0)>0\) such that for nearby \(L\),
\[
P(L)\le C(K_0)d_H(L,K_0)^{s_k},
\tag{8}
\]
and the exponent is attained to constant factors on \(L=K_0+tB^d\), \(t\downarrow0\). If (7) fails, either arbitrarily close positive-volume sets give unbounded values (when at least one of the tail exponents \(s_\ell\), \(\ell\ge k\), is negative), or the limit is path dependent (when \(s_k=0\) and all later exponents are nonnegative).

(iii) Consequently a finite continuous extension to every nonpoint compact convex set exists if and only if
\[
s_k>0\quad(1\le k<M).
\tag{9}
\]
When it exists it is unique, is zero for all \(\dim K<M\), and satisfies the full symmetric estimate
\[
|P(K)-P(L)|\le C\min\{1,\Delta(K,L)^\beta\},
\quad
\boxed{\ \beta=\min\{1,\min_{1\le k<M}s_k\}\ }.
\tag{10}
\]
The power is optimal even among full-dimensional sets normalized by \(V_1=1\), hence also on the extended domain.

**Corollary 2 (intrinsic-volume ratios).** For every \(1\le i<j\le d\), the expression (2) extends uniquely and continuously to every nonpoint compact convex set by setting \(R_{i,j}=0\) on dimensions below \(j\). Its optimal normalized Hausdorff Hölder power is
\[
\boxed{\ \beta_{i,j}=\min\left\{\frac{j-i}{ij},\frac1j\right\}.\ }
\tag{11}
\]
For a fixed degenerate reference \(K_0\) of positive dimension \(k<j\), the exact pointwise exponent is
\[
\beta_{i,j}(k)=
\begin{cases}
k(1/i-1/j),&1\le k<i,\\
(j-k)/j,&i\le k<j.
\end{cases}
\tag{12}
\]
The estimate is two sided and requires no nesting or interior inradius bound; all dimensions of degeneration are covered.

The corollary answers the source uniform-continuity question and quantifies the best possible power, which is stronger than its one-sided result. For \(i=1\) the first case of (12) is empty and the minimum over the nonempty range is \(1/j\), as (11) states.

## 3. John ellipsoids and the exact collapse factorization

Let \(K\) have dimension \(q\ge1\). John's theorem in its affine hull gives an ellipsoid centered at a point \(c_K\) with descending semiaxes \(l_1(K)\ge\cdots\ge l_q(K)>0\), such that
\[
E_K\subset K\subset c_K+q(E_K-c_K).
\]
Set \(l_{q+1}=\cdots=l_d=0\). All assertions below are unaffected by the choice of a John ellipsoid; choose one if needed. The following estimates follow from the inscribed and circumscribed orthogonal boxes with respective semiaxes \(l_p/\sqrt d\) and \(d l_p\), valid also after adjoining zero axes. For an axis-parallel box of side lengths \(b_p\ge0\), the intrinsic volume \(V_m\) is the elementary symmetric polynomial \(\sum_{|J|=m}\prod_{p\in J}b_p\). This follows directly either from the Steiner formula via the face contributions, or the standard intrinsic-volume formula for an orthogonal parallelotope. The largest product is that of the largest \(m\) sides. By inclusion monotonicity,
\[
V_m(K)\asymp_{d,m}\prod_{p=1}^m l_p(K).
\tag{13}
\]
For \(m>\dim K\) both sides vanish. In particular \(l_1(K)\asymp_d V_1(K)\).

For \(\dim K\ge M\), each semiaxis through \(M\) is strictly positive. Real powers, including negative powers, preserve multiplicative comparability because each individual ratio in (13) lies between fixed positive constants. Define \(b_p=\sum_{m=p}^M a_m\), \(1\le p\le M\). Then
\[
P(K)\asymp\prod_{p=1}^M l_p^{b_p}.
\]
By homogeneity \(\sum_{p=1}^M b_p=\sum_m ma_m=0\), and \(s_k=\sum_{p=k+1}^M b_p\). The exponent of \(l_1\) in \(\prod_{k=1}^{M-1}(l_{k+1}/l_k)^{s_k}\) is \(-s_1=b_1\), that of \(l_p\) for \(1<p<M\) is \(s_{p-1}-s_p=b_p\), and that of \(l_M\) is \(s_{M-1}=b_M\). We have proved the exact multiplicative factorization up to fixed comparability constants:
\[
\boxed{\quad
P(K)\asymp \prod_{k=1}^{M-1}\left(\frac{l_{k+1}(K)}{l_k(K)}\right)^{s_k}.
\quad}
\tag{14}
\]
Every base is at most one. Therefore (6) suffices for boundedness. If \(s_k<0\), take the full-dimensional box of semiaxes one through coordinate \(k\), and semiaxes \(t\) on all remaining coordinates, with \(t\downarrow0\). Each \(V_m\asymp t^{(m-k)_+}\), by the box formula. Thus \(P\asymp t^{s_k}\to\infty\). This proves necessity, including boundedness on the subclass normalized by \(V_1=1\), since scaling does not change \(P\).

We shall use a second consequence of (14). When every \(s_k>0\), set \(s_*=\min_k s_k\). Then
\[
P(K)\le C\left(\frac{l_M(K)}{l_1(K)}\right)^{s_*}.
\tag{15}
\]
Indeed replacing each exponent by the smaller \(s_*\) increases the product, and the successive ratios telescope. Upon setting \(P=0\) for \(\dim K<M\), this remains valid with \(l_M=0\). Notice that a lower bound with \(s_*\) is neither asserted nor needed.

## 4. Axis control and the pointwise strata

We first derive the needed two elementary Hausdorff control facts; neither assumes the John ellipsoids depend continuously on the body.

Suppose \(L\subset K+tB^d\) and both sets are nonempty compact convex. Then for every \(1\le p\le d\) the axes satisfy
\[
l_p(L)\le d\,l_p(K)+t.
\tag{16}
\]
To see this let \(F\) be spanned by the last \(d-p+1\) principal directions of \(E_K\), using arbitrary orthonormal extensions to null directions for degenerate \(K\). The projection \(P_F K\) lies in a ball of radius \(d\,l_p(K)\) centered at \(P_F c_K\); consequently \(P_F L\) lies in a ball of radius \(d\,l_p(K)+t\). The ellipsoid \(E_L\subset L\), written \(c_L+A_LB^d\) with \(A_L\) PSD and singular values \(l_p(L)\), has projected diameter \(2\|P_F A_L\|_{\mathrm{op}}\). This is at most the diameter of the containing projected ball. The min–max formula for singular values gives \(l_p(L)\le\|P_F A_L\|_{\mathrm{op}}\) for every such \(F\) (or use the dimension intersection of \(F\) with the top \(p\)-dimensional eigenspace of \(A_L\), and adjoint norm). This proves (16).

Next fix \(K_0\) with affine dimension \(k\). It contains a relative closed \(k\)-ball of some radius \(r_0>0\) in its affine span. If \(d_H(L,K_0)<r_0/2\), then
\[
l_k(L)\ge r_0/(2d)>0.
\tag{17}
\]
Indeed, if \(F\) is the span of the last \(d-k+1\) axes of \(E_L\), it has a nonzero intersection with the \(k\)-dimensional direction space of \(K_0\). Choose a unit vector \(u\) in the intersection. The width of \(K_0\) along \(u\) is at least \(2r_0\). Since the support functions of \(L,K_0\) differ uniformly by at most \(d_H(L,K_0)\), the width of \(L\) along \(u\) is at least \(r_0\). Its John outer ellipsoid bounds that width by \(2d l_k(L)\). This proves (17) and applies even to initially degenerate competitors. From (16),
\[
l_{k+1}(L)\le t,\qquad t=d_H(L,K_0),
\tag{18}
\]
because the corresponding reference axis vanishes. Furthermore all first \(k\) axes lie in fixed positive lower and upper bounds, by (16), (17). In particular their successive ratios through index \(k-1\) stay bounded away from zero.

If \(k<M\), assume (7). In (14) the factors at indices \(<k\), with arbitrary signed exponents, are bounded above uniformly near \(K_0\). The \(k\)th factor is at most \(C t^{s_k}\) by (17)–(18), and the later factors are at most one because their exponents are nonnegative. This proves (8). Along \(L=K_0+tB^d\) Hausdorff distance is exactly \(t\) by support-function addition. The intrinsic Steiner coefficient identity
\[
V_m(K+tB^d)=\sum_{h=0}^m c_{d,m,h} t^h V_{m-h}(K),
\quad c_{d,m,0}=1,\quad c_{d,m,h}>0
\tag{19}
\]
follows by applying (1) twice to the same parallel body and comparing coefficients in the offset variable. In fact
\(c_{d,m,h}=\binom{d-m+h}{h}\kappa_{d-m+h}/\kappa_{d-m}\).
For \(m\le k\), this yields \(V_m(K_0+tB)\to V_m(K_0)>0\). For \(m>k\), all terms with \(h<m-k\) vanish, and the leading coefficient \(c_{d,m,m-k}V_k(K_0)\) is positive; hence
\[
V_m(K_0+tB)\sim c_{d,m,m-k}V_k(K_0)\,t^{m-k}.
\]
Substitution in (4) gives
\[
P(K_0+tB)\sim C(K_0,a)\,t^{s_k},\qquad C(K_0,a)>0.
\tag{20}
\]
This proves sharpness at the reference \(K_0\), even when the pointwise exponent \(s_k>1\).

We next show that the failures in Theorem 1(ii) are exhaustive at every reference body, not just specially chosen boxes. For this we may choose orthonormal axes of an inscribed ellipsoid in the affine hull of \(K_0\), and an orthogonal extension \(e_{k+1},\ldots,e_d\). For any ordered \(0<t_d\le\cdots\le t_{k+1}\to0\) set
\[
L(t_\cdot)=K_0+\sum_{p=k+1}^d [-t_p,t_p]e_p .
\tag{21}
\]
These are full-dimensional bodies tending to \(K_0\); their Hausdorff distance is at most \(\sqrt{d-k}\,t_{k+1}\). Their first \(k\) directions have fixed inner and outer boxes with comparable positive edge lengths (translated to the John center), and their other edges have lengths \(2t_p\). The box comparison as in (13) gives
\[
V_m(L(t_\cdot))\asymp \prod_{p=k+1}^{m}t_p
\quad (m>k),\qquad V_m(L(t_\cdot))\asymp1\quad(m\le k),
\]
with constants independent of the \(t_p\). Algebraically this factorizes to
\[
P(L(t_\cdot))\asymp t_{k+1}^{s_k}
\prod_{\ell=k+1}^{M-1}(t_{\ell+1}/t_\ell)^{s_\ell}.
\tag{22}
\]
If \(s_k<0\), (20) diverges. If some later \(s_\ell<0\), choose \(t_{k+1}=\cdots=t_\ell=t\) and \(t_{\ell+1}=\cdots=t_d=t^N\) with \(N>1\) so large that \(s_k+(N-1)s_\ell<0\). Equation (22) then diverges. This covers all the negative-tail cases claimed.

If \(s_k=0\) and all later exponents are nonnegative, then because \(s_{M-1}=a_M\ne0\), there must be a later strictly positive exponent (the case \(k=M-1\) and \(s_k=0\) is impossible). By (20), isotropic additions \(K_0+tB\) tend to a positive finite limit. Choose the hierarchical additions just used with \(\ell>k\) such that \(s_\ell>0\), and \(N>1\). Equation (22) tends to zero. Thus the limit is path dependent. It follows that (7) is necessary and sufficient.

If \(k\ge M\), all the intrinsic volumes needed in (4) are bounded away from zero near \(K_0\). Each is locally Lipschitz in the Hausdorff distance: for two nearby \(K,L\), their inclusions in each other's \(t\)-parallel bodies, \(t=d_H(K,L)\), give a difference bound by (19) with all lower intrinsic volumes uniformly bounded. The positive-variable map \((x_1,\ldots,x_M)\mapsto \prod x_m^{a_m}\) is Lipschitz on the resulting compact rectangle bounded away from zero. This proves local Lipschitz continuity claimed above. It also establishes Theorem 1(ii) in its entirety.

It now follows immediately that a global finite continuous extension exists if all \(s_k>0\) for \(k<M\), by setting it zero for such dimensions and using (8), including sequences of already-degenerate bodies for which \(P=0\). Conversely a negative exponent precludes a finite limit at a rank where it occurs, and if every exponent is nonnegative but some is zero the preceding hierarchical argument precludes continuity at that rank. The extension, when it exists, is unique since \(K+tB^d\) is full dimensional for every \(t>0\).

Finally no nonconstant homogeneous monomial of the continuous class can extend continuously to a singleton: dilation of any fixed body about that point tends to the point but preserves its functional value. For distinct values choose a full-dimensional body with positive value and a sufficiently thin box with small value, by (9), (20). This argument also shows why the \(V_1\) scale in (5) is necessary.

## 5. Sharp uniform Hausdorff power

Assume (9) and use the unique extended \(P\). First take nested sets \(K\subset L\) with \(V_1(K)>0\). By simultaneous dilation suppose \(V_1(K)=1\), and write \(t=d_H(K,L)\). If \(t\ge1\), boundedness from (14) proves the desired inequality with a uniform constant. If \(t=0\), the sets coincide. Suppose \(0<t<1\). We have \(L\subset K+tB\) and (16).

Let \(l=l_M(K)\), with \(l=0\) if \(\dim K<M\). If \(l\le t\), then \(l_M(L)\le(d+1)t\). Both first axes are bounded below by a constant using (13), since \(V_1(L)\ge V_1(K)=1\). Thus (15) or the zero extension gives
\[
|P(L)-P(K)|\le P(L)+P(K)\le C t^{s_*}\le C t^\beta.
\tag{23}
\]
Here \(\beta=\min(1,s_*)\) and \(t<1\). This includes degenerate \(K\) or \(L\).

In the remaining case \(l>t\), both sets have dimension at least \(M\). For \(m\le M\) and \(1\le h\le m\), (13) including \(V_0=1\) gives
\[
\frac{V_{m-h}(K)}{V_m(K)}
\le C_{d,m} (l_{m-h+1}\cdots l_m)^{-1}\le C_{d,m} l^{-h}.
\]
By (19), inclusion, and \(t/l<1\), it follows that
\[
0\le e_m:=\frac{V_m(L)-V_m(K)}{V_m(K)}\le C t/l.
\tag{24}
\]
The ratio \(P(L)/P(K)=\prod_{m=1}^M(1+e_m)^{a_m}\). All \(e_m\) lie in a fixed compact positive range, and the smooth map on this rectangle has bounded derivative; hence
\[
|P(L)-P(K)|\le C (t/l)P(K)
\le C t\, l^{s_*-1},
\tag{25}
\]
by (15) and \(l_1(K)\asymp1\). If \(s_*\le1\), \(l>t\) makes the right-hand side at most \(C t^{s_*}\). If \(s_*>1\), use \(l\le l_1(K)\le C_d\) to bound it by \(Ct\). This proves the asserted Hölder bound for nested sets on restoring scale \(V_1(K)\).

For arbitrary positive-dimensional \(K,L\), let \(H=\operatorname{conv}(K\cup L)\). Because \(L\subset K+tB^d\) and \(K+tB^d\) is convex, \(K\subset H\subset K+tB^d\), and likewise \(L\subset H\subset L+tB^d\). Both nested distances are at most \(t=d_H(K,L)\). Apply the nested estimate separately to \((K,H)\) and \((L,H)\) and use the triangle inequality. This proves (10).

For sharpness first suppose \(s_*\le1\) and pick \(1\le k<M\) attaining the minimum. Let \(K_0\) be any fixed rank-\(k\) set with \(V_1(K_0)=1\) and centered at the origin in its affine hull. Along its positive \(t\)-parallel bodies, \(P\asymp t^{s_*}\) by (20) but \(P(K_0)=0\). Normalization of these parallel bodies by their first intrinsic volume preserves \(P\) and changes their Hausdorff distances to \(K_0\) by at most a constant times \(t\), since \(V_1(K_0+tB)=1+V_1(B)t\) from (19), and the original bodies have uniformly bounded circumradius. If one wishes to exhibit sharpness using only pairs of full-dimensional normalized bodies, take the normalized \(t\)-parallel and \(t^2\)-parallel bodies. Their mutual distance is \(O(t)\) by the same comparison and their functional difference is at least \(c t^{s_*}\) for small \(t\), by (20). Therefore no power larger than \(s_*\) is possible.

If \(s_*>1\), the maximal admissible exponent is one, and we explicitly rule out a larger exponent rather than treating one as a convention. On the family of full-dimensional boxes \(K(z)=[-1,1]\times[-z,z]^{d-1}\), \(0<z\le1\), the monomial is a smooth function of \(z\): each intrinsic volume is a positive polynomial for \(z>0\). It is nonconstant because its limit at zero is zero by \(s_1>0\), whereas its value at one is positive. It has nonzero derivative at some \(z_0>0\) by the mean-value theorem. The family normalized to \(V_1=1\) is locally Lipschitz in \(z\) (the side lengths and normalization are smooth), and its monomial values are unchanged. Their differences from the reference \(z_0\) have size at least \(c|z-z_0|\) for nearby \(z\). Thus no Hölder exponent larger than one works. Combining all cases completes Theorem 1(iii).

## 6. Application to ratios and rank-dependent singularities

For the ratio (2) use \(M=j\), \(a_j=1/j\), \(a_i=-1/i\) and all other \(a_m=0\). Then for \(1\le k<j\),
\[
s_k=\frac{(j-k)}j-\frac{(i-k)_+}{i}
=\begin{cases}
k(1/i-1/j),&k<i,\\
(j-k)/j,&k\ge i.
\end{cases}
\]
All are positive. When \(i\ge2\) the minimum of the increasing first range is \(1/i-1/j\) at rank one; the minimum of the decreasing second range is \(1/j\) at rank \(j-1\). The \(i=1\) case has only the second range and minimum \(1/j\). These numbers are all at most one, giving (11) and (12) by Theorem 1.

In particular, the worst possible Hausdorff sensitivity comes either from degeneration to a segment, or from degeneration to a \((j-1)\)-dimensional set. Both mechanisms really occur, with matching constants to powers along parallel expansions of arbitrary reference sets of the respective ranks. This distinguishes the intermediate-rank regime from a rough bound based solely on a global Lipschitz estimate for the numerator and a small denominator. The quotient \(\Delta(K,L)\) permits arbitrary original scales, and (10) gives the full symmetric estimate even on unrelated nonnested convex sets.

For comparison, the source estimate \(C\delta^{(j-i)/(ij(j-1))}\) was one-sided and obtained by combining a general Alexandrov–Fenchel ratio bound with a global absolute estimate on the numerator from Steiner padding. Our axis factorization exposes the full collapse stratification and ensures a sharp relative estimate when no new dimension is being resolved at the relevant perturbation scale.

The result also classifies bounded but globally discontinuous monomials. For example in dimension at least three, \(P=V_1V_3/V_2^2\) is homogeneous, with \(s_1=0\), \(s_2=1\). It is bounded but has no continuous extension at a segment: equal transverse padding gives a nonzero limit, increasingly unequal transverse axes give zero. The classification is not a claim that all homogeneous ratios are continuous; the strictness conditions distinguish precisely the real exponent monomials for which this is true.

## 7. References and scope

- G. Bonnet, P. Calka and M. Reitzner, *Cells with many facets in a Poisson hyperplane tessellation*, Advances in Mathematics 324 (2018), 203–240, DOI 10.1016/j.aim.2017.11.016. Preprint arXiv:1608.07979v1 (2016), pp.14–15, Lemma 3.5 and immediately preceding open problem. https://arxiv.org/pdf/1608.07979. Their intrinsic-volume ratio question, and one-sided partial bound, are the explicit source.
- F. John, *Extremum problems with inequalities as subsidiary conditions*, in Studies and Essays Presented to R. Courant on his 60th Birthday (1948), 187–204. John's ellipsoid theorem is classical and is the only compact-shape comparison input for our factorization.
- R. Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, 2nd expanded edition, Cambridge University Press, 2014. Steiner expansion, intrinsic-volume monotonicity and orthogonal-box formula are standard.

The theorem concerns real monomials of Euclidean intrinsic volumes and all compact convex sets, allowing lower dimension but excluding singletons from the global normalized statement. It does not assert the corresponding result for arbitrary mixed-volume inputs, nonconvex sets, nonlinear combinations whose monomial cancellation can change their asymptotics, or improved Poisson facet-count probabilities without further argument.
