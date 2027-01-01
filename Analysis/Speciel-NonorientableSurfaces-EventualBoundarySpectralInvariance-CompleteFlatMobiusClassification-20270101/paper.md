# Complete nonorientable surface classification for commuting boundary Laplacian and Dirichlet-to-Neumann operators

Abstract. We prove that a smooth connected compact nonorientable Riemannian surface with nonempty smooth boundary whose scalar Dirichlet-to-Neumann operator commutes with its boundary Laplacian is boundary-preserving conformally equivalent (\(\sigma\)-isometric) to a flat Möbius strip. Conversely every such strip has commuting operators. The same classification already follows from exact invariance of every sufficiently high individual boundary Laplace eigenspace; hence no nonzero finite spectral-window commutator occurs in the nonorientable class either. This complements Speciel's full oriented-surface classification, which explicitly left the nonorientable case outside its hypotheses, and the earlier oriented spectral-tail rigidity theorem. The argument passes to the connected oriented double cover. The finite-dimensional period obstruction and deck-symmetric holomorphic functions force one base boundary component by a Laurent-polynomial dimension count. Their boundary function algebra has finite codimension in a Laurent polynomial ring, hence full rational function field. Lifting its degree-one generator produces an annular coordinate, and the fixed-point-free antiholomorphic deck involution uniquely forces the flat Möbius quotient. No sparse-infinite-frequency claim is made in this paper.

## 1. Main theorem

Let \((M,g)\) be a smooth connected compact **nonorientable** Riemannian surface with nonempty smooth boundary. Write \(L_b=-D_s^2\) for the positive boundary Laplacian (arc-length differentiation on each boundary, with either orientation) and \(\Lambda\) for the scalar Dirichlet-to-Neumann map (outward normal derivative of the harmonic extension). The following are equivalent:

(a) There exists a finite threshold \(K\) such that for every boundary Laplace eigenvalue \(\lambda>K\), its entire eigenspace is invariant under \(\Lambda\).

(b) \([L_b,\Lambda]=0\) on smooth boundary functions.

(c) \(M\) is \(\sigma\)-isometric to a flat Möbius strip. Specifically this means a smooth diffeomorphism to
\[
  \big([0,\ell]\times(\mathbb R/L\mathbb Z)\big)/
       \big((t,s)\sim(\ell-t,s+L/2)\big),\qquad \ell,L>0,
 \tag{1}
\]
with its induced flat product metric, whose pullback is \(e^{2\psi}g\) for smooth real \(\psi\) vanishing on the boundary.

In particular \(M\) has exactly one boundary component and nonorientable genus one. The distinction between positive-frequency invariance for the entire eigenspace and the existence of a single common eigenfunction is essential. No claim about merely approximate invariance or an arbitrary sparse subset is made.

**Scope relative to sources.** Speciel's September 2026 revision [1, Theorem B and Proposition 3.3] classifies full commutation for smooth compact connected **oriented** surfaces into the disc, logarithmic oval or flat cylinder; its text after Theorem B explicitly says this answers the Girouard–Karpukhin–Levitin–Polterovich question [2, Section 2.2, p.203] for oriented surfaces. The earlier source open problem about positive genus within the orientable class [3] is fully settled there and is not reclaimed here. A December 28, 2026 companion [4] strengthens the oriented theorem to eventual exact eigenspace invariance; it also explicitly excludes nonorientable surfaces. The present theorem complements those exact prior results. In particular, together with [4] it classifies eventual full eigenspace invariance on every smooth connected compact Riemannian surface with boundary, whether orientable or nonorientable. Our proof uses a different algebraic dimension and rational field argument on the oriented double; it does not assume full invariance on that double, which would not follow simply from invariance on the base. Belishev–Korikov [6] already employ the holomorphic function algebra of the oriented double and its deck structure to reconstruct a nonorientable surface from its full DtN map. We credit this foundational method; their inverse determination theorem is not the present classification under eigenspace invariance.

## 2. Equal lengths and passage to the connected oriented double

Assume (a). Let \(k\) be the number of boundary components of \(M\), of lengths \(L_1,\ldots,L_k\). Every sufficiently large boundary Laplace eigenvalue which occurs on one component must occur on every other component. Otherwise take a nonzero eigenfunction on one component, extend it by zero on the others, and extend it harmonically to \(M\). On a component not sharing that boundary eigenvalue, its outward normal derivative must be zero by entire-eigenspace invariance, as is its value. Harmonic boundary Cauchy uniqueness then forces the extension to vanish identically, a contradiction. This uniqueness holds equally on nonorientable surfaces, either locally by ordinary elliptic uniqueness or by lifting to the oriented cover and applying the local conformal half-disc argument described below.

It follows that the positive square-root boundary Laplace spectra \((2\pi/L_j)\mathbb N\) of all components agree outside a finite set: every large frequency on one belongs to the others and conversely. Their consecutive gaps are constant, so by equality of tails these gaps agree; hence all \(L_j=L\).

Let \(\pi:\widetilde M\to M\) be the orientation double cover with lifted metric. Because \(M\) is connected and nonorientable, the cover is connected; it is a smooth compact oriented surface with boundary, and its deck involution \(\tau\) is fixed-point-free, orientation-reversing and isometric. In particular it is antiholomorphic for the induced conformal structure. Every boundary circle of \(M\) lifts to two disjoint circles, each mapping diffeomorphically and isometrically onto the base circle: the orientation bundle is trivial along the boundary because the inward normal and a chosen continuous tangent orientation form a continuous local orientation there. Thus \(\widetilde M\) has \(2k\) boundary circles, all of length \(L\), exchanged in pairs by \(\tau\).

For any smooth real boundary function \(u\) on \(M\), let \(\widetilde U\) be the pullback of its real harmonic extension. This is a real harmonic function on \(\widetilde M\), invariant under \(\tau\), and
\[
               \widetilde\Lambda(u\circ\pi)=(\Lambda u)\circ\pi
 \tag{2}
\]
on the boundary. In fact the lift solves the Dirichlet problem on the double by local isometry and uniqueness, and outward normal derivatives lift as well. The lifted positive boundary orientations on each circle are the usual ones for the oriented surface \(\widetilde M\), but \(\tau\) reverses those orientations when it exchanges lifts. Denote the positively oriented unit tangent derivative there by \(\widetilde D\), and let its angular coordinate on each lifted circle be \(w_j=\exp(2\pi i s_j/L)\). Pullbacks of base Fourier modes of index \(n\) have only lifted indices \(\pm n\) on each lift (the two orientations can differ). We need not and do not assert invariance of the full lifted eigenspace: (2) gives invariance of its \(\tau\)-even subspace.

For clarity we recall two elementary facts on the oriented double. If \(F=U+iV\) is smooth holomorphic, its boundary components satisfy \(\widetilde D v=\widetilde\Lambda u\), \(\widetilde\Lambda v=-\widetilde D u\), where \(u,v\) are its real and imaginary boundary traces. Conversely a harmonic function \(F\) with \(\widetilde\Lambda f=-i\widetilde D f\) has zero Cauchy–Riemann energy defect and is holomorphic: by Green and Stokes its Dirichlet energy equals twice the integral of \(dU\wedge dV\); their difference is the sum of the two squared Cauchy–Riemann residuals. A smooth holomorphic function with zero boundary value on any one lifted circle is identically zero: near any arc use a conformal half-disc chart and Schwarz reflection of the zero boundary values (or use the zero tangential and normal derivative and boundary Cauchy uniqueness). Connectedness then proves global vanishing. The latter fact also implies uniqueness of meromorphic identities after clearing denominators by smooth holomorphic functions.

## 3. Deck-symmetric holomorphic functions and the dimension bound

Choose \(N_0\) so that all base Fourier frequencies \(n\ge N_0\) exceed the spectral threshold in (a). For each integer \(N\ge N_0\), let \(\mathcal U_N\) be the real space of boundary traces on the base with only Fourier indices \(N_0\le n\le N\) on all its components. It has real dimension
\[
                       \dim_{\mathbb R}\mathcal U_N
                             =2k(N-N_0+1) . \tag{3}
\]
For each such boundary function \(u\), the form \(*d\widetilde U\) on the oriented double is closed, because \(\widetilde U\) is harmonic. Its period class in the finite-dimensional \(H^1_{\mathrm{dR}}(\widetilde M;\mathbb R)\) is linear in \(u\). If \(b_1=\dim H^1_{\mathrm{dR}}(\widetilde M;\mathbb R)\), the kernel of this period map on \(\mathcal U_N\) has dimension at least \(2k(N-N_0+1)-b_1\).

For \(u\) in that kernel there exists a smooth real global harmonic conjugate \(V\) on the double, \(dV=*d\widetilde U\), choosing the compatible star convention. Since \(\tau\) reverses orientation and \(\widetilde U\circ\tau=\widetilde U\),
\[
                 d(V\circ\tau)=\tau^*(*d\widetilde U)=-*d\widetilde U=-dV.
\]
The function \(V\circ\tau+V\) is therefore a single real constant on the connected double. Subtracting half of it, we may and do choose \(V\circ\tau=-V\). This removes exactly the global constant ambiguity, uniquely. In particular the choice is real-linear in \(u\) and
\[
              F=\widetilde U+iV\quad\text{is holomorphic},\qquad
              {\mathcal J}F:=\overline{F\circ\tau}=F. \tag{4}
\]
Here \({\mathcal J}\) is an antilinear involution of the complex space of holomorphic functions on the double.

By the Cauchy–Riemann relation, the trace of \(V\) satisfies
\[
                       \widetilde D v=\widetilde\Lambda(u\circ\pi).
\]
Under (a), (2) and the fixed Fourier support of \(u\), the right-hand side contains only lifted Fourier indices between \(N_0\) and \(N\) in absolute value. Its componentwise antiderivative has the same nonzero Fourier support. Integrating also allows a constant on each lifted circle, harmless for degree bounds. Thus the full holomorphic trace of \(F\) on **each** lifted boundary is a Laurent polynomial of degrees between \(-N\) and \(N\) in its oriented angular variable. We have not needed to conclude that the odd DtN subspace is invariant, or to subtract independent constants from \(V\) in the interior; the antiderivative constants appear only in this boundary statement.

The assignment \(u\mapsto F\) is a real-linear injection, since its real boundary trace is the original pulled-back \(u\). Furthermore real-linearly independent \(F\)'s fixed by \(\mathcal J\) are complex-linearly independent. Indeed if \(\sum_j(a_j+ib_j)F_j=0\) with real \(a_j,b_j\), applying \(\mathcal J\) and adding/subtracting yields separate real linear relations for \((a_j)\) and \((b_j)\), both zero. Therefore there is a complex space of such finite-Fourier-trace holomorphic functions of dimension at least
\[
                            2k(N-N_0+1)-b_1 .
 \tag{5}
\]
Here the complex span need no longer be pointwise fixed by \(\mathcal J\); it still consists of holomorphic functions with the stated Laurent traces by linearity.

Now restrict these functions to any one lifted boundary circle. This is a complex-linear injection, by the boundary uniqueness fact in §2, into the Laurent polynomial space
\[
                   {\mathcal L}_N=\operatorname{span}_{\mathbb C}
                                \{w^{-N},\ldots,w^N\},
 \qquad \dim_{\mathbb C}{\mathcal L}_N=2N+1 .
\]
Comparing (5) to its dimension for all arbitrarily large \(N\) gives \(2k\le2\), hence
\[
                                 k=1 .
 \tag{6}
\]
This is the central dimension step. Keeping only real dimension after restricting would not prove (6); the deck-symmetric real form (4) is what allows the exact complex dimension count.

## 4. The Laurent trace algebra and its fraction field

There are now precisely two lifted boundary circles \(C_1,C_2\). Write their positively oriented angular variables as \(w_1,w_2\), choosing origins so that
\[
                 w_2(\tau x)=\overline{w_1(x)}\quad(x\in C_1).
 \tag{7}
\]
This is possible because \(\tau\) maps the circles isometrically with reversed orientation.

Let \(\mathcal A\) be the complex algebra of functions holomorphic on the interior of \(\widetilde M\), smooth up to both boundaries, whose trace on each circle is a Laurent polynomial in its angular variable (with any finite degree). It contains constants and is closed under addition, multiplication and complex scalars. Its restriction \(\rho_j\) to either \(C_j\) is an injective algebra homomorphism into \(\mathbb C[w_j,w_j^{-1}]\), by boundary uniqueness. Let \(A_j=\rho_j(\mathcal A)\).

For \(k=1\), (5) implies
\[
                    \dim_{\mathbb C}(A_j\cap {\cal L}_N)
                         \ge 2N-C,\qquad j=1,2,
 \tag{8}
\]
where \(C=2(N_0-1)+b_1\) is fixed. Indeed all constructed functions in (5) lie in \(\mathcal A\), their trace degrees are at most \(N\) on both components and restriction is injective, so the same dimension estimate holds on either circle separately. It follows that \(A_j\) has finite complex-linear codimension in the whole Laurent polynomial ring \(R_j=\mathbb C[w_j,w_j^{-1}]\), at most \(C+1\): every finite linearly independent family in \(R_j/A_j\) has representatives lying together in some \(\mathcal L_N\), and that finite-dimensional quotient has dimension at most \(2N+1-(2N-C)=C+1\).

We need the following elementary algebra fact.

**Lemma.** If a complex subalgebra \(A\subset R=\mathbb C[w,w^{-1}]\) contains constants and has finite complex-linear codimension, then \(\operatorname{Frac}(A)=\mathbb C(w)\).

**Proof.** Multiplication by \(w\) is a complex-linear automorphism of \(R\). The subspaces \(A\) and \(w^{-1}A\) both have finite codimension, hence their intersection has finite codimension (the map to the sum of their quotients has kernel the intersection), so it contains a nonzero Laurent polynomial \(p\). Then \(p,wp\in A\), and \(w=(wp)/p\in\operatorname{Frac}(A)\). This fraction field is already contained in \(\mathbb C(w)\), proving equality. \(\square\)

This direct annihilator/intersection argument requires neither a polynomial-growth assumption on the subalgebra nor an unproved conductor theorem.

The algebra \(\mathcal A\) is an integral domain because its functions are holomorphic on a connected Riemann surface. Its fraction field embeds into the meromorphic functions on \(\widetilde M\), and each \(\rho_j\) extends to an isomorphism of fraction fields onto \(\mathbb C(w_j)\) by the lemma. Let \(H\) denote the meromorphic function in \(\operatorname{Frac}(\mathcal A)\) corresponding to the generator \(w_1\) under \(\rho_1\). Explicitly it is a ratio of two globally smooth holomorphic functions from \(\mathcal A\). The corresponding second boundary rational trace is some \(R(w_2)\in\mathbb C(w_2)\). Because \(H\) generates the entire fraction field via the first boundary, and the second restriction is an isomorphism, \(R(w_2)\) generates \(\mathbb C(w_2)\). Thus \(R\) has rational-map degree one: the elementary rational-function degree identity
\[
            [\mathbb C(w):\mathbb C(R(w))]=\deg R
\]
holds for every nonconstant rational function \(R=P/Q\) with \(P,Q\) coprime. For example the generic equation \(P(w)-tQ(w)=0\) is irreducible over \(\mathbb C(t)\), since it is primitive and linear in \(t\), and any factor independent of \(t\) would divide \(P\) and \(Q\); its degree in \(w\) is \(\max(\deg P,\deg Q)\). Hence degree one is forced by the field equality. In particular \(R\) is a nonconstant Möbius rational function.

We next establish that \(H\) has neither poles nor zeros on the interior. The finite codimension of \(A_1\) ensures that it contains a nonzero ordinary polynomial in \(w_1\) consisting only of strictly positive powers: intersect \(A_1\) with \(\operatorname{span}\{w_1,w_1^2,\ldots,w_1^N\}\) and take \(N>\operatorname{codim}A_1\). Likewise it contains a nonzero polynomial in \(w_1^{-1}\) consisting only of strictly positive powers of that inverse. Thus there are nonconstant ordinary polynomials \(P_+,P_-\) (we may normalize both to be monic) such that \(P_+(w_1)\in A_1\) and \(P_-(w_1^{-1})\in A_1\). Lifting identities through the fraction-field isomorphism gives
\[
                P_+(H)\in\mathcal A,\qquad P_-(H^{-1})\in\mathcal A .
 \tag{9}
\]
If \(H\) had an interior pole then the first polynomial would have a pole, and if it had an interior zero the second would have a pole. Both contradict holomorphy. Therefore \(H\) and \(1/H\) are holomorphic in the interior. Their monic relations (9), whose other side is smooth and bounded on the compact double, also give uniform boundedness of both functions in the interior, by the elementary monic-polynomial root bound.

On the second boundary the Laurent polynomial identities (9) become rational identities
\[
              P_+(R(w_2))=\rho_2(P_+(H))\in R_2,\qquad
              P_-(R(w_2)^{-1})=\rho_2(P_-(H^{-1}))\in R_2.
 \tag{10}
\]
If \(R\) had a pole at any finite nonzero complex point, the first rational left side would have a pole there, impossible for a Laurent polynomial. A zero at any finite nonzero complex point is likewise excluded by the second. Since \(R\) has rational-map degree one, its single zero and pole are therefore exactly the two points \(0,\infty\). Consequently
\[
                    R(w_2)=b w_2\quad\text{or}\quad
                    R(w_2)=b w_2^{-1},\qquad b\ne0.
 \tag{11}
\]
The argument uses rational identities, not merely the lack of zero/pole on the unit boundary circle.

## 5. A global degree-one annular coordinate

Although a particular meromorphic expression for \(H\) could have boundary denominator zeros, we now check the exact smooth boundary traces. Write \(H=F_1/F_2\) with \(F_1,F_2\in\mathcal A\), \(F_2\ne0\). On either boundary its rational denominator \(\rho_j(F_2)\) is a nonzero Laurent polynomial (injectivity of restriction). Thus the exceptional points of that expression on either circle are finite. Away from those points, \(H\) has the trace \(w_1\) on \(C_1\) and one of (11) on \(C_2\).

Let \(x\) be one of the finitely many remaining boundary points. The monic relation \(P_+(H)=F\in\mathcal A\) has coefficients continuous up to the boundary; \(H\) is bounded in the interior. For arbitrarily small pairwise disjoint neighborhoods of the finitely many distinct roots of \(P_+(z)-F(x)\), continuity of \(F\) forces the values of \(H\) on a sufficiently small relative interior half-neighborhood of \(x\) to lie in their union. Otherwise there would be a sequence of bounded values of \(H\) converging to a nonroot of that limiting polynomial. The interior half-neighborhood can be chosen connected in a smooth boundary chart, so continuity of \(H\) selects only one such root neighborhood. The selected root must be the continuous target trace at \(x\), as seen by approaching nearby boundary points where the rational expression is nonsingular (then approaching those points from the interior in the same half-neighborhood). Letting the root-neighborhood diameters shrink shows that \(H\) tends to its target trace at \(x\). This also covers repeated limiting roots and assumes no analyticity of the arc-length boundary coordinate.

Thus \(H\) is continuous on the compact double with the specified smooth boundary traces. Its real and imaginary parts coincide by Dirichlet uniqueness with smooth harmonic extensions of those traces, giving smoothness up to the boundary. Both traces are nonzero. Since \(H\) has no interior zeros or poles, the argument principle gives total winding zero for its boundary trace with the two oriented boundary components. On \(C_1\) the winding of \(w_1\) is \(+1\). Therefore the winding on \(C_2\) is \(-1\), and (11) must be
\[
                               H|_{C_2}=b w_2^{-1}.
 \tag{12}
\]

We show \(0<|b|<1\). If \(|b|=1\), maximum modulus for \(H\) and \(1/H\) makes \(|H|=1\) in the interior, contradicting nonconstancy. If \(|b|>1\), take a target point \(z_*\) with \(1<|z_*|<|b|\). The total oriented winding of \(H-z_*\) would be \(0-1=-1\), impossible as it counts interior zeros of a holomorphic function. Thus \(|b|<1\). By strict maximum modulus for \(H\) and \(1/H\), all interior values lie in \(|b|<|z|<1\). For every \(z_*\) in this annulus, the two boundary traces of \(H-z_*\) have windings \(1\) and \(0\); the argument principle gives exactly one interior preimage counted with multiplicity. The map is consequently a conformal bijection of the interior onto the annulus, and proper by compactness and its boundary moduli. Its boundary traces are circle diffeomorphisms with nonzero tangential derivative, hence noncritical. It gives a smooth conformal diffeomorphism of the entire bordered surface onto the closed circular annulus. This last assertion also follows from the smooth inverse function theorem near the boundary, since a conformal map up to the boundary with nonvanishing tangential derivative has positive nonzero real Jacobian there; properness and the bijective interior and boundary maps then give the global smooth inverse.

The argument principle used here holds on any compact bordered oriented Riemann surface for a holomorphic or meromorphic function with nonzero finite boundary values. Removing discs about its zeros and poles and integrating the closed logarithmic derivative proves it directly. No assumption that the double is already an annulus was used.

## 6. The free involution forces the Möbius quotient

Equation (7), the first trace \(H=w_1\), and the second trace (12) give on \(C_1\):
\[
                 H(\tau x)=b w_2(\tau x)^{-1}=b w_1(x)=bH(x).
\]
Thus on that boundary \(\overline{H(\tau x)}=\bar b/H(x)\), using \(|H|=1\) there. The functions \(\overline{H\circ\tau}\) and \(\bar b/H\) are both smooth holomorphic on the oriented double, the first because \(\tau\) is antiholomorphic. Boundary uniqueness yields the global identity
\[
                         H\circ\tau=\frac{b}{\overline H}. \tag{13}
\]
Applying it twice and using \(\tau^2=\operatorname{id}\) gives \(b/\bar b=1\), so \(b\) is real. If \(b>0\), then all points of the circle \(|H|=\sqrt b\) are fixed by the map \(z\mapsto b/\bar z\); because \(H\) is a bijection, this would give fixed points of \(\tau\), a contradiction. Hence
\[
                               -1<b<0. \tag{14}
\]

On the annulus \(|b|\le|z|\le1\) choose the flat cylindrical metric
\[
                    g_{\mathrm{cyl}}
                   =\left(\frac{L}{2\pi}\right)^2
                        \frac{|dz|^2}{|z|^2}.
\]
It is smooth and conformal to the Euclidean metric there and invariant under \(z\mapsto b/\bar z=-|b|/\bar z\). Its boundary length elements pull back exactly to the original metric on \(\widetilde M\): on \(C_1\) the trace \(w_1=e^{2\pi i s_1/L}\) has angular derivative of magnitude \(2\pi/L\); on \(C_2\), \(b/w_2\) has the same angular speed in absolute value. Thus the pulled-back metric via \(H\) equals \(e^{2\widetilde\psi}\pi^*g\) for a smooth real function \(\widetilde\psi\) vanishing on both boundaries. Both metrics are \(\tau\)-invariant, so \(\widetilde\psi\circ\tau=\widetilde\psi\) and it descends to a smooth real function \(\psi\) on \(M\) vanishing on its boundary.

In coordinates
\[
      t=-\frac{L}{2\pi}\log|z|\in[0,\ell],\qquad
      s=\frac{L}{2\pi}\arg z\pmod L,\qquad
      \ell=\frac{L}{2\pi}\log(1/|b|)>0,
\]
this metric is \(dt^2+ds^2\), and the involution (13) with (14) is precisely
\[
                          (t,s)\longmapsto(\ell-t,s+L/2).
\]
It is free and exchanges the two boundary components. Taking the quotient by \(\tau\), the conformal diffeomorphism \(H\) therefore identifies \(M\) with the flat Möbius strip (1), with boundary-preserving conformal factor \(e^{2\psi}\). This proves (a)\(\Rightarrow\)(c).

For the converse, on the flat cylinder the translations \(s\mapsto s+c\) commute with the indicated involution and descend to isometries of the quotient. These give the full circle rotation action of its one boundary component (length \(L\)). The scalar DtN map commutes with that induced action by uniqueness of harmonic extension and invariance of the outward normal derivative under isometries. Thus it commutes with the boundary Laplacian (e.g. it preserves each complex Fourier character space, hence each Laplace eigenspace). A conformal change of a surface metric by \(e^{2\psi}\) with \(\psi=0\) on the boundary leaves harmonic extension unchanged, leaves the boundary arc length unchanged, and multiplies the outward derivative by \(e^{-\psi}|_{\partial M}=1\); hence both operators are preserved. This proves (c)\(\Rightarrow\)(b), and (b)\(\Rightarrow\)(a) is immediate from the spectral theorem, completing the equivalence.

## 7. Consequences, distinctions, and source check

Theorem 1 together with the explicitly credited oriented predecessor [4] gives a complete four-model classification of smooth connected compact Riemannian surfaces (arbitrary orientability) whose scalar boundary DtN map preserves every sufficiently high Laplace eigenspace: oriented round disc, logarithmic oval or flat cylinder, and nonorientable flat Möbius strip, all up to boundary-preserving conformal equivalence. The oriented full-commutation classification itself is precisely Speciel's theorem [1]. In the nonorientable case the positivity of the deck-symmetric dimension estimate, the finite-codimension algebra argument, and the free antiholomorphic involution are the new ingredients. There is no assumption that the lift's DtN preserves its odd subspace Fourier blocks; only the base invariance and lifted even traces are used.

As a consequence no nonzero commutator can be supported on an exactly finite boundary-Laplacian spectral window on any nonorientable surface, since such a commutator implies eventual eigenspace invariance and hence exact commutation. This does not say that every finite-rank commutator vanishes (whose range might have infinitely many Fourier components). It also does not claim that an arbitrary infinite sparse subset of invariant positive eigenspaces implies an annular double; the dimension argument requires eventual all-frequency invariance to yield finite codimension.

Actual Speciel [1, Theorem B, discussion immediately after it, and Proposition 3.3] is explicitly restricted to oriented surfaces; [3] is also oriented. The immutable repository predecessor [4] expressly excludes nonorientable surfaces. Initial broad current source and raw registry searches found no direct nonorientable full/cofinite commutation classification; only the exact oriented antecedents and unrelated nonorientable surface geometry appeared. Three independent cold mathematical reconstructions passed the full argument. The independent current source check also identified the classical nonorientable DtN reconstruction of Belishev–Korikov [6], now explicitly credited. No matching nonorientable full/cofinite rigidity theorem was found in the scoped live registry, current literature and own-tree checks.

## References

[1] R. Speciel, Geometric rigidity from the Dirichlet-to-Neumann operator, [arXiv:2608.05577v2](https://arxiv.org/abs/2608.05577v2), September 26, 2026, Theorem B and Proposition 3.3. Explicitly oriented full-commutation classification.

[2] A. Girouard, M. Karpukhin, M. Levitin, and I. Polterovich, The Dirichlet-to-Neumann map, the boundary Laplacian, and Hörmander's rediscovered manuscript, J. Spectr. Theory 12 (2022), 195–225, [arXiv:2102.06594](https://arxiv.org/abs/2102.06594), Section 2.2 p. 203, earlier classification question.

[3] R. Speciel, Surfaces with commuting boundary Laplacian and Dirichlet-to-Neumann map, J. Spectr. Theory 16 (2026), 1281–1292, DOI [10.4171/JST/617](https://doi.org/10.4171/JST/617), [arXiv:2503.00270](https://arxiv.org/abs/2503.00270). Original oriented theorem, positive-genus question already answered in [1].

[4] High-frequency boundary spectral invariance forces exact DtN commutation, December 28, 2026, [immutable earlier proof](https://github.com/blakestone-x/math/blob/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Analysis/Speciel-DtN-Eventual-Spectral-Invariance-Rigidity-20261228/Proof.md). Oriented eventual-all-frequency theorem, period-defect and holomorphic Fourier methods; nonorientable excluded.

[5] M. Belishev, The Calderón problem for two-dimensional manifolds by the BC-method, SIAM J. Math. Anal. 35 (2003), DOI [10.1137/S0036141002413919](https://doi.org/10.1137/S0036141002413919). Classical boundary holomorphic algebra antecedent.

[6] M. I. Belishev and D. V. Korikov, On determination of nonorientable surface via its Diriclet-to-Neumann operator, SIAM J. Math. Anal. 53 (2021), 5278–5287, DOI [10.1137/20M137762X](https://doi.org/10.1137/20M137762X); [arXiv:2009.08367](https://arxiv.org/abs/2009.08367), On the EIT problem for nonorientable surfaces. Oriented double and holomorphic algebra inverse-DtN antecedent.
