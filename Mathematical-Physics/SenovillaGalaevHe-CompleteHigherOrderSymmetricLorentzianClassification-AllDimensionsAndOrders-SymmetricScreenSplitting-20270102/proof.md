# Complete local classification of proper higher-order symmetric Lorentzian manifolds in all dimensions

2 January 2027 — arbitrary-order symmetric-screen splitting.

## Abstract

Every smooth connected properly \(r\)-symmetric Lorentzian manifold, in every dimension at least three and every finite order \(r\ge2\), is locally a direct product of a Riemannian locally symmetric space and a polynomial plane wave of degree exactly \(r-1\). We use He's prior arbitrary-order parallel-null-field theorem, the preceding pp-wave theorem and the compact commutator reduction of flat transverse Brinkmann spaces. Here we eliminate the remaining curved transverse geometry. We first prove a smooth gauge with fixed transverse Levi-Civita connection on rank-stable neighborhoods by normalizing Ricci scales and using Cartan's classification of Riemannian symmetric spaces. A positive-definite tensor rigidity lemma forces mixed curvature along curved directions into the curvature stabilizer, eliminating off-diagonal factor coupling. A weak Bianchi projection then identifies each curved mixed curvature with the curvature of a removable Killing field. Polynomial geodesic identities eliminate the remaining curved scales and parallel skew rotations. The curved factors split off, and the flat-transverse theorem gives the polynomial plane wave. Parallelness of the transverse curvature tensor then removes the rank-stability restriction. Under completeness and simple connectivity, the local result globalizes by the existing generalized Cahen–Wallach local-to-global theorem.

## 1. Statement and antecedents

For a smooth connected Lorentzian manifold, \(r\)-symmetry means \(\nabla^rR=0\) for full ordered covariant derivatives, and it is proper if also \(\nabla^{r-1}R\ne0\). The latter tensor is then parallel and nowhere zero.

**Theorem.** Let \((M,g)\) be a connected smooth Lorentzian manifold of dimension \(n\ge3\), and \(r\ge2\). If it is properly \(r\)-symmetric, then every point has a product coordinate neighborhood in which \(g\) is a direct product of a Riemannian locally symmetric metric and
\[
g_A=2\,du\,dv+|dx|^2+x^TA(u)x\,du^2,\qquad
A=A^T,\quad \deg A=r-1,\quad x\in\mathbb R^d,\ d\ge1.
\tag{1}
\]
The entries of \(A\) are real polynomials and at least one has degree exactly \(r-1\). Conversely all these metrics have proper order \(r\). The Riemannian factor may be trivial, and Euclidean product directions may be included in (1) with zero profile coefficients. If \(M\) is also geodesically complete and simply connected then it is globally isometric to such a product with a Riemannian symmetric space and a complete polynomial generalized Cahen–Wallach space.

The full classifications of proper order two and three are classical [BSS13, G15]. Senovilla [S24, Theorems 9–10 and discussion following Theorem 10] identifies the higher-order exhaustion as open and points toward proving the existence of a parallel null direction. He [H26, actual Theorem 1] has since proved the existence of a global nonzero parallel null field on every connected simply connected proper higher-order symmetric Lorentzian manifold of dimension at least three. His discussion on p. 5 explicitly leaves classification of the resulting general higher-order Brinkmann metrics open. We import that theorem, not a new parallel-null existence claim.

We also import two earlier companion mathematical results: [PP27, Theorem 1] classifies finite-order symmetric pp-waves exactly by polynomial plane waves; [F27, Theorem 1] reduces arbitrary Brinkmann geometry with flat transverse Riemannian slices to the pp-wave case under \(\nabla^rR=0\), in all dimensions. The earlier full dimension-four and fixed-transverse-connection no-cross-term results [D27, C27] were restricted consequences. Here we prove the general curved-factor decomposition without assuming a fixed transverse connection or zero cross term. The Riemannian inputs are classical: higher-order symmetry rigidity, local de Rham decomposition, Cartan's classification of irreducible symmetric spaces, Ambrose–Singer holonomy, and curvature-determined local isometry of Riemannian symmetric spaces.

## 2. General Brinkmann coordinates and intrinsic screen tensors

By [H26] on the universal cover we may locally take a nonzero parallel null field \(p\). Standard adapted coordinates [RAC23, Theorem 3.1 and Proposition 3.2] give
\[
g=2\,du\,dv+h_u(x)+2\,du\,A(u,x)+2H(u,x)du^2,\qquad p=\partial_v.
\tag{2}
\]
Here \(h_u\) is an arbitrary smooth positive-definite family, \(A\) an arbitrary transverse one-form, \(H\) a smooth real function, all \(v\)-independent. This does not assume a fixed connection or absent cross term.

Set \(q=\partial_u-Hp,\ \bar X=X-A(X)p\) for transverse fields \(X\). The horizontal lifts are orthogonal to \(p,q\) with inner product \(h_u\), and \(g(p,q)=1\). Let \(D^u=\nabla^{h_u}\). Define
\[
h_u(BX,Y)=\tfrac12(\dot h_u(X,Y)+d_xA(X,Y)),\qquad
h_u(Z,X)=\dot A(X)-d_xH(X).
\tag{3}
\]
For coordinate lifts independent of \(u\), the Koszul formulas give
\[
\begin{aligned}
&\nabla p=0,\quad \nabla_{\bar X}q=\overline{BX},\quad \nabla_q q=\bar Z,\\
&\nabla_{\bar X}\bar Y=\overline{D^u_XY}-h_u(BX,Y)p,\quad
\nabla_q\bar X=\overline{BX}-h_u(Z,X)p.
\end{aligned}
\tag{4}
\]
For \(u\)-dependent \(X\), add \(\overline{\dot X}\) to the last formula. Indeed
\[
[\bar X,\bar Y]=\overline{[X,Y]}-d_xA(X,Y)p,\qquad
[q,\bar X]=(XH-\dot A(X))p.
\]
These brackets in the Koszul formula give \(2g(\nabla_{\bar X}q,\bar Y)=\dot h_u(X,Y)+d_xA(X,Y)\), and \(2g(\nabla_q q,\bar X)=2(\dot A-d_xH)(X)\). Both derivatives are horizontal by compatibility with the null vectors. The horizontal component of \(\nabla_{\bar X}\bar Y\) is \(D^u_XY\); pairing the remainder with \(q\) gives the \(p\) part by compatibility, and torsion freeness yields the last identity. No hypothesis on \(\dot D^u\) is needed.

Our convention is \({\cal R}(X,Y)=[\nabla_X,\nabla_Y]-\nabla_{[X,Y]}\), \(R(X,Y,V,W)=g({\cal R}(X,Y)W,V)\). Since \(p\) is parallel, every curvature slot containing \(p\) vanishes. Moreover
\[
\nabla^kR \text{ vanishes with }p\text{ in any derivative or curvature slot},\qquad k\ge0.
\tag{5}
\]
Curvature slots follow from symmetry and differentiation using \(\nabla p=0\). For derivative slots, coordinates (2) have \(v\)-independent Christoffel symbols and curvature derivative components, all symbols with a lower \(v\) are zero, so outermost \(\nabla_p\) is zero on each \(\nabla^kR\); inner zero slots persist by parallelness.

The quotient screen \(\mathcal S=p^\perp/\mathbb Rp\) is a positive-definite bundle with induced metric connection. Let \(\mathcal Q\) be the screen 4-tensor obtained by restricting all curvature slots to \(p^\perp\) and descending modulo \(p\). Let \(\mathcal F\) be the curvature of the quotient connection, the skew-endomorphism-valued two-form
\[
\mathcal F(U,V)[X]=[{\cal R}(U,V)X]\quad(X\in p^\perp).
\tag{6}
\]
These operations are parallel because the subbundles \(p^\perp,\mathbb Rp\) are parallel and (5) holds. Thus \(\nabla^r\mathcal Q=\nabla^r\mathcal F=0\); induced derivatives act on screen values and the ordinary Lorentzian derivative slots.

By (4) the all-horizontal curvature equals
\[
R(\bar X,\bar Y,\bar V,\bar W)=R_{h_u}(X,Y,V,W).
\tag{7}
\]
The fully spatial restriction of the \(k\)-th derivative similarly equals \((D^u)^kR_{h_u}\): every extra derivative of a horizontal curvature or earlier derivative slot in (4) has only a \(p\)-correction, which vanishes by (5). Hence \((D^u)^r R_{h_u}=0\); classical Riemannian higher-order rigidity [T72; S24, Theorem 6(a)] yields
\[
D^u R_{h_u}=0.
\tag{8}
\]
In particular every transverse slice is locally Riemannian symmetric.

By (8), \(\nabla^{\mathcal S}_{\bar X}\mathcal Q=0\), and \(\nabla^{\mathcal S}_p\mathcal Q=0\) by \(v\)-independence and the parallel null field. With \(\eta=g(p,\cdot)=du\), this says
\[
\nabla\mathcal Q=\eta\otimes\mathcal Q_1,\qquad
\nabla^{r-1}\mathcal Q_1=0.
\tag{9}
\]
The second assertion follows from \(\nabla\eta=0\); the full higher derivatives of \(\mathcal Q_1\) also vanish if any derivative slot is \(p\), since the corresponding statement holds for \(\nabla^{k+1}\mathcal Q=(\nabla^k\mathcal Q_1)\otimes\eta\) with the ordered final \(\eta\)-slot.

At a point identify the horizontal space \(E\) with the Euclidean screen and define \(P(X)=\mathcal F(q,\bar X)\in\mathfrak{so}(E)\). The algebraic first Bianchi identity paired with \(q\), and curvature pair exchange, give
\[
\langle P(X)Y,V\rangle+\langle P(Y)V,X\rangle+
\langle P(V)X,Y\rangle=0 .
\tag{10}
\]
For instance \(g({\cal R}(X,Y)V,q)=R(X,Y,q,V)=R(q,V,X,Y)=-\langle P(V)X,Y\rangle\). The Ricci commutator applied to (9) gives
\[
D^u_X\mathcal Q_1=-P(X)\cdot\mathcal Q.
\tag{11}
\]
Indeed the \((\bar X,q)\) component of \(\nabla^2\mathcal Q\) is \(D^u_X\mathcal Q_1\), while the reversed component is zero because \(\eta(\bar X)=0\); their difference is the screen curvature action \(\mathcal F(\bar X,q)\cdot\mathcal Q\).

## 3. Smooth common-connection gauge on a dense set

On a connected small transverse chart the transverse Ricci endomorphism \(L_u=\operatorname{Ric}_{h_u}^{\sharp}\) is \(D^u\)-parallel by (8). Its eigenvalues and rank are independent of spatial coordinates. Its rank as a function of \(u\) is lower semicontinuous and integer-valued; the set of intervals where it is locally constant is open and dense. For any open interval choose a point of maximum rank occurring there (only finitely many ranks occur). Lower semicontinuity gives a smaller neighborhood of constant rank around that point.

Fix any rank-stable interval, shrinking around a point in it. Nonzero eigenvalues are bounded away from zero locally; this follows from constant rank and continuity at one fixed transverse coordinate point, and parallelness transports the same eigenvalues throughout each slice. Define the smooth positive endomorphism \(F_u\) to be \(|L_u|\) on \((\ker L_u)^\perp\), and the identity on \(\ker L_u\). This is a smooth spectral function of \(L_u\), equal to \(|t|\) on its locally separated nonzero spectral range and one near zero. Smoothness follows from separated spectral projections or the ordinary smooth functional calculus for selfadjoint matrices in smooth orthonormal frames. Also \(D^uF_u=0\). Hence
\[
\widetilde h_u(X,Y)=h_u(F_u X,Y)
\tag{12}
\]
has the same Levi-Civita connection \(D^u\), and remains locally symmetric.

By local de Rham [BSS13, Proposition 3.3(1)], each slice splits into Euclidean and nonflat irreducible Riemannian symmetric factors. Every nonflat irreducible factor is Einstein with nonzero Einstein constant, since parallel Ricci and irreducibility make it scalar and a locally symmetric Ricci-flat Riemannian metric is flat [BSS13, Proposition 3.3(2),(3)]. On such a factor (12) rescales the metric by the absolute Einstein constant, so its normalized Einstein constant is \(+1\) or \(-1\). The flat factor remains Euclidean.

Cartan's classification [Hel78, Chapter X] gives finitely many irreducible nonflat Riemannian symmetric model types up to scale in any dimension bound: the finite list of dimension-growing classical families has bounded integer parameters, and there are finitely many exceptional models. Irreducible invariant positive metrics are unique up to scale. Hence after the above normalization there are only finitely many possible local normalized product types in the given dimension, including all Euclidean dimensions.

To see the required smooth parameter identification, choose smooth \(\widetilde h_u\)-orthonormal frames at one fixed transverse point \(x_*\). Their algebraic curvature tensors vary smoothly in a fixed finite-dimensional tensor space. They belong to finitely many compact \(O(d)\)-orbits of normalized model curvature tensors. After identifying duplicates, these are disjoint compact sets with positive separation, so the curve locally stays in a single orbit. The quotient map \(O(d)\to O(d)\cdot R_*\) has smooth local sections (homogeneous quotient by a closed stabilizer, equivalently a local submersion). Thus one chooses smoothly varying linear isometries at \(x_*\) preserving the normalized curvature tensor. The standard Riemannian symmetric-space local isometry theorem [BSS13, Proposition 3.1(ii)] gives the local isometries in exponential coordinates; equivalently the Jacobi equation there is determined by parallel curvature and that tangent-space isometry. Exponential maps and their inverses on a common smaller normal ball depend smoothly on \(u\), by smooth ODE dependence and the inverse function theorem. Therefore a smooth \(u\)-dependent transverse coordinate change makes \(\widetilde h_u\) a fixed locally symmetric metric \(\widehat h\).

The original \(h_u\) is then parallel for the single connection \(D=\nabla^{\widehat h}\), since \(h_u\) and \(\widetilde h_u\) had the same Levi-Civita connection. The cross term \(A\) remains arbitrary after this gauge; it has not been removed. Use the fixed local de Rham decomposition with flat factor \(E_0\) and nonflat irreducible factors \(E_i\), \(i=1,\ldots,s\), metrics \(h_i\). Relative to \(\widehat h\), the positive \(D\)-parallel endomorphism of \(h_u\) commutes with the product holonomy. Any off-diagonal block touching a curved factor would intertwine its nontrivial irreducible holonomy with the trivial action on other factors, impossible since there are no fixed vectors. This also excludes mixing of isometric factors because their restricted holonomy groups act independently. Each curved diagonal block is scalar by selfadjointness and irreducibility. In affine coordinates on the Euclidean factor we obtain
\[
h_u=G(u)_{ab}\,dx_0^a dx_0^b+\sum_{i=1}^s a_i(u)^2h_i
\tag{13}
\]
with positive smooth scales \(a_i\) and arbitrary smooth positive-definite flat matrix \(G\). This proves the common-\(D\) gauge wherever rank is locally stable. The rank-stability restriction will be removed in §9, not assumed globally.

## 4. Positive-definite tensor and stabilizer lemmas

**Lemma 1.** On a nonflat locally irreducible locally symmetric Riemannian manifold, any smooth tensor \(T\) with \(\nabla^jT=0\) for some finite \(j\ge1\) is parallel. This holds also with coefficients in a fixed finite-dimensional Euclidean vector space.

**Proof.** Otherwise choose the least vanishing order \(j_0\ge2\), set \(U=\nabla^{j_0-2}T\), and view the nonzero parallel derivative \(\nabla U\) as the morphism \(\mathcal B:X\mapsto\nabla_X U\) from the tangent bundle to its tensor value bundle. Its kernel is holonomy invariant, so irreducibility implies injection. With the induced positive-definite tensor metrics the map \(\mathcal L=(\mathcal B^*\mathcal B)^{-1}\mathcal B^*\) is a parallel left inverse. The vector field \(Y=\mathcal L(U)\) satisfies \(\nabla_XY=X\), hence \({\cal R}(X,V)Y=0\). For a locally symmetric Riemannian metric, parallelness of curvature and Ambrose–Singer imply the restricted holonomy Lie algebra is generated by its curvature endomorphisms at a point (parallel transports return the same curvature tensor). Its fixed-vector subspace is zero by irreducibility and nonflatness. Hence \(Y=0\) everywhere, contradicting \(\nabla Y=\operatorname{Id}\). The same proof with extra fixed coefficients uses their Euclidean tensor metric. \(\square\)

**Lemma 2.** For an irreducible nonflat Riemannian symmetric factor, the infinitesimal orthogonal stabilizer \(\mathfrak k\) of its full curvature tensor equals its restricted holonomy Lie algebra \(\mathfrak h\). In a Riemannian symmetric product the stabilizer preserves the individual nonflat factors and the entire Euclidean factor, and on each curved block belongs to its \(\mathfrak h_i\).

**Proof.** By the same Ambrose–Singer application, \(\mathfrak h\) is the span of curvature endomorphisms, and \(\mathfrak h\subset\mathfrak k\). Every \(L\in\mathfrak k\) normalizes \(\mathfrak h\), since
\([L,{\cal R}_h(X,Y)]={\cal R}_h(LX,Y)+{\cal R}_h(X,LY)\). Decompose \(L=L_{\mathfrak h}+L_\perp\) using the invariant Hilbert–Schmidt product on \(\mathfrak{so}(E)\). The orthogonal complement is invariant under \(\mathfrak h\); thus \([L_\perp,\mathfrak h]\) lies both in \(\mathfrak h\) and its orthogonal complement, hence zero. If \(L_\perp\ne0\), its symmetric square, commuting with the irreducible holonomy, has the form \(-c^2I\) with \(c>0\). Then \(J=L_\perp/c\) is an orthogonal complex structure commuting with curvature and orthogonal to \(\mathfrak h\). It extends locally as a parallel complex structure by holonomy invariance. The Kähler Bianchi identity gives
\[
-\operatorname{tr}(J{\cal R}_h(X,Y))
=\sum_\alpha \langle{\cal R}_h(X,Y)e_\alpha,Je_\alpha\rangle
=2\operatorname{Ric}_h(X,JY)
\tag{14}
\]
in the chosen sign convention (an overall Ricci sign would be harmless). To check, pair the first Bianchi identity for \(X,Y,e_\alpha\) with \(Je_\alpha\) and sum; since \(J\) commutes with curvature, the two other sums are \(\operatorname{Ric}_h(Y,JX)\) and \(-\operatorname{Ric}_h(X,JY)\). Ricci is a scalar multiple of the metric, so both are \(-\operatorname{Ric}_h(X,JY)\). The identity follows. Orthogonality of \(J\) to \(\mathfrak h\) makes the trace zero for all \(X,Y\), contradicting the nonzero Einstein constant of a nonflat irreducible symmetric factor (set \(Y=JX\)). Thus \(L_\perp=0\).

For a product, the algebra generated by curvature is the independent sum of the curved holonomy algebras and acts trivially on the Euclidean factor. Every stabilizer endomorphism normalizes this block diagonal algebra. For a block \(L_{ji}:E_i\to E_j\) with \(i\ge1,j\ne i\), its commutator with any \(A_i\in\mathfrak h_i\) has off-diagonal block \(L_{ji}A_i\), so vanishes. The images of \(\mathfrak h_i\) span \(E_i\) because their common fixed-vector subspace is zero. Hence this block vanishes, and skewness kills the reverse block, including between isometric factors. The irreducible conclusion now applies on each curved block. \(\square\)

We also recall the elementary algebraic lemma established in [F27, §4]: if \(P:E\to\mathfrak{so}(E)\) obeys (10) and
\[
[P(X),P(Y)]=P(P(X)Y),
\tag{15}
\]
then \(P=0\). In fact \(N=\ker P\) and \(W=N^\perp\) are invariant under all \(P(X)\). On \(W\) injectivity of \(P\) and (15) give \(P(X)Y=-P(Y)X\), so \(\langle P(X)Y,Z\rangle\) is fully alternating on \(W\), and (10) kills it. For \(X\in W,Y,Z\in N\), (10) reduces to \(\langle P(X)Y,Z\rangle=0\), killing the other block. Together with \(P|_N=0\) this proves the lemma. In particular if \(P\) is valued in \(\mathfrak h_i\) and invariant under all of \(\mathfrak h_i\), it satisfies (15) and is zero.

## 5. Eliminate cross-factor mixing

Work in the common-\(D\) gauge (13). Write
\[
B=S+K,\qquad S=\tfrac12 h_u^{-1}\dot h_u,\qquad
h_u(KX,Y)=\tfrac12d_xA(X,Y),
\tag{16}
\]
where \(S\) is symmetric, \(D\)-parallel, block diagonal, and equals \(b_iI\) on the curved factors with \(b_i=a_i'/a_i\). The skew endomorphism \(K\) is arbitrary at first. From (4) the screen connection is \(D\) in spatial directions and \(\partial_u+B\) along \(q\). Because \(D\) is independent of \(u\) and the bracket \([q,\bar X]\) lies along \(p\), its mixed curvature is
\[
P(X)=-D_XB=-D_XK.
\tag{17}
\]
This formula does not require \(DB=0\).

By (9) \(\nabla^{r-1}\mathcal Q_1=0\). Restricting its derivative slots to any curved factor \(E_i\) gives the ordinary finite-order \(D_i\)-derivative condition there: previous derivative-slot corrections in (4) are multiples of \(p\), which vanish for \(\mathcal Q_1\) as explained after (9), and the screen tensor values have product connection \(D\). With other factor coordinates fixed, their tensor factors act as additional fixed finite-dimensional coefficient spaces for this restriction. Lemma 1 implies \(D_X\mathcal Q_1=0\) for \(X\in E_i\), \(i\ge1\). Equation (11) therefore says
\[
P(X)\cdot\mathcal Q=0\qquad(X\in E_i,\ i\ge1).
\tag{18}
\]
By Lemma 2, \(P(X)\) is block diagonal for curved \(X\), with its curved block values in the respective holonomy algebras.

It follows from (17) that every off-diagonal block of \(K\) has zero \(D\)-derivative in every curved direction. Every such block touches a curved factor (the entire flat space is grouped into \(E_0\)). Fix the other coordinates and restrict to that curved factor: this off-diagonal block is a parallel map between its tangent representation and a fixed vector space. There are no nonzero parallel vectors/covectors in the irreducible nonflat representation, so it vanishes. Thus \(B\) is block diagonal everywhere, and so is \(P(X)=-D_XB\) for every \(X\), including flat directions.

If \(X\in E_i\), \(Y,Z\in E_j\) with \(j\ne i\), the last two terms of (10) vanish by block diagonality. Hence \(\langle P(X)Y,Z\rangle=0\) for all \(Y,Z\in E_j\), and
\[
P(X)|_{E_j}=0 \quad(X\in E_i,\ j\ne i).
\tag{19}
\]
By (17), \(B_j=B|_{E_j}\) is independent of the other factors in the product connection. Each skew block \(K_j\) depends only on \(u,x_j\). For curved \(i\), \(P_i=P|_{E_i}\) acting on \(E_i\) takes values in its own holonomy algebra \(\mathfrak h_i\) by (18) and Lemma 2. The flat block is as yet unrestricted. This eliminates all cross-factor mixed curvature.

## 6. Curved Killing-field gauge

For a curved factor, fix \(u\), and write \(h,D,R_h,\mathcal R_h\) for its current metric, connection and curvature tensors. Here \(B=bI+K,\ P=-DK\) and \(P(X)\in\mathfrak h\).

We state the exact spatial curvature-derivative recurrence valid in the whole common-\(D\) chart. For each \(k\) and specified set \(J\) of curvature-slot positions occupied by \(q\), let \(T_{k,J}\) be the restriction of \(\nabla^kR\) to all \(k\) derivative slots horizontal and other curvature slots horizontal. Then with outermost derivative direction \(X\),
\[
T_{k+1,J}(X,\ldots)=D_X T_{k,J}(\ldots)
-\sum_{\ell\in J}T_{k,J\setminus\{\ell\}}
            (\ldots;\text{slot }\ell=BX,\ldots).
\tag{20}
\]
Indeed the \(D\)-derivative acts on every previous derivative slot and transverse curvature slot; all additional Lorentzian corrections to those slots in (4) are along \(p\) and vanish by (5). For a \(q\) slot, the actual derivative \(\nabla_{\bar X}q=\overline{BX}\) gives exactly the minus term. No derivative directions are interchanged. Since (8) gives \(T_{k,\varnothing}=0\) for \(k\ge1\), the components with one \(q\) obey \(T_{k,J}=D^{k-1}T_{1,J}\) for \(k\ge1\). Restrict to derivative and transverse curvature arguments belonging to the single curved factor. By \(\nabla^rR=0\) and Lemma 1, \(T_{1,J}\) on that factor is \(D\)-parallel. In screen-operator notation, the pattern \((q,Y,V,W)\) gives
\[
D_X P(Y)-{\cal R}_h(BX,Y)=M(X,Y),\qquad DM=0.
\tag{21}
\]
To check the sign, the lowered one-\(q\) curvature is \(R(q,\bar Y,\bar V,\bar W)=h(P(Y)W,V)\) by the screen projection. The q-slot correction subtracts \({\cal R}_h(BX,Y)\) in the same convention.

Define the parallel map
\[
\mathcal L:E_i\to\operatorname{Hom}(E_i,\mathfrak h_i),\qquad
\mathcal L(V)(Y)={\cal R}_h(V,Y).
\tag{22}
\]
It is injective: \({\cal R}_h(V,Y)=0\) for all \(Y\) implies by pair exchange \({\cal R}_h(Y,Z)V=0\) for all, hence \(V=0\) by irreducible nonflat holonomy. Every \(\mathcal L(V)\) has the cyclic identity (10), by the first Bianchi identity and pair exchange.

Project \(P\) orthogonally onto the complement of the image of \(\mathcal L\) inside \(\operatorname{Hom}(E_i,\mathfrak h_i)\), obtaining \(P_\perp\). This is a \(D\)-parallel projection since \(\mathcal L\) is parallel, and \(P_\perp\) retains (10), because the removed component belongs to \(\operatorname{im}\mathcal L\) and hence also has that identity. The term \(Y\mapsto{\cal R}_h(BX,Y)\) in (21) is in \(\operatorname{im}\mathcal L\). Thus \(D_XP_\perp=M_\perp(X,\cdot)\) is parallel. Lemma 1 applied to \(D^2P_\perp=0\) gives \(P_\perp\) parallel. Its values belong to \(\mathfrak h_i\); restricted-holonomy invariance implies equivariance under those own values, i.e. (15). By the cyclic algebraic lemma after Lemma 2, \(P_\perp=0\). Consequently there is a unique smooth \(W\) on this factor with
\[
P(Y)={\cal R}_h(W,Y).
\tag{23}
\]
Smoothness in \(u,x_i\) follows from the positive-metric left inverse of the parallel injective map (22). From (21), (23), applying its parallel left inverse yields
\[
D_XW-BX=C(X),\qquad DC=0 .
\tag{24}
\]
The symmetric part of \(C\) is scalar by irreducibility; the symmetric part of \(B\) is \(bI\). Therefore \(W\) is a local homothetic vector field on this factor with constant homothety rate on the slice.

A nonflat locally symmetric Riemannian metric has nonzero constant curvature norm. A flow satisfying \(\phi_t^*h=e^{2\lambda t}h\) would give simultaneously that same curvature norm (by pullback) and \(e^{-2\lambda t}\) times it (by constant scaling), forcing \(\lambda=0\). Hence \(W\) is Killing. Use its negative \(-W(u,\cdot)\) as a time-dependent transverse coordinate flow on this factor. Its local flow consists of isometries of the single \(h_i\), because at every \(u\) it is Killing for \(a_i(u)^2h_i\) and hence \(h_i\). Thus (13) is preserved and \(D\) is unchanged. The cross one-form under \(x=\phi_u(y)\) becomes \(\phi_u^*(A-W^\flat)\) in this factor, where \(W^\flat=h_u(W,\cdot)\), by substitution of the cross terms. Since \(W\) is Killing, \(dW^\flat(X,Y)=2h_u(D_XW,Y)\); the transformed skew endomorphism is accordingly the pullback of \(K-DW=-bI-C\), which is \(D\)-parallel by (24) and skew since both \(K,DW\) are skew. This gauge is smooth in \(u\), and depends on this factor alone by (19). It therefore leaves other factors and their block separation intact. Repeating for all curved factors yields
\[
DB_i=0\ (i\ge1),\qquad P(X)=0\text{ for curved }X,\qquad
P(X)\text{ acts only on }E_0\text{ for }X\in E_0.
\tag{25}
\]
All mixed curvature is now in the flat block.

## 7. Null acceleration and curved scale rigidity

In the same common-\(D\) Brinkmann chart, (4) gives
\[
R(q,\bar X,q,\bar Y)=h_u(D_XZ-(B'+B^2)X,Y).
\tag{26}
\]
Indeed the transverse component of \({\cal R}(\bar X,q)q\) is \(D_X Z-(B'+B^2)X\); its bracket correction is along \(p\) and annihilates \(q\). The sign in (26) then follows from pair skewness in the stated curvature convention.

Fix a curved factor \(E_i\), restrict all derivative directions in (20) to it, and allow the horizontal curvature slots to range freely over all factors. The all-screen curvature is spatially parallel. By (25), the one-\(q\) zeroth component is independent of \(x_i\) and vanishes if any remaining curvature argument is curved. Thus its first derivative along \(E_i\) in (20) is only the insertion of \(B_i X\) into the all-screen curvature, parallel along \(E_i\). All restricted derivatives of order at least two with one \(q\) therefore vanish. With two \(q\) slots, the first restricted derivative is exactly \(D_i T_{0,J}\): inserting \(B_i X\) into the one-\(q\) component makes a curved horizontal slot and gives zero. The second restricted derivative is \(D_i^2T_{0,J}\) plus a correction from the one-\(q\) first derivative, parallel along \(E_i\) since \(B_i\) and that derivative are parallel. By (20) again,
\[
T_{k,J}=D_i^k T_{0,J}\quad(k\ge3,\ |J|=2,\ \text{all derivative slots in }E_i).
\tag{27}
\]
All blocks of \(B\), including the flat block, have \(D_i\)-derivative zero by (19), (25); same for \(B'\) because \(D\) is fixed. Choose \(k=\max(r,3)\). From (27), (26), and \(\nabla^kR=0\) we obtain \(D_i^k(DZ)=0\) with the derivative slots in \(E_i\). Restrict also the \(X\) input of \(DZ\) to this factor to get \(D_i^{k+1}Z=0\). Treating other factor components as fixed coefficient spaces, Lemma 1 gives \(D_i Z=0\). The \(E_i\)-component of \(Z\) is then a parallel vector in that nonflat irreducible factor and hence zero. This proves
\[
Z_i=0\quad(i\ge1),\qquad Z\text{ lies in }E_0\text{ and depends only on }u,x_0.
\tag{28}
\]

Now on a curved factor \(B_i=b_iI+K_i\), \(DK_i=0\), with \(K_i\) skew in the fixed \(h_i\) because the current metric is \(a_i^2h_i\). Symmetry of (26) and (28) require \(B_i'+B_i^2\) to be selfadjoint. Its skew part is \(K_i'+2b_iK_i\), so
\[
K_i'+2b_iK_i=0,\qquad K_i(u)=a_i(u)^{-2}K_{i,*},
\tag{29}
\]
where \(K_{i,*}\) is a fixed spatially parallel skew endomorphism. We show \(a_i\) is constant.

Take an affinely parametrized local geodesic with \(\dot u=1\) and all curved transverse velocities initially zero. Writing tangent \(T=q+\bar W+\chi p\), the horizontal part of \(\nabla_T T=0\) from (4) is the ordinary transverse covariant acceleration plus \(2BW+Z=0\). Since \(D,B\) are block diagonal and \(Z_i=0\), every initially zero curved velocity stays zero by uniqueness, while the flat velocity may evolve arbitrarily. At the fixed point of one curved factor, take an \(h_i\)-orthonormal basis \(e_\alpha\). Along this geodesic the full horizontal lifts of
\[
E_\alpha(u)=a_i^{-1}
\exp\!\left(-\int_{u_*}^uK_i(t)\,dt\right)e_\alpha
\tag{30}
\]
are parallel and orthonormal for \(g\). The derivative of \(E_\alpha\) is \(-B_iE_\alpha\), using (29) to commute \(K_i(t)\) values. In (4) its \(p\)-correction along \(q\) is zero by \(Z_i=0\), and the flat velocity contributes neither a product-connection term nor a \(p\)-correction because blocks are orthogonal. Thus these are fully parallel vectors. A spatially parallel skew endomorphism commutes with the factor's curvature operators; its action on the curvature tensor in the last pair is zero, and in the first pair is zero by pair symmetry. Hence its exponential preserves the factor curvature tensor.

Consequently for any nonzero factor curvature component,
\[
R(\bar E_\alpha,\bar E_\beta,\bar E_\gamma,\bar E_\delta)
=a_i^{-2}R_{h_i}(e_\alpha,e_\beta,e_\gamma,e_\delta).
\tag{31}
\]
This is a contraction by parallel fields along a geodesic, so its \(r\)-th ordinary derivative vanishes. A geodesic with the stated initial conditions exists at every \(u\). Thus \(P_i=a_i^{-2}\) is a positive polynomial locally. By (26), (28), (29) the sum over the same parallel frame of the contractions with the parallel geodesic tangent is
\[
\sum_\alpha R(T,\bar E_\alpha,T,\bar E_\alpha)
=-\dim(E_i)\,a_i''/a_i-\operatorname{tr}(K_i^2).
\tag{32}
\]
The flat velocity contributes no curvature term to these slots: transverse curvature is a product, and the one-\(q\) curvature only has flat arguments. Every summand in (32) is a polynomial by the same \(r\)-derivative identity. By (29) the trace term is \(P_i^2\operatorname{tr}(K_{i,*}^2)\), also polynomial. Hence \(a_i''/a_i\) is polynomial.

But from \(a_i=P_i^{-1/2}\),
\[
a_i''/a_i=\tfrac34(P_i'/P_i)^2-\tfrac12P_i''/P_i.
\tag{33}
\]
If \(P_i\) were nonconstant, a complex root of multiplicity \(m\ge1\) would give a nonzero double pole with coefficient \(m(m+2)/4\): equivalently multiplying by \(P_i^2\) and comparing orders, the right numerator has a nonzero term of order \(2m-2\), while the polynomial left multiplied by \(P_i^2\) vanishes at least to order \(2m\). These are scalar polynomial identities holding on an interval, so the comparison is valid algebraically over the complex numbers; the metric need not be analytically continued. Thus \(P_i\), and hence \(a_i\), is constant. Equation (29) then makes \(K_i\) constant in \(u\) as well as spatially parallel.

## 8. Curved skew-rotation obstruction and final splitting

Suppose the remaining constant parallel skew \(K_i\) on some curved irreducible factor is nonzero. Its square is selfadjoint commuting with irreducible holonomy, so \(K_i^2=-c^2I\), \(c>0\), and \(J_i=K_i/c\) is a parallel orthogonal complex structure.

There is a tangent vector \(w\) such that
\[
R_{h_i}(w,J_iw,w,J_iw)\ne0.
\tag{34}
\]
Indeed a parallel \(J_i\) implies \(J_i\)-invariance of curvature in each skew pair, as its endomorphisms commute with \(J_i\) and curvature has pair exchange. In the complexification, only pairs with one holomorphic and one antiholomorphic slot are nonzero. First Bianchi gives symmetry of \(R(z,\bar y,z',\bar y')\) in its two holomorphic slots and in its two antiholomorphic slots. If (34) vanished for every real \(w=z+\bar z\), then \(R(z,\bar z,z,\bar z)\) would vanish for all complex \(z\). Its monomials in \(z,\bar z\) have unique coefficients (invertible linear change from real/imaginary variables to independent complex variables), and by the symmetries each coefficient is a nonzero integer multiple of the corresponding tensor component. Thus the entire complexified curvature tensor would vanish, contradiction to nonflatness. This establishes (34).

Choose a \(\dot u=1\) affine geodesic with initial nonzero velocity \(w\) in this factor, all other curved velocities zero, which remain zero. The flat velocity may evolve. Choose full parallel frame vectors \(E_\alpha\) with screen projections initially an orthonormal frame in \(E_i\), with \(E_1=w/|w|\). The induced screen connection preserves the factor as \(D,B\) preserve it; orthonormality persists, though the full vectors may acquire a multiple of \(p\). Along the path \(K_i\) and \(R_{h_i}\) are constant in the parallel screen frame, since they are spatially parallel, time-independent, and the remaining \(B_i=K_i\) commutes with \(K_i\) and preserves \(R_{h_i}\). The metric scale is constant.

If \(w_\alpha=g(T-q,E_\alpha)\) are the coordinates of the geodesic velocity in this factor, then \(\nabla_Tq=\overline{BW+Z}\) by (4), so by (28) and parallelness of \(T,E_\alpha\),
\[
w'=-K_iw=-cJ_iw.
\]
Thus \(w\) rotates in its initial real plane spanned by \(w,J_iw\) at constant nonzero frequency \(c\). By (26), (25), (28), curvature contraction with the parallel tangent and parallel \(E_1\) is
\[
R(T,E_1,T,E_1)=c^2+R_{h_u|E_i}(W_i,E_1,W_i,E_1).
\tag{35}
\]
The mixed components are flat-only, so vanish here, and the all-screen curvature splits by factors. The first term is the constant \(-K_i^2\) contribution. The second is a nonzero constant times \(\sin^2(ct)\), by the chosen initial \(E_1\), (34), and skewness of each curvature pair. Its \(r\)-th derivative cannot vanish identically on any open time interval. But the full fields \(T,E_1\) are parallel, and \(\nabla^rR=0\) forces precisely that vanishing. Therefore \(K_i=0\) on every curved factor.

We conclude all curved metric scales are constant, \(B_i=0\) for every curved block, and \(Z_i=0\). The transverse exterior derivative \(d_xA\) is supported solely on the flat factor by (16), (19), with coefficients depending only on \(u,x_0\). Pick a smooth local family of primitives \(A_0(u,x_0)\) with this exterior derivative on a small Euclidean ball, via the radial Poincaré formula. Then \(A-A_0=d_x\psi\) on the local product neighborhood, with smooth \(\psi\) by the parameter-dependent Poincaré lemma. In \(v=z-\psi\), the cross term becomes \(A_0\) and the profile becomes \(H_0=H-\psi_u\); the form \(\dot A-d_xH\) is unchanged. Since \(Z_i=0\) and \(A_0\) has no curved components, \(d_{x_i}H_0=0\). Therefore the actual metric splits, with no coupling:
\[
g=\big(2\,du\,dz+G(u)_{ab}\,dx_0^a dx_0^b+2\,du\,A_0(u,x_0)+
      2H_0(u,x_0)du^2\big)\ \oplus\ \bigoplus_{i=1}^s a_i^2 h_i .
\tag{36}
\]
The Riemannian factors are locally symmetric and fixed in \(u\); the remaining Lorentzian factor is unrestricted in flat transverse cross term and flat matrix \(G(u)\).

A direct product has direct sum curvature and covariant derivatives. Hence \(\nabla^rR=0\) holds on the remaining Lorentzian factor. If the flat factor has positive dimension, [F27, Theorem 1] reduces it to a pp-wave, and [PP27, Theorem 1] gives the polynomial plane wave (1) of degree at most \(r-1\). If the flat factor has dimension zero, the remaining Lorentzian metric is \(2du\,dz+2H_0(u)du^2\), flat after a null-coordinate change, and the whole metric would be locally symmetric, impossible under properness. The nonzero \((r-1)\)-st derivative condition is precisely that the polynomial plane-wave degree be \(r-1\), since the other factors have parallel curvature. All these coordinate changes preserve the parallel null field in the remaining Lorentzian factor.

This proves the claimed local splitting at every rank-stable point.

## 9. Rank transitions, converse, and global statement

The intrinsic quotient screen tensor \(\mathcal Q\) defined in §2 is fully parallel on every rank-stable neighborhood after splitting (36): the Riemannian locally symmetric factor has parallel curvature, the pp-wave factor has vanishing all-screen curvature, the product connection splits, and the chosen field \(p\) lies in the pp-wave factor. Explicitly this gives \(\nabla\mathcal Q=0\) on the dense set of rank-stable points in every original Brinkmann chart.

The tensor \(\nabla\mathcal Q\) is smooth everywhere, so vanishing on a dense set implies its vanishing everywhere. Its Euclidean screen Ricci contraction is hence a parallel screen endomorphism. By (7) this contraction is exactly the transverse Riemannian Ricci endomorphism \(L_u\) used in §3. A parallel bundle endomorphism has locally constant rank, since parallel transports are invertible conjugacies of its values. Thus the rank of \(L_u\) is locally stable at **every** point. Apply §§3–8 at any previously potential transition point; their only parameter-gauge hypothesis was local rank stability, now proved. This eliminates every possible exceptional point without needing continuity of the individual coordinate gauges. The resulting local classification is the desired product at every point.

Conversely a product of Riemannian locally symmetric factors and a polynomial plane wave of proper degree \(r-1\) has precisely proper order \(r\), by the direct-sum connection and [PP27]. The global complete simply connected conclusion is the direct application of [BSS13, Proposition 3.9 and Lemma 3.10], which explicitly provide analytic completeness of the arbitrary-order polynomial models and extension of their local product isometry for any complete simply connected Lorentzian manifold. No new global extension theorem is claimed, and no classification of nonsimply-connected quotients is attempted.

## 10. Exact references

[H26] Zixuan He, *Global parallel null fields in simply connected Lorentzian manifolds of proper higher-order symmetry*, WRS-P005443 v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P005443/v/1/ . Actual Theorem 1 supplies the arbitrary-order null field used in §2. Page 5 explicitly excludes classification of the resulting general higher-order Brinkmann metrics.

[PP27] *Finite-order covariant curvature symmetry in pp-waves: all orders, three-dimensional Lorentzian metrics, and vacuum four-dimensional spacetimes*, immutable https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Mathematical-Physics/SenovillaGalaevHe-AllOrderSymmetricPPWaves-PolynomialPlaneWaveRigidity-ThreeDimensionalVacuumFourDimensionalConformalClassification-20270102/proof.md . Exact arbitrary-order pp-wave classification.

[F27] *Higher-order symmetric Brinkmann spaces with flat transverse geometry: all dimensions and the vacuum Einstein classification*, immutable https://github.com/blakestone-x/math/blob/d222eac011e1ddccdb84226aa091be9350bda20a/Mathematical-Physics/SenovillaGalaevHe-FlatScreenHigherOrderSymmetricBrinkmann-AllDimensionsVacuumEinsteinClassification-CompactCurvatureCommutatorDescent-20270102/proof.md . Its compact all-dimensional flat-transverse reduction and §4 weak cyclic algebraic lemma are imported.

[D27] *Complete local classification of four-dimensional proper higher-order symmetric Lorentzian manifolds*, immutable https://github.com/blakestone-x/math/blob/afff8289efb99f920828d81f612f0a3aea5e9c6b/Mathematical-Physics/SenovillaGalaevHe-FourDimensionalLorentzianHigherOrderSymmetry-CompleteAllOrdersClassification-PolynomialPlaneWaves-ComplexCurvatureCommutator-20270102/proof.md . Previous all-order dimension-four classification; no general dimensional result asserted there.

[C27] *Arbitrary-order symmetric Brinkmann metrics with a fixed transverse Levi-Civita connection*, immutable https://github.com/blakestone-x/math/blob/d222eac011e1ddccdb84226aa091be9350bda20a/Mathematical-Physics/SenovillaGalaev-FixedTransverseConnectionBrinkmannHigherOrderSymmetry-ExactCurvedWarpRigidity-AndPolynomialPlaneWaveProduct-20270102/proof.md . Earlier fixed-transverse-connection absent-cross-term classification; the present proof supplies both that gauge and the elimination of general curved cross curvature.

[S24] José M. M. Senovilla, *Semi-Riemannian manifolds with linear differential conditions on the curvature*, Analysis and Mathematical Physics (2024), https://doi.org/10.1007/s13324-024-00923-0 . Actual Theorem 6(a) states Riemannian higher-order rigidity, Theorems 9–10 and the following discussion give the then-known full second/third-order Lorentzian classifications and identify the unresolved arbitrary-order exhaustion.

[G15] Anton S. Galaev, *Classification of third-order symmetric Lorentzian manifolds*, Classical and Quantum Gravity 32 (2015), 025001, https://arxiv.org/pdf/1407.3594 . Actual Theorem 1 and Conclusion, third-order result and higher-order question.

[BSS13] O. F. Blanco, M. Sánchez, J. M. M. Senovilla, *Structure of second-order symmetric Lorentzian manifolds*, Journal of the European Mathematical Society 15 (2013), 595–634, actual https://arxiv.org/pdf/1101.5503 . Proposition 3.1(ii) standard curvature-preserving local isometry of locally symmetric metrics; Proposition 3.3 exact local de Rham, irreducible symmetric Einstein, and positive-definite Ricci-flat symmetric flat facts; Proposition 3.9 and Lemma 3.10 arbitrary-order model completeness and local-to-global theorem. Their main classification is second order.

[T72] S. Tanno, *Curvature tensors and covariant derivatives*, Annali di Matematica Pura ed Applicata 96 (1972), 233–241. Classical Riemannian higher-order rigidity as credited in [S24, G15].

[Hel78] Sigurdur Helgason, *Differential Geometry, Lie Groups, and Symmetric Spaces*, Academic Press 1978, Chapter X, “The Classification of Simple Lie Algebras and of Symmetric Spaces”, pp. 438–537, https://doi.org/10.1016/S0079-8169(08)60225-1 . Cartan classification, used only for finiteness of irreducible normalized model types in a fixed dimension.

[RAC23] Cian Roche, Amir Babak Aazami and Carla Cederbaum, *Exact parallel waves in general relativity*, General Relativity and Gravitation 55 (2023), 40, https://doi.org/10.1007/s10714-023-03083-x . General adapted null-field coordinates, actual Theorem 3.1 and Proposition 3.2.

## 11. Independent verification and exact current priority gate

All three independent cold mathematical audits (root, prior, discovery) reconstructed the complete mathematical draft at 42,326 bytes. In particular they independently checked the dense rank-stable Ricci normalization, finite compact symmetric-model curvature orbits and smooth exponential-coordinate gauge, screen projection and full tensor finite-order rigidity; the curvature stabilizer identity via normalizer and Kähler Ricci trace, cross-factor geometric coupling and weak Bianchi separation; the projection onto the parallel curvature-map image, cyclic equivariance and homothety-to-Killing step, the minus-Killing-field coordinate change; the ordered two-q spatial curvature derivative recurrence, acceleration elimination, full parallel geodesic frame inverse-scale polynomial pole obstruction, Kähler rotation obstruction, the exact cross-term Poincaré gauge and final dense-rank continuation. No gap was found under the cited arbitrary-order null-field theorem of He and the preceding verified flat-transverse and pp-wave theorems. The flat-transverse parent and the fixed-connection precursor separately received all three HARD audits.

The independent exact prior gate comprised two normalized native statement-only rankings over WRS 14,045 records and AIRR 5,395 records at 15:00 UTC on 2 January 2027, additional AIRR 5,397 records at 15:08 UTC, and focused current direct and Hexagon searches. The nearest exact record is He WRS-P005443 v1, whose actual Theorem 1 supplies the parallel null field and whose p. 5 explicitly leaves arbitrary-order Brinkmann metric classification unresolved; our theorem builds on that exact antecedent. Senovilla's 2024 actual journal discussion after Theorem 10 and Galaev's 2015 Conclusion identify the unrestricted higher-order classification problem, while BSS13 and G15 give the known second/third-order classifications. No matching unrestricted arbitrary-dimensional arbitrary-order Lorentzian classification was identified in the current screened records. The repository's own complete current path scan found only the preceding pp-wave and four-dimensional manuscripts and no earlier general theorem. This is scoped current-prior GREEN for the precise statement here, not a priority claim for null-field existence or for the classical low orders. The theorem covers Lorentzian dimensions at least three and arbitrary proper finite orders; the complete simply connected global statement invokes the direct, explicitly credited BSS13 Proposition 3.9 and Lemma 3.10. This manuscript is frozen after all three mathematical HARD audits and exact immutable dependency pins.