# Exact maximum shadow-covering volume behind a simplex in every dimension, and a counterexample to the conjectured tetrahedron extremizer

Independent internal mathematical audits passed, 26 December 2026. Priority provisional; no external peer review.

## 1. Source and main result

Let \(K,L\subset\mathbb R^n\) be convex bodies. Write \(K\preceq_{\mathrm{sh}}L\) if for every unit vector \(w\), the orthogonal projection \(L_w\) on \(w^\perp\) contains a translate of the corresponding projection \(K_w\). This is the "shadow covering" or "hides behind" relation, with direction-dependent translations and no rotation. 

The exact source C. Chen, T. Khovanova, D. A. Klain, *Volume bounds for shadow covering*, Trans. Amer. Math. Soc. 366 (2014), 1161–1177, DOI10.1090/S0002-9947-2013-05855-2, arXiv:1109.1619, https://arxiv.org/pdf/1109.1619 , §7 (preprint pp16–17), conjectures the broad volume bound \(V_n(K)\le [n/(n-1)]V_n(L)\), asks for exact particular-dimensional and codimension constants, and specifically conjectures that the maximum ratio in dimension three is about 1.1634 from its equation (14) involving tetrahedron/reflection interpolation (journal numbering (7.3)). It suggests analogous simplex-reflection interpolations should provide the best bounds in higher dimensions. The corresponding interpolation family was examined by Christina Chen, *Maximizing Volume Ratios for Shadow Covering by Tetrahedra*, arXiv:1201.2580 (2012), https://arxiv.org/abs/1201.2580. The source already knows the exact unrestricted two-dimensional maximum \(3/2\), attained for triangular container and the half difference body; that known case is credited.

We determine the exact largest possible \(V_n(K)/V_n(L)\) for every fixed simplex \(L\), and the unique maximizer up to translation. The result disproves the source's specifically proposed tetrahedron/reflection extremizer and its conjectured numerical three-dimensional maximum, while **not** determining the optimum over arbitrary \(L\) in dimensions \(n\ge3\) or proving or disproving the weaker conjectured general \(n/(n-1)\) bound.

Theorem. For \(n\ge2\), if \(L\) is any full-dimensional \(n\)-simplex and \(K\preceq_{\rm sh}L\), then
\[
 \boxed{\frac{V_n(K)}{V_n(L)}
 \le S_n=\frac{n}{n-1}
 \left(2-\left(\frac{n}{n+1}\right)^{1/(n-1)}\right)^{-(n-1)}.}
\tag{1}
\]
The bound is attained, and the maximizing convex body is unique up to translation for each fixed \(L\).

More explicitly identify \(L\), by an affine change of coordinates and ignoring translation, with the centered standard simplex in the \(n\)-dimensional hyperplane \(H=\{x\in\mathbb R^m:\sum_i x_i=0\}\), where \(m=n+1\):
\[
 L=\{x\in H:x_i\ge-1/m\ \ (1\le i\le m)\}.
\]
Set
\[
 r=\left(\frac{m-1}{m}\right)^{1/(m-2)},\quad
 \lambda_*=\frac{2(1-r)}{2-r},\qquad
 a_*=\frac{1+\lambda_* /(m-2)}{m},\quad b_*=1-(m-2)a_*.
\]
Then the unique maximizing body centered at the origin is
\[
 P(a_*,b_*)=\{x\in H:x_i\ge-a_*,\quad x_i+x_j\ge-b_* \text{ for all }i<j\}.
\tag{2}
\]
In dimension three, (1) is \(S_3=6/(4-\sqrt3)^2\), approximately 1.1665. A particularly simple rational shadow-covering witness has \(a=9/32,b=7/16\), ratio exactly \(597/512=1.166015625\). Moreover for every \(n\ge3\), any nontrivial interpolation \(uL+v(-L)\), \(u,v>0\), \(u+(n-1)v=1\), is strictly contained in a larger body that hides behind the same simplex and has larger volume. In particular the source's equation (14) example is not optimal, even among bodies behind its own fixed tetrahedron.

## 2. Affine invariance and symmetrization

For line \(\mathbb Rw\) in an \(n\)-dimensional Euclidean space, the projection containment up to translation is precisely the condition
\[
 K+c\subset L+\mathbb Rw
\tag{3}
\]
for some vector \(c\) depending on \(w\). Indeed project the inclusion, or lift the projected translation to the ambient space and use that equality of the projected coordinates means difference in \(\mathbb Rw\). Thus the relation holding for all directions is affine invariant: an invertible linear map acts on all lines bijectively, and separate translations of \(K,L\) do not matter. Volume ratio is also affine invariant. Any simplex can therefore be transformed to the centered standard \(L\) above, which is invariant under every permutation of the \(m\) coordinates.

The class of bodies hidden behind fixed \(L\) is closed under Minkowski convex combinations. For each direction, separately translate each projection inside \(L_w\); average the translations and use convexity of \(L_w\). It follows that if \(K\preceq_{\rm sh}L\), then its permutation average
\[
 \bar K=(1/m!)\sum_{\pi\in S_m}\pi K
\]
is hidden behind \(L\), invariant under all permutations, and \(V_n(\bar K)\ge V_n(K)\) by Brunn–Minkowski and the isometric coordinate action. If \(K\) is full-dimensional and equality holds, the strict equality case of Brunn–Minkowski implies that all its permutation images are translates: equality of their volumes means any homothety ratio is one. One may first translate \(K\) to centroid zero; then the permutation images all have centroid zero, so equality forces them all identical. For optimal positive-volume bodies it therefore suffices to consider permutation-invariant compact convex \(K\subset H\), and proving uniqueness in this invariant class also proves uniqueness up to translation in the original class. Lower-dimensional \(K\) has zero volume and cannot be optimal since \(L\) itself is feasible. We use the standard BM equality theorem for full-dimensional compact convex bodies.

## 3. Complete reduction of the invariant problem to two support values

For invariant full-dimensional \(K\), let
\[
 a=\max_{x\in K}(-x_1),\qquad b=\max_{x\in K}(-x_1-x_2).
\]
These are independent of the distinct indices chosen, and strictly positive: \(K\) contains \(0\) by averaging each orbit, and its full-dimensionality and permutation invariance place \(0\) in its interior (alternatively, average an interior point over all permutations). Clearly \(K\subset P(a,b)\). Also
\[
 \frac{m-2}{m-1}a\le b\le2a. \tag{4}
\]
The upper bound sums two single-coordinate inequalities. For the lower, take an extremal vector \(x\in K\) with \(x_1=-a\). Its remaining coordinates sum to \(a\), so some \(x_j\le a/(m-1)\). Then \(-x_1-x_j\ge a(m-2)/(m-1)\), and invariance makes the same \(b\) bound all pairs.

A further necessary condition is
\[
 (m-2)a+b\le1. \tag{5}
\]
To see it, use shadow direction \(w=e_1-e_2\in H\). By (3) and the displayed description of \(L\), there is a vector \(c\in\mathbb R^m\), \(\sum_i c_i=1\), such that for every \(x\in K\) some real \(\tau\) has all \(x_i+c_i+\tau w_i\ge0\). (We incorporated the constant \(1/m\) into the translate.) For \(j\ge3\), this forces \(c_j\ge a\); adding the first two inequalities, it also forces \(c_1+c_2\ge b\). Summing yields (5).

Crucially these necessary conditions already guarantee feasibility of the whole circumscribing body \(P(a,b)\). We prove the general projection characterization first.

Lemma. For any compact \(D\subset H\) and nonzero \(w\in H\), projection containment behind \(L\) in direction \(w\) depends only on the support values of \(D\) in vectors that are negatives of one or two coordinate vectors with nonnegative weights.

Proof. As above, existence of a translated projection inclusion is equivalent to existence of \(c\) with \(\sum_i c_i=1\) such that each \(x\in D\) admits a scalar \(\tau\) with \(x_i+c_i+\tau w_i\ge0\) all \(i\). For \(w_i=0\) the condition is \(c_i\ge h_D(-e_i)\). There is at least one positive and one negative component of \(w\). Write \(p_i=w_i>0\) on the positive index set and \(q_j=-w_j>0\) on the negative set. The lower bounds on \(\tau\) are \(-(x_i+c_i)/p_i\) and the upper bounds \((x_j+c_j)/q_j\); their common interval is nonempty precisely when every lower bound is at most every upper bound. Multiplying by positive factors, this is
\[
 q_j(x_i+c_i)+p_i(x_j+c_j)\ge0
\]
for all opposite-sign pairs. Requiring for every \(x\in D\) is exactly
\[
 q_j c_i+p_i c_j\ge h_D(-q_j e_i-p_i e_j).
\tag{6}
\]
Here support functions of \(D\subset H\) can be evaluated in ambient \(\mathbb R^m\); adding multiples of the all-ones normal changes nothing. Thus the finite constraints above are necessary and sufficient on \(c\), proving the lemma. In particular two bodies with equal support values on all one- and two-coordinate nonpositive directions have identical translated projection feasibility behind \(L\) in **every** direction, not merely a sampled set of directions.

To apply it, put
\[
 v=2a-b,\qquad u=(m-1)b-(m-2)a,\qquad C=uL+v(-L).
\]
Both \(u,v\ge0\) by (4), and \(u+(m-2)v=(m-2)a+b\le1\) by (5). A direct evaluation at the simplex vertices \(e_i-\mathbf1/m\) gives
\[
 h_C(-e_i)=\frac{u+(m-1)v}{m}=a,\qquad
 h_C(-e_i-e_j)=\frac{2u+(m-2)v}{m}=b \quad(i\ne j).
\]
Moreover for any weighted pair \(\alpha\ge\beta\ge0\),
\[
 h_C(-\alpha e_i-\beta e_j)=(\alpha-\beta)a+\beta b.
\tag{7}
\]
Indeed the extrema for a single and corresponding pair are attained simultaneously: take point \(u(e_k-\mathbf1/m)-v(e_i-\mathbf1/m)\) with \(k\notin\{i,j\}\), which exists for \(m\ge3\). Its \(i\)-coordinate equals \(-a\) and \(i,j\) sum equals \(-b\). Since \(C\subset P(a,b)\), the latter body has support at least (7). Its defining inequalities also give the upper bound (7), by writing the two-coordinate functional as \((\alpha-\beta)(-x_i)+\beta(-x_i-x_j)\). Exchange \(i,j\) for the opposite weight ordering. The same equality for singles follows immediately. Thus \(C,P(a,b)\) have the identical supports required by the lemma.

We next verify \(C\preceq_{\rm sh}L\). For every \(w\), \(L_w\) is a full-dimensional convex body in dimension \(m-2\); its reflected copy \(-L_w\) admits a translate inside \((m-2)L_w\). This is the elementary general Minkowski asymmetry bound in dimension \(d=m-2\). For completeness choose a maximum-volume inscribed simplex \(T\) in a compact convex body \(B\subset\mathbb R^d\) (exists by compactness; nonzero volume by interior). If \(\lambda_i(x)\) are barycentric coordinates of any \(x\in B\) relative to \(T\), replacing simplex vertex \(i\) by \(x\) gives signed volume ratio \(\lambda_i(x)\), so \(|\lambda_i(x)|\le1\). With centroid \(g\) of \(T\), the point \((1+1/d)g-x/d\) has barycentric coordinates \((1-\lambda_i(x))/d\ge0\) and lies in \(T\subset B\). Multiplying by \(d\) gives \((d+1)g-B\subset dB\), as required. Apply to \(L_w\); projections commute with Minkowski sums, so \(C_w=u L_w+v(-L_w)\) after a translation lies in \((u+(m-2)v)L_w\), which admits a translate inside \(L_w\) because \(0\in L_w\) and scaling factor at most one. This proves feasibility of \(C\), and via the lemma and (7), feasibility of \(P(a,b)\).

We have thus shown a complete invariant reduction, not an approximation: every invariant hidden body is contained in a hidden \(P(a,b)\), with (4),(5), and conversely every positive \(a,b\) satisfying (4),(5) gives a hidden \(P(a,b)\). It is full-dimensional because the origin satisfies defining inequalities strictly; boundedness follows from coordinate lower bounds and sum zero. Any volume-maximizing body in the invariant class must coincide with its \(P(a,b)\): for two compact convex bodies with interior and proper containment, volume is strictly smaller (an exterior point of larger body and interior ball yield positive missing volume by convexity).

## 4. Exact volume integration and unique maximum

For \(a,b>0\) satisfying (4),(5), at the volume maximum (5) must be equality: if strict, scale both \(a,b\) proportionally upward until equality, preserving (4), which scales the feasible body \(P\) by a factor greater than one and increases volume. On the boundary therefore \(b=1-(m-2)a\). Condition (4) is then precisely
\[
 \frac{1}{m}\le a\le\frac{m-1}{m(m-2)}.
\tag{8}
\]
Translate \(y_i=x_i+a\); then \(P\) is the region \(y_i\ge0,\ \sum_i y_i=ma,\ y_i+y_j\ge2a-b\) for all pairs. Let \(z_i=y_i/(ma)\). This sends the containing simplex to \(\mathcal S=\{z_i\ge0,\sum_i z_i=1\}\) and sends the pair constraints to \(z_i+z_j\ge t\), where
\[
 t=\frac{2a-b}{ma}=1-\frac{1}{ma},\qquad 0\le t\le\frac1{m-1}
\]
by (8). The relative volume \(V_n(P)/V_n(L)\) equals \((ma)^{m-1}\) times the probability, for uniform \(z\in\mathcal S\), that its two smallest coordinates sum to at least \(t\) (equivalently all pair constraints). Uniform simplex probability is with respect to its \(m-1\) dimensional Euclidean volume; affine translation/scaling cancels all normalization.

Partition this event, up to zero-volume boundaries, into the case all coordinates at least \(t/2\), and the \(m\) cases where exactly one coordinate (say \(z_i\)) is below \(t/2\). Two below \(t/2\) are impossible. The first case has probability \((1-mt/2)^{m-1}\), by translating the minimums and scaling the simplex. Nonnegativity of this scale follows from \(m\ge3,t\le1/(m-1)\). In the other case, fix \(z_i=s\in[0,t/2]\); the remaining coordinates must each be at least \(t-s\). They then satisfy all mutual pair inequalities automatically, because \(2(t-s)\ge t\). Their available simplex sum after translating by \(t-s\) is \(1-s-(m-1)(t-s)=1-(m-1)t+(m-2)s\ge0\). The marginal density of \(z_i=s\) under uniform simplex is \((m-1)(1-s)^{m-2}\), obtained by the slice scaling or standard uniform-simplex integration, and conditional remaining probability is the ratio of slice volumes, namely \(\big[(1-(m-1)t+(m-2)s)/(1-s)\big]^{m-2}\). Multiplying and summing over the \(m\) choices, the second probability is exactly
\[
 \begin{aligned}
 m(m-1)\int_0^{t/2}(1-(m-1)t+(m-2)s)^{m-2}\,ds\\
 =\frac{m}{m-2}\left[(1-mt/2)^{m-1}-(1-(m-1)t)^{m-1}\right].
 \end{aligned}
\]
Thus the total probability is
\[
 \frac{2(m-1)}{m-2}(1-mt/2)^{m-1}-\frac{m}{m-2}(1-(m-1)t)^{m-1}.
\tag{9}
\]
This holds also at \(t=0\) and \(t=1/(m-1)\) by the formulas or continuity.

Set \(\lambda=(m-2)(ma-1)\in[0,1]\). Multiplying (9) by \((ma)^{m-1}\), using \(t=1-1/(ma)\), gives the exact objective
\[
 F_m(\lambda)=\frac{2(m-1)}{m-2}(1-\lambda/2)^{m-1}
 -\frac{m}{m-2}(1-\lambda)^{m-1}.
\tag{10}
\]
Its derivative is
\[
 F_m'(\lambda)=\frac{m-1}{m-2}
 \left[-(m-1)(1-\lambda/2)^{m-2}+m(1-\lambda)^{m-2}\right].
\]
The ratio \((1-\lambda)/(1-\lambda/2)\) strictly decreases continuously from 1 to 0; hence the derivative is positive until the unique zero where this ratio is \(r=((m-1)/m)^{1/(m-2)}\in(0,1)\), and negative thereafter. Solving gives \(\lambda_* =2(1-r)/(2-r)\in(0,1)\). At that zero \(1-\lambda_*/2=1/(2-r)\), \(1-\lambda_*=r/(2-r)\). Substitution into (10) and \(m r^{m-2}=m-1\) gives
\[
 F_m(\lambda_*)=\frac{(m-1)(2-r)}{(m-2)(2-r)^{m-1}}
               =\frac{m-1}{m-2}(2-r)^{-(m-2)}.
\]
Writing \(n=m-1\) proves (1) and the optimizer parameters stated in (2).

Every maximizing \(K\) has BM equality under its permutation average (otherwise the average improves it), and hence after centering is invariant. Then both the containing \(P\) and equality (5) arguments must be equalities, and the strictly unimodal exact objective forces the unique \(a_*,b_*\). The positive-volume containment equality forces \(K=P(a_*,b_*)\). Conversely this body feasible and attains (1). This completes the sharp maximum and uniqueness for fixed simplex container in all \(n\ge2\).

## 5. The proposed extremizer is strictly improvable

In dimension \(n=2\) (m=3) formula (1) gives \(3/2\) and the optimizer is the usual half difference-body hexagon of the triangle, the known case. For \(m\ge4\), take any shadow-covering interpolation \(C=uL+v(-L)\) with \(u,v>0,\ u+(m-2)v=1\). Its support parameters \(a=(u+(m-1)v)/m,b=(2u+(m-2)v)/m\) obey (4),(5). The complete projection lemma proves that \(P(a,b)\) is hidden and contains \(C\). Containment is strict: the vector
\[
 z=((m-1)b/2,-b/2,\ldots,-b/2)\in H
\]
belongs to \(P(a,b)\) because \(b\le2a\), pairs not containing the first entry have sum \(-b\), and pairs containing it have nonnegative sum. Its first coordinate exceeds the maximum first coordinate on \(C\), namely \(((m-1)u+v)/m\), by \((m-3)v/2>0\). Both bodies have interiors, so volume strictly increases. This applies directly to the prior tetrahedron example of equation (14): put \(L=-2\Delta\), \(u=s=(1+\sqrt{56})/11\in(0,1)\), \(v=(1-s)/2>0\); then its \(K=(1-s)\Delta+s(-2\Delta)=uL+v(-L)\) and \(u+2v=1\). Thus we strictly improve that exact example, without reliance on decimal comparisons.

For a reproducible purely rational witness in dimension 3, use \(\lambda=1/4\), \(a=9/32,b=7/16\) in (2). Formula (10) gives
\[
 F_4(1/4)=3(7/8)^3-2(3/4)^3=597/512.
\]
The actual optimum (1) equals \(6/(4-\sqrt3)^2\). No approximate computation is needed for the proof. In particular the source's conjectured exact global-maximizer pair and numerical value near 1.1634 are refuted, even holding the tetrahedron fixed. This does not establish that the new simplex pair is the best over general non-simplex \(L\), nor does it refute the weaker \(n/(n-1)\) conjecture.

## 6. Priority, classical ingredients, and scope

Source §7 and equation (14) directly checked Dec26 2026 from arXiv:1109.1619 (published journal numbering §7, equation (7.3)); Chen arXiv:1201.2580 explicitly examines only two specified families and obtains about 1.16. The known two-dimensional solution, general upper bound \(2.942\) and affine reformulation of shadow covering are credited; Brunn–Minkowski, its full-dimensional equality, and the general Minkowski asymmetry bound are classical and not claimed new. The distinct contributions here are the **exact** all-direction pair-support reduction for a simplex, the extremal circumscribed polytope, its explicit volume integration and optimizer uniqueness for every simplex, and strict improvement of the conjectured interpolation. Conventional exact-title/source, 'shadow covering simplex maximum volume pair support', 'shadow covering volume ratio 1.166', 'Chen Khovanova Klain conjecture' and source author webpages yielded no existing matching proof; exact arXiv ID GitHub search 1109.1619 returned no matching repository result. Specialist direct WRS/AIProofWatch gate remains independently pending, no exhaustive prior claim or blocked-route bypass. No new priority claim until that review; no external peer review, Lean verification or submission. The theorem gives a complete fixed-simplex answer and counterexample to the specific global conjecture, not arbitrary-container or higher-codimension exact optimum.

