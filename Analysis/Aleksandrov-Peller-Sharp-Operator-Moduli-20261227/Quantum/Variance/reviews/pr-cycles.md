# Relative degree seven and crossed homomorphisms

**Verdict.** Under the smooth and paired-node hypotheses the proposed description is valid. The collar must be a stable collar of the semialgebraic pair at infinity. All based meridians are meant, including changes of basing path. One may test a single meridian per component if one separately requires the cocycle to take values fixed by swap. There is no quotient by principal crossed homomorphisms.

## Review of the node and cycle calculations

The singular-point codimension counts, the independent complex lower block for the Hessian and the determination of the unordered pair by the real normal plane in `va-nodes.md` check out. The codimension-two sheet on a transverse three-parameter family has precisely the paired complex Morse charts. To justify genericity for an actual tube family the pullback must be transverse. It suffices to vary the compressed test blocks freely, including a local variation of the block of the spectral combination on the orthogonal complement of its top plane. That variation leaves the spectral plane and the complementary subspaces unchanged near the specified parameter at fixed direction. The three other compressed blocks can be varied independently while holding their columns on the top plane fixed.

I checked `va-cycles.tex` independently. The marked incidence is a vector bundle by the indicated transitive linear actions. The good locus is constructible and analytically open. Its density and path connectedness follow as claimed. In the first chart, the terms \(x_5y_4-x_4y_5\) cancel at degree two, leaving the stated corank-one quadratic with kernel the \(x_5\)-axis. The correction from completing the other squares has order at least four, so the cubic \(x_5^3\) survives. At the second point the four linear constraints and the nondegenerate quadratic are correct. The two matching spheres intersect in one point with complementary real tangent planes. The larger family allowing all five forms to vary is legitimate for transport on ordered fibers. Nothing there needs to preserve the antiholomorphic symmetry. Independent integral duals imply both primitivity and independence modulo two.

For a specialization along a short radial interval the complement of the two Milnor balls is a product, and the local total pieces give the two thimbles with boundaries the vanishing spheres. This identifies the cofiber maps in the manuscript with the actual specialization maps on stalks. Since the vanishing cycles have integral duals, \(H^6(X_0)\to H^6(X_t)\) is an isomorphism and \(H^5(X_0)\to H^5(X_t)\) identifies its source with the simultaneous annihilator of the two spheres. The ambient pairing matrix in `va-cycles.tex` is correct. Picard–Lefschetz monodromy around the real meridian is a product of two commuting transvections in the disjoint spheres, one taken in the inverse direction. Over the field of two elements inversion has no effect. Its difference from the identity has image the full two-dimensional vanishing span.

## Sheaf comparison

Use \(R=\mathbb{RP}^8\), \(Z=C\times R\), \(U'=U\times R\), with \(j:U'\to Z\) the inclusion. Let \(H\) denote the degree-five ordered local system, extended to the product by the action of the swap on the second factor. All coefficients below are mod two. The complement sheaf and Leray calculation of `ends.tex` has relative stalks zero below six and vanishing outside \(Z\) through seven. The specialization computation gives \(F^7=0\) on both strata, including compact components.

An important point is that the degree-six ordered relative sheaf on the regular part is one dimension larger than \(H\). Its quotient by \(H\) is the kernel of ambient restriction in degree six, spanned by \((x+y)^3\) using the pairing matrix. This line is constant under all monodromy including swap. The same kernel occurs at the two-node fibers by the degree-six specialization isomorphism. Since the degree-five specialization has image the meridian invariants, the pair sequences give the exact sequence on \(Z\)
\[
             0\longrightarrow j_*H\longrightarrow F^6
                   \longrightarrow\underline{\mathbb F}_2\longrightarrow0.
\]
This argument does not require an equivariant or flat splitting. In particular \(H_c^0\) and \(H_c^1\) of the last term both vanish, by \(C\simeq S^1\times\mathbb R^2\) as a space. Only the term \((1,6)\) contributes to relative degree seven in Leray and no differential can meet it. Hence
\[
               H^7(Y',M')\simeq H_c^1(Z;j_*H).
\]

## Compact supports and the collar

Let \(V\) be the connected regular part of a sufficiently far collar of infinity in \(C\). Such collars are stable by semialgebraic triviality at infinity compatible with the discriminant. For an exhausting core \(K\) put \(A=Z\setminus(K\times R)\), \(V'=U'\cap A\). Compare the support sequence for \(j_*H\) with the pair sequence of \((U',V')\) for \(H\). The ordinary degree-zero terms are identical, and both ordinary degree-one restrictions to the regular parts are injective by Leray. On the whole base, Leray identifies the image in \(H^1(U';H)\) with the kernel of the map to \(H^0(Z;R^1j_*H)\). At a curve point its stalk map is restriction to the transverse punctured disk. Thus the map from degree-one cohomology with supports in \(K\times R\) to \(H^1(U',V';H)\) is injective and has image those relative classes whose absolute class is zero on every meridian. To see surjectivity onto this subgroup, lift the absolute class on \(U'\) to \(Z\), note that its restriction to \(A\) vanishes by the second Leray injection, and adjust a relative lift using the identical degree-zero terms. The description is stable on the collar and passes to compact supports. This avoids assuming that higher direct image commutes with compactly supported cohomology under an open inclusion.

Degree one of the pair with connected collar is crossed homomorphisms on \(\pi_1(U')\) which vanish on the image of \(\pi_1(V')\). For example, integrate a relative cocycle on loops based in the collar. Changing it by a relative coboundary leaves the resulting function unchanged, since the primitive is zero at the basepoint. Equivalently, the exact sequence of this space of functions has kernel the principal maps of collar-invariant vectors modulo global invariants, and quotient the kernel of the restriction of absolute degree-one cohomology. This is precisely the relative sequence. No extra quotient is taken.

## Eliminating the swap

Write \(G=\pi_1(U)\). The product has fundamental group \(G\times C_2\), with the second factor in the collar. A crossed homomorphism vanishing there is zero on the swap element, so the commuting relation forces every value on \(G\) to lie in \(H^\tau\). Conversely such a function extends by zero on the second factor. On a meridian \(m\) the absolute restriction condition is
\[
 f(m)\in (T_m-1)H\cap H^\tau
       =\operatorname{span}\{v_m+\tau v_m\}.
\]
The two vectors are independent by the preceding check.

All based meridians and the collar generate \(G\). Indeed killing the normal subgroup of meridians gives \(\pi_1(C)\) by transverse disks and general position, and the collar maps onto the latter cyclic group. For this last point a loop representing the circle factor can be taken arbitrarily far out and perturbed off the curve. The space \(N=\operatorname{im}(1+\tau)\) is monodromy-invariant. Since all prescribed generator values lie there, every cocycle satisfying the stated meridian and collar conditions takes values in \(N\subset H^\tau\). If only one representative per component is tested, require swap-invariance as well. The identity
\[
 f(gmg^{-1})=(1-T_{gmg^{-1}})f(g)+T_g f(m)
\]
then propagates the diagonal span to every basing.

## Independent fixed-identity check of the cusp mechanism

One can keep the identity among the equations throughout a second construction for an actual swapped pair. Use row and column coordinates with the two marked points \((e_1^*,e_2)\) and \((e_2^*,e_1)\). After complex recombination of the last four tests the multipliers modulo the identity are the first and second coordinate vectors. Use blocks of sizes \(1,1,4\) and denote the coordinate vectors of the four-block by \(e_i\). Take
\[
 A_1=\begin{pmatrix}0&0&0\\0&0&e_3^*\\ e_3&0&D\end{pmatrix},\quad
 A_2=\begin{pmatrix}0&0&e_2^*\\0&0&0\\0&e_2&I_4\end{pmatrix},\quad
 A_3=E_{22},\quad
 A_4=\begin{pmatrix}0&0&e_1^*\\0&0&e_1^*\\e_1&e_1&0\end{pmatrix},
 \qquad D=\begin{pmatrix}0&1\\-1&1\end{pmatrix}\oplus I_2.
\]
At the first point take \(u=(1,t,x),v=(-t-xz,1,z)^T\). The three regular equations give \(t=0,z_2=-x_2-xz,z_1=-x_1+x_1xz\). The remaining quadratic is \(-x_2^2+x_3z_3+x_4z_4\), with cubic coefficient one along \(x_1\). At the other point use \(u=(t,1,x),v=(1,-t-xz,z)^T\). The tangent equations give \(t=0,z_1=-x_1,z_3=-x_3\), and the remaining quadratic is \(-x_1^2-x_3^2+x_2z_2+x_4z_4\), nondegenerate. Keeping the marked points and multipliers fixed cuts out an affine linear space of the four complex matrices, nonempty on its ordinary two-node open by the original input. Thus the same density, matching-sphere and transport argument applies. This independent check is optional since the more general five-form proof works.

## The 154-dimensional symplectic local system

Let \(X\) be a regular ordered fiber, \(Q=X/\tau\), \(p:X\to Q\) and \(D=1+\tau\) on \(H=H^5(X)\). On \(N=DH\) put
\[
                B(Dx,Dy)=\langle x,Dy\rangle_X .
\]
It is well defined and nondegenerate since \(D\) is self-adjoint for the perfect pairing. It is alternating. With the double-cover transfer and the Wu classes one has
\[
 B(Dx,Dx)=\int_Q(\operatorname{tr}x)^2
      =\int_Q(\operatorname{tr}x)v_5(Q)
      =\int_X x v_5(X)=\int_X Sq^5 x=0 .
\]
The Wu classes pull back under a covering by the tangent bundle formula. The last equality uses \(Sq^5=Sq^1Sq^4\) and orientability of \(X\). For \(n=Dv\) and \(z\in N\), the paired Picard–Lefschetz action restricts to the single symplectic transvection \(z\mapsto z+B(z,n)n\).

Here is a dimension check. The Chern class formula gives
\[
 \chi(X)=[x^5y^5]\frac{(x+y)^5(1+x)^6(1+y)^6}{(1+x+y)^5}=-300 .
\]
Weak Lefschetz and duality give \(b_5(X)=312\). Write \(w\) for the class of the cover and \(a,b\) for the Chern classes of the span plane on \(Q\). The Gysin sequence of the double cover gives \(b_i(Q)=1,1,2,1,3\) for \(0\le i\le4\). Indeed \(H^1(X)=H^3(X)=0\), \(p^*a=x+y\) and \(p^*b=xy\), so the images in degrees two and four are the full invariant subspaces. The transfer in degree two has rank one since \(p^*\operatorname{tr}(x)=x+y\) and \(\operatorname{tr}(x)=\operatorname{tr}(y)\). Thus the degree-four classes \(w^4,a^2,b\) form a basis. In degree four transfer also has rank one, since \(x^2,y^2\) have the same nonzero transfer and \(xy=p^*b\) has zero transfer. Consequently \(wH^4(Q)\) has dimension two. From \(\chi(Q)=-150\) it follows that \(b_5(Q)=158\), and the maps \(p^*:H^5(Q)\to H\), \(\operatorname{tr}:H\to H^5(Q)\) both have rank 156.

For completeness, \(w^2H^4(Q)=0\). Realize \(Q\) inside \(\mathbb P_{\mathbb R}(\operatorname{Herm}_0 S)\) over \(\mathrm{Gr}_2(\mathbb C^6)\), where the real tautological line is the unordered axis of the orthogonal pair and \(W\) is its orthogonal two-plane in \(\operatorname{Herm}_0 S\). The four off-diagonal equations cut \(Q\) transversely as a section of \(W^{\oplus4}\) by regularity of the ordered intersection. Hence its class is \(w_2(W)^4\). In the ambient space \(w w_2(W)=w_3(\operatorname{Herm}_0 S)=0\) since the latter pulls back from the Grassmannian. All degree-four classes on \(Q\) extend to this ambient space by the basis above. Thus \(w^2H^4(Q)\) pairs trivially with every degree-four class, proving the vanishing. In the Gysin sequence this says \(\ker p^*=wH^4(Q)\subset\ker(w:H^5(Q)\to H^6(Q))=\operatorname{im}\operatorname{tr}\). Therefore
\[
              \dim N=\operatorname{rank}(p^*\operatorname{tr})=156-2=154 .
\]

## Final audit of `Variance/monodromy.tex`

I accept the theorem, lifting corollary, smaller sufficient test and four-fiber example in the 310-line version.

* **Relative classes and transfers, lines 140–178.** Pullback on relative degree seven is the inclusion \(P^\tau\hookrightarrow P\). On the cover the deck action on the ordered local system is swap, since the sphere factor is simply connected. Thus the transfer corresponds to \(D=1+\tau\), by injectivity of pullback. The ambient cover has no degree-seven cohomology, so an upstairs relative primitive exists. Its extensions over the two ends need not agree. Each has zero transferred diagonal evaluation by pullback of the covering to the fixed diagonal, since \(H^6(\mathbb{CP}^1\times S^8)=0\). This proves exactly the coefficient equality needed for gluing.
* **Ranks and principal functions, lines 180–250.** The relation \(D^2=0\) gives \(\dim(P^\tau/DP)=\dim P-2\operatorname{rank}(D|_P)\). The connecting map onto \(P^\tau\) is indeed surjective. To make this explicit, the ambient product retracts to one end, and \(H^7\) of that ambient end injects into the end incidence by relative vanishing through degree seven. Therefore \(H^7(Y')\to H^7(M')\) is injective. Classes with the same connecting image have the same endpoint discrepancy. For a principal function of \(x\in H^{G_\infty}\), applying \(D\) gives coefficient \(\langle x,v_i\rangle+\langle x,\tau v_i\rangle=\langle x,n_i\rangle\) at \(m_i\). Its image in the coefficient coordinates has annihilator \(\mathcal R_0\). Since evaluation on the chosen generating meridians injects \(P^\tau\), the quotient dimension bound follows.
* **Link group, lines 259–275.** Use a coherently based system of peripheral loops with product one in the punctured sphere. Lift to based meridians. Their product belongs to the central fiber group, and linking with a deleted fiber gives exponent one up to orientation. The presentation is consequently equivalent to \(F_3\times\mathbb Z\). The sphere boundary of the containing ball is simply connected, so cutting there gives the free product with the ambient circle group. The end image is the latter factor. The radial loop contracts outside the ball.
* **Integral signs, lines 277–293.** The two chosen vectors and their partners are orthogonal within each pair, with the identity minor on the four indicated rows. The integral cross-pair matrix for \(\langle e_i,f_i\rangle=1\) is \(\left(\begin{smallmatrix}1&1\\-1&-1\end{smallmatrix}\right)\). Antisymplecticity gives \(\tau T_u\tau^{-1}=T_{\tau u}^{-1}\). Orthogonality lets the two factors commute, so \(A(u)\) commutes with swap and \(A(\tau u)=A(u)^{-1}\). The product of the four assigned matrices is the identity over the integers.
* **Mod-two sharpness, lines 295–310.** The four independent vectors span a space with common invariant radical \(\langle Dv,Dw_0\rangle\). Both paired transformations fix their own two-vectors, so \(d(h)\) is the ordinary sum and ranges over that entire four-dimensional span before the relators. Since the monodromy of \(h\) is the identity, its centrality imposes exactly two independent conditions on eight coefficients. The four swap-fixed choices already satisfy them. Hence \(\dim P=6\), \(\dim P^\tau=4\), \(\dim DP=2\). End monodromy is trivial, so \(\mathcal R_0\) is the relation space on \(Dv,Dv,Dw_0,Dw_0\) of dimension two. The example is sharp for this abstract linear bound. It does not establish a discrepancy or a realization by Hermitian matrices.

A minor presentation detail in the first proof concerns ordinary triangulations of an open collar as a subspace. One may replace the collar by a slightly smaller closed radial subcollar using the product structure at infinity, or use singular simplices directly. This gives the same relative crossed-homomorphism argument.
