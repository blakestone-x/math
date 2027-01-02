# Higher-order symmetric Brinkmann spaces with flat transverse geometry: all dimensions and the vacuum Einstein classification

2 January 2027 — all-order curvature-commutator descent.

## Abstract

For every dimension and every finite order, a Lorentzian Brinkmann metric with flat transverse slices and \(\nabla^rR=0\) is locally a polynomial plane wave. We do not assume that the screen connection is initially flat: the mixed null–screen components of curvature are arbitrary. The key is a finite-dimensional compact curvature-commutator descent. The curvature of the quotient screen connection is initially a null two-form valued in skew endomorphisms of the Euclidean screen. Repeated ordered pair antisymmetrization of its full covariant derivatives produces a sequence of positive-definite screen tensors. Null translations act trivially on these tensors, so the sequence is controlled by the compact skew action of the mixed screen curvature. Descending from the finite vanishing order forces this mixed curvature to be equivariant under its own action; an algebraic weak Bianchi identity then forces it to vanish. The screen connection is consequently flat and the all-order pp-wave theorem applies.

A principal consequence is the complete local classification of properly higher-order symmetric Einstein Lorentzian manifolds in every dimension: they are exactly the Ricci-flat polynomial plane waves with trace-free polynomial symmetric profile of the required proper degree. The corresponding classification holds for aligned pure-radiation Ricci tensors without the trace constraint. We use He’s arbitrary-order parallel-null-field theorem and the earlier all-order pp-wave theorem as credited inputs. General nonflat curved transverse Brinkmann spaces are not classified here.

## 1. Statements and scope

Let Lorentzian dimension be \(d+2\) with \(d\ge1\). A Brinkmann geometry means the presence of a smooth nonzero parallel null field \(p\) locally. Its screen bundle is the rank-\(d\) Euclidean vector bundle
\[
\mathcal S=p^\perp/\mathbb Rp
\]
with the metric connection induced by the Lorentzian Levi-Civita connection. The transverse flatness assumption of the following theorem is specifically the vanishing of the all-screen curvature:
\[
R(U,V,W,Z)=0\quad(U,V,W,Z\in p^\perp).
\tag{1}
\]
This is weaker than the pp-wave condition \(R(U,V)=0\) for \(U,V\in p^\perp\); in particular (1) does not imply that the screen bundle connection over the full spacetime is flat. In local general Brinkmann coordinates
\[
g=2\,du\,dv+h_u(x)+2\,du\,A(u,x)+2H(u,x)du^2,\quad p=\partial_v,
\tag{2}
\]
condition (1) means the Riemannian transverse slices \((N,h_u)\) are flat for every \(u\). The cross term \(A\) and the possible \(u\)-dependence of \(h_u\) are unrestricted.

**Theorem 1.** Let \((M,g,p)\) be a smooth Brinkmann geometry obeying (1), and let \(r\ge1\) be any finite positive integer. If \(\nabla^rR=0\), then the screen connection is flat, the geometry is a pp-wave, and every point has a local coordinate chart in which
\[
g=2\,du\,dv+|dx|^2+x^TA(u)x\,du^2,\qquad
A(u)=A(u)^T,\quad\deg A\le r-1.
\tag{3}
\]
Conversely every such metric satisfies (1) and \(\nabla^rR=0\). The actual order is proper for \(r\ge2\) exactly when \(\deg A=r-1\).

**Theorem 2.** In every Lorentzian dimension \(d+2\ge3\) and at every order \(r\ge2\), a connected smooth properly \(r\)-symmetric Einstein Lorentzian manifold is locally Ricci-flat and of the form (3) with
\[
\operatorname{tr}A(u)=0,\qquad\deg A=r-1.
\tag{4}
\]
Conversely every metric satisfying (3), (4) is properly \(r\)-symmetric and Ricci-flat. In dimension three the trace-zero scalar condition rules out proper order \(r\ge2\), as is consistent with the fact that Ricci-flat Lorentzian three-manifolds are flat.

The same result with no trace-zero requirement holds for properly \(r\)-symmetric Brinkmann geometries whose Ricci tensor is aligned pure radiation, i.e.
\[
\operatorname{Ric}=\phi\, g(p,\cdot)\otimes g(p,\cdot)
\tag{5}
\]
for a local parallel null field and arbitrary smooth real \(\phi\). In (3) it is automatically of that form with \(\phi=-\operatorname{tr}A\) in the stated curvature convention.

He [H26] recently proved global existence of a parallel null field for every properly higher-order symmetric connected simply connected Lorentzian manifold. His actual Theorem 1 and p. 5 distinguish this from classification of arbitrary higher-order Brinkmann metrics. We use that theorem in Theorem 2 on the universal cover. For Theorem 1 the parallel field is among the assumptions, so no such input is needed. In both theorems we invoke the earlier arbitrary-order pp-wave result [P27] for (3) once the pp-wave curvature condition is established. The proof of the new reduction is algebraic in the curvature and exact tensor identities; it does not rely on low-dimensional complex eigenpair arguments.

Low orders \(r=2,3\) and their full general-dimensional classification are classical [BSS13, G15]. The full all-order dimension-four result [D27] is a related earlier companion (with a direct two-dimensional flat-screen complex-curvature argument). Here we prove the flat-screen and Einstein classifications in arbitrary dimension. In particular no first low-order classification or general arbitrary-Brinkmann theorem is claimed.

## 2. Parallel quotient and elementary Lorentzian algebra

The curvature operator is \({\cal R}(X,Y)=[\nabla_X,\nabla_Y]-\nabla_{[X,Y]}\), and use the convention
\[
R(X,Y,V,W)=g({\cal R}(X,Y)W,V).
\]
Because \(p\) is parallel, \({\cal R}(X,Y)p=0\), hence by skewness and pair symmetry \(R\) vanishes upon inserting \(p\) in any slot. In particular \({\cal R}(p,X)=0\) for every \(X\).

The screen connection and projection are parallel constructions: \(p^\perp\) and \(\mathbb Rp\) are parallel subbundles. Let \(\mathcal F\) denote the skew-endomorphism-valued two-form given by the curvature of the screen connection. This is obtained from the full curvature by the parallel linear quotient operation
\[
\mathcal F(X,Y)[V]=[{\cal R}(X,Y)V]\quad(V\in p^\perp).
\tag{6}
\]
It follows that
\[
\nabla^r\mathcal F=0
\tag{7}
\]
under the theorem's curvature-derivative assumption. Here \(\nabla\) on endomorphism-valued tensors uses the induced screen connection on its values and the Lorentzian Levi-Civita connection in all tangent argument slots. Thus (7) is a full ordered covariant derivative statement in exactly the same sense as for \(R\).

We fix an arbitrary point of the Lorentzian manifold and work in its real tangent space. Choose a null vector \(q\) with \(g(p,q)=1\) and a Euclidean horizontal screen space \(E=\{p,q\}^{\perp}\) representing \(\mathcal S\). For this point denote its Euclidean inner product by \(\langle\cdot,\cdot\rangle\). Every curvature endomorphism kills \(p\), preserves \(p^\perp\), and induces a skew endomorphism on \(E\) via the quotient.

Condition (1) implies
\[
\mathcal F(X,Y)=0\quad(X,Y\in p^\perp),\qquad
\mathcal F(p,\cdot)=0.
\tag{8}
\]
For the first identity evaluate (6) by pairing with any representative in \(p^\perp\), and use (1). Thus there is a linear map
\[
P:E\longrightarrow\mathfrak{so}(E),\qquad P(X)=\mathcal F(q,X).
\tag{9}
\]
With (8), the entire curvature two-form is determined by this map. Changing \(q\) by a null-frame translation and the screen lift by a multiple of \(p\) leaves (9) unchanged under the quotient identification.

If \(U,V\in p^\perp\), the Lorentzian endomorphism \(A={\cal R}(U,V)\) has zero induced screen action by (8) and kills \(p\). Therefore it is a pure null translation in the following explicit sense:
\[
A p=0,\qquad A q\in E,\qquad A X\in\mathbb Rp\quad(X\in E).
\tag{10}
\]
Indeed skewness first implies \(Aq\in p^\perp\) and \(g(Aq,q)=0\), hence \(Aq\in E\). Its action on \(E\) modulo \(p\) is zero by (8), and it preserves \(p^\perp\), giving (10). Such an endomorphism acts as zero on the screen and on all its tensor powers. For a general \(A={\cal R}(q,X)\), the action on \(q\) remains in \(E\), and its action on \(Y\in E\) has screen component \(P(X)Y\) and possibly a multiple of \(p\).

Finally the algebraic curvature identities give the weak cyclic identity
\[
\langle P(X)Y,Z\rangle+
\langle P(Y)Z,X\rangle+
\langle P(Z)X,Y\rangle=0\qquad(X,Y,Z\in E).
\tag{11}
\]
For example pair the first Bianchi identity
\({\cal R}(X,Y)Z+{\cal R}(Y,Z)X+{\cal R}(Z,X)Y=0\)
with \(q\); using pair exchange and skew symmetry in the convention above, \(g({\cal R}(X,Y)Z,q)=R(X,Y,q,Z)=R(q,Z,X,Y)=-\langle P(Z)X,Y\rangle\). The cyclic sum gives (11). No special Petrov, field equation, holonomy classification, or dimension is used in this algebraic restriction.

## 3. Full curvature commutator iteration and the pair-support invariant

For any tensor field \(T\) with values in a metric vector bundle (with the given induced connection), define its two outermost derivative slots antisymmetrized without normalization by
\[
(\mathscr C T)(U,V;\cdots)
=(\nabla^2 T)(U,V;\cdots)-(\nabla^2T)(V,U;\cdots).
\]
The covariant Ricci identity is
\[
(\mathscr C T)(U,V;\cdots)=
({\cal R}(U,V)\cdot T)(\cdots).
\tag{12}
\]
For ordinary covariant slots of \(T\), the dot action is minus the sum of inserting the curvature endomorphism into each slot. On the screen endomorphism values it also acts by commutator with \(\mathcal F(U,V)\), because the curvature of the induced endomorphism connection acts by commutator:
\[
({\cal R}(U,V)\cdot T)(Z_1,\ldots,Z_m)
=
[\mathcal F(U,V),T(Z_1,\ldots,Z_m)]
-\sum_{i=1}^m T(Z_1,\ldots,{\cal R}(U,V)Z_i,\ldots,Z_m)
\tag{13}
\]
when \(T\) is screen-endomorphism-valued. This includes *all* previous derivative slots. Equation (12) follows from torsion freeness and the definition of curvature on tensor products. Equation (13) is the same identity for the induced endomorphism connection, not an assumption about derivatives of curvature being zero.

Set
\[
S_0=\mathcal F,\qquad S_{k+1}=\mathscr C S_k.
\tag{14}
\]
Thus \(S_k\) has \(2k+2\) covariant arguments, naturally organized into \(k\) ordered antisymmetrized derivative pairs and the last original curvature pair. It is antisymmetric in each pair. Since covariant derivatives commute with constant slot permutations, \(S_k\) equals the corresponding adjacent-pair antisymmetrization of the full ordered \(\nabla^{2k}\mathcal F\). In particular
\[
S_k=0\qquad(2k\ge r)
\tag{15}
\]
by (7). This is an exact full tensor identity. We do not replace any \(\nabla^{2k}\mathcal F\) by products of curvature with an unproved commutation of derivative order.

We next prove inductively that, at the point fixed in §2, every \(S_k\) obeys the following pair-support invariant:

* \(S_k\) vanishes if any slot is \(p\).
* \(S_k\) vanishes if both arguments of any one pair belong to \(p^\perp\).

These properties hold for \(S_0\) by (8). Suppose they hold for \(S_k\), and consider the new outermost pair \((U,V)\) in \(S_{k+1}\). If one of them is \(p\), its curvature endomorphism vanishes, so (12) gives zero. If both are in \(p^\perp\), their curvature is a pure null translation (10). It acts trivially on the screen endomorphism values in (13). On the old tensor slots, it acts trivially in total on \(S_k\): to see this by multilinearity, take each argument in \(\{q\}\cup E\cup\{p\}\). Any nonzero component of \(S_k\) can only have exactly one \(q\) and one screen vector in each pair, up to sign; two \(q\)'s in a pair vanish by antisymmetry. Inserting the endomorphism (10) in any pair of this type produces either two screen vectors or an argument \(p\), both zero by the induction hypothesis. For a component that has a \(p\) argument or a pair of two screen vectors, replacing other slots cannot remove that obstruction; inserting (10) in the \(p\) slot gives zero, and inserting it in an all-screen pair yields a \(p\) slot. For a component with a pair \((q,q)\), the full dot action of the endomorphism remains antisymmetric in that pair, so its evaluation there vanishes as well (equivalently the two insertion terms cancel). Therefore the dot action of a pure null translation on all components of \(S_k\) is zero. This proves the required vanishing when the new outermost pair is all in \(p^\perp\).

If any of the older pairs is in \(p^\perp\), then for any curvature endomorphism in (13), its action preserves \(p^\perp\); the obstructing pair stays in \(p^\perp\) in every summand. If any older slot is \(p\), every term either retains that slot or replaces it by zero. The value-action term in (13) acts on zero whenever one of these obstructions is present. Thus both vanishing properties pass to all slots of \(S_{k+1}\). This completes the induction.

This proof is pointwise and uses no covariant differentiation of the condition (1) inside the commutator iteration. By the pair-support invariant and antisymmetry, each \(S_k\) is completely determined by the screen-valued tensor
\[
C_k(X_1,\ldots,X_k,Y)
=S_k(q,X_1;\ldots;q,X_k;q,Y),\qquad X_i,Y\in E.
\tag{16}
\]
Its values lie in \(\mathfrak{so}(E)\). In particular \(C_0=P\). The invariant ensures that the choice of screen lift, or null adjustment of \(q\) by a screen vector and a multiple of \(p\), does not change this quotient tensor. The curvature endomorphism \(A={\cal R}(q,X)\) has induced screen action \(P(X)\) by (9). Its possible translation part is invisible in (13) after evaluating (16): a replacement of a \(q\) argument by \(Aq\in E\) produces an all-screen pair, and a \(p\) addition to its screen action produces a zero slot. Its action on values is exactly the commutator \( [P(X),\cdot]\). Therefore (13) becomes the precise screen tensor recursion
\[
\boxed{\quad C_{k+1}(X,\cdot)=P(X)\cdot C_k,\quad k\ge0,\quad}
\tag{17}
\]
where on the right the dot is the usual infinitesimal action of the Euclidean skew endomorphism \(P(X)\) on the \(k+1\) screen covariant arguments and the adjoint action on its \(\mathfrak{so}(E)\) value.

All coefficients and identities are real. This reduction requires only the full Lorentzian algebra in §2 and the pair-support property; no special low-dimensional skew-spectrum, no assumption of semisimplicity of Lorentz boosts or translations, and no additional holonomy hypothesis has entered.

## 4. Compact descent and the weak Bianchi obstruction

Equip \(\mathfrak{so}(E)\) with the positive Hilbert–Schmidt inner product
\[
\langle L,M\rangle_{\mathfrak{so}}=\operatorname{tr}(L^*M)=-\operatorname{tr}(LM).
\]
Equip all spaces of screen covariant tensors valued in \(\mathfrak{so}(E)\) with the product Euclidean Hilbert inner products induced by \(\langle\cdot,\cdot\rangle\) on \(E\) and the displayed one on \(\mathfrak{so}(E)\). For every \(L\in\mathfrak{so}(E)\), its dot action on any such tensor space is skew-adjoint:
\[
\langle L\cdot U,V\rangle=-\langle U,L\cdot V\rangle .
\tag{18}
\]
Indeed the orthogonal group acts orthogonally on the tensor factors and by conjugation on \(\mathfrak{so}(E)\), which preserves the Hilbert–Schmidt product. Differentiate the tensor product action of \(\exp(tL)\) at zero. In particular this skewness holds in every order, independently of dimension.

**Descent assertion.** If \(k\ge1\) and \(C_{k+1}=0\), then \(C_k=0\).

To prove it, (17) shows \(P(X)\cdot C_k=0\) for all \(X\in E\). For fixed \(X\), evaluate this equation in the first screen covariant argument of \(C_k\) at \(X\). The value of the full dot action on the tensor is
\[
0=(P(X)\cdot C_k)(X,\cdot)
=P(X)\cdot\big(C_k(X,\cdot)\big)-C_k(P(X)X,\cdot).
\]
The first dot on the right acts only on the remaining screen arguments and the value; the minus term accounts for the action on the evaluated first screen argument. Using (17) in both terms yields the tensor identity on the space containing \(C_{k-1}\):
\[
P(X)\cdot\big(P(X)\cdot C_{k-1}\big)
   =P(P(X)X)\cdot C_{k-1}.
\tag{19}
\]
Take its Hilbert inner product with \(C_{k-1}\). By (18) twice, the left side is
\[
-\|P(X)\cdot C_{k-1}\|^2,
\]
while the right side is zero because \(P(P(X)X)\) is a real skew endomorphism and its dot action on the same tensor space is skew-adjoint. Thus \(C_k(X,\cdot)=P(X)\cdot C_{k-1}=0\) for every \(X\) by (17). This proves the assertion. Notice that (19) does not require \(P(X)X\) to be zero or an eigenvector; the positivity of the screen tensor metric is essential.

By (15), \(C_m=0\) for some finite \(m\ge1\) (take \(m=\lceil r/2\rceil\)). If \(m\ge2\), descend repeatedly using the assertion: from \(C_m=0\) infer \(C_{m-1}=0\), and so on until \(C_1=0\). For \(m=1\) this is immediate. Hence in every case
\[
P(X)\cdot P=C_1(X,\cdot)=0\quad(X\in E).
\tag{20}
\]
This means, exactly,
\[
[P(X),P(Y)]=P(P(X)Y)\qquad(X,Y\in E).
\tag{21}
\]
Thus the weak curvature map \(P\) is equivariant under the compact action generated by its own values. We now show that (11) and (21) force it to vanish.

Put \(N=\ker P\), \(W=N^\perp\). Both are invariant under every \(P(X)\): if \(Y\in N\) then (21) gives \(P(P(X)Y)=[P(X),0]=0\), so \(P(X)Y\in N\); invariance of \(W\) follows by skewness. The restriction \(P|_W\) is injective.

For \(X,Y\in W\), combine (21) with antisymmetry of the commutator:
\[
P(P(X)Y+P(Y)X)=0.
\]
The vector inside belongs to \(W\) by invariance, so injectivity gives
\[
P(X)Y=-P(Y)X\quad(X,Y\in W).
\tag{22}
\]
For \(X,Y,Z\in W\), the trilinear form \(\langle P(X)Y,Z\rangle\) is then alternating in the first two arguments by (22) and in the last two by skewness of \(P(X)\). It is therefore totally alternating. Its cyclic sum in (11) is three times itself (both cyclic permutations have positive sign), and hence it vanishes. Thus \(P(X)Y=0\) for all \(X,Y\in W\) by invariance and the positive inner product.

If \(X\in W\) and \(Y,Z\in N\), the second and third terms of (11) vanish because \(P(Y)=P(Z)=0\). It follows that \(\langle P(X)Y,Z\rangle=0\) for all \(Z\in N\). Again invariance of \(N\) forces \(P(X)Y=0\). Consequently \(P(X)=0\) for \(X\in W\), and by definition \(P=0\) on \(N\). Thus
\[
P=0.
\tag{23}
\]
This algebraic argument only uses positive definiteness of the Euclidean screen, skewness, the real weak cyclic Bianchi identity, and the compact equivariance forced by descent. It does not appeal to a classification of irreducible holonomy representations.

## 5. From the algebraic reduction to the spacetime classification

The proof of (23) applies at every point. By (8), (9), it gives \(\mathcal F=0\) everywhere, so the induced screen connection is flat on the whole spacetime neighborhood, not merely on the transverse slices.

For clarity this implies the full pp-wave condition directly by curvature symmetries. For any \(U,V\in p^\perp\) and arbitrary \(W,Z\), if the last pair is entirely in \(p^\perp\) then \(R(U,V,W,Z)=0\) by (1); if exactly one of the last pair is \(q\), exchange the curvature pairs and use \(\mathcal F(q,X)=0\); if \(p\) is inserted the component is already zero, and if both are \(q\) it is zero by skewness. Thus \(R(U,V,W,Z)=0\) for every \(W,Z\), equivalently \({\cal R}(U,V)=0\), the pp-wave condition. Equivalently the standard [L06, Proposition 3] characterizes pp-waves by a flat screen connection for a parallel null field, with their local coordinate theorem in [L06, Lemma 3].

Apply the all-order pp-wave theorem [P27, Theorem 1] to this geometry. It says that the metric is locally of the form (3) precisely when \(\nabla^r R=0\), and that the proper order is characterized by the exact leading degree. The converse metrics already satisfy (1) from their explicit pp-wave curvature. This proves Theorem 1.

It is useful to emphasize that the flat-slice assumption (1) involved only the transverse part of the Riemann tensor and allowed completely general mixed \(q\)-screen curvature beforehand. The compact descent is the part removing that mixed curvature for all dimensions and all finite orders, including arbitrary cross terms \(A\) in (2).

## 6. All-dimensional Einstein and pure-radiation corollaries

To apply Theorem 1 in the Einstein case, take a connected properly \(r\)-symmetric Lorentzian manifold of dimension at least three, \(r\ge2\). By [H26, Theorem 1], on its simply connected universal cover there is a nonzero parallel null field \(p\). We use this only locally and make no claim of a global field on the nonsimply-connected original manifold.

Parallelness gives \(\operatorname{Ric}(p,\cdot)=0\) by curvature contraction. If \(\operatorname{Ric}=\Lambda g\), then \(\operatorname{Ric}(p,q)=\Lambda=0\) for a null-dual vector \(q\) with \(g(p,q)=1\). Thus any such Einstein manifold is Ricci-flat. In the more general aligned pure-radiation case (5), all transverse Ricci components likewise vanish.

In the standard local general Brinkmann coordinates (2), let \(q=\partial_u-Hp\), and for a transverse vector field \(X\) set its horizontal lift \(\bar X=X-A(X)p\). Let \(D^u\) be the Levi-Civita connection of the positive-definite transverse metric \(h_u\). With \(B\) defined by
\[
h_u(BX,Y)=\tfrac12(\partial_u h_u(X,Y)+d_xA(X,Y)),
\]
the Koszul formula gives
\[
\nabla_{\bar X}\bar Y=\overline{D^u_XY}-h_u(BX,Y)p.
\tag{24}
\]
It is important that the transverse connection may vary with \(u\); (24) at each fixed \(u\) is unaffected by that variation. It follows directly by projecting the Koszul formula horizontally and pairing the remaining \(p\)-component with \(q\). The horizontal curvature is therefore
\[
R(\bar X,\bar Y,\bar V,\bar W)=R_{h_u}(X,Y,V,W),
\tag{25}
\]
since the bracket of horizontal fields has horizontal part \(\overline{[X,Y]}\) and an additional multiple of the parallel \(p\); the latter does not affect (25). Every restricted all-horizontal covariant derivative of (25) is likewise \((D^u)^k R_{h_u}\): the only nonhorizontal corrections to the derivative or curvature slots in (24) are along \(p\). All \(\nabla^kR\) vanish with \(p\) in any slot. For curvature slots this follows by \(\nabla p=0\) as explained above. For derivative slots use the \(v\)-independence of the metric and all its coordinate curvature derivatives, and vanishing of all Christoffel symbols with a lower \(v\), so outermost differentiation along \(p=\partial_v\) is zero and previous zero slots remain zero under differentiation by \(\nabla p=0\). This proves the restricted-derivative claim for each ordered derivative without suppressing derivative-slot corrections.

Hence \(\nabla^rR=0\) implies \((D^u)^rR_{h_u}=0\). By the classical positive-definite arbitrary-order Riemannian rigidity theorem [T72; S24, Theorem 6(a)], \(D^u R_{h_u}=0\): every transverse slice is locally Riemannian symmetric.

In a null frame \(p,q,\bar e_i\) with \(\bar e_i\) an orthonormal screen frame, the inverse metric pairs \(p,q\) and sums the Euclidean screen. Every curvature term containing \(p\) vanishes, so the transverse Lorentzian Ricci trace is precisely the Riemannian transverse Ricci trace:
\[
\operatorname{Ric}_g(\bar X,\bar Y)=\operatorname{Ric}_{h_u}(X,Y).
\tag{26}
\]
In the Einstein or aligned pure-radiation case this is zero. A locally symmetric positive-definite Ricci-flat metric is flat, a classical theorem explicitly recalled in [BSS13, Proposition 3.3(3)] (ultimately the Alekseevskii–Kimelfeld Riemannian homogeneous result). Thus each \(h_u\) is flat. By (25) and vanishing of \(p\) in any curvature slot, this is exactly the all-screen condition (1).

Theorem 1 now supplies the polynomial plane-wave normal form in every dimension. The curvature calculation of [P27, eq. (5)] in those coordinates gives \(\operatorname{Ric}=-\operatorname{tr}A\,du\otimes du\). Hence Einstein is exactly the trace-zero requirement; aligned pure radiation imposes no additional constraint. The degree condition is proper precisely as in [P27]. This proves Theorem 2 and the stated pure-radiation classification, including their converses.

The complete simply connected case follows immediately from the existing [BSS13, Proposition 3.9 and Lemma 3.10]: the polynomial generalized Cahen–Wallach models are analytic and geodesically complete, and that lemma promotes the local isometry to a global isometry for complete simply connected Lorentzian manifolds. This is a direct corollary using the credited previous global extension theorem, not a new statement about quotient classification.

## 7. References and boundary

[H26] Zixuan He, *Global parallel null fields in simply connected Lorentzian manifolds of proper higher-order symmetry*, WRS-P005443 v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P005443/v/1/ . Actual Theorem 1 supplies the arbitrary-order null field; p. 5 explicitly does not classify the resulting general higher-order Brinkmann geometries. Only used to get the local null field in Theorem 2.

[P27] *Finite-order covariant curvature symmetry in pp-waves: all orders, three-dimensional Lorentzian metrics, and vacuum four-dimensional spacetimes*, immutable https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Mathematical-Physics/SenovillaGalaevHe-AllOrderSymmetricPPWaves-PolynomialPlaneWaveRigidity-ThreeDimensionalVacuumFourDimensionalConformalClassification-20270102/proof.md . Exact arbitrary-order pp-wave theorem, imported after the new flat-screen reduction.

[D27] *Complete local classification of four-dimensional proper higher-order symmetric Lorentzian manifolds*, immutable https://github.com/blakestone-x/math/blob/afff8289efb99f920828d81f612f0a3aea5e9c6b/Mathematical-Physics/SenovillaGalaevHe-FourDimensionalLorentzianHigherOrderSymmetry-CompleteAllOrdersClassification-PolynomialPlaneWaves-ComplexCurvatureCommutator-20270102/proof.md . Earlier dimension-four all-order theorem includes the flat-screen case in that dimension via a complex eigenpair and repeated-curvature commutators. The present compact descent is a real dimension-independent mechanism and also gives the all-dimensional Einstein classification.

[S24] José M. M. Senovilla, *Semi-Riemannian manifolds with linear differential conditions on the curvature*, Analysis and Mathematical Physics (2024), https://doi.org/10.1007/s13324-024-00923-0 . Actual Theorem 6(a) gives the classical Riemannian rigidity used in §6; Theorems 9–10 and the following discussion state the known second/third-order Lorentzian classifications and the unresolved general higher-order exhaustion.

[G15] Anton S. Galaev, *Classification of third-order symmetric Lorentzian manifolds*, Classical and Quantum Gravity 32 (2015), 025001, actual https://arxiv.org/pdf/1407.3594 . Full third-order classification, previously covers all these cases at order three.

[BSS13] O. F. Blanco, M. Sánchez, J. M. M. Senovilla, *Structure of second-order symmetric Lorentzian manifolds*, Journal of the European Mathematical Society 15 (2013), 595–634, actual https://arxiv.org/pdf/1101.5503 . Proposition 3.3(3) exactly recalls Ricci-flat locally symmetric Riemannian implies flat; Theorem 5.1 and §5.3 address the second-order Brinkmann classification, including transverse flatness/mixed curvature. Proposition 3.9 and Lemma 3.10 supply the standard all-order model completeness and local-to-global passage.

[T72] S. Tanno, *Curvature tensors and covariant derivatives*, Annali di Matematica Pura ed Applicata 96 (1972), 233–241. Classical Riemannian arbitrary-order symmetry theorem as cited in [S24, G15].

[L06] Thomas Leistner, *Screen bundles of Lorentzian manifolds and some generalisations of pp-waves*, Journal of Geometry and Physics 56 (2006), 2117–2134, actual https://arxiv.org/pdf/math/0507048 . Lemma 3 and Proposition 3 state the standard pp-wave coordinates and curvature equivalences. The distinction between flat transverse slices (lightlike hypersurface curvature) and the flat whole screen connection is explicitly relevant in that source.

No classification of proper arbitrary-order symmetric Lorentzian metrics with a genuinely nonflat transverse Riemannian factor is asserted in arbitrary dimension. In that setting \(\mathcal F\) does not vanish on all-screen pairs, and the pair-support invariant in §3 cannot be assumed. The present proof is the exact flat-slice and Ricci-flat/Einstein classification and its specified pure-radiation extension.

## 8. Independent verification and current scope gate

All three independent cold audits (root, prior, discovery) reconstructed the complete mathematical proof at 28,084 bytes, including the parallel quotient curvature operation, pair-support induction for null translations including cancellation in antisymmetrized repeated q slots, all older derivative-slot actions and target commutators, the exact first-slot evaluation in the compact Hilbert inner-product descent, invariant kernel/orthogonal complement and weak Bianchi algebra, and transverse Ricci reduction. No gap was found under the credited He and pp-wave theorems.

The two independent normalized native statement-only rankings at 14:52 UTC and the focused Einstein/vacuum searches at 14:57 UTC covered WRS 14,045 records and AIRR 5,395 records, together with focused current web and Hexagon searches. The nearest exact record was He WRS-P005443 (actual null-field theorem, explicitly no general higher-order Brinkmann classification). Standard pp-wave equivalences assume a flat *full* screen connection, which is stronger than our flat all-transverse-slot hypothesis; the second/third-order classifications are fully credited. No arbitrary-order all-dimensional flat-transverse reduction or unrestricted higher-order Einstein/vacuum classification was found. The direct BSS13 Proposition 3.3(3), and Proposition 3.9/Lemma 3.10, were checked for positive-definite Ricci-flat rigidity and global model extension. This manuscript is frozen after all three HARD mathematical audits and scoped current-prior GREEN, with both preceding relevant manuscript pins.