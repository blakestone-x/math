# Non-attainment for every parallel-base combinatorial prism with at least six lateral faces

**Blake Stone — January 1, 2027**

## Abstract

Steinitz asked whether the optimal isoperimetric quotient of a convex polyhedron of the combinatorial type of an \(n\)-gonal prism can be attained for \(n\ge6\). We prove non-attainment for the natural, substantially restricted class in which the two base planes are parallel, with no requirement that lateral edges be parallel or perpendicular to them. This holds for every \(n\ge6\). The proof is analytic. A fixed-normal variation first forces a hypothetical minimizing polyhedron to be circumscribed about a sphere. The parallel-base support functions then convert its volume exactly into a cyclic quadratic form in lateral tilts. An alternating hyperbolic tilt gives an instability for every even \(n\ge8\), and an explicit negative second variation along the constant-quotient six-prism family also gives a strictly better parallel-base competitor when \(n=6\). A two-component Fourier variation rules out every odd \(n\ge7\). We do not prove non-attainment without the parallel-base assumption, determine the minimizing boundary type, or settle the pentagonal prism.

## 1. Statement and scope

Let \(\mathcal P_n^\parallel\) comprise all bounded convex three-dimensional polyhedra with nonempty interior, combinatorially isomorphic to an \(n\)-gonal prism, whose two distinguished \(n\)-gonal base faces lie in parallel planes. The \(n\) other faces are quadrilaterals; no further geometric restriction on them is imposed. In particular the class includes tilted and tapered lateral faces, and is much larger than the class of translates of a fixed planar polygon along a straight axis. For \(n\ge6\) the two bases are unambiguously the two faces with \(n\) sides.

For \(P\) let \(S(P)\) denote its surface area, \(V(P)\) its volume, and define its similarity-invariant isoperimetric quotient
\[
 \kappa(P)=\frac{S(P)^3}{V(P)^2}.
 \tag{1}
\]
The sphere-circumscribed right regular \(n\)-gonal prism has quotient \(54n\tan(\pi/n)\).

**Theorem 1.** For every integer \(n\ge6\),
\[
 \inf_{P\in\mathcal P_n^\parallel}\kappa(P)
\]
is not attained by any member of \(\mathcal P_n^\parallel\). Moreover there is a strict parallel-base six-prism competitor to the right regular six-prism:
\[
 \inf_{P\in\mathcal P_6^\parallel}\kappa(P)
 <54\cdot6\tan(\pi/6)=108\sqrt3 .
 \tag{2}
\]
The latter strict inequality has a direct exact analytic construction by a negative second variation, not a numerical optimization or an assumption about the location of the infimum.

For clarity, the first assertion is an interior non-attainment statement for a specific class. We do not assert that allowing nonparallel base planes cannot improve the infimum, or that an unrestricted minimizing \(n\)-prism must itself have parallel bases. We do not assert that a particular boundary polyhedron receives the infimum.

## 2. Historical relation

Steinitz's problem, discussed in his 1927 and 1928 work, concerns all convex polyhedra of the combinatorial prism type and is restated as question 20 in *Forgotten open questions I*, Hexagon 2612.07480v1, pp. 41–42 (PDF pp. 40–41 with zero-based indexing). The modern restatement explicitly leaves non-attainment for \(n\ge6\) open, as well as the distinct regular-pentagon question for \(n=5\) and the limiting two-plane can problem. Steinitz showed that for even \(n\ge8\) one can beat the best right regular \(n\)-prism, and gave further comparisons for odd \(n\). The 2026 survey provides exact examples beating the six- and seven-prisms in the unrestricted combinatorial classes, and reports a one-parameter constant-quotient deformation for the six-prism and instability at the right regular seven-prism. Those facts are antecedents. The present strict six-prism perturbation is constructed within the parallel-base class, and the principal new claim is the all-\(n\) non-attainment theorem for that class, not the first counterexample to regular six- or seven-prism optimality.

The distinction between a circumscribed-sphere condition and local or global isoperimetric minimality is important. We derive the needed fixed-normal tangency condition explicitly, as a version of the classical Lindelöf condition, rather than treating tangency as an assumed sufficient condition.

## 3. A minimizing prism is sphere-circumscribed

We first establish the exact necessary condition appropriate also to the restricted class.

**Lemma 2 (fixed-normal tangency).** Let \(P\) be a simple bounded full-dimensional convex polyhedron that locally minimizes (1) under arbitrary sufficiently small variations of the support numbers of its fixed face normals. Then its face planes are tangent to a common inscribed sphere.

**Proof.** Write its outward unit face normals as \(N_i\), its support numbers as \(h_i\), and the polyhedron as \(\{x:N_i\cdot x\le h_i\}\). Since \(P\) is simple and all its facets and edges are genuine, small independent support changes preserve the combinatorial normal fan: its vertices are intersections of the same incident triples, each such triple has independent normals, and each nonincident inequality at each vertex is strict. More explicitly, intersections and all strict slacks persist by continuity and the boundedness determined by the fixed normals persists. Thus there is an open support neighborhood with the same combinatorial geometry. On it \(V(h)\) is a homogeneous polynomial of degree three (vertices are affine-linear, and any fixed face triangulation and signed tetrahedral volume formula computes the volume). The first variation under a parallel displacement of a face gives
\[
 \frac{\partial V}{\partial h_i}=S_i ,
\]
its face area. Hence \(S(h)=\sum_i S_i=D_{\mathbf1}V(h)\), where \(\mathbf1\) is the vector of all ones. Write \(\nabla V\) and \(D^2V\) for the support-number gradient and Hessian.

Local minimality of \(3\log S-2\log V\) gives
\[
 D^2V\,\mathbf1=\lambda\nabla V,\qquad
 \lambda=\frac{2S}{3V}>0.
 \tag{3}
\]
By homogeneity Euler's identity gives \(D^2V\,h=2\nabla V\). Consequently
\[
 w=\mathbf1-\frac{\lambda}2h,\qquad
 D^2V\,w=0,\qquad \nabla V\cdot w=0 ,
 \tag{4}
\]
the last assertion following also by multiplying the Hessian identity by \(w\) and \(h\).

For sufficiently small signed \(\epsilon\), let \(Q_\epsilon\) have support numbers \(h+\epsilon w\), in the same support neighborhood. The standard mixed-volume support formula (in dimension three) gives
\[
 V(P,P,Q_\epsilon)
   =\frac13\sum_i S_i(h_i+\epsilon w_i)
   = V(P).
 \tag{5}
\]
By (4) and the exact cubic volume polynomial,
\(V(Q_\epsilon)=V(P)+c\epsilon^3\) for some constant \(c\).
Minkowski's first mixed-volume inequality for full-dimensional convex bodies,
\[
 V(P,P,Q_\epsilon)^3\ge V(P)^2 V(Q_\epsilon),
\]
holds for both signs of \(\epsilon\). Equation (5) forces \(c=0\). Equality in the mixed-volume inequality now says that \(Q_\epsilon\) is homothetic to \(P\); since their volumes are equal, it is a translate. For any fixed sufficiently small nonzero \(\epsilon\), this implies \(w_i=N_i\cdot a\) for a common vector \(a\). Equation (4) yields
\[
 h_i=\frac{2}{\lambda}(1-N_i\cdot a).
\]
Thus all face planes have the same positive distance \(2/\lambda\) from the point \(-2a/\lambda\), and their inward halfspaces contain the corresponding ball. This proves the inscribed-sphere statement. \(\square\)

A combinatorial prism is simple. Every local minimizer in \(\mathcal P_n^\parallel\) satisfies the hypothesis of Lemma 2: arbitrary sufficiently small changes in support numbers with normals fixed do not change the fact that the two distinguished base planes are parallel. In particular a global minimizer, if attained, is sphere-circumscribed. Translating, scaling and rotating such a minimizer, we may assume its sphere is the unit sphere centered at the origin and its two base planes are \(z=\pm1\). For a sphere-circumscribed polyhedron, the decomposition into pyramids from the center of the sphere gives \(3V=S\), so minimizing (1) among these normalized candidates is equivalent to minimizing \(V\).

## 4. Exact support-number model for parallel caps

Consider any sphere-circumscribed prism of the stated type with bases \(z=\pm1\). Its lateral face outward unit normals have nonzero horizontal components, because each lateral face has an edge in each of the distinct base planes. Write each of them as
\[
 N_i=\frac{(e_i,t_i)}{c_i},\qquad
 e_i=(\cos\theta_i,\sin\theta_i),\qquad c_i=\sqrt{1+t_i^2},
 \tag{6}
\]
where \(t_i\) is real. Index cyclically by \(i\in\mathbb Z/n\mathbb Z\), in the order of the sides of either horizontal section, and put \(d_i=\theta_{i+1}-\theta_i\) in the positive cyclic lift. These are genuine polygonal turning gaps; hence
\[
 0<d_i<\pi,\qquad \sum_i d_i=2\pi.
 \tag{7}
\]
In a fixed horizontal section the support lines have normals \(e_i\). No two of these normals can coincide, since otherwise one of their parallel support inequalities would be redundant in any section where the other were tighter (and coincident support lines cannot be two distinct maximal sides). The section polygon has exactly \(n\) genuine sides throughout \([-1,1]\): each lateral quadrilateral connects the two base planes with its nonhorizontal edges, so its intersection with any intermediate height is a positive-length segment, with the neighboring edge intersections inherited from the prism combinatorics. The top and bottom sections are the two genuine base polygons by definition.

The horizontal supports at height \(z\) are
\[
 h_i(z)=c_i-zt_i .
 \tag{8}
\]
They are strictly positive because \(c_i>|t_i|\).

For the gap vector \(d=(d_i)\), define the cyclic symmetric matrix \(M=M(d)\) by
\[
 (Mh)_i
 =\frac{h_{i-1}}{\sin d_{i-1}}+
   \frac{h_{i+1}}{\sin d_i}
  -(\cot d_{i-1}+\cot d_i)h_i .
 \tag{9}
\]
The length of side \(i\), whenever these are the support numbers of the section with this combinatorics, is exactly \((Mh)_i\). This follows by solving the two neighboring support-line intersection equations along the line with normal \(e_i\); the two signed tangent coordinates from its footpoint are \(h_{i+1}/\sin d_i-h_i\cot d_i\) and the negative of the corresponding preceding coordinate. Their difference is (9). The area of the section is
\[
 \mathcal A(h)=\frac12 h^{\mathsf T} M h
 \tag{10}
\]
by the support-length polygonal area formula. At the top and bottom all lengths are strictly positive, giving the pointwise feasibility requirement
\[
 Mc>|Mt|\quad\text{entrywise}.
 \tag{11}
\]

Conversely the standard elementary polygon support-line construction works if the cyclic shape (7) holds and every entry \(Mh\) is strictly positive: the consecutive support-line intersection vertices form a closed chain with positive side lengths, outward edge normals \(e_i\) in increasing order, and consecutive turns in \((0,\pi)\) totaling \(2\pi\). Such a chain is a convex polygon with exactly those supporting lines. One direct check of convexity is to project its edge vectors onto each \(e_i\): along the cyclic order, starting with side \(i\), the projected increments are nonpositive until the opposite normal has been passed, then nonnegative up to the return to side \(i\). Thus every chain vertex lies in the inward halfspace of that side. With positive lengths and distinct cyclic normals each side is genuine. This is also the usual construction of a convex polygon from cyclic normals and positive lengths of its consecutive support-line intersections. It applies simultaneously to (8) for all \([-1,1]\) if (11) holds, since the entries of \(Mh(z)\) interpolate linearly between the two positive endpoint vectors. Consecutive side-plane intersections trace straight edges between the two bases; the lateral faces are genuine quadrilaterals. Thus (7), (11) provide, in particular, the open feasibility domain needed for the explicit competitors below. More generally all our variations are sufficiently small around a genuine simple prism, for which the strict combinatorial inequalities persist.

Integrating (10) over heights yields the exact normalized half-volume functional
\[
 V=2 f(d,t),\qquad
 f(d,t)=\mathcal A(c)+\frac13\mathcal A(t)
       =\frac12c^{\mathsf T}Mc+\frac16t^{\mathsf T}Mt .
 \tag{12}
\]
The identity uses \(\int_{-1}^1z\,dz=0\) and \(\int_{-1}^1z^2\,dz=2/3\). Since the polyhedron is sphere-circumscribed, \(\kappa=27V=54f\). At the right regular prism \(t=0,\ d_i=2\pi/n\), (9) gives \((M\mathbf1)_i=2\tan(\pi/n)\) and
\[
 f_{\rm reg}=n\tan(\pi/n).
 \tag{13}
\]
In general
\[
 (M\mathbf1)_i=\tan(d_{i-1}/2)+\tan(d_i/2)>0.
 \tag{14}
\]

A global minimizer in the original class, after the normalization of Section 3, would be a local minimizer of (12) on its open shape domain (7), (11), and satisfy \(f\le f_{\rm reg}\). Varying \(t\) and \(d\) while preserving the sum in (7) corresponds to changing the actual face normals in (6), maintaining the common tangency sphere and the parallel base planes. These variations are genuine admissible prism variations, not formal variations of independent incompatible section polygons.

## 5. The exact alternating-tilt obstruction for even \(n\)

Introduce hyperbolic tilt coordinates \(u_i\) by \(t_i=\sinh u_i,\ c_i=\cosh u_i\). These are smooth coordinates for all real tilts. For an adjacent pair let
\[
 U_i=u_i+u_{i+1},\quad W_i=u_i-u_{i+1}.
\]
The edge contribution of (12) is exactly
\[
 f(d,t)=\sum_i\frac{2\cosh U_i+\cosh W_i
    -\cos d_i(1+2\cosh U_i\cosh W_i)}{3\sin d_i}.
 \tag{15}
\]
Indeed the two mixed neighbor terms combine as
\(c_ic_{i+1}+t_it_{i+1}/3=(2\cosh U_i+\cosh W_i)/3\), and half the sum of the two squared-support terms \(c_i^2+c_{i+1}^2+(t_i^2+t_{i+1}^2)/3\) is \((1+2\cosh U_i\cosh W_i)/3\). This gives (15) upon expanding (9).

For even \(n\), vary all hyperbolic tilt coordinates by
\[
 u_i(s)=u_i+(-1)^i s .
 \tag{16}
\]
Then the \(U_i\) stay fixed and the \(W_i\) change by \(2(-1)^i s\). Thus the exact functional on this one-parameter admissible perturbation (for sufficiently small signed \(s\)) takes the form
\[
 f(s)=C_0+(f(0)-C_0)\cosh(2s)+B_0\sinh(2s),\qquad
 C_0=\sum_i\frac{2\cosh U_i-\cos d_i}{3\sin d_i}
 \tag{17}
\]
for some real \(B_0\). At a stationary point \(B_0=0\), and the second derivative in this direction is \(4(f(0)-C_0)\).

We have the universal lower estimate
\[
 C_0\ge\frac13\sum_i(2\csc d_i-\cot d_i)
 \ge\frac n3\frac{2-\cos(2\pi/n)}{\sin(2\pi/n)}.
 \tag{18}
\]
Here \(\cosh U_i\ge1\), and the function \(g(d)=2\csc d-\cot d\) is strictly convex on \((0,\pi)\):
\[
 g''(d)=\frac{2(1+\cos^2d-\cos d)}{\sin^3d}>0.
\]
Jensen's inequality and (7) give the second step. Subtracting (13) from the last expression in (18) gives
\[
 \frac{n(2\cos(2\pi/n)-1)}{3\sin(2\pi/n)} .
 \tag{19}
\]
It is positive for \(n>6\) and zero for \(n=6\). In particular for every even \(n\ge8\), an attained minimizer would satisfy \(f(0)\le f_{\rm reg}<C_0\); (17) provides a strictly negative second variation, a contradiction.

When \(n=6\), the same argument contradicts any local minimizer with \(f(0)<f_{\rm reg}\). It remains to show that the six-prism infimum in this very same parallel-base class is strictly below the regular value. We do this directly rather than infer it from an unrestricted prism competitor.

## 6. An analytic strict parallel-base six-prism competitor

In this section indices are \(i=0,\dots,5\) cyclically. Use a specific member of the alternating family, given by
\[
 d_i=\pi/3,\qquad u_i=(-1)^i u_*,\qquad
 \sinh u_*=\frac14,\quad \cosh u_*=\frac{\sqrt{17}}4.
 \tag{20}
\]
It is a genuine parallel-base six-prism. Indeed \(c_i=c_*=\sqrt{17}/4\), \(t_i=(-1)^i/4\); (9) gives \(Mc=(2/\sqrt3)c\) and \(Mt=-2\sqrt3\,t\). Therefore the ratio \(|Mt_i|/(Mc)_i=3/\sqrt{17}<1\), so (11), together with (7), gives the strict support-line construction of Section 4 at every height. In particular its lateral faces are genuine quadrilaterals and both bases are nondegenerate six-gons. The normals can explicitly be chosen from (6), with \(\theta_i=i\pi/3\), so the plane equations and all feasibility statements have the stipulated common unit sphere and caps.

For (20), \(U_i=0,\ W_i=2(-1)^i u_*\), and \(1-2\cos d_i=0\). Formula (15) immediately gives \(f=f_{\rm reg}\) (each edge contribution is \(1/\sqrt3\)). It is stationary under small admissible \(d,u\) variations: the two derivatives in \(U_i,W_i\) vanish term by term (the first because \(\sinh U_i=0\), the second because the coefficient of \(\cosh W_i\) is zero), and all derivatives in \(d_i\) are equal since \(\cosh W_i\) is the same for every \(i\). The latter derivatives therefore vanish on the constraint \(\sum_i d_i=2\pi\).

Put
\[
 C=\cosh(2u_*)=\frac98,\qquad
 T=\sinh(2u_*)=\frac{\sqrt{17}}8,\qquad
 s_*=\sin(\pi/3)=\frac{\sqrt3}{2},\qquad
 A_*=\frac{2-C}{3s_*}=\frac7{12\sqrt3}.
 \tag{21}
\]
For one term of (15), regard \(d,U,W\) as independent variables and evaluate its Hessian at (20). The diagonal \(d,d\) and \(U,U\) entries are both \(A_*\), the \(W,W\) entry is zero, and the only nonzero mixed entry is
\[
 \frac{\partial^2 f_i}{\partial d_i\partial W_i}
     =\frac23(-1)^iT .
 \tag{22}
\]
For verification, \(f_i(d,0,W)= [(2+\cosh W)\csc d-(1+2\cosh W)\cot d]/3\). Its second \(d\)-derivative at \(d=\pi/3\), \(\cosh W=C\), equals
\[
 \frac{(2+C)(1+1/4)-(1+2C)}{3s_*^3}
 =\frac{2-C}{4s_*^3}
 =A_*.
\]
Its second \(U\)-derivative at \(U=0\) is \((2-2\cos d\,C)/(3\sin d)=A_*\). The second \(W\)-derivative vanishes because \(1-2\cos d=0\). Mixed derivatives involving \(U\) vanish by \(\sinh U=0\). Differentiation of the coefficient \((1-2\cos d)/(3\sin d)\) of \(\cosh W\) at \(d=\pi/3\) gives \(2/3\), proving (22) with the sign of \(\sinh W\).

For a perturbation \(d_i(\epsilon)=\pi/3+\epsilon a_i\), \(u_i(\epsilon)=(-1)^i u_*+\epsilon b_i\), with \(\sum a_i=0\), the exact quadratic second variation is consequently
\[
 Q=\sum_{i=0}^{5}\left[
 A_*\big(a_i^2+(b_i+b_{i+1})^2\big)
 +\frac43 T(-1)^i a_i(b_i-b_{i+1})\right].
 \tag{23}
\]
Choose the following specific real vectors:
\[
 b=(1,-\tfrac12,-\tfrac12,1,-\tfrac12,-\tfrac12),
 \qquad a_i=-(-1)^i(b_i-b_{i+1}).
 \tag{24}
\]
They satisfy \(\sum a_i=0\), and
\(\sum a_i^2=\sum(b_i-b_{i+1})^2=9\), \(\sum(b_i+b_{i+1})^2=3\). Equation (23) gives
\[
 Q=12(A_*-T)<0
 \tag{25}
\]
because \(49/432<17/64\) upon squaring the positive constants. All the strict feasibility inequalities of the prism in (20) persist for sufficiently small \(|\epsilon|\), as do the gap constraints and the sum constraint. The first variation vanishes by the stationarity just proved. Taylor's formula gives
\(f(\epsilon)=f_{\rm reg}+\frac12 Q\epsilon^2+o(\epsilon^2)<f_{\rm reg}\)
for every sufficiently small nonzero \(\epsilon\). This is a strict analytic competitor within the parallel-base combinatorial six-prism class.

Therefore a hypothetical attained global minimizer for \(n=6\) has \(f(0)<f_{\rm reg}\). Equations (17)–(19) again give a strictly negative second variation on its alternating tilt. This completes the even cases of Theorem 1, including (2).

## 7. A two-component Fourier obstruction for odd \(n\ge7\)

Return to the coordinates \(t_i\) of (6), with \(c_i=\sqrt{1+t_i^2}\). At any attained normalized minimizer, stationarity of (12) with respect to the freely varying lateral tilts gives
\[
 Mt=-3D Mc,\qquad D=\operatorname{diag}(t_i/c_i).
 \tag{26}
\]
Together with the strict feasibility inequality (11), this forces
\[
 |D_{ii}|<1/3,\qquad 1\le c_i< C_*:=3/\sqrt8 .
 \tag{27}
\]
These bounds are independent of the gap vector. Substitution of (26) into (12) also gives the exact stationary value identity
\[
 f=\frac12\sum_i\left(c_i-\frac{t_i^2}{c_i}\right)(Mc)_i
  =\frac12\sum_i\frac{(Mc)_i}{c_i}.
 \tag{28}
\]
All entries \((Mc)_i\) are positive by (11). Using (14) and symmetry of \(M\),
\[
 f\ge\frac1{2C_*}\sum_i(Mc)_i
 =\frac1{2C_*}\sum_i c_i(M\mathbf1)_i
 \ge\frac1{C_*}\sum_i\tan(d_i/2).
\]
Since the hypothetical global minimizer has \(f\le f_{\rm reg}\), this proves the first of the two bounds
\[
 \mathcal T:=\sum_i\tan(d_i/2)\le C_* n\tan(\pi/n),\qquad
 \mathcal C:=\sum_i\cot(d_i/2)\ge n\cot(\pi/n).
 \tag{29}
\]
The second follows from convexity of \(\cot\) on \((0,\pi/2)\) and (7).

The lateral-tilt Hessian at fixed \(d\) is, by differentiating (12),
\[
 H_t=\operatorname{diag}((Mc)_i/c_i^3)+DMD+\frac13M.
 \tag{30}
\]
Indeed \(c_i'=t_i/c_i\) and \(c_i''=1/c_i^3\). At a local minimum this real symmetric matrix must be positive semidefinite.

For odd \(n\), let \(\omega=\pi-\pi/n\), \(\gamma=\cos(\pi/n)\), and define two real test vectors by the components of the cyclic planar unit vectors
\[
 \xi_i=(\cos(i\omega),\sin(i\omega)),\qquad i=0,\ldots,n-1.
\]
They are periodic because \(n\omega=(n-1)\pi\) is an even multiple of \(\pi\). Their adjacent inner product is \(-\gamma\). Write \(Q\) for the sum of the quadratic forms of \(H_t\) on the first and second component vectors of this sequence.

The diagonal part in (30) contributes \(\sum_i(Mc)_i/c_i^3\le\sum_i(Mc)_i\le2C_*\mathcal T\), by \(c_i\ge1\), (14), and \(c_i\le C_*\). For the middle term, put \(D_i=t_i/c_i\). Its contribution from edge \(i,i+1\) is
\[
 \frac{-2\gamma D_iD_{i+1}
          -\cos d_i(D_i^2+D_{i+1}^2)}{\sin d_i}
 \le \tan(d_i/2)(D_i^2+D_{i+1}^2),
\]
since \(-2\gamma D_iD_{i+1}\le D_i^2+D_{i+1}^2\). By (27) the sum is at most \(2\mathcal T/9\). The last term of (30) contributes exactly
\[
 -\frac23\sum_i\frac{\gamma+\cos d_i}{\sin d_i}
 =\frac{1-\gamma}{3}\mathcal T
       -\frac{1+\gamma}{3}\mathcal C .
\]
Combining all three terms,
\[
 Q\le \left(2C_*+\frac29+\frac{1-\gamma}{3}\right)\mathcal T
        -\frac{1+\gamma}{3}\mathcal C .
 \tag{31}
\]

This right side is strictly negative for every odd \(n\ge7\). Here are explicit uniform rational comparisons so the numerical threshold does not depend on approximate trigonometry. For \(n\ge7\), \(\pi/n<9/20\) (use \(\pi<22/7\)); the elementary Taylor bounds for sine and cosine at \(9/20\), or monotonicity and their first terms, give
\[
 \tan(\pi/n)<49/100,\qquad
 \cos(\pi/n)>89/100,\qquad
 C_*<17/16 .
\]
For example \(\sin(9/20)\le9/20-(9/20)^3/6+(9/20)^5/120\) and
\(\cos(9/20)\ge1-(9/20)^2/2\); the quotient of these rational bounds is \(<49/100\). All the trigonometric ranges used lie inside \((0,\pi/2)\).

From (29),
\[
 \frac{\mathcal C}{\mathcal T}\ge\frac{\cot^2(\pi/n)}{C_*}
 >\frac{160000}{40817}.
\]
On the other hand,
\[
 \frac{2C_*+2/9+(1-\gamma)/3}{(1+\gamma)/3}
 <\frac{4291}{1134}
 <\frac{160000}{40817};
\]
the last strict comparison is \(175145747<181440000\) after cross multiplication. Thus (31) gives \(Q<0\). At least one of its two summand quadratic forms on real test vectors is negative, contradicting local minimality of the prism. This proves the odd cases of Theorem 1.

## 8. Consequences and limitations

The proof establishes non-attainment in \(\mathcal P_n^\parallel\) for every \(n\ge6\), not merely an instability of the regular point. It excludes any attained global minimum in that class, by combining a fixed-normal tangency theorem, the exact shape coordinates, and a negative second variation at any hypothetical optimum. The explicit six-prism construction is needed because at regular gap vector and alternating tilts the even alternating direction can itself be flat; we used a different mixed azimuth-tilt direction to get strictly below the regular value, after which the alternating obstruction applies to a hypothetical global optimum. The odd case uses stationarity and true side-length positivity to make its Fourier bound uniform over all possible gap vectors and lateral tilts at such a hypothetical optimum.

The class \(\mathcal P_n^\parallel\) is not the full Steinitz class \(\mathcal P_n\). None of the above steps shows that nonparallel lids can be assumed parallel at an unrestricted optimum. In particular (8)–(12) fundamentally use parallel bases. We leave the unrestricted non-attainment conjecture, the optimal limiting polyhedron or tin can, and the five-prism problem unresolved.

The historical antecedents include Steinitz's 1927–1928 prism comparisons and Lindelöf's sphere-tangency necessity; the support-number and mixed-volume identities are standard convex-geometric tools, and our sphere-tangency lemma uses the classical Minkowski first inequality and its equality case. The 2026 *Forgotten open questions I*, question 20, explicitly credits previously found six- and seven-prism competitors and the six-prism constant-quotient family. We do not claim priority for those phenomena. The principal scope here is the complete non-attainment theorem under the parallel-base condition and its exact analytic proof, including the independent six-prism perturbation within that condition.

Since the right regular prism itself belongs to the class, non-attainment in Theorem 1 also immediately implies that the parallel-base infimum is strictly below the right regular prism quotient for every \(n\ge6\): equality would make the regular prism an attained minimizer. The even and odd instability directions also give explicit local decreases for the regular candidates when \(n>6\).

Direct source: [Forgotten open questions I, question 20](https://hexagonmath.org/pdf/2612.07480v1#page=42). Scoped prior-search receipt: the modern historical question, its stated six-/seven-prism competitors and their distinct scope were checked. Fresh broad current queries, WRS (14,045 records), AIRR (5,241 records), and the full own-repository tree at 9e00318 (86,966 paths) located no exact prior theorem proving non-attainment for all parallel-base combinatorial prisms of \(n\ge6\).

Verification receipt, January 1, 2027: two independent cold reconstructions of the full 25,004-byte mathematical manuscript passed. They independently checked admissibility and sphere tangency via both signs of the cubic support perturbation, the exact cyclic polygon and volume model, even hyperbolic tilt instability, the explicit strict six-prism competitor and its mixed Hessian, the odd stationary bounds and both Fourier directions, and all numerical threshold comparisons by exact rational arithmetic. The editorial corollary and source/verification receipts do not change the proof.