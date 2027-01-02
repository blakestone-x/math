# Arbitrary-order symmetric Brinkmann metrics with a fixed transverse Levi-Civita connection

2 January 2027 — restricted higher-order Lorentzian classification companion.

## Abstract

Let a Lorentzian metric have the local form
\[
g=2\,du\,dv+h_u(x)+2H(u,x)\,du^2,
\]
where \(h_u\) is a smooth family of Riemannian metrics all sharing the same transverse Levi-Civita connection. For every finite order \(r\ge1\), we classify precisely when the full covariant derivative \(\nabla_g^rR_g\) vanishes. The transverse connection must be locally symmetric. Every nonflat irreducible Riemannian factor has a constant metric scale, the profile is independent of its coordinates, and the remaining flat family in Rosen coordinates is isometric to a polynomial plane wave of degree at most \(r-1\). Thus the metric is locally a product of Riemannian symmetric factors and polynomial plane waves. This includes arbitrary fixed wavefront metrics and arbitrary null-dependent warped products of them, but is not a full arbitrary-Brinkmann classification. The proof uses an exact spatial curvature-derivative recurrence, a scalar finite-derivative rigidity lemma on nonflat Riemannian symmetric factors, and a rational double-pole obstruction to nonconstant curved scale factors.

## 1. Statement and exact coordinate hypothesis

On a local product \(I\times\mathbb R\times N\), let \(I\) be an open connected interval, \(N\) a smooth Riemannian manifold (at least one-dimensional), and let \(h_u\) be a smooth family of positive-definite metrics on \(N\). We assume all these metrics share one connection \(D\), which is their Levi-Civita connection. Equivalently, for any fixed \(u_*\in I\),
\[
D=\nabla^{h_{u_*}},\qquad D h_u=0\quad(u\in I).
\tag{1}
\]
Indeed \(D\) is already torsion free, and metric compatibility uniquely characterizes the Levi-Civita connection. The hypothesis is in the displayed gauge with no \(du\,dx\) cross term. We do not assert that an arbitrary Brinkmann metric can be placed in such a gauge with property (1).

Consider
\[
g=2\,du\,dv+h_u(x)+2H(u,x)\,du^2,\qquad H\in C^\infty(I\times N,\mathbb R).
\tag{2}
\]

**Theorem.** Suppose (1) holds. For any finite integer \(r\ge1\), the following are equivalent locally:

(i) \(\nabla_g^rR_g=0\).

(ii) The transverse manifold \((N,h_{u_*})\) is locally Riemannian symmetric. In its local de Rham product
\[
N=N_0\times N_1\times\cdots\times N_s
\]
with \(N_0\) flat Euclidean and \(N_j\), \(j\ge1\), nonflat irreducible symmetric factors, the transverse metric is
\[
h_u=G(u)_{ab}\,dx^a dx^b+\sum_{j=1}^s c_j^2 h_j,
\tag{3}
\]
where \(G(u)\) is an arbitrary smooth positive-definite matrix on \(N_0\) and \(c_j>0\) are constants. The function \(H(u,x)\) depends only on \(u\) and \(x\in N_0\).

For the flat part of (3), choose a smooth invertible matrix \(E(u)\) satisfying
\[
E'=-B_0 E,\qquad B_0=\tfrac12 G^{-1}G',\qquad E^T G E=I.
\tag{4}
\]
Set \(C=E^TGE'\) and
\[
\widehat H(u,y)=H(u,E(u)y)+
     \tfrac12 y^T\big(E'^TGE'-C'\big)y.
\tag{5}
\]
Then \(\widehat H\) is exactly quadratic plus affine in \(y\), and its symmetric Hessian is a polynomial \(A(u)\) with \(\deg A\le r-1\). If the flat factor has dimension zero, this last condition is vacuous.

Equivalently the Lorentzian metric in (i) is locally isometric to
\[
\left(2\,du\,dz+|dy|^2+y^TA(u)y\,du^2\right)
       \ \oplus\ \bigoplus_{j=1}^{s} c_j^2 h_j.
\tag{6}
\]
For \(r\ge2\), proper order holds exactly when \(A^{(r-1)}\ne0\). If the flat factor has dimension zero, the Lorentzian factor in (6) is two-dimensional flat, and no proper order \(r\ge2\) occurs.

The polynomial-Hessian statement in (ii) includes the affine gauge freedom explicit in (5). Replacing \(E\) by \(EO\) for a constant orthogonal matrix \(O\) has no effect on the degree condition. The proof uses [P27, Theorem 1] for the final Euclidean pp-wave classification; the result for general fixed transverse connections is proved here.

Important instances covered by (1) are: a fixed arbitrary Riemannian metric \(h\); an arbitrary scalar family \(h_u=a(u)^2h\) with \(a>0\); a fixed transverse Riemannian product with independently varying scale factors on its factors; and an arbitrary positive-definite matrix \(G(u)\) on a Euclidean factor. Neither an initially symmetric transverse metric nor completeness or analyticity is assumed.

## 2. Connection and curvature identities

All transverse vector fields used below are lifted independently of \(u,v\) unless explicitly differentiated in \(u\). Put \(p=\partial_v\), \(q=\partial_u-Hp\) and
\[
B=\tfrac12 h_u^{-1}\partial_u h_u.
\tag{7}
\]
This is an \(h_u\)-selfadjoint endomorphism of the transverse tangent space. Since \(D\) is fixed and \(Dh_u=0\), also \(D(\partial_u h_u)=0\), hence \(DB=0\) and \(D B'=0\) (prime denotes the derivative in the fixed \(u\)-independent transverse trivialization).

The metric formula gives
\[
\begin{aligned}
&\nabla^g p=0,\qquad
\nabla^g_XY=D_XY-h_u(BX,Y)\,p,\\
&\nabla^g_X\partial_u=BX+X(H)p,\qquad
\nabla^g_{\partial_u}X=BX+X(H)p,\\
&\nabla^g_{\partial_u}\partial_u
          =H_u p-\operatorname{grad}_{h_u}H.
\end{aligned}
\tag{8}
\]
For a field \(X\) depending on \(u\), add \(\partial_u X\) to the fourth identity. These equations follow directly from the Koszul formula: all coefficients are \(v\)-independent and \(g_{uv}=1\) is constant, so \(p\) is parallel. The transverse component of \(\nabla_XY\) is \(D_XY\) and its contraction with \(\partial_u\) after subtracting that component is \(-\frac12\partial_u h_u(X,Y)=-h_u(BX,Y)\), while its contraction with \(p\) vanishes. The transverse component of \(\nabla_X\partial_u\) is \(BX\), and its contraction with \(\partial_u\) is \(X(H)\). Torsion freeness gives the next equation. For the last equation, its contraction with any transverse \(X\) equals \(-X(H)\), with \(\partial_u\) equals \(H_u\), and with \(p\) equals zero.

In particular
\[
\nabla_X^g q=BX.
\tag{9}
\]
Thus there is generally a transverse component when the wavefront varies, unlike in an ordinary fixed-wavefront wave.

We use the curvature sign convention in which \(R_{uiuj}=-H_{ij}\) for the Euclidean metric of [P27]. With every \(X,Y,Z,W\) transverse, the exact curvature components are
\[
\begin{aligned}
R_g(X,Y,Z,W)&=R_{h_u}(X,Y,Z,W),\\
R_g(q,X,Y,Z)&=0,\\
R_g(q,X,q,Y)&=-D^2H(X,Y)-h_u((B'+B^2)X,Y).
\end{aligned}
\tag{10}
\]
Here \(D^2H\) is the transverse Hessian at fixed \(u\). For the first equation the transverse part of the curvature operator on three transverse vectors is exactly the curvature of \(D\), by (8); terms along \(p\) give no transverse contraction. For the mixed component, the transverse part of \(\nabla_{\partial_u}^g\nabla_X^gY\) contains \(B D_XY\), and the transverse part of \(\nabla_X^g\nabla_{\partial_u}^gY\) contains \(D_X(BY)=B D_XY\), because \(DB=0\) and \(D\) is independent of \(u\). Their difference is zero. Any other placement of the single \(q\) follows by the algebraic curvature symmetries. For the last equation, subtract \(\nabla_{\partial_u}^g\nabla_X^g\partial_u\) from \(\nabla_X^g\nabla_{\partial_u}^g\partial_u\) using (8). Their transverse difference is
\[
-D_X\operatorname{grad}_{h_u}H-(B'+B^2)X.
\]
The \(p\)-terms cancel because \(h_u(BX,\operatorname{grad}_{h_u}H)=(BX)(H)\) and the remaining derivatives of \(X(H)\) and \(H_u\) agree. Taking the transverse pairing yields the last equation in (10), with the convention specified. Replacing \(\partial_u\) by \(q\) is harmless in all curvature slots because of \(p\)'s parallelness.

We shall also need the following fact for full higher derivatives:
\[
\nabla^k_gR_g\text{ vanishes if any curvature or derivative slot
is filled by }p,\quad k\ge0.
\tag{11}
\]
For curvature slots it follows first from \(R_g(X,Y)p=0\), then symmetries, and finally by differentiating using \(\nabla p=0\). For derivative slots the induction starts from \(\nabla_p R_g=0\): in the given coordinates all curvature tensor components are \(v\)-independent and every Christoffel symbol with a lower \(v\) vanishes. The same is true of the components of every \(\nabla^kR_g\), by coordinate differentiation and the covariant derivative formula. Thus the newest derivative slot \(p\) gives zero, and previous slots remain zero by \(\nabla p=0\). This proves (11) for every ordered full derivative, not merely symmetrized derivatives.

## 3. Exact spatial derivative recurrence

For each \(k\ge0\) and each specified set \(S\) of curvature-slot positions occupied by \(q\), denote by \(T_{k,S}\) the component of \(\nabla_g^kR_g\) with all \(k\) derivative slots transverse and with the remaining curvature slots transverse. For \(S=\varnothing\) all curvature slots are transverse. A curvature component with more than two \(q\)'s, or two in the same skew pair, vanishes. We need only \(|S|=0,1,2\).

At fixed \(u\), view \(T_{k,S}\) as a covariant tensor field on \(N\) in its transverse arguments. The defining covariant derivative formula and (8), (9), (11) give, for any new outermost transverse derivative direction \(X\), the recurrence
\[
T_{k+1,S}(X,\ldots)
=D_X T_{k,S}(\ldots)
-\sum_{i\in S} T_{k,S\setminus\{i\}}
       (\ldots;\text{curvature slot }i=BX,\ldots).
\tag{12}
\]
Here \(D_XT_{k,S}\) is the covariant derivative of the whole transverse tensor (including all the former derivative slots and transverse curvature slots). Every such slot has its ordinary connection \(D\) plus a multiple of \(p\) in (8); all these \(p\)-contributions vanish by (11). Every \(q\) slot has the additional actual Lorentzian derivative \(BX\) by (9), which is precisely the minus sum in (12). Formula (12) is valid even though iterated derivatives need not commute; it follows for the specific ordered derivative slots, without interchanging any.

First take \(S=\varnothing\). By (10) and (12),
\[
T_{k,\varnothing}=D^k R_{h_u}.
\]
Therefore \(\nabla_g^rR_g=0\) implies \(D^rR_{h_u}=0\). The classical Riemannian higher-order symmetry theorem [T72; S24, Theorem 6(a)] implies
\[
D R_{h_u}=0
\tag{13}
\]
for every \(u\). This theorem is entirely local and uses no completeness. In particular \((N,h_{u_*})\) is locally symmetric.

Now let \(|S|=1\). We have \(T_{0,S}=0\) from (10). Formula (12) gives \(T_{1,S}\) as a negative insertion of \(B\) into \(R_{h_u}\), which is \(D\)-parallel by (13) and \(DB=0\). Since \(T_{k,\varnothing}=0\) for all \(k\ge1\), it follows that \(T_{k,S}=0\) for every \(k\ge2\) with one \(q\).

For \(|S|=2\), let \(T_{0,S}\) be the appropriate signed tensor in the third equation of (10). Then
\[
T_{1,S}=D T_{0,S},\qquad
T_{2,S}=D^2T_{0,S}+\mathcal E_S,
\tag{14}
\]
where \(\mathcal E_S\) is a finite sum of insertions of two copies of \(B\) into \(R_{h_u}\) with constant signs. The exact order of those insertions is the one in (12); only their parallelness matters here. Every such term is \(D\)-parallel by (13) and \(DB=0\). Moreover all \(T_{k,S'}\) with only one \(q\) vanish for \(k\ge2\). Differentiating (14) by (12) therefore gives for every \(k\ge3\)
\[
T_{k,S}=D^k T_{0,S}.
\tag{15}
\]
No commutation of \(D\)-derivative directions is used. In particular, since \(D\) annihilates \(h_u,B,B'\), the component with slots \((q,X,q,Y)\) equals
\[
-T_{k,\{1,3\}}=D^k(D^2H)
\]
for \(k\ge3\), in the sense of the natural ordered derivative tensor with its remaining transverse slots.

If \(\nabla_g^rR_g=0\), all higher derivatives vanish too. Choose \(k=\max(r,3)\); applying the last identity proves
\[
D^{k+2}H(u,\cdot)=0
\qquad(u\in I).
\tag{16}
\]
This is a full finite-order scalar derivative equation on the transverse Riemannian manifold. It also covers \(r=1,2\); we have deliberately used a higher derivative to absorb the harmless parallel correction in (14).

## 4. Fixed connection and the curved factors; scalar rigidity

Work in a sufficiently small local de Rham decomposition of the locally symmetric Riemannian metric \(h_*=h_{u_*}\):
\[
h_*=h_0+h_1+\cdots+h_s,\qquad
TN=V_0\oplus V_1\oplus\cdots\oplus V_s,
\]
where \(V_0\) is flat, and each \(V_j\), \(j\ge1\), is nonflat and irreducible under its restricted holonomy group. This is the local de Rham theorem; no global completeness is used. The restricted holonomy of the local product is the product of the factor groups, each acting trivially on the other factors (parallel transport along loops varying only that factor realizes its restricted action). For a nonflat factor there is no fixed-vector subspace, by irreducibility and nonzero curvature.

The positive selfadjoint endomorphism \(P_u\) defined by \(h_u(X,Y)=h_*(P_u X,Y)\) is \(D\)-parallel by (1). It therefore commutes with restricted holonomy. This prevents even mixing between isometric irreducible factors: for \(a\ge1\), \(b\ne a\), its off-diagonal map \(V_a\to V_b\) intertwines the action of the factor \(a\) group on \(V_a\) with the trivial action on \(V_b\); it must vanish since the span of the differences \(gv-v\) equals all \(V_a\) (its orthogonal complement is the fixed-vector subspace). By selfadjointness the reversed map also vanishes. On \(V_a\), irreducibility and selfadjointness imply \(P_u\) is a scalar: the real eigenvalue eigenspaces of the commuting selfadjoint operator are holonomy invariant. It is positive, so write the scalar \(a_j(u)^2\), with \(a_j(u)>0\). The scalars depend smoothly on \(u\) and not on \(x\) since \(P_u\) is spatially parallel. On the flat factor, use local Euclidean coordinates where the common \(D\) has zero coefficients. Then \(P_u\) is an arbitrary spatially constant positive matrix, hence its metric matrix \(G(u)\) depends only on \(u\). This proves an initial decomposition
\[
h_u=G(u)_{ab}dx^a dx^b+\sum_{j=1}^s a_j(u)^2 h_j.
\tag{17}
\]

We next show \(H\) is constant on the curved factors.

**Lemma.** On a connected locally irreducible nonflat locally symmetric Riemannian manifold, a smooth function \(f\) with \(\nabla^j f=0\) for any positive finite integer \(j\) is constant.

**Proof.** If \(f\) is nonconstant, choose the least \(j_0\ge2\) for which \(\nabla^{j_0}f=0\), set \(m=j_0-1\ge1\) and \(U=\nabla^{m-1}f\) (a scalar if \(m=1\)). The nonzero parallel tensor \(\nabla U\) gives a parallel bundle morphism
\[
\mathcal B:TL\longrightarrow (T^*L)^{\otimes(m-1)},\qquad
\mathcal B(X)=\nabla_XU.
\]
Its kernel is holonomy invariant, so irreducibility implies injection. For \(m=1\) this is already impossible because the domain has dimension at least two and target dimension one. Otherwise use the induced positive-definite tensor metrics and define
\[
\mathcal L=(\mathcal B^*\mathcal B)^{-1}\mathcal B^*.
\]
This is a smooth parallel left inverse. The vector field \(Z=\mathcal L(U)\) then satisfies \(\nabla_XZ=X\) for all \(X\). Taking the curvature commutator gives \(R(X,Y)Z=0\). Since \(R\) is parallel, the Ambrose–Singer holonomy theorem implies that the restricted holonomy Lie algebra at a point is generated by its curvature endomorphisms at that point: parallel transports of curvature give exactly the same tensor. Thus \(Z\) lies in the fixed-vector subspace, zero by irreducibility and nonflatness. This is impossible since \(\nabla Z=\operatorname{Id}\). The lemma follows.

Restrict (16) to derivative slots tangent to one fixed curved factor, holding all other coordinates and \(u\) constant. The product connection preserves each factor and its totally geodesic slices. Hence the restriction of \(H\) has a vanishing full derivative of order \(k+2\) in that factor and is constant there by the lemma. Since the fixed parameters were arbitrary, \(H\) is independent of every curved factor on the local product neighborhood:
\[
H=H(u,x),\quad x\text{ only in }N_0.
\tag{18}
\]

## 5. A rational pole obstruction eliminates every curved warp

Fix a curved factor with scale \(a(u)=a_j(u)\). Let \(e_i\) be an \(h_j\)-orthonormal basis at a point of that factor where some curvature component of \(R_{h_j}\) is nonzero. Since the factor is locally symmetric and nonflat, such a point can be chosen in the coordinate neighborhood.

Consider an affinely parametrized local geodesic with \(\dot u=1\) and all curved transverse velocities initially zero. Such geodesics exist locally for every chosen \(u\). The curved coordinates remain constant: the transverse geodesic equation from (8) is the fixed product connection geodesic acceleration plus \(2B\dot x-\operatorname{grad}_{h_u}H\). By (17), \(B\) preserves the factors, and by (18) the gradient has no curved component. Therefore zero curved velocity is a solution of the curved equation, and uniqueness gives zero curved velocity for the chosen geodesic. The flat velocity may evolve arbitrarily. No global geodesic completeness is required.

Along this geodesic, the horizontal vector fields
\[
E_i(u)=a(u)^{-1}e_i
\]
in the fixed curved-factor tangent space are \(g\)-orthonormal and fully parallel. Indeed \(B e_i=(a'/a)e_i\), so the derivative of \(a^{-1}\) cancels the \(B\)-term of \(\nabla^g_{\partial_u}\) in (8). The \(p\)-term in that equation vanishes by (18). The screen velocity of the geodesic is confined to the flat factor, so its contribution \(\nabla^g_{\dot x}E_i\) vanishes: the product connection cross term is zero and \(h_u(B\dot x,E_i)=0\). Finally the \(p\) component of the tangent contributes zero. This proves that each \(E_i\) is genuinely parallel in the full Lorentzian tangent bundle, not only in a quotient. The geodesic tangent \(T\) is itself parallel.

For any parallel fields along an affinely parametrized geodesic, \(r\)-fold scalar differentiation of their curvature contraction gives the contraction of \(\nabla^rR_g\) by \(r\) copies of the parallel tangent. Therefore all such scalar contractions are polynomials of degree at most \(r-1\) in the local geodesic parameter, equal to \(u\) up to an additive constant.

The first equation of (10) gives
\[
R_g(E_i,E_j,E_k,E_l)=
 a(u)^{-2}R_{h_j}(e_i,e_j,e_k,e_l).
\tag{19}
\]
The factor \(a^{-2}\) is from \(a^2\) in the lowered transverse curvature and four \(a^{-1}\) factors in the frame. The reference curvature component is a nonzero constant by the choice of basis indices. Thus
\[
\frac{d^r}{du^r}\big(a^{-2}\big)=0
\]
on the geodesic interval. The construction is possible at every \(u\) in the local interval, with the same fixed curved point. Hence \(P=a^{-2}\) is a positive real polynomial of degree at most \(r-1\) on that interval.

Write \(T=q+W+\chi p\), where \(W\) is flat transverse (because \(\dot u=1\) and the curved coordinates are constant) and \(\chi\) a scalar. All curvature insertions of \(p\) vanish, mixed \(q\)-screen components vanish by (10), and the transverse product curvature has no mixed components between flat and curved factors. By (10), (18),
\[
R_g(T,E_i,T,E_i)=R_g(q,E_i,q,E_i)
=-\frac{a''}{a}.
\tag{20}
\]
For the last identity note that on this factor \(B=(a'/a)I\) and \(B'+B^2=(a''/a)I\), while \(D^2H\) vanishes on the factor. The left side is again a contraction of parallel fields, so \(Q=a''/a\) is another real polynomial locally of degree at most \(r-1\).

The two polynomial identities are incompatible with a nonconstant \(P\). Indeed from \(a=P^{-1/2}\), differentiating twice gives
\[
Q=\frac34\left(\frac{P'}P\right)^2
   -\frac12\frac{P''}P.
\tag{21}
\]
Equivalently \(P^2 Q=\frac34 P'^2-\frac12 P P''\), an identity of real polynomials because it holds on an open interval. If \(P\) is nonconstant, it has a complex root \(z_0\) of multiplicity \(\mu\ge1\). Write \(P(z)=c(z-z_0)^\mu+O((z-z_0)^{\mu+1})\) with \(c\ne0\). The left side of the polynomial identity vanishes to order at least \(2\mu\). The right side has the nonzero leading coefficient
\[
c^2\left(\frac34\mu^2-\frac12\mu(\mu-1)\right)
=\frac{c^2\mu(\mu+2)}4
\]
at degree \(2\mu-2\). (For \(\mu=1\), the second term contributes zero at that degree.) This is a contradiction. No analytic continuation of the original metric is involved; only the two scalar polynomials obtained locally are being compared.

It follows that \(P\), hence \(a\), is constant. Applying this to each curved factor in (17) yields exactly (3).

## 6. Flat Rosen gauge and final equivalence

After §§4–5 the metric is a local direct product of the nonflat Riemannian symmetric factors and a flat-front Lorentzian metric
\[
g_0=2\,du\,dv+dx^T G(u)dx+2H(u,x)du^2.
\tag{22}
\]
If its flat dimension is zero, \(H\) depends only on \(u\) and \(z=v+\int H(u)\,du\) gives \(2du\,dz\), as asserted.

In positive flat dimension, take the matrix \(E(u)\) solving (4), initialized at a point with \(E^TGE=I\) (choose any \(G\)-orthonormal invertible frame there). Smooth ODE existence ensures \(E\) exists and remains invertible locally; alternatively differentiating gives
\[
(E^TGE)'=E^T(-B_0^TG+G'-GB_0)E=0,
\]
since \(GB_0=B_0^TG=\frac12G'\). Thus \(E^TGE=I\) throughout and invertibility follows. Further
\[
C=E^TGE'=-\tfrac12 E^TG'E
\]
is symmetric. Change coordinates
\[
x=E(u)y,\qquad v=z-\tfrac12 y^T C(u)y.
\tag{23}
\]
Then
\[
dx^TGdx=|dy|^2+2dy^T C y\,du+y^TE'^TGE'y\,du^2,
\]
and
\[
2du\,dv=2du\,dz-2dy^T C y\,du-y^TC'y\,du^2.
\]
The cross terms cancel exactly; \(g_0\) in (22) becomes the Euclidean pp-wave
\[
2du\,dz+|dy|^2+2\widehat H(u,y)du^2
\]
with \(\widehat H\) precisely (5). The change is locally invertible and depends only on the flat factor and null coordinates, so all curved factors are unchanged.

A local direct product has direct sum Levi-Civita connection, curvature and its full covariant derivatives. Hence the original \(\nabla_g^rR_g=0\) is equivalent to the order-\(r\) vanishing in this Euclidean pp-wave, since the curved factors have parallel curvature. By [P27, Theorem 1], the latter holds exactly when the flat profile is quadratic-plus-affine in \(y\) with polynomial symmetric Hessian of degree at most \(r-1\). That theorem also gives the affine coordinate gauge and the exact proper-order criterion. This proves (i) implies (ii) and (6).

Conversely, if (ii) holds, the same coordinate change (23) and the affine gauge from [P27] give (6). Each curved factor is locally symmetric and has parallel curvature; the polynomial plane wave satisfies \(\nabla^r R=0\) by its explicit curvature formula. The product therefore satisfies (i). The proper-order assertion at \(r\ge2\) follows from the same direct sum and the exact \((r-1)\)-st derivative of the Hessian in the plane-wave factor.

## 7. Further scope and references

We have not proved that arbitrary finite-order symmetric Brinkmann manifolds admit the coordinate hypothesis (1). For general \(h_u\), its connection can vary with \(u\), so \(D B=0\) fails and the mixed curvature in (10) can be nonzero. General cross terms also alter (8) and (12). Neither issue can be ignored in the wider classification conjecture. The theorem is therefore a substantive exact structural classification under a fixed transverse connection, including arbitrary fixed Riemannian wavefronts and arbitrary scalar null warps, not the general higher-order Lorentzian classification.

[P27] *Finite-order covariant curvature symmetry in pp-waves: all orders, three-dimensional Lorentzian metrics, and vacuum four-dimensional spacetimes*, 2 January 2027 immutable https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Mathematical-Physics/SenovillaGalaevHe-AllOrderSymmetricPPWaves-PolynomialPlaneWaveRigidity-ThreeDimensionalVacuumFourDimensionalConformalClassification-20270102/proof.md. Exact arbitrary-order Euclidean pp-wave classification and affine gauge.

[S24] J. M. M. Senovilla, *Semi-Riemannian manifolds with linear differential conditions on the curvature*, Analysis and Mathematical Physics (2024), https://doi.org/10.1007/s13324-024-00923-0 . Actual Theorem 6(a) states the classical arbitrary-order positive-definite Riemannian rigidity, Theorems 9–10 give prior Lorentzian second/third-order classification, and the discussion following Theorem 10 identifies the general higher-order exhaustion problem.

[T72] S. Tanno, *Curvature tensors and covariant derivatives*, Annali di Matematica Pura ed Applicata 96 (1972), 233–241. Classical Riemannian higher-order symmetry, as explicitly cited in [S24] and [G15].

[G15] A. S. Galaev, *Classification of third-order symmetric Lorentzian manifolds*, Classical and Quantum Gravity 32 (2015), 025001, actual https://arxiv.org/pdf/1407.3594 . Earlier first/second/third order classifications already subsume our fixed-connection subclass at those orders.

[RAC23] Cian Roche, Amir Babak Aazami and Carla Cederbaum, *Exact parallel waves in general relativity*, General Relativity and Gravitation 55 (2023), article 40, https://doi.org/10.1007/s10714-023-03083-x . See §3.5 for fixed-wavefront parallel wave geometry, and §3.1 for adapted Brinkmann coordinates. We credit these standard geometries; our exact recurrence and elimination argument are for higher-order symmetry.

## 8. Independent verification and current scope gate

All three independent cold mathematical audits (root, prior, discovery) reconstructed the 24,747-byte complete mathematical draft, including Koszul/curvature formulas, every full derivative and (p)-slot restriction in the ordered spatial recurrence, local Riemannian scalar rigidity via a parallel left inverse, independent holonomy blocks even for isometric factors, full parallel geodesic frame, polynomial inverse-scale and double-pole obstruction, and the general SPD Rosen-coordinate gauge. No gap was found under the explicitly imported pp-wave and Riemannian results.

The exact current statement search used two independent normalized native rankings over WRS 14,045 records and AIRR 5,394 records at 14:40 UTC on 2 January 2027, with focused direct and Hexagon searches. The closest exact He null-field theorem (WRS-P005443, actual p. 5) explicitly stops short of higher-order Brinkmann classification. Classical second/third-order and the standard fixed-wavefront geometry are credited. No all-order classification under the specified fixed-transverse-connection and absent-cross-term assumptions was identified. This is a restricted precursor; if the general all-dimensional classification is independently established, it subsumes this theorem's conclusion. This manuscript is frozen after all three HARD mathematical audits and its scoped current-prior gate, with exact pp-wave parent pin.