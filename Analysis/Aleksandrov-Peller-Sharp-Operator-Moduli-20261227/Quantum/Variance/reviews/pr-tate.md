# The Tate quotient and the diagonal functional

**Verdict.** Surjectivity of the invariant lifts is sufficient. A single fixed lift of the symplectic dual of the indicated functional suffices. The proposed transfer formula for that functional is correct. Below I also give a necessary and sufficient test using ordinary parabolic crossed homomorphisms with a single condition at the filled pole. It does not require an invariant lift. I have no proof that the resulting test always passes.

All coefficients are in \(\mathbb F_2\). The notation for the regular ordered fiber \(X\), its quotient \(Q\), \(H=H^5(X)\), \(D=1+\tau\), and \(N=DH\) is that of `monodromy.tex`. I use \(B_0\) for the symplectic form on \(N\), so \(B_0(Dx,Dy)=\langle x,Dy\rangle\). Let \(T=H^\tau/N\). Its induced pairing from \(H\) is nondegenerate because \((H^\tau)^\perp=N\). Its dimension is four.

## Fill one pole and extend the sheaves

Fill just one deleted pole at each interior path parameter, obtaining \(B=C_+\simeq\mathbb R^3\). Use the six-space \(R_s^\perp\cap V_x\) also on the new pole line. Away from that line it is the original space. This smaller bundle is generically of rank six by the projected-column count, including on the pole. Require the six-dimensional ordered family on the added pole line to be regular. This is generic for the same reason as the transversality calculation in `nodes.tex`. On the three-dimensional universal graph of a specified pole the four blocks on the six-space can be varied freely with the top plane and all columns from it fixed. The regular discriminant has codimension two and the bad strata codimension at least four. After choosing generic tests, a generic path avoids the at-most-one-dimensional projected discriminant of this pole. No regularity of the actual larger incidence at the pole is used.

Write \(U_+=B\setminus\Delta\), \(j:U_+\to B\), and use the sheaves
\[
 A=j_*H,\qquad K=\ker D,\qquad J=DA,\qquad L=A/J.
\]
Then \(K=j_*H^\tau\), \(J=j_*N\), and \(L=j_*(H/N)\). At a curve point write \(v,\tau v\) for the two cycles and \(n=Dv\). The meridian-invariant subspace is \(A_0=v^\perp\cap(\tau v)^\perp\). Choose \(u\in N\) with \(\langle u,v\rangle=B_0(u,n)=1\), possible since \(n\ne0\). If \(Dx\in N\) is meridian invariant, then \(\langle x,v\rangle=\langle x,\tau v\rangle\), so adding \(u\) if needed makes \(x\) invariant without changing \(Dx\). If \([x]\in H/N\) is invariant, the same equality holds since the intersection of the vanishing plane with \(N\) is exactly the diagonal line. The same correction works. Finally a swap-fixed representative of an element of \(T\) is made meridian invariant by the same correction. Thus on \(B\) there are exact sequences
\[
 \begin{array}{ll}
 0\to K\to A\xrightarrow D J\to0,&
 0\to J\to A\to L\to0,\\
 0\to J\to K\to T\to0,&
 0\to T\to L\xrightarrow{\bar D}J\to0.
 \end{array}
\]
Here \(T\) is a local system on all of \(B\), since each meridian acts trivially on the quotient and the stalk just computed has the full dimension. It is constant because \(B\) is simply connected. Everything restricts to the original \(C\).

## Compact supports and multiplication by the sign class

Let \(R=\mathbb{RP}^8\) and let \(\widehat A\) on the product with \(R\) have the extra monodromy \(\tau\). For the original tube the compactly supported relative group in degree seven is naturally
\[
 H_c^1(C\times R;\widehat A)\simeq H_c^1(C;K)\simeq H_c^1(C;J).
\]
The first identification follows by projection to \(C\). The degree-zero and degree-one fiber sheaves are \(K\) and \(T\), and \(H_c^0(C;T)=0\). The second uses \(H_c^0(C;T)=H_c^1(C;T)=0\). The injection of \(\widehat A\) into the degree-six relative direct image has constant quotient, as in `monodromy.tex`. The relative complex has no lower cohomology sheaves. Its truncation from the degree-six sheaf shifted by six is a natural map, so all these representatives remain usable after multiplication by \(w\), even in higher total degrees where other relative sheaves occur.

Extend compact supports from \(C\) to \(B\), and denote the resulting class by \(f\in H_c^1(B;J)\). The diagonal evaluation is unchanged, since the incidence and ambient pairs agree over \(C\) and integration in top degree commutes with extension by zero. This is also seen directly by representing the relative group using the complement of the ends and poles as in the last paragraph of `monodromy.tex`. Only the diagonal coefficient survives on the new base, since \(H_c^i(B)=0\) for \(i\ne3\).

Write \(\partial\) for the boundary of the first sequence above and \(i:J\to K\) for inclusion. If a class \(z\) on the base with coefficients in \(J\) is represented in the product via \(J\to K\), multiplication by \(w\) gives the class represented by \(\partial z\) with coefficients in \(K\). Indeed the cellular complex in the \(R\) direction is
\[
                   A\xrightarrow D A\xrightarrow D A\xrightarrow D\cdots
\]
through dimension eight. In column zero a \(K\)-valued cycle becomes the same cycle in column one under cup product with \(w\). This follows already from the usual cellular cocycle for the sign cover in degrees zero and one, since the coefficients are fixed. Lift the \(J\)-valued cocycle in column zero through \(D\) and subtract its total differential. What remains is its base differential in column zero, precisely \(\partial z\). One may use compatible compactly supported cellular cochains for the constructible sheaves or a functorial exact flabby resolution computing compact supports. For the cellular description apply the filtration by open simplices on the base with stalk coefficients and restriction maps. The maps of sheaves above act on each stalk exactly.

Since \(H_c^1(B;T)=H_c^2(B;T)=0\), there is a unique
\[
 \beta\in H_c^2(B;J),\qquad i_*\beta=\partial f.
\]
Thus \(w^2 f\) in the product calculation is represented by \(\partial\beta\in H_c^3(B;K)\). One further multiplication by \(w\) projects the coefficient to \(T\). Equivalently use the Leray sequence over \(B\), whose only total degree-four term for \(\widehat A\) is \(H_c^3(B;T)\), with no possible incoming differentials since \(H_c^1(B;T)=H_c^0(B;T)=0\). A compact diagonal coefficient \(\mu w^4\), \(\mu\in H_c^3(B)\), survives either multiplication as \(\mu w^6\) or \(\mu w^7\). By naturality on the top base filtration the desired functional is therefore
\[
                   \int_B \lambda(\partial\beta),
\]
where \(\lambda:T\to\mathbb F_2\) is the diagonal evaluation on the ordered relative degree-six middle subgroup, lifted equivariantly. The next paragraph computes it on a regular fiber. Its extension over the curve follows by naturality and the surjection from each invariant stalk onto the constant \(T\).

## Exact transfer formula for the fiber functional

For \(x\in H^\tau\) one has \(\operatorname{tr}x\in\ker p^*=wH^4(Q)\), so write
\[
                  \operatorname{tr}x=\alpha w^5+\delta wb .
\]
The two classes here are independent by the dimension computation in `paired.tex`. The relation \(aw=w^3\) on the projective bundle of traceless axes shows that \(wa^2=w^5\). The transferred class does not change on adding \(Dy\), since transfer commutes with deck transformations.

Use finite Borel spaces \(Y',X'\) of the fiber and their actual double covers \(S^8\times Y,S^8\times X\). Transfer on the latter incidence is the pullback of transfer for \(X\to Q\). Set \(L_0=\alpha w^5+\delta wb_E\) on the ambient Borel space, with \(b_E=c_2\) of the descended sum of the two original column lines before conjugating the first variable. This avoids using an antilinear exchange on the complex bundles. It restricts to \(b\) on the incidence. On a fixed diagonal the bundle is trivial plus the complex sign line, so \(b_E\) is zero there.

Choose a cocycle representing \(L_0\). On the incidence cover adjust a cocycle for \(x\) to have transfer exactly the restriction of this cocycle. Indeed for a double cover the cochain sequence over \(\mathbb F_2\) with pullback followed by transfer is short exact, as is clear by assigning values on pairs of lifts of each singular simplex. A coboundary discrepancy can therefore be removed by the differential of a lifted cochain. Extend the adjusted cochain to the ambient cover with transfer exactly the chosen representative of \(L_0\), freely assigning one lift of every remaining simplex. Its differential descends to a relative cocycle. Its pullback to the ordered fiber is the connecting class of \(x\), and its ordinary ambient image is \(wL_0\) by the double-cover Gysin sequence. The relative lift is uniquely determined by its ordered restriction because the relative groups vanish below six. Diagonal restriction is \(\alpha w^6\). This proves \(\lambda([x])=\alpha\), including the degree-one sign-factor computation by multiplying once more by \(w\).

## A single invariant lift suffices

Let \(t\in T\) be dual to \(\lambda\) under the induced pairing. If \(t\) has a global representative \(\tilde t\in H^0(B;K)\), then pairing with \(\tilde t\) extends \(\lambda\) from \(K\) to a morphism \(A\to\underline{\mathbb F}_2\). The class \(\partial\beta\) maps to zero in \(H_c^3(B;A)\) by exactness. This proves vanishing of the diagonal evaluation. Surjectivity of the map in the question implies this weaker hypothesis because the pole creates no new regular monodromy.

## An exact ordinary cocycle test

For a sheaf \(L'\) equal to the ordinary direct image of a local system across the curve, its dual in the following pairing is the ordinary direct image of the dual local system. There are perfect pairings
\[
 H_c^a(B;L')\otimes H^{3-a}(B;(L')^\vee)\longrightarrow\mathbb F_2
\]
and similarly on \(C\). For clarity, on a transverse open disk, compact cohomology of the direct image vanishes below two and equals the meridian coinvariants in degree two. This follows by separating the central stalk from the punctured disk. Its invariants map isomorphically to degree-one compact cohomology of the punctured disk by the collar boundary map. The remaining top group is the coinvariants. Pairing with the dual invariant stalk is perfect. Taking the product with an interval gives the local duality statement, hence the global one by sheaf duality or gluing over small charts. It is not claimed that the pairings on the two singular stalks themselves are perfect.

The paired sheaves are \(A\) with itself, \(J\) with itself using \(B_0\), and \(K\) with \(L\) via the original intersection pairing. The dual of \(D:A\to J\) is inclusion \(J\to A\). The dual of \(i:J\to K\) is \(\bar D:L\to J\). Thus the two sequences in each row above are dual, and connecting maps are transposes. Equivalently this follows by lifting a cocycle in the first sequence, lifting the test cocycle in the dual sequence, and integrating the product rule for their pairing. There is no sign issue over \(\mathbb F_2\).

Write
\[
 \kappa=\partial_{J,K,T} t\in H^1(B;J),\qquad
 \kappa'\in H^1(B;L),\quad \bar D\kappa'=\kappa.
\]
The latter class is unique because \(H^1(B;T)=H^2(B;T)=0\). Choose \(t_0\in H^\tau\) representing \(t\). On the regular locus \(\kappa\) is represented by \(g\mapsto(1+g)t_0\), with meridian values in the corresponding transvection lines. The first transpose step uses the connecting map of \(0\to J\to A\to L\to0\) on the image of \(t\) in \(L\). By the diagram of inclusions this gives exactly \(\kappa\). Hence
\[
 \int_B\lambda(\partial\beta)
   =\langle\beta,\kappa\rangle
   =\langle\partial f,\kappa'\rangle
   =\langle f,\partial_{J,A,L}\kappa'\rangle.
\]
The compact class \(f\) ranges over extension by zero from \(H_c^1(C;J)\), since this was the entire original degree-seven relative group. Consequently all discrepancies vanish **if and only if**
\[
 (\partial_{J,A,L}\kappa')|_C=0,
 \quad\text{equivalently}\quad
 \kappa'|_C\in\operatorname{im}\bigl(H^1(C;A)\to H^1(C;L)\bigr).
\]
This is an ordinary parabolic crossed-homomorphism criterion since \(H^1\) of the ordinary direct image is the subgroup of the regular-locus cohomology with meridian restrictions principal, by Leray.

In particular a finite version uses \(G=\pi_1(U)\) and a based meridian \(\gamma\) of the filled pole, representing the generator of \(\pi_1(C)\). It asks for a crossed homomorphism \(q:G\to H\) satisfying
\[
 q(m)\in\operatorname{span}(v_m,\tau v_m),\qquad
 Dq(g)=(1+g)t_0,\qquad q(\gamma)\in N .
\]
Here the first condition is for the original discriminant meridians and there is no condition of vanishing on the whole collar. To see necessity, lift the class \(\kappa'|_C\), and adjust the crossed homomorphism by a principal one so that its image under \(D\) equals the displayed representative of \(\kappa\) exactly. Such adjustment is possible by surjectivity of \(H\to N\) on the regular fiber. The image of \(\gamma\) in the filled regular group is trivial, hence its monodromy on \(H\) is trivial. The reduction of the lift modulo \(N\) must vanish there, independently of principal choices. For sufficiency, the reduction of \(q\) modulo \(N\) and \(\kappa'|_C\) differ by the image of a class in \(H^1(C;T)\) by exactness. The value of that class on \(\gamma\) is zero, since the map on fibers \(T\to L\) is injective and no principal ambiguity survives on this trivially acting loop. Since \(C\simeq S^1\times\mathbb R^2\), that class is zero. This proves the equivalence.

The single-invariant-lift test is recovered by using the invariant representative as \(t_0\), making \(q=0\) available. More generally, a parabolic lift of \(\kappa\) on the filled regular group through \(D\) suffices, because it automatically vanishes on the added meridian.

## Additional integral information

The dual vector \(t\) may be represented by the reduction of an integral anti-fixed vector. Indeed \(H^5(X;\mathbb Z)\) is torsion-free by integral weak Lefschetz in degree four and universal coefficients, and its reduction gives \(H\) since \(H^6(X;\mathbb Z)\) is also free by duality. The involution is antisymplectic over the integers since it reverses orientation. Its integral anti-eigenlattice is primitive of rank 156, and its reduction contains \(N\) by reduction of \(1-\tau\). The quotient of this reduction by \(N\) is thus Lagrangian of dimension two in \(T\).

In \(H^5(Q;\mathbb F_2)\), the operation \(Sq^1\) has rank two. By Wu and the product rule its adjoint on \(H^4(Q)\) is multiplication by \(w\), since the degree-four basis is made of integral reductions and the orientation character of \(Q\) is \(w\). Hence the kernel has dimension 156. The rational fifth Betti number is 156 by transfer. Integral reductions lie in the kernel of \(Sq^1\), so the universal coefficient sequence shows that \(H^5(Q;\mathbb Z)\) has no two-primary torsion. Transfer of any integral anti-fixed vector is killed by two, hence zero. Its mod-two reduction therefore lies in the kernel of transfer on \(H^\tau\), and equality of dimensions shows that these reductions exhaust that kernel. In particular \(\lambda\) and the analogous \(wb\) coefficient both vanish on this Lagrangian. Their dual vectors form a basis of it.

I also checked `tate.tex` through its 205-line proof and `dual.tex` through the final four-fiber comparison. Both agree with this argument. In particular using right cup product in normalized group cochains gives the required shift in the sign-cover direction.

## Audit of the later additions to dual.tex

I accept lines 209–326. The fourth-degree basis on the unordered fiber lifts integrally because the Chern classes lift and \(w^4=Sq^1(w^3)\) is the reduction of an integral Bockstein. Exactness eliminates two-torsion in degree five. The six-fiber example has a five-dimensional sum space with pairing rank two, hence ten-dimensional ordered solution space, six-dimensional fixed space and two-dimensional transfer quotient. The new cocycle solves the prescribed norm equation despite impossibility of a fixed lift, since pairing with \(c\) is unchanged by adding a norm.

In the mod-four equivalence antisymplecticity gives \(\langle t_0,\tau v\rangle=\langle t_0,v\rangle\) for anti-fixed \(t_0\) and the opposite sign for fixed vectors. In the forward direction the difference of the two coefficients is \(2(b-d-a)\), a multiple of four. The pole value belongs to the invariant lattice by lifting the norm before doubling. In the reverse direction applying \(1+\tau\) identifies the prescribed reduction, and equality of the local parities permits division by two.

## An eight-fiber obstruction to a universal algebraic lift

Use eight Hopf fibers in a ball. Take the exchanged planes and their negative copies with basis \(e_i,f_i,e'_i,f'_i\), and add a plane \(c,d\) with \(\tau c=c,\tau d=-d\), \(\langle c,d\rangle=1\). Write
\[
 u_1=e_1,\qquad u_2=e_2,\qquad u_3=-e_1-e_2,
 \qquad A(u)=T_uT_{\tau u}^{-1}.
\]
Use the following assignments with end generator acting trivially
\[
 A(u_1+c),A(u_1)^{-1},\quad
 A(u_2+c),A(u_2)^{-1},\quad
 A(u_3+c),A(u_3)^{-1},\quad
 A(e_1+d),A(e_1+d)^{-1}.
\]
Each pair of directions is orthogonal and primitive, by a unit minor on unprimed and primed coordinates. The first six directions and their partners all lie in the same integral isotropic space spanned by the four \(e\)'s and \(c\). They commute and all products of two deviations from the identity are zero. In particular
\[
 (A(u+c)A(u)^{-1}-1)x=
 \langle x,c\rangle(u-\tau u)+
 (\langle x,u\rangle-\langle x,\tau u\rangle)c .
\]
These operators sum to zero since \(\sum u_i=0\). Thus the first six transformations have product one integrally, as do the last two. The central product relation of the Hopf link group holds.

Take \(t_0=d\). The three directions \(u_i+c\) require odd multiples of \(u_i+\tau u_i+2c\) in the mod-four system. The others require even multiples. The crossed value \(y(h)\) of the product is their ordinary sum because the first six transformations fix every one of the first six local values, their product is the identity, and the last pair fixes its own direction. Consequently
\[
          y(h)\in 2c+\operatorname{span}_{\mathbb Z/4}
                         \{e_1,e_2,e'_1,e'_2\}.
\]
But \(A(e_1+d)\) adds \(2(e_1+e'_1)\) to every such element. Centrality would require \(y(h)\) to be fixed because \(h\) acts trivially. Directly modulo two, the first, third and fifth local values of \(z\) have \(c\)-coordinate one. The last two have equal coefficients within their pairs by the norm equation and therefore have no \(d\)-coordinate. Hence \(z(h)\) has \(c\)-coordinate one and is likewise moved by the final transformation.

A variant preserves a quadratic refinement over the field of two elements. Add a plane \(c_2,d_2\) with the same signs under swap. Replace each \(u_i\) throughout the assignments by \(u_i+c_2\), and \(e_1+d\) in the final pair by \(e_1+d+c_2\). The added \(c_2\) cancels from both differences in the product formula. The contradiction is unchanged since \(c_2\) is orthogonal to all directions, and the final invariant direction differs by \(2c_2\), killed when multiplied by two. Choose the quadratic refinement with value one on \(c_2\) and zero on every other basis element. This is swap-invariant with Arf invariant zero. Every vanishing direction and its partner have value one, so the transvections preserve the refinement. Adding trivial exchanged planes gives the required dimensions. I do not know a Hermitian realization of either example.

## The ordered relative extension

The ambient kernel lift gives exactly the dual of \(\mu\). Use \(l=x^3+x^2y\), whose norm is \((x+y)^3\). Take an ambient cochain representative of \(l\), and on the ordered incidence choose a primitive \(u\) of its norm. In the relative mapping cone the norm cocycle paired with \(u\) represents a lift \(c'\) of the ambient kernel class. The cochain \(z=\operatorname{tr}u\) on the unordered incidence is closed, \(wz=\operatorname{tr}(l|_X)\), and \(p^*z=Dc'\) in the middle group. For any fixed class \(a\) this gives
\[
 \langle Dc',a\rangle=\int_Q wz(\lambda([a])w^4+\mu([a])b)
       =\mu([a])\int_X lxy=\mu([a]).
\]
The last integral is one by the previously computed matrix. The first coefficient is killed by \(p^*w=0\). More generally no choice of the kernel lift can change the Tate class because two choices differ by a member of \(H\). Thus the construction solves the companion coefficient and leaves the requested one open.

In the quadratic-refinement variant of the eight-fiber example the independent class \(d+d_2\) passes. At the three inverse positions use crossed values \(u_i+c_2\) in the notation of this note, at both final positions use \(e_1+d+c_2\), and elsewhere use zero. The crossed product is \(c_2\), fixed by all matrices, and the norm equations are immediate. One may model the abstract ordered relative extension itself as \(H\oplus\mathbb F_2 c'\) with \(\tau c'=c'+d+d_2\) and \(gc'=c'+z(g)\) using this crossed homomorphism. The norm equation gives commutation and the image on a meridian remains the vanishing plane.

A naive top-degree version has an extra obstruction. On the filled base \(B\), let \(F_q\) denote the ordered relative direct-image sheaves. Above six they are constant, by the ambient calculations and specialization, with \(F_7=F_9=0\). The class \(x^5+y^5\) has an invariant relative lift in total degree ten. Its first norm is exact, and the next primitive can be continued through degree nine since \(H^9\) of the ordered relative total space vanishes. But at degree eight the relative total group has the additional subgroup \(H^2(B;F_6)\), even though ordinary constant-coefficient degree-two cohomology of the base vanishes. Thus checking the next norm equation on individual regular fibers does not suffice to continue this construction over the base.
