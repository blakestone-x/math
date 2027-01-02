# Automorphism groups of norm cones: canonical Lorentz summands and the exact Lyapunov rank

## 1. Named problems and statements

Let \(V\) be an \(n\)-dimensional finite-dimensional real normed space, \(n\ge1\), with origin-symmetric closed unit ball \(K\). Its positive norm cone (special Bishop–Phelps cone) and the corresponding double cone are
\[
 C_+(K)=\{(x,t)\in V\oplus\mathbb R:t\ge\|x\|\},
 \qquad C_\pm(K)=C_+(K)\cup(-C_+(K)).
\]
M. S. Gowda and D. Trott, *On the irreducibility, Lyapunov rank, and automorphisms of special Bishop–Phelps cones*, J. Math. Anal. Appl. (2014), ask for the general Lyapunov rank and automorphism group of these cones; see §1 p. 3 (PDF page 3), and §5 p. 10 (PDF page 10) of their author preprint https://optimization-online.org/wp-content/uploads/2013/10/4083.pdf . They compute the rank for polyhedral and \(\ell_p\)-cones and describe certain subgroups; the general rank and group descriptions are distinct questions. The recent B.-S. Tam paper *Lyapunov ranks of convex cones revisited*, Linear Algebra Appl. 750 (2026), 1–23, DOI 10.1016/j.laa.2026.06.034, https://www.sciencedirect.com/science/article/abs/pii/S0024379526002855 , still credits those special rank computations and is concerned with other general cone properties.

The more recent MathOverflow question 501443 (Baylee V, 10 October 2025), https://mathoverflow.net/questions/501443/what-does-the-automorphism-group-of-a-norm-cone-look-like-in-general , conjectures that every non-Euclidean norm has no double-cone automorphisms beyond nonzero scalars and linear norm isometries. That conjecture has already been refuted by @sobrien032 in a Lean-checked example on 2 December 2026, https://lefttosolve.com/p/mo-501443 and https://github.com/lefttosolve2/open-math-agents/pull/132290 . The actual example is the norm \(\sqrt{x^2+\max(|y|,|z|)^2}\) with a nontrivial Lorentz boost in \((x,t)\), as explicitly documented in Cameron-Lyons's confirmation report https://github.com/lefttosolve2/open-math-agents/issues/356337 . We fully credit this example and do not claim a first counterexample or novelty for the elementary construction of a Lorentz subgroup in an \(\ell_2\)-sum. Our contribution is the converse structural classification and general exact rank.

Write \(\mathcal G(K)\) for the group of projective transformations preserving the proper compact convex body \(K\) in \(\mathbb{RP}^n\). A projectivity is defined on all of \(K\) when its image is \(K\) in the given bounded affine chart. Write \(I(V)\) for the compact group of linear norm isometries of \(V\). A nonzero Euclidean \(\ell_2\)-summand means a real linear decomposition \(V=E\oplus F\), with a positive inner product on \(E\) and a norm on \(F\), for which
\[
 \|x+y\|^2=|x|_E^2+\|y\|_F^2.
\]
The decomposition allows \(E=0\) or \(F=0\) when specified.

**Theorem A (canonical Lorentz splitting and the connected group).** Every finite-dimensional real normed space has a canonical maximal Euclidean \(\ell_2\)-summand \(E\), with a canonical complementary normed space \(F\) admitting no nonzero Euclidean \(\ell_2\)-summand. Set \(r=\dim E\), \(m=n-r\). The identity component of the projective automorphism group of \(K\) is exactly
\[
 \mathcal G(K)^0
 \simeq SO^+(r,1)\times I(F)^0 ,
 \tag{1}
\]
with its natural action on \(E\oplus F\oplus\mathbb R\): the time-oriented identity-component Lorentz group acts on \(E\oplus\mathbb R\), the compact norm-isometry group acts on \(F\), and the omitted factor is trivial when its dimension is zero. In particular the connected projective group is noncompact if and only if \(r>0\).

**Theorem B (full group in the noncompact-connected regime).** If \(r>0\), the set of interior projective centers of \(K\) is exactly \(\operatorname{int}K\cap E\). Moreover every projective automorphism is of the form
\[
 \mathcal G(K)\simeq O^+(r,1)\times I(F)
 \tag{2}
\]
in the same block representation; \(O^+(r,1)\) denotes all Lorentz isometries preserving the future time cone. There is no hidden quotient in (2). Consequently
\[
 \operatorname{Aut}(C_+(K))\simeq
 \mathbb R_{>0}\times O^+(r,1)\times I(F),\qquad
 \operatorname{Aut}(C_\pm(K))\simeq
 \mathbb R^*\times O^+(r,1)\times I(F)
 \tag{3}
\]
when \(r>0\). For \(r=0\) the connected group in (1) is exact but the full disconnected projective group need not be compact or affine; we do not give a classification of the possible discrete components in this theorem.

**Theorem C (exact Lyapunov rank of every norm cone; sharp non-Euclidean gap).** The Lyapunov rank of the special Bishop–Phelps cone in the sense of Gowda–Trott is
\[
 \boxed{\ \beta(C_+(K))
    =1+\frac{r(r+1)}2+\dim I(F)
    =1+r+\dim I(V).\ }
 \tag{4}
\]
Here group dimensions are Lie dimensions, unaffected by disconnected components. The same dimension is that of the automorphism Lie algebra of the double cone. In every non-Euclidean \(n\)-dimensional normed space, \(n\ge2\),
\[
 \beta(C_+(K))\le1+\frac{(n-1)(n-2)}2,
 \tag{5}
\]
and this bound is attained in every such dimension by the \(\ell_2\)-sum of an \((n-2)\)-dimensional Euclidean space and any non-Euclidean planar norm. Thus the gap \(2n-1\) from the rank \(1+n(n+1)/2\) of the full \((n+1)\)-dimensional Lorentz cone is sharp in the class of non-Euclidean norm cones.

The geometric ancestry is the projective-center theory of Paul Kelly and E. G. Straus, *On the projective centres of convex curves*, Canad. J. Math. 12 (1960), 568–581, DOI 10.4153/CJM-1960-050-7, https://www.cambridge.org/core/services/aop-cambridge-core/content/view/DB37A2C67A564C31BB96C5F70368C025/S0008414X00010208a.pdf/on_the_projective_centres_of_convex_curves.pdf . Their higher-dimensional Theorem 8 describes the center locus as a union of relatively discrete linear components, and Lemma 2 gives quadric components of sections containing a positive-dimensional center component. Soltan 2019, *Characteristic properties of ellipsoids and convex quadrics*, §12, also credits their related ellipsoid criteria. We make no first center-flatness, quadric-component or center-accumulation claim. The new structure below is an exact maximal norm-summand decomposition, automorphism group product, and rank identity for arbitrary centrally symmetric bodies without smoothness assumptions.

## 2. Basic projective group facts and the reflection grading

Use homogeneous coordinates \((x,t)\) in \(V\oplus\mathbb R\), with original affine chart \(t=1\). The affine origin is \([0:1]\). The projective body \(\mathcal G=\mathcal G(K)\) is a closed subgroup of \(\operatorname{PGL}_{n+1}(\mathbb R)\): if \(g_j(K)=K\) and \(g_j\to g\) in the projective group, continuity of the projective action and inversion gives \(g(K)\subset K\) and \(g^{-1}(K)\subset K\). Hence the closed Lie subgroup theorem applies. Its Lie algebra \(\mathfrak g\) identifies with a Lie subalgebra of \(\mathfrak{sl}_{n+1}(\mathbb R)\) by choosing the unique trace-zero representative of each projective Lie algebra element.

The central reflection \(R=\operatorname{diag}(-I_V,1)\) belongs to \(\mathcal G\). Conjugation by \(R\) preserves \(\mathfrak g\) and has square one. Thus
\[
 \mathfrak g=\mathfrak g_+\oplus\mathfrak g_-,
 \quad
 \mathfrak g_\pm=\{X\in\mathfrak g: RXR^{-1}=\pm X\}.
 \tag{6}
\]
In block form the even elements and odd elements respectively have the forms
\[
 X_+=\begin{pmatrix}S&0\\0&a\end{pmatrix},
 \qquad
 X_-=\begin{pmatrix}0&v\\ \ell&0\end{pmatrix},
 \tag{7}
\]
where \(S\in\operatorname{End}(V),a\in\mathbb R,v\in V,\ell\in V^*\). The brackets preserve the usual even/odd grading.

For an even element, its one-parameter projective flow on the chart is the affine linear map \(x\mapsto e^{t(S-aI)}x\). It preserves \(K\) for all \(t\). A linear automorphism of a compact body with interior preserves its volume, so the trace of \(S-aI\) is zero. Since our representative also has \(\operatorname{tr}S+a=0\), the two identities give \((n+1)a=0\). Consequently
\[
 \mathfrak g_+
 =\left\{\begin{pmatrix}S&0\\0&0\end{pmatrix}:S\in\mathfrak i(V)\right\},
 \tag{8}
\]
where \(\mathfrak i(V)=\operatorname{Lie}(I(V))\), the space of generators of linear norm isometries. The converse inclusion is immediate.

For an odd element, the map \(X_-\mapsto v\) is injective. In fact if \(v=0\) and \(\ell\ne0\), its flow is
\[
 \exp(sX_-)=\begin{pmatrix}I&0\\s\ell&1\end{pmatrix},
\]
acting by \(x\mapsto x/(1+s\ell(x))\) on the chart. Choose an interior point \(x\) of \(K\) with \(\ell(x)\ne0\). At time \(s=-1/\ell(x)\) its image is at infinity, impossible for a projectivity preserving the bounded body. Hence \(\ell=0\). Define
\[
 E=\{v:\exists \ell\text{ with }X_v=\begin{pmatrix}0&v\\\ell&0\end{pmatrix}\in\mathfrak g_-\}.
\]
It is a linear subspace; injectivity gives a unique linear map \(v\mapsto\ell_v\) on \(E\), such that
\[
 \mathfrak g_-=\{X_v:v\in E\}.
 \tag{9}
\]

The scalar \(\ell_v(v)\) is strictly positive for every nonzero \(v\in E\). Indeed let \(\lambda=\ell_v(v)\). On the invariant two-dimensional homogeneous plane spanned by \((v,0)\) and \((0,1)\), the flow of \(X_v\) applied to the origin vector has the exact expressions
\[
 \exp(sX_v)(0,1)=
 \begin{cases}
  (\sinh(s\sqrt\lambda)v/\sqrt\lambda,\ \cosh(s\sqrt\lambda)),&\lambda>0,\\
  (sv,\ 1),&\lambda=0,\\
  (\sin(s\sqrt{-\lambda})v/\sqrt{-\lambda},\ \cos(s\sqrt{-\lambda})),&\lambda<0 .
 \end{cases}
 \tag{10}
\]
This follows by summing the even and odd powers, since \(X_v^2\) is \(\lambda I\) on that two-plane. If \(\lambda=0\), the orbit of the interior origin is the unbounded line \(sv\) in the affine chart; if \(\lambda<0\), some denominator in (10) vanishes and the origin is mapped to infinity. Both contradict invariance of compact \(K\). Thus \(\lambda>0\).

Define a bilinear form \(B\) on \(E\) by \(B(v,w)=\ell_v(w)\). The odd-odd bracket is the even element
\[
 [X_v,X_w]
 =\begin{pmatrix}
    v\otimes\ell_w-w\otimes\ell_v &0\\
    0&\ell_v(w)-\ell_w(v)
   \end{pmatrix}.
 \tag{11}
\]
Its bottom scalar must vanish by (8), so \(B(v,w)=B(w,v)\). Equation (10) proves positive definiteness. Thus \(B\) is an inner product on \(E\). Put
\[
 F=\bigcap_{v\in E}\ker\ell_v.
 \tag{12}
\]
Since the restrictions of the \(\ell_v\) to \(E\) are all the inner-product dual functionals, \(V=E\oplus F\) as a direct sum. If \(E=0\) this definition means \(F=V\).

In orthonormal coordinates for \(B\) on \(E\), the odd generators \(X_v\) act on \(E\oplus\mathbb R\) exactly as the infinitesimal Lorentz boosts of the quadratic form \(t^2-|x|_E^2\), and vanish on \(F\). This follows at once from (9),(12) and \(\ell_v(x+y)=B(v,x)\).

## 3. Actual convex-body splitting

Suppose first \(r=\dim E>0\), and write points as \(x+y\), \(x\in E,y\in F\). For any unit \(u\in E\) and \(s\in\mathbb R\), the exponential of \(sX_u\) is a projective automorphism of \(K\). In homogeneous coordinates it has the formula
\[
 (x_\perp+x_\parallel u,\ y,\ t)
 \longmapsto
 \left(x_\perp+(\cosh s\,x_\parallel+\sinh s\,t)u,\
       y,\
       \sinh s\,x_\parallel+\cosh s\,t\right),
 \tag{13}
\]
where \(x_\parallel=B(x,u)\) and \(x_\perp=x-x_\parallel u\). This follows by exponentiating the standard two-dimensional boost on \((x_\parallel,t)\); its other coordinates are fixed.

For every \((x,y)\in K\) with time coordinate initially 1, the denominator in the affine image under (13) is
\[
 \cosh s+\sinh s\,B(x,u).
\]
It is positive for all real \(s\): it equals one at zero, varies continuously, and cannot vanish because \(K\) stays in the bounded affine chart. Hence \(|B(x,u)|\le1\) for every unit \(u\), or \(|x|_E\le1\). In particular an interior point has \(|x|_E<1\).

Let \(L=K\cap F\), the origin-symmetric unit ball of the restricted norm on \(F\). When \(F=0\) take \(L=\{0\}\) with its unique zero-dimensional norm. For \(|x|_E<1\), choose \(u=x/|x|_E\) if \(x\ne0\), and choose the boost with \(\tanh s=-|x|_E\); for \(x=0\) take the identity. In the affine chart (13) gives exactly
\[
 (x,y)\longmapsto \left(0,\frac{y}{\sqrt{1-|x|_E^2}}\right).
 \tag{14}
\]
Indeed the parallel numerator is zero and the time denominator is \(\sqrt{1-|x|_E^2}\). Invariance of \(K\) under this boost and its inverse proves
\[
 (x,y)\in K\quad\Longleftrightarrow\quad
 \frac{y}{\sqrt{1-|x|_E^2}}\in L
 \qquad(|x|_E<1).
 \tag{15}
\]
If \(|x|_E=1\) and \((x,y)\in K\), convexity and \(0\in K\) imply \((ax,ay)\in K\) for \(0<a<1\). Equation (15) gives \(ay/\sqrt{1-a^2}\in L\). Boundedness of \(L\) implies \(y=0\). Conversely \((x,0)\) for \(|x|_E=1\) lies in \(K\) by closure from \(|x|_E<1\) in (15). Thus
\[
 \boxed{\ K=\{(x,y)\in E\oplus F:|x|_E^2+\|y\|_F^2\le1\}.\ }
 \tag{16}
\]
Here \(\|\cdot\|_F\) is precisely the norm inherited from \(V\) on \(F\). This gives the asserted \(\ell_2\)-norm splitting by taking homogeneous Minkowski functionals. For \(r=0\) the formula is tautological with \(F=V\).

The extracted summand \(E\) is maximal and canonical. Conversely, suppose a nonzero vector \(w\) spans an exact Euclidean direct \(\ell_2\)-summand of \(V\), so there is a linear complement \(U\) with
\[
 \|a w+z\|^2=a^2\|w\|^2+\|z\|^2,\qquad a\in\mathbb R,\ z\in U.
\]
In these coordinates the norm cone satisfies \(t^2\ge a^2\|w\|^2+\|z\|^2\) with \(t\ge0\). The usual time-oriented Lorentz boosts on the \((a\|w\|,t)\) variables, identity on \(U\), preserve the positive cone, hence induce projective automorphisms of the symmetric section ball. Their infinitesimal generators are odd with translation component a nonzero multiple of \(w\) (time-to-\(V\) block), so \(w\in E\) by definition (9). Every vector in any Euclidean summand has a one-dimensional Euclidean summand of its own, using the orthogonal complement inside that summand. It follows that every Euclidean summand is contained in \(E\), and (16) proves that \(E\) itself is a Euclidean direct summand. In particular \(F\) admits no nonzero Euclidean \(\ell_2\)-summand, because one would combine with (16) and give such a vector in \(F\cap E=0\).

There is also a purely norm-intrinsic pointwise test for \(E\): a nonzero vector \(v\) is in \(E\) if and only if a linear functional \(b_v\) on \(V\) exists such that
\[
 \|z+a v\|^2=\|z\|^2+2a\,b_v(z)+a^2\|v\|^2
 \quad\text{for every }z\in V,\ a\in\mathbb R .
 \tag{17}
\]
For \(v\in E\) use (16) and the inner-product cross term, with \(b_v(z)=B(v,z_E)\). Conversely (17) implies \(b_v(v)=\|v\|^2\) by taking \(z=v\); the hyperplane \(\ker b_v\) is a complement of the line \(\mathbb Rv\), and (17) with \(z\) in this complement is exactly the one-dimensional Euclidean direct-summand identity. The preceding boost argument places \(v\) in \(E\). The functional in (17) is unique, since its value is determined for each \(z\) by subtracting the norm-square identities for \(a=1\) and \(a=-1\). By (16) this functional is \(\ell_v\), so (12) describes the canonical complement \(F\) purely via the original norm too. This identifies the maximal dimension \(r\) without referring to a choice of a norm model or a particular decomposition.

## 4. The identity component and the full group when \(r>0\)

We first determine the even algebra more precisely. For \(S\) in (8), the even-odd bracket is
\[
 \left[\begin{pmatrix}S&0\\0&0\end{pmatrix},X_v\right]
 =\begin{pmatrix}0&Sv\\-\ell_v\circ S&0\end{pmatrix}\in\mathfrak g_-.
 \tag{18}
\]
Thus \(S(E)\subset E\), and by uniqueness in (9),
\(\ell_{Sv}=-\ell_v\circ S\). This identity gives \(S(F)\subset F\) by (12) and also
\[
 B(Sv,w)+B(v,Sw)=0,\qquad v,w\in E.
\]
Hence \(S|_E\in\mathfrak{so}(E,B)\). The restriction \(S|_F\) generates linear isometries of \(L\) because the original flow preserves \(K\) and \(F\). Conversely any skew generator on \(E\) and any norm-isometry generator on \(F\) together preserve (16) and give an element of the even algebra. Therefore the even algebra is exactly
\[
 \mathfrak g_+=\mathfrak{so}(E,B)\oplus\mathfrak i(F)
\]
in the block form of (8). Combining with (9) shows that the full projective Lie algebra is the direct sum
\[
 \mathfrak g=\mathfrak{so}(r,1)\oplus\mathfrak i(F).
 \tag{19}
\]
The first summand includes the rotations of \(E\) from the even part and the \(r\) boost generators from the odd part; these span the usual Lorentz algebra. The second summand acts on \(F\) and commutes with it. Interpret \(\mathfrak{so}(0,1)=0\).

This algebra identity lifts exactly to the connected group. The homogeneous cone from (16) is
\[
 C_+(K)=\{(x,y,t):t\ge0,\ t^2-|x|_E^2\ge\|y\|_F^2\}.
 \tag{20}
\]
Every time-oriented Lorentz isometry of \(E\oplus\mathbb R\) and every norm isometry of \(F\), acting in independent blocks, preserves (20). The corresponding projective representation of the product is faithful: if its block matrix is a scalar, the Lorentz block has scalar of absolute value one by preservation of its form, and the time orientation forces the scalar to be \(+1\). Then the \(F\)-block is also the identity. In particular the connected subgroup generated by the block factor \(SO^+(r,1)\) and \(I(F)^0\) has Lie algebra (19). Since a connected Lie subgroup with the full Lie algebra of an ambient connected Lie group is open in that ambient group and hence equals it, this proves (1). For \(r=0\) it proves that the identity component is a compact group of linear norm isometries, without any assertion about components outside the identity. For \(r>0\) the Lorentz boosts are unbounded and the connected projective group is noncompact.

It is useful to record the full linear isometry group as well:
\[
 I(V)=O(E,B)\times I(F).
 \tag{21}
\]
Indeed any linear isometry of \(V\) is a projective automorphism commuting with the central reflection, so its conjugation preserves the odd algebra (9). In particular it preserves \(E\) and transforms \(\ell_v\) covariantly. More concretely, equation (17) is unchanged by any norm isometry \(A\); uniqueness of its linear functional gives \(b_{Av}(Az)=b_v(z)\). Taking \(z\in E\) proves \(B(Av,Aw)=B(v,w)\), and taking \(z\in F\) proves \(A(F)\subset F\). Its restriction to \(F\) is an isometry. Conversely any such block map preserves the split norm (16). This proves (21) for all \(r\).

### 4.1. Exact interior center locus when \(r>0\)

Call \(p\in\operatorname{int}K\) an interior projective center if some projective realization of \(K\) as a compact convex body in an affine chart is centrally symmetric about the image of \(p\). Equivalently it is the center of an interior projective point reflection of \(K\), i.e. a projective conjugate of the affine central reflection about zero. Only interior centers are considered here.

By (1), the orbit of zero under \(\mathcal G^0\) is exactly
\[
 \mathcal G^0\cdot0=\{(x,0): |x|_E<1\}.
 \tag{22}
\]
All these points are interior projective centers because zero is one and automorphisms preserve the property. We prove there are no others for \(r>0\).

We use the invariant group dimension
\[
 r=\dim\mathcal G^0-\dim C_{\max},
 \tag{23}
\]
where \(C_{\max}\) is any maximal compact subgroup of \(\mathcal G^0\). Indeed by (1) this group is a direct product \(SO^+(r,1)\times I(F)^0\). The compact subgroup \(SO(r)\times I(F)^0\) is maximal compact: in the Lorentz factor, \(SO(r)\) is a maximal compact subgroup (the usual Cartan decomposition or fixed-point characterization in hyperbolic space), and the other factor is fully compact. The dimensions of all maximal compact subgroups agree by the Cartan–Iwasawa–Malcev theorem for connected real Lie groups. Subtracting their dimensions gives
\(\dim SO^+(r,1)-\dim SO(r)=r\), valid also at \(r=1\) with \(SO(1)\) trivial. For \(r=0\), both sides of (23) are zero. This standard group invariant does not depend on the chosen projective chart or the chosen center.

Suppose \(p\) is any interior projective center of \(K\). By definition there is a projectivity carrying \(K\) to a compact centrally symmetric realization with \(p\) as the new affine zero. Apply §§2–4 to that realization. Its connected automorphism group is isomorphic to \(\mathcal G^0\), hence its Euclidean summand has dimension \(r\) by (23). Formula (22) in that chart says the connected-group orbit of its zero lies in a projective \(r\)-plane and fills the part of that plane in the body interior. Transporting back, \(\mathcal G^0\cdot p\) lies in a projective \(r\)-plane in the original projective completion. Since it contains \(p\) in the finite chart, its finite part is an affine \(r\)-plane.

If \(p=(x,y)\) in the original splitting coordinates had \(y\ne0\), choose a boost (14) moving it to \(p'=(0,y')\), with \(y'\ne0\) (the denominator is positive). This point remains in the same connected-group orbit. For any \(z\in E\) with \(|z|_E<1\), the inverse boost taking zero in the Lorentz factor to \(z\) takes \(p'\) to
\[
 \bigl(z,\sqrt{1-|z|_E^2}\,y'\bigr).
 \tag{24}
\]
Thus the orbit contains all these points. Choose a \(B\)-orthonormal basis \(u_1,\ldots,u_r\) of \(E\), and any \(0<\varepsilon<1\). The differences of the points in (24) at \(z=\varepsilon u_i\) and \(z=-\varepsilon u_i\) span \(E\). The midpoint of the pair with \(i=1\), minus the orbit point at \(z=0\), equals \((0,(\sqrt{1-\varepsilon^2}-1)y')\), which is nonzero and lies in the complementary direction \(F\). These affine differences show that the affine hull of (24) has dimension at least \(r+1\). This contradicts its containment in an affine \(r\)-plane. Therefore \(y=0\). Together with (22), this proves the full exact interior-center locus for \(r>0\).

The argument is compatible with the classical Kelly–Straus center-component theorem and strengthens the description in this centrally symmetric setting by an exact norm and group decomposition. It does not invoke their classification as a premise.

### 4.2. Every automorphism is a Lorentz block followed by a norm isometry when \(r>0\)

Let \(g\in\mathcal G\). It takes zero to an interior projective center. By §4.1 this point lies in (22), so a Lorentz boost \(b\in\mathcal G^0\) takes \(g(0)\) back to zero. Then \(h=b g\) is a projective automorphism of \(K\) fixing zero.

Any projectivity fixing zero and defined on all \(K\) is of form
\[
 h(x)=\frac{Ax}{1+c(x)}
\]
for an invertible linear \(A\) and a linear functional \(c\), with strictly positive denominator on \(K\). If \(q(x)=\|x\|\) is the gauge of the symmetric body, taking the positive radial boundary point \(x/q(x)\) through this map gives
\[
 q(Ax)=q(x)+c(x).
 \tag{25}
\]
Since both \(q(Ax)\) and \(q(x)\) are even in \(x\), \(c=0\). Consequently \(h=A\) is a linear norm isometry. By (21) it is an orthogonal map of \(E\) and an isometry of \(F\). The orthogonal block on \(E\) is a time-oriented Lorentz isometry with time coordinate fixed. Therefore \(g=b^{-1}h\) is in the indicated product of Lorentz and \(F\)-isometry blocks. Converse inclusion follows from (20); faithfulness was proved above. This gives (2), including all disconnected components.

An invertible linear cone automorphism of the positive cone is a positive scalar lift of its projective automorphism on \(K\): it preserves exactly the rays of the projective body. Conversely every projective automorphism of \(K\) has a unique lift preserving the positive cone and having absolute determinant one (choose the sign mapping the open future cone into itself, then choose a positive scalar). The blocks in (2) already have determinant of absolute value one: Lorentz isometries do, and a linear norm isometry preserves the volume of \(L\). Thus the scalar factor is independent and has no overlap with these blocks, proving the first identity in (3). For the double cone, any invertible linear automorphism permutes its two components of interior \(t>\|x\|\) and \(t<-\|x\|\). Composing with the scalar \(-I\) if necessary makes it preserve the positive cone, so the second identity in (3) follows. Their connected Lie algebra dimensions differ from the projective one by one scalar direction.

For \(r=0\), our conclusion (1) is limited to the identity component, which is compact and affine. There can be non-affine disconnected automorphisms, for instance logarithmically periodic two-dimensional symmetric bodies with discrete projective boosts (the construction in §2 of the companion Auerbach paper). Thus a general claim that the entire norm-cone group reduces to scalars and isometries for \(r=0\) would be false. One can describe its exact additional cosets using a direct gauge test, as follows; this is a parametrization rather than a classification of every possible discrete group.

Let \(p\in\operatorname{int}K\), let \(h_p\) be the Minkowski functional of \(K-p\), and let
\[
 H_p(x)=\frac{h_p(x)+h_p(-x)}2,\qquad
 f_p(x)=\frac{h_p(x)-h_p(-x)}2.
\]
Then \(p\) is an interior projective center if and only if \(f_p\) is linear. To see necessity, translate \(p\) to zero and write the pointed projective map to a centrally symmetric realization in the form used in (25); subtracting (25) and its version with \(-x\) makes the odd part linear. Conversely, when \(f_p\) is linear, the projectivity
\[
 \tau_p(x)=\frac{x}{1-f_p(x)}
\]
takes \(K-p\) onto the unit ball of \(H_p\). Indeed \(H_p\) is a norm, and at its original radial boundary point \(x/h_p(x)\), the denominator equals \(H_p(x)/h_p(x)>0\), so the image is \(x/H_p(x)\). Positivity holds on the entire compact body by convexity and radial segments from zero. The projectivity is invertible, takes the affine origin to zero, and maps all radial boundary points bijectively to the corresponding new radial boundary points. The whole bodies are therefore mapped onto each other.

Then \(p\in\mathcal G(K)\cdot0\) precisely when \(f_p\) is linear and the norm \(H_p\) is linearly isometric to the original norm. Necessity follows by composing an automorphism taking zero to \(p\) with translation by \(-p\) and \(\tau_p\); it becomes a pointed projectivity between centrally symmetric bodies, which is linear by the evenness argument (25). Sufficiency is obtained by reversing these maps. More explicitly, all \(g\in\mathcal G(K)\) with \(g(0)=p\) have the form
\[
 g=\operatorname{translate}(p)\circ\tau_p^{-1}\circ U,
 \tag{26}
\]
where \(U\) is any linear isometry from \((V,\|\cdot\|)\) to \((V,H_p)\). Equation (26) is an exact criterion in terms of the given norm for all the stabilizer cosets in any regime. In the \(r=0\) case it need not select just one point, and we do not assert a further simple universal discrete-group structure.

## 5. Exact rank and the sharp non-Euclidean gap

The Lie algebra of the positive cone automorphism group is the direct sum of the one-dimensional scalar algebra and the projective Lie algebra (19). This follows either from the unique determinant-normalized lifts above or from the usual identification of the projective Lie algebra with trace-zero matrices, with the scalar direction always present in the cone algebra. It is valid in every case, regardless of disconnected components.

By the standard Lyapunov rank identity used by Gowda and Trott (2014), the space of Lyapunov-like transformations of a proper cone is exactly the Lie algebra of its linear automorphism group; their rank \(\beta\) is its dimension. Equivalently the condition that both \(A\) and \(-A\) are cross-positive characterizes the two-sided one-parameter flows preserving the cone (the classical Schneider–Vidyasagar result), as recalled explicitly in Tam 2026. Thus (19) gives
\[
 \beta(C_+(K))=1+\dim\mathfrak{so}(r,1)+\dim I(F)
             =1+\frac{r(r+1)}2+\dim I(F).
\]
No extra scalar is hidden by the trace normalization: it is accounted for by the initial 1. By (21), \(\dim I(V)=r(r-1)/2+\dim I(F)\). Substituting proves the two equivalent formulas (4), fully determining the rank from the canonical Euclidean summand and the ordinary linear isometry group of the given norm. In particular the Lorentz cone (Euclidean norm) has \(r=n,F=0\) and rank \(1+n(n+1)/2\), as classically known.

We prove a sharp general non-Euclidean bound without any classification of compact Lie subgroups. The following elementary fact suffices.

**Lemma 5.1.** If a compact Lie group \(J\subset O(m)\), \(m\ge2\), is not transitive on the unit sphere, then
\[
 \dim J\le\frac{(m-1)(m-2)}2.
 \tag{27}
\]

**Proof.** Fix any unit vector \(v\), and let \(d=\dim(Jv)\). By the standard smooth orbit-stabilizer theorem for compact Lie group actions, its orbit is a compact smooth embedded submanifold, \(\dim J=\dim J_v+d\). It has \(d\le m-2\): an orbit of dimension \(m-1\) is open in the unit sphere by the local submanifold theorem, and also closed by compactness; since the sphere is connected for \(m\ge2\), it would be the entire sphere, against nontransitivity.

The orthogonal stabilizer \(J_v\) preserves the tangent space to its orbit at \(v\), which is a \(d\)-plane in \(v^\perp\), and its orthogonal complement there, of dimension \(m-1-d\). Its representation on \(v^\perp\) is faithful (it fixes \(v\)), so it embeds as a closed subgroup of \(O(d)\times O(m-1-d)\). Therefore
\[
 \dim J
 \le d+\frac{d(d-1)}2+
        \frac{(m-1-d)(m-2-d)}2.
\]
The right side is a convex quadratic function of \(d\), and hence is bounded above by the maximum of its values at the endpoints of the real interval \(0\le d\le m-2\). Both endpoint values are \((m-1)(m-2)/2\), yielding (27). The zero-dimensional factors are interpreted as trivial groups. \(\square\)

If \(V\) is non-Euclidean, its complementary summand \(F\) has dimension \(m=n-r\ge2\). Indeed \(m=0\) gives a Euclidean norm, and \(m=1\) would give another one-dimensional Euclidean summand and contradict maximality. The norm on \(F\) is non-Euclidean since otherwise it is itself a Euclidean summand. The compact linear isometry group \(I(F)\) can be realized as a subgroup of \(O(m)\) by averaging an inner product. It cannot be transitive on the unit sphere of that invariant inner product, since transitivity would make its norm ball a round Euclidean ball, a contradiction. Thus (27) gives
\[
 \beta(C_+(K))
 \le1+\frac{r(r+1)}2+\frac{(m-1)(m-2)}2
 =1+\frac{(n-1)(n-2)}2-r(m-2)
 \le1+\frac{(n-1)(n-2)}2.
\]
This is (5). Equality is attained for \(V=\mathbb R^{n-2}\oplus_2 F\) with \(F\) any non-Euclidean planar norm. Such a planar norm has no nonzero Euclidean direct summand: a one-dimensional Euclidean direct summand and its one-dimensional normed complement would together make the plane Euclidean, as would a two-dimensional summand. Lemma (17) or maximality in §3 then gives \(r=n-2\); \(I(F)\) has dimension zero by (27). Formula (4) gives precisely \(1+(n-1)(n-2)/2\). For \(n=2\) take the zero-dimensional Euclidean summand. Subtracting from the full Lorentz rank gives the sharp gap
\[
 \left(1+\frac{n(n+1)}2\right)
 -\left(1+\frac{(n-1)(n-2)}2\right)=2n-1.
\]

This supplies the exact general rank and a sharp non-Lorentz rank gap for special Bishop–Phelps cones. It does not assert the same gap for arbitrary proper cones not given by a norm, nor a classification of all possible disconnected automorphism groups in the no-Euclidean-summand case.

## 6. Prior results and scope

The 2014 Gowda–Trott paper explicitly treats special Bishop–Phelps cones, i.e. the positive norm cones in (20); its Theorem 5.1 identifies certain conjugate-pair-preserving automorphisms with positive scalars times linear norm isometries. Its other results concern polyhedral and \(\ell_p\)-cone ranks. The 2019 M. Ito and B. F. Lourenço paper *The automorphism group and the non-self-duality of p-cones*, arXiv:1808.01578, https://arxiv.org/abs/1808.01578 , gives the full group for the \(p\ne2\) cones. These special cases and the classical Lorentz group are explicitly credited. The later Tam 2026 article cited in §1 treats Lyapunov-like transformations and polyhedral ranks, and recalls prior \(p\)-cone and polyhedral special BP rank calculations. The sharp maximum of Lyapunov rank over all proper cones is the classical Lorentz-cone bound of M. Orlitzky, *Tight bounds on Lyapunov rank*, Theorem 6, https://michael.orlitzky.com/documents/papers/tight_bounds_on_lyapunov_rank.pdf ; we do not claim that maximum as new. Our gap (5) concerns the best rank strictly below the Lorentz case among all non-Euclidean norm cones, rather than an unrestricted bound for proper cones.

Recent nearby general cone theory includes A. Valiakhmetov, E. Obzherin, A. Chernov and R. Hildebrand, *Four-Dimensional Semi-Homogeneous Convex Cones: A Complete Classification*, arXiv:2611.00101v1, https://arxiv.org/html/2611.00101v1 , whose classification concerns four-dimensional cones with principal automorphism orbits of codimension at most one. This is a distinct hypothesis: the non-Euclidean three-dimensional norm of the LeftToSolve example yields a four-dimensional cone with connected automorphism group of dimension two by the present rank formula, hence cannot be semi-homogeneous. No novelty for the classical construction of Lorentz boosts in norm sums or for a first refutation of MO501443 is claimed.

The companion Auerbach paper's projectively-but-not-affinely equivalent symmetric smooth-away-from-poles examples are at https://github.com/blakestone-x/math/blob/579dadefb2fe14d86a86cba40f480255eb029313/Geometry/Auerbach-ScottishBook84-FullProjectivePlaneSectionEllipsoidCharacterization-AllDimensions-MomentTransverseLieLifting-20270102/proof.md , §2. This illustrates the importance of distinguishing the identity component from arbitrary discrete components. Classical Kelly–Straus and Marchaud results on projective centers are expressly acknowledged above. No claim is made to classify arbitrary convex bodies with no interior projective center, arbitrary projectively divisible domains, or the exterior projective centers.

Current focused priority and independent cold audits pending. No formal verification claim.
