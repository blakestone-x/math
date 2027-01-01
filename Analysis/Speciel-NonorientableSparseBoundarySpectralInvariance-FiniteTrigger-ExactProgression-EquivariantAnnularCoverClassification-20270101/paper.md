# Sparse boundary spectral invariance on nonorientable surfaces: exact arithmetic progression and equivariant annular coverings

Abstract. Let \(M\) be a smooth connected compact nonorientable Riemannian surface with nonempty smooth boundary, \(k\) boundary components, and nonorientable genus \(h\) (number of crosscaps). Put \(B_-=h+k-2\), the anti-invariant first cohomology dimension of its oriented double. If more than \(B_-\) distinct entire positive boundary-Laplace eigenspaces are invariant under its scalar Dirichlet-to-Neumann operator, then \(M\) has exactly one boundary component of length \(L\), and there is a unique integer \(g\ge1\) such that the invariant positive-frequency indices \(n\) (frequency \(2\pi n/L\)) are exactly \(g\mathbb N\), without finite exceptions. In particular this is a finite trigger for the infinite sparse classification, or else there are at most \(B_-\) invariant blocks. If \(k\ge2\) the latter bound strengthens to \(\lfloor B_-/(2(k-1))\rfloor\). The oriented double admits a proper degree-\(g\) holomorphic branched covering of an annulus \(H\), with traces \(w_1^g,bw_2^{-g}\), \(0<|b|<1\), \(b\in\mathbb R\), intertwining the deck involution with \(z\mapsto b/\bar z\). We prove the converse preservation, the negative sign of \(b\) for odd degree, and the cofinite/full Möbius strip classification at degree one. The proof uses a period-defect dimension count on the deck-real form, adding the constant independently, then an intersection with positive-only and negative-only Laurent polynomials. Their distinct sole poles force the boundary function field to be \(\mathbb C(w^g)\) via Lüroth's theorem. A holomorphic-differential ratio then excludes all exceptional frequencies directly by membership in the same boundary algebra. Explicit branched Möbius examples exhibit exact minimal degree \(g\) and higher nonorientable genus. The oriented full/cofinite/sparse antecedents and nonorientable inverse-DtN holomorphic-algebra antecedent are credited. No additive or asymptotic density hypothesis on the preserved set is used.

## 1. The theorem and precise scope

Let \(M\) be as in the abstract. Let \(L_b=-D_s^2\) denote the positive boundary Laplacian and \(\Lambda\) its scalar Dirichlet-to-Neumann operator. Define
\[
 {\cal I}=\{\lambda>0:\lambda\in\operatorname{spec}L_b,\
                     \Lambda(\ker(L_b-\lambda))\subseteq\ker(L_b-\lambda)\}.
\]
Write \(B_-=\dim H^1_{\rm dR}(\widetilde M;\mathbb R)^-\) for the dimension of the \(-1\) eigenspace of deck pullback on first real cohomology. For a nonorientable base genus \(h\) (number of crosscaps) with \(k\) boundary components, the base has \(b_1=h+k-1\), and the double has genus \(h-1\) and \(2k\) boundary components by Euler characteristic, so its first Betti number is \(2h+2k-3\). The \(+1\) eigenspace of its deck pullback identifies with \(H^1_{\rm dR}(M;\mathbb R)\): averaging any closed representative of a fixed class gives a deck-invariant representative that descends, and pullback on cohomology is injective because a primitive of an exact pullback can itself be averaged and descended. The negative eigenspace therefore has dimension \(B_-=(2h+2k-3)-(h+k-1)=h+k-2\).

**Theorem 1.** If \({\cal I}\) contains more than \(B_-\) distinct eigenvalues, including the case when it is infinite, then \(M\) has one boundary circle of some length \(L\), and for
\[
 E_n=\operatorname{span}_{\mathbb C}
       \{\exp(2\pi i n s/L),\exp(-2\pi i n s/L)\},\qquad
 I=\{n\ge1:\Lambda E_n\subseteq E_n\}
\]
there is a unique \(g\ge1\) with \(I=g\mathbb N\). Otherwise the invariant set is finite with at most \(B_-\) blocks. If \(k\ge2\), it is always finite with cardinality at most \(\lfloor B_-/(2(k-1))\rfloor\). For \(k=1\), preserving \(h\) distinct positive eigenspaces suffices for the progression because \(B_-=h-1\); if those indices also have gcd one, full commutation and the flat Möbius classification follow. These finite upper thresholds are not claimed sharp.

Let \(\pi:\widetilde M\to M\) be its connected oriented double cover, \(\tau\) the deck involution and \(C_1,C_2\) its boundary circles (both length \(L\)). Choose oriented arc-length angular variables \(w_j=\exp(2\pi i s_j/L)\) with origins aligned by \(w_2(\tau x)=\overline{w_1(x)}\) for \(x\in C_1\). There is a smooth nonconstant holomorphic function \(H\) on the interior, smooth up to the boundary, with
\[
 H|_{C_1}=w_1^g,\quad H|_{C_2}=b w_2^{-g},\quad
                 0<|b|<1,\quad b\in\mathbb R ,
 \tag{1}
\]
which is a proper holomorphic branched covering of degree \(g\) onto \(\{|b|<|z|<1\}\), without boundary branch points, and satisfies
\[
                                H\circ\tau=b/\overline H . \tag{2}
\]
If \(g\) is odd then \(b<0\). Conversely, the existence of a holomorphic function with the traces (1) on the oriented double implies invariance of every base block \(E_{mg}\) for every \(m\ge1\), even before requiring its degree be minimal. In the conclusion of this theorem the degree is the minimal such degree, equivalently the gcd of the invariant frequencies. If \(g=1\), the annular map is a conformal bijection and (2) gives a flat Möbius strip up to a conformal change preserving the boundary metric. This recovers the cofinite/full theorem of [3].

**Theorem 2 (explicit family).** For every integer \(g\ge2\) and \(j\ge0\), there is a smooth connected nonorientable compact surface with one boundary component and nonorientable genus \(g+2j\), with a smooth metric for which \(I\) is exactly \(g\mathbb N\). These examples use covers with \(b<0\). We make no general existence/classification claim for \(b>0\), other nonorientable genera at fixed degree, or a prescribed finite set of invariant blocks.

The exact source context is as follows. Speciel [1, Theorem B] fully classified commuting operators on **oriented** surfaces, answering the oriented part of the question in Girouard–Karpukhin–Levitin–Polterovich [5]. Earlier [2] strengthened the oriented result to cofinite individual eigenspace preservation. A separate companion [3] proves full/cofinite classification on nonorientable surfaces as the flat Möbius strip. The oriented sparse exact-arithmetic theorem [4] proves a corresponding progression/covering characterization for arbitrary infinite sets on orientable surfaces. The present work extends that sparse classification to the nonorientable case, with a new finite-trigger Laurent-field argument: the cofinite proof in [3] used finite codimension of the entire Laurent algebra, which does not follow for an arbitrary sparse set. Here even a finite prescribed number of modes forces two opposing one-pole functions. Belishev–Korikov [6] already reconstruct nonorientable surfaces from their full DtN map via the oriented double's holomorphic algebra, including deck symmetry; this foundational method is credited throughout. We do not claim a first inverse-DtN reconstruction result or a first oriented full-commutation theorem.

## 2. A finite deck-real-form dimension bound

Choose any finite collection of \(m\) distinct preserved positive Laplace eigenvalues. Each such eigenvalue must occur on all boundary components of the base. Otherwise take a nonzero trace supported on a circle with that eigenvalue, extend harmonically to \(M\) and use entire-eigenspace invariance. On a component lacking the chosen frequency both value and normal derivative vanish, contradicting harmonic boundary Cauchy uniqueness. It follows that every selected eigenvalue block has real dimension \(2k\).

The orientation double \(\widetilde M\) is connected because the base is nonorientable. Each boundary circle has two isometric lifts, exchanged by the free orientation-reversing isometric involution \(\tau\). The cover pulls back harmonic extensions and outward normal derivatives. In particular a real \(u\) on the base boundary supported in the finitely many selected blocks has an even lifted harmonic extension \(\widetilde U\), and its normal trace is supported in the same selected lifted frequencies. On any lifted boundary these are precisely \(m\) distinct pairs of opposite nonzero angular indices, even if the lengths of different components are unequal. We do not assume full lifted eigenspace invariance, only the stated lifted even traces.

Let \(\mathcal V\) be the real sum of the \(m\) selected base blocks, so \(\dim_{\mathbb R}\mathcal V=2km\). The linear period class \(P(u)=[*d\widetilde U]\) in \(H^1_{\rm dR}(\widetilde M;\mathbb R)\) is defined since \(\widetilde U\) is harmonic. Moreover \(P(u)\) is deck anti-invariant: \(\widetilde U\circ\tau=\widetilde U\) and the orientation-reversing isometry satisfies \(\tau^*(*d\widetilde U)=-*d\widetilde U\). Thus the period image lies entirely in the \(-1\) eigenspace of dimension \(B_-\), and its kernel on \(\mathcal V\) has real dimension at least \(2km-B_-\). For each kernel element, choose a global smooth harmonic conjugate \(V\) with \(dV=*d\widetilde U\). Since \(\tau\) reverses orientation and \(\widetilde U\circ\tau=\widetilde U\), \(d(V\circ\tau+V)=0\); the sum is a global real constant. Subtracting half of it gives the unique odd conjugate \(V\circ\tau=-V\), real-linearly in the kernel trace. Then the holomorphic function
\[
       F(u)=\widetilde U+iV,\qquad
                 {\mathcal J}F:=\overline{F\circ\tau}=F \tag{3}
\]
is smooth up to the boundary and deck-real-form fixed. Its lifted boundary trace is a Laurent polynomial supported in the selected pairs of angular indices and possibly degree zero: the Cauchy–Riemann identity says that the oriented tangent derivative of the conjugate trace is the lifted normal derivative of \(u\), and componentwise antiderivatives preserve those nonzero frequencies. We do not subtract independent constants from a global harmonic conjugate; the possible componentwise constants here are only part of its boundary Fourier description.

The assignment \(u\mapsto F(u)\) is real-linearly injective on the kernel, since its real boundary trace downstairs is \(u\). Real independence of these \({\cal J}\)-fixed functions implies complex independence: apply the antilinear involution to a complex linear relation and add/subtract to get the separate real relations. Their complex span \({\cal W}\) therefore has dimension at least \(2km-B_-\).

We next add constants, which contribute one further complex dimension. Indeed no nonzero constant \(c\) can be in \({\cal W}\): if a complex combination of the deck-real-form fixed functions equals \(c\), separating its real and imaginary coefficient combinations by \({\cal J}\) gives real combinations of those functions equalling \(\operatorname{Re}c\) and \(\operatorname{Im}c\). The real traces downstairs of these combinations are supported only in nonzero Laplace frequencies and have zero mean on every base circle. Thus the two real constants vanish. This proves the independence of constants without assuming conjugate traces have zero mean.

A smooth holomorphic function vanishing on one lifted boundary circle is identically zero by local Schwarz reflection of a zero trace in a conformal half-disc and the identity theorem on the connected double. Hence restriction to any one lifted boundary injects the complex space \({\cal W}+\mathbb C\) into its selected Laurent support space of dimension \(2m+1\). Comparing dimensions gives
\[
                         2km-B_-+1\le2m+1,\qquad
                            2(k-1)m\le B_-. \tag{4}
\]
For \(k\ge2\), every finite chosen set of invariant blocks obeys the claimed bound \(m\le\lfloor B_-/(2(k-1))\rfloor\); hence the full invariant set is finite. In particular if \(m>B_-\) then \(k=1\).

From now on take such a finite chosen set with \(m>B_-\), necessarily obtaining a single base circle of length \(L\). Write its selected positive indices as \(n_1,\ldots,n_m\) relative to \(2\pi/L\), and the first lifted boundary angular variable as \(w=w_1\). Let \(\mathcal A\) denote the complex algebra of interior holomorphic functions on \(\widetilde M\), smooth up to both lifted boundaries, whose traces on both boundaries are Laurent polynomials in their oriented angular variables. This algebra contains constants, is closed under addition and multiplication and is invariant under \(\mathcal J\). Its two boundary restriction maps \(\rho_1,\rho_2\) are injective by boundary uniqueness. Write \(A_j=\rho_j(\mathcal A)\) for their images. The dimension estimate above at \(k=1\) shows
\[
 \dim\left(A_1\cap
   \operatorname{span}_{\mathbb C}\{1,w^{\pm n_1},\ldots,w^{\pm n_m}\}\right)
                                  \ge 2m-B_-+1. \tag{5}
\]
Consider the two subspaces
\[
          {\cal L}_+=\operatorname{span}\{w^{n_1},\ldots,w^{n_m}\},\qquad
          {\cal L}_-=\operatorname{span}\{w^{-n_1},\ldots,w^{-n_m}\},
\]
each complex dimension \(m\). The dimension intersection inequality in the ambient selected Laurent space of dimension \(2m+1\) gives
\[
                               \dim(A_1\cap{\cal L}_\pm)\ge m-B_->0 . \tag{6}
\]
Thus \(A_1\) contains nonconstant Laurent polynomials \(f_+(w)\) using **only strictly positive powers**, and \(f_-(w)\) using **only strictly negative powers**. The first has its sole pole at \(\infty\), the second its sole pole at \(0\). This is the finite trigger; it does not require arbitrarily high, consecutive, dense, or additively closed selected frequencies.

## 3. The trace fraction field is monomial

Put \(K_j=\operatorname{Frac}(A_j)\subseteq\mathbb C(w_j)\). The fraction field of the integral domain \(\mathcal A\) embeds into global meromorphic functions on the double and maps isomorphically onto \(K_j\) via its boundary restriction, since the latter is injective. By Lüroth's classical theorem, any nonconstant intermediate field \(\mathbb C\subsetneq K_1\subseteq\mathbb C(w)\) is generated by a single nonconstant rational function \(R(w)\). One geometric proof is to consider the smooth projective normalization of this function field: it is finite over the field of any nonconstant one-variable rational element \(f\in K_1\), and dominated by the sphere with finite degree \([\mathbb C(w):K_1]\); Riemann–Hurwitz forces the target genus to be zero, hence its field is rational. This is precisely the usual one-variable Lüroth theorem over \(\mathbb C\).

By (6), \(f_+\in K_1\), so \(f_+=P_+(R(w))\) for a rational function \(P_+\). Since its only pole is at infinity, \(P_+\) has a pole at \(R(\infty)\) and every point of the fiber \(R^{-1}(R(\infty))\) must be a pole of \(f_+\). Therefore that fiber consists solely of \(\infty\). Likewise \(f_-\) with sole pole at zero shows that \(R^{-1}(R(0))=\{0\}\). These two images are distinct, and a Möbius change of generator on the target sending \(R(0)\) to zero and \(R(\infty)\) to infinity does not change the field. After this change the nonconstant rational generator has zeros only at zero and poles only at infinity; it is thus a nonzero multiple of \(w^g\) for an integer \(g\ge1\). Hence
\[
                                 K_1=\mathbb C(w_1^g). \tag{7}
\]
In particular the exponents of all Laurent polynomials in \(A_1\) are multiples of \(g\), by invariance under multiplication of the variable by \(g\)-th roots of unity. In (6), \(f_+\) and \(f_-\) therefore become nonconstant strictly positive and strictly negative Laurent polynomials of \(w_1^g\).

Choose angular origins on the two lifts such that \(w_2(\tau x)=\overline{w_1(x)}\). The trace on the second boundary of \({\cal J}F=\overline{F\circ\tau}\) is then obtained by conjugating all coefficients of the first Laurent trace of \(F\). Since this involution is a bijection of \(\mathcal A\), \(A_2\) is exactly the coefficientwise conjugate of \(A_1\) under identification of variables, and
\[
                                 K_2=\mathbb C(w_2^g). \tag{8}
\]
No finite-codimension assertion for the full sparse Laurent algebra was needed.

## 4. The generator lifts to an equivariant annular covering

Let \(H\in\operatorname{Frac}(\mathcal A)\) be the meromorphic lift of \(w_1^g\in K_1\). Its second rational trace is a generator of \(K_2\), hence is \(S(w_2^g)\), where \(S\) is rational of degree one. This follows from the usual \([\mathbb C(v):\mathbb C(S(v))]=\deg S\) rational-map degree identity in the variable \(v=w_2^g\) and generation of the entire second field (8). The first and second restriction maps here are isomorphisms of fields, so no additional algebraic branch choice of the second trace is involved.

Use the two nonconstant polynomials \(f_+,f_-\) supplied by (6). Every exponent in each is divisible by \(g\) by (7), so \(f_+(w)=P^+(w^g)\), \(f_-(w)=P^-(w^g)\) for Laurent polynomials \(P^+\) using only strictly positive powers and \(P^-\) using only strictly negative powers. By lifting through \(K_1\), the identities
\[
                              P^\pm(H)=F^\pm\in\mathcal A
 \tag{9}
\]
hold as meromorphic functions on the double. A pole of \(H\) would give a pole of \(P^+(H)\) from its highest positive power. A zero of \(H\) would give a pole of \(P^-(H)\) from its lowest negative power. Thus neither is possible: \(H,1/H\) are holomorphic in the interior. They are bounded there by the two nonconstant ordinary polynomial relations, respectively in \(H\) and \(1/H\): normalize their leading coefficients to obtain monic polynomials with bounded coefficients and use the elementary root bound. Here there are only positive powers of the indicated respective variables.

On the second boundary (9) reads \(P^\pm(S(w_2^g))=\rho_2(F^\pm)\in\mathbb C[w_2,w_2^{-1}]\) as rational functions. A pole of \(S\) at a finite nonzero value \(v_0\) would produce a pole on the first of these composed expressions at any root \(w_2^g=v_0\), forbidden for a Laurent polynomial. A zero of \(S\) at a finite nonzero value would likewise produce a pole on the second. Since \(S\) has degree one, its unique zero and pole must be exactly the distinct endpoints \(0,\infty\). Thus its second trace must be \(b w_2^g\) or \(b w_2^{-g}\), with \(b\ne0\).

To justify these exact smooth traces of \(H\) and not just rational boundary identities, write \(H=F_1/F_2\) with \(F_i\in\mathcal A,\ F_2\ne0\). On either boundary its denominator is a nonzero Laurent polynomial by injectivity and has only finitely many zeros on the boundary circle. Away from these points the supposed traces are exact. At a denominator zero, use the monic polynomial relation for bounded \(H\) from (9) with coefficients continuous up to the boundary. For arbitrarily small disjoint neighborhoods of the distinct roots of the limiting polynomial, continuity of coefficients and boundedness force \(H\) into their union on a sufficiently small connected interior half-neighborhood of that point. Since \(H\) is continuous there, it must select one neighborhood, and the selected root is the specified rational trace value, by approaching nearby nonsingular boundary points and then interior points in the same half-neighborhood. Shrinking the neighborhoods proves the continuous exact limit at the point, also when a limiting root is repeated. This is the monic-root boundary argument of [3, §5] and [4]. Smooth harmonic Dirichlet regularity for the real and imaginary parts then gives smoothness of \(H\) up to both boundaries. No algebraic formula for the metric's boundary coordinate is assumed.

The nonvanishing \(H\) on the double has total boundary winding zero. Its first trace \(w_1^g\) has winding \(+g\), so its second trace has winding \(-g\), i.e. it is \(b w_2^{-g}\). If \(|b|=1\), maximal modulus of \(H\) and \(1/H\) makes it constant, impossible. If \(|b|>1\), choose \(z_*\) with \(1<|z_*|<|b|\); the winding of \(H-z_*\) would be \(-g\), impossible by the argument principle. Therefore \(0<|b|<1\). Strict maximum modulus of \(H,1/H\) places its interior image in the open annulus with these radii. For any \(z_*\) in that annulus the boundary winding of \(H-z_*\) is \(g\), hence it has exactly \(g\) interior preimages with multiplicity. Properness follows by compactness and the boundary moduli, and absence of boundary branch points follows from the nonvanishing tangential derivatives of both stated traces. This proves the covering claim.

On the first boundary, \(H(\tau x)=b\overline{w_1(x)}^{-g}=bH(x)\). Since \(\tau\) is antiholomorphic, \(\overline{H\circ\tau}\) and \(\bar b/H\) are both smooth holomorphic functions agreeing there, hence agree globally by boundary uniqueness. Thus \(H\circ\tau=b/\bar H\), and applying the involution twice gives \(b/\bar b=1\), i.e. \(b\) is real. If \(b>0\), choose a regular value on \(|z|=\sqrt b\). Such a value exists because a nonconstant proper holomorphic map, with nonzero derivative at the boundary, has finitely many critical points in its compact interior critical locus (isolated by holomorphy). This circle is fixed by the target involution \(z\mapsto b/\bar z\), so its fiber is a set of \(g\) distinct points permuted by the free involution \(\tau\), all in pairs. Therefore \(g\) must be even. In odd degree \(b<0\), including \(g=1\). We make no assertion that positive \(b\) is realized at every even degree.

## 5. Converse preservation and exact minimality

For any \(m\ge1\), the functions \(H^m\) and \(b^m/H^m\) are smooth holomorphic on the double and have traces
\[
                (w_1^{mg},b^m w_2^{-mg}),\qquad
                (b^m w_1^{-mg},w_2^{mg}).
 \tag{10}
\]
Together with their complex conjugates they span the full lifted boundary Laplace eigenspace at that frequency: the graph of negative coefficients versus positive coefficients is the strictly contracting off-diagonal matrix with entries \(b^m\), so its intersection with the conjugate graph is zero and the dimensions add to four. Explicitly if a trace belongs to both graphs, \(d=Ca\) and \(a=\bar C d\), giving \(\|a\|\le |b|^{2m}\|a\|\) and hence \(a=d=0\). The Cauchy–Riemann boundary identity \(\widetilde\Lambda f=-iDf\) on the holomorphic traces, and its conjugate on the antiholomorphic ones, shows that \(\widetilde\Lambda\) preserves this full lifted eigenspace. Its deck-even subspace is invariant also because \(\tau\) is an isometry and \(\widetilde\Lambda\) commutes with deck pullback. Pulling back/regressing by (2) of [3], the base \(\Lambda\) preserves \(E_{mg}\). Thus \(g\mathbb N\subseteq I\). This converse uses just the traces and the isometric deck symmetry, not the construction of \(H\), proving the converse part of the theorem. This has already shown that there are infinitely many preserved blocks from the finite condition \(m>B_-\). We now exclude every possible nonmultiple.

We exclude all such extras via a differential-ratio argument, adapted from [4]. Take any \(n\in I\). On the base choose the complex harmonic extension of the boundary trace \(\exp(2\pi i n s/L)\) with orientation chosen to coincide on its first lift with \(w_1^n\). Denote its even harmonic lift to the double by \(u\). By base preservation its normal trace on \(C_1\) is
\[
                \partial_\nu u=\omega(A w_1^n+C w_1^{-n}),\qquad
                \omega=2\pi/L,\quad A>0\text{ real}. \tag{11}
\]
Indeed the inner product of the base boundary trace with its DtN image is \(\omega L A>0\) by the harmonic energy, and the lift preserves orientation-independent normal derivative. The complex \((1,0)\)-differential \(\partial u\) is globally holomorphic because \(u\) is harmonic, regardless of the existence of a globally defined harmonic conjugate. The oriented tangent \(D\) of the double has \(JD=-\nu\), so
\[
              \partial u(D)=\tfrac12(Du+i\partial_\nu u)
                  =\tfrac{i\omega}{2}
                         ((n+A)w_1^n+C w_1^{-n})\quad\text{on }C_1.
\]
The global meromorphic function \(Q=\partial u/dH\) is smooth in a boundary collar because \(dH\) is nonzero on both boundaries. Its first rational trace is
\[
             Q_1(w_1)=\frac{(n+A)w_1^n+B w_1^{-n}}{2g w_1^g}.
 \tag{12}
\]
The positive coefficient \(n+A\) is nonzero.

The rational field \(K'=\mathbb C(w_1^g,Q_1(w_1))\subseteq\mathbb C(w_1)\) injects into global meromorphic functions on the double by its generators \(H,Q\). To verify this, clear denominators in a proposed rational identity on the first circle. The resulting holomorphic expression in \(H,Q\) is holomorphic near that boundary, and vanishes there. Boundary uniqueness on the collar and then the meromorphic identity theorem give the global identity. Any denominator with nonzero rational trace is not identically zero as a meromorphic function. This is enough for a well-defined injective field map; no Laurent condition on \(Q\) at interior poles is needed.

The finite extension \(\mathbb C(w_1)/\mathbb C(w_1^g)\) is cyclic Galois, with rotations by \(g\)-th roots of unity. Because the positive numerator coefficient in (12) is nonzero, such a rotation fixes \(Q_1\) if and only if its \(n\)-th power is one. Thus the subgroup fixing \(K'\) has order \(d=\gcd(g,n)\); its fixed field is \(\mathbb C(w_1^d)\). Let \(H'\) be the meromorphic lift of \(w_1^d\). It obeys
\[
                              (H')^{g/d}=H .
 \tag{13}
\]
Consequently \(H'\) and \(1/H'\) have no poles in the interior and are bounded there, because the right side \(H\) is bounded and bounded away from zero. The same monic-root limit argument used in §4 gives continuous boundary limits, with first trace \(w_1^d\) by its rational identity away from the finite denominator-exceptional points on that boundary. For the other boundary, (13) and nonzero continuous limiting roots also give continuous boundary limits: on a sufficiently small connected interior half-neighborhood, \(H'\) must remain near just one of the distinct roots of the limiting polynomial, so a unique continuous boundary choice is forced. Its trace on that connected second circle satisfies
\((H'w_2^d)^{g/d}=b\), hence \(H'w_2^d\) is a constant \(b'\) (its values lie in a finite nonzero set). Thus its traces are smooth, specifically \(w_1^d,b'w_2^{-d}\) with \((b')^{g/d}=b\) and \(0<|b'|<1\). Harmonic Dirichlet regularity again gives smoothness up to the boundary. The annulus/winding argument makes it a degree-\(d\) proper covering; by the same first-boundary symmetry comparison it is equivariant and \(b'\) is real, though this last sign fact is not needed for the invariant-block contradiction.

Crucially, \(H'\) is itself in the original algebra \(\mathcal A\): it is smooth holomorphic up to both boundaries and both its exact traces are Laurent polynomials. Its first trace \(w_1^d\) therefore belongs to \(A_1\subseteq\mathbb C(w_1^g)\). Every rational function of \(w_1^g\) is invariant under multiplication of the variable by each \(g\)-th root of unity; hence \(g\mid d\). Since \(d=\gcd(g,n)\) divides \(g\), we have \(d=g\) and \(g\mid n\). This holds for every \(n\in I\), so there are no exceptions:
\[
                                  I=g\mathbb N .
\]
This proves the exact classification and minimality of \(g\) in Theorem 1. Any other covering with the stated angular degree \(h\) would give \(h\in I\) by the converse, so the minimal feasible \(h\) is precisely the present \(g\). For \(g=1\), the degree-one annular coordinate and \(b<0\) identify the quotient exactly as in [3, §6]: equip the annulus with cylindrical metric \((L/(2\pi))^2 |dz|^2/|z|^2\); its boundary traces preserve the original length element, and the involution is \((t,s)\mapsto(\ell-t,s+L/2)\) in logarithmic and angular coordinates. The conformal factor descends through the deck involution and vanishes on the boundary, giving the stated \(\sigma\)-isometry.

## 6. Nontrivial exact-degree examples

We prove Theorem 2 by a standard covering-space construction with its local branch models specified. Let the target \(M_0\) be a fixed flat Möbius strip, with oriented double identified conformally and with boundary arc length as in [3] with the circular annulus \(\{q\le|z|\le1\}\), \(0<q<1\), target deck involution \(z\mapsto -q/\bar z\). Select \(R=g-1+2j\) distinct interior points of \(M_0\) and remove them. Its fundamental group is free on the orientation-reversing core generator \(a\) and small based loops about the punctures \(p_1,\ldots,p_R\); the boundary loop is represented by the core square and the product of puncture loops in sequential order, up to orientation convention and inverses. This presentation follows by cutting the Möbius band to a polygon and choosing disjoint paths to punctures; in particular the square of \(a\) represents the unpunctured boundary loop.

Assign monodromy permutations on \(g\) sheets as follows: \(a\) acts by identity; the first \(g-1\) puncture loops act by \((1\,2),(2\,3),\ldots,(g-1\,g)\), and the remaining \(2j\) loops act by \(j\) successive equal pairs \((1\,2),(1\,2)\). Choose puncture numbering in the order of the boundary word. The transpositions generate a transitive permutation group, so the associated cover of the punctured surface is connected. Completing the punctures gives a \(g\)-sheeted branched covering \(F:M\to M_0\) with simple branch at each chosen puncture: the two transposed sheets extend in a local chart by \(z\mapsto z^2\), and the other sheets by ordinary unramified charts. The local conformal or anticonformal coordinates inherited from the target make \(M\) a smooth bordered surface with a conformal metric structure (dianalytic charts if orientation reverses); one may choose any smooth positive metric in that structure and later rescale it conformally. Equivalently one may construct the cover by the usual slit-and-glue copies of the target, assigning the above permutations to slit crossings and using the specified local branch charts at their tips.

The boundary monodromy is a \(g\)-cycle because the core square acts trivially, the successive first \(g-1\) transpositions have product a \(g\)-cycle (or its inverse with the opposite convention), and the paired transpositions cancel. Hence \(M\) has one boundary circle. It is nonorientable: the core orientation-reversing loop \(a\) (chosen avoiding punctures) lifts to a closed loop because its monodromy is identity. Its lift is orientation reversing, since away from the branch values the map is a local homeomorphism. Euler characteristic by the branched-cover count is
\[
                        \chi(M)=g\chi(M_0)-R=-R=1-g-2j.
\]
For instance triangulate \(M_0\) with the branch values as vertices; each simple transposition branch loses one vertex relative to the unramified lift counts. With one boundary and nonorientability, the genus counted by crosscaps is \(1-\chi(M)=g+2j\).

The oriented double covering of \(M\) is connected. The map \(F\) lifts to the oriented doubles: away from branch points each local map transports a choice of orientation; the lift extends at the branch points in the already specified holomorphic local charts. This gives a holomorphic degree-\(g\) map of the oriented double to the target circular annulus, intertwining their orientation deck involutions. Denote it by \(H\). The two boundary components each cover their corresponding target boundary circle with degree \(g\) (the base boundary has degree \(g\) and each of its two oriented lifts maps to one target lift). Choose a smooth conformal metric on \(M\) with boundary length element \(g^{-1}\) times the pullback of the target boundary length element. This is smooth positive because the covering has no branch points at the boundary; a smooth positive conformal factor prescribing a boundary length element extends from a collar to the interior. Then the total boundary length equals that of the target base circle, and appropriate arc-length origins make the exact traces of \(H\) be \(w_1^g,-q w_2^{-g}\), compatible with the deck map. Thus (9) gives invariance of all multiples of \(g\).

It remains to prove minimality, since a nonminimal cover could also give these modes. The lift to the oriented double of a twice-traversed closed lift of the core loop \(a\) is a closed loop (the lifted core is orientation reversing, so its square is orientation preserving). Its image in the target oriented double is the loop corresponding to \(a^2\), a generator of the annulus fundamental group. Hence \(H\) has winding \(+1\) or \(-1\) on that closed curve in \(\widetilde M\). If the minimal degree supplied by Theorem 1 were \(d<g\), it would divide \(g\) since \(g\in I=d\mathbb N\). The theorem supplies an annular coordinate \(H_*\) with first trace \(w_1^d\); boundary uniqueness then gives \(H=H_*^{g/d}\). But the winding of this power on any closed curve is divisible by \(g/d>1\), contradiction. Thus the minimal degree is \(g\) and \(I=g\mathbb N\) exactly for these examples, as asserted.

The construction establishes only the claimed family \(h=g+2j\) with negative intertwining parameter. It is not a classification of all degree/genus/sign combinations.

## 7. Status and references

The result concerns exact preservation of full eigenspaces, with no quantitative assertion about approximate commutation, no classification of all finite sets below the proved trigger, and no assertion of all possible equivariant covering topologies at prescribed degree. It extends the cofinite nonorientable result of [3], but the nonorientable sparse proof here uses the finite-trigger positive/negative Laurent intersections and Lüroth, not an incorrectly assumed finite-codimension Laurent algebra for a sparse set. The earlier oriented sparse result [4] supplies a related differential ratio for removal of finite exceptions on orientable surfaces; §5 adapts it to lifted even traces and excludes degree reduction directly by original algebra membership. The classical nonorientable inverse-DtN and deck-holomorphic-algebra result [6] is explicitly credited; no inverse-reconstruction priority claim is made. Initial broad current/source/registry searches found no matching nonorientable sparse invariant-block arithmetic progression or annular covering theorem. The covering and degree-reduction arguments passed independent cold mathematical checks, as did the improved finite-trigger dimension intersection, anti-invariant cohomology dimension and direct field-membership proof. The final independent live registry/current and own-tree checks found no matching nonorientable sparse characterization; both earlier distinct companion proofs are immutably cited below.

[1] R. Speciel, Geometric rigidity from the Dirichlet-to-Neumann operator, [arXiv:2608.05577v2](https://arxiv.org/abs/2608.05577v2), Theorem B and Proposition 3.3. Oriented full-commutation classification.

[2] High-frequency boundary spectral invariance forces exact DtN commutation, December 28, 2026, [immutable earlier proof](https://github.com/blakestone-x/math/blob/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Analysis/Speciel-DtN-Eventual-Spectral-Invariance-Rigidity-20261228/Proof.md). Oriented cofinite rigidity; explicitly does not cover nonorientable surfaces.

[3] Companion, Complete nonorientable surface classification for commuting boundary Laplacian and Dirichlet-to-Neumann operators, 2027, §§2–6. Full/cofinite flat Möbius classification; oriented double, real form and finite-codimension Laurent method. [Immutable proof](https://github.com/blakestone-x/math/blob/79d7f3b5c76bbebbad78d37da36e31093af6c80b/Analysis/Speciel-NonorientableSurfaces-EventualBoundarySpectralInvariance-CompleteFlatMobiusClassification-20270101/paper.pdf).

[4] Companion, Infinitely many exactly preserved boundary Laplace eigenspaces: exact arithmetic progression rigidity and branched-cover classification, 2027, §§2–7. Arbitrary infinite sparse oriented theorem, cyclic/dihedral fixed fields and differential-ratio removal of finite exceptions. [Immutable proof](https://github.com/blakestone-x/math/blob/28d6c8e709970f6f43834b9a9da8964b5928c063/Analysis/Speciel-SparseBoundarySpectralInvariance-ExactProgression-NoExceptions-BranchedCoverClassification-20270101/paper.pdf).

[5] A. Girouard, M. Karpukhin, M. Levitin and I. Polterovich, The Dirichlet-to-Neumann map, the boundary Laplacian, and Hörmander's rediscovered manuscript, J. Spectr. Theory 12 (2022), 195–225, [arXiv:2102.06594](https://arxiv.org/abs/2102.06594), Section 2.2 p.203.

[6] M. I. Belishev and D. V. Korikov, On determination of nonorientable surface via its Diriclet-to-Neumann operator, SIAM J. Math. Anal. 53 (2021), 5278–5287, DOI [10.1137/20M137762X](https://doi.org/10.1137/20M137762X); [arXiv:2009.08367v1](https://arxiv.org/abs/2009.08367), On the EIT problem for nonorientable surfaces. Classical oriented-double holomorphic algebra and deck structure for inverse-DtN reconstruction.
