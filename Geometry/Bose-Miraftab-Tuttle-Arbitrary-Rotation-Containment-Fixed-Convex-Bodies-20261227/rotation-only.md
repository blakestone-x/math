# One smooth uniformly positively curved centrally symmetric body has infinite VC dimension under rotations alone

Candidate, 27 December 2026. Independent mathematical and priority review required. Source Bose–Miraftab–Tuttle, *Containment Problems in Convex Sets*, arXiv:2611.08835v1 https://arxiv.org/pdf/2611.08835v1 §8 printed p21 asks the arbitrary-rotation extension. Exact earlier TrueTuring Dec9 triangle answer, commit8d10128 PR41995, https://the-omega-institute.github.io/trureturing-mdbook/Problems/bose-2026-triangle-containment-arbitrary-rotation.html, already gives pair isolation for arbitrary triangle similarities. Credit retained. That case does not address one smooth fixed body, rotation-only witnesses, or shattering every subset.

## Theorem

For every C∞ neighborhood of the unit circle in the space of smooth radial graphs, there is a centrally symmetric planar convex body K, contained in the unit closed disk and containing the origin in its interior, whose boundary is a smooth radial graph in that neighborhood and has uniformly positive curvature, such that the family \(\{R K:R\in SO(2)\}\) has infinite Vapnik–Chervonenkis dimension. More concretely, for every integer n≥1 one set \(P_n\) of n distinct points on the unit circle satisfies
\[
\forall A\subseteq P_n,\quad \exists R\in SO(2):
\quad P_n\cap RK=A,\qquad A\subseteq\partial(RK).
\tag{1}
\]
The same K works for all n, with no scaling and no translations. Thus for n≥2 all pairs of this one sample have an empty rotation-only copy; the source's containment guarantee can already be zero under this substantially smaller transformation family. Uniform positive curvature, smoothness, central symmetry, closeness to a disk, and even fixed orientation-preserving isometries about a single fixed point do not by themselves rescue the guarantee. The theorem does not say every such body has infinite VC dimension (the unit disk itself clearly does not).

## 1. Exact circular contact coding

Use angular coordinates modulo 2π. For each n≥1 define
\[
L_n=2^{-n},\quad \delta_n=\frac{L_n}{4(2^n+1)},\quad
\epsilon_n=\frac{\delta_n}{10(n+1)}.
\]
Enumerate all subsets \(A\subseteq[n]\) by integers \(\ell(A)\in\{1,\dots,2^n\}\), using their binary encodings plus one. Define
\[
c_{n,A}=L_n+\ell(A)\delta_n,\quad
W_{n,A}=(c_{n,A},\, c_{n,A}+\delta_n/2).
\]
Each window is inside \(I_n=(L_n,\,5L_n/4)\): the last right endpoint is \(L_n+(2^n+1/2)\delta_n<5L_n/4\). Distinct windows within I_n are disjoint since their centers differ by at least δ_n. The blocks I_n are mutually disjoint since \(5L_{n+1}/4=(5/8)L_n<L_n\). For i∈[n], the angle \(c_{n,A}+i\epsilon_n\) lies in W because \(n\epsilon_n<\delta_n/10\). The whole collection is contained in (0,5/8), and the only possible accumulation from infinitely many blocks is angle zero. Within each block there are only finitely many windows and points.

Set
\[
S_0=\{0\}\ \cup\
\bigcup_{n\ge1}\ \bigcup_{A\subseteq[n]}
\{c_{n,A}+i\epsilon_n:i\in A\}\subset\mathbb R/(2\pi\mathbb Z),\quad
S=S_0\cup(S_0+\pi).
\]
This is closed: each block contains finitely many points, different blocks accumulating only at 0 (already included), and the translate accumulates only at π. It is nonempty and proper. Since S_0 lies in [0,5/8] and its antipodal copy in [π,π+5/8], none of the latter contacts enters any original W. Each original window has exactly its prescribed subset of n coded locations as contacts, no others from other windows. In particular an empty encoded subset gives a completely contact-free window.

## 2. Realize the closed set by smooth small radial deficits

Construct a nonnegative smooth π-periodic function φ on the circle whose zero set is precisely S. One explicit method is to work on the quotient circle of circumference π, where S_0 represents the contact set; each connected open complementary arc J=(a,b) has arclength \(\ell_J>0\). Its length is≤π, and the open complementary arcs are countably many and mutually disjoint. Use the fixed normalized shape
\[
\psi(t)=
\begin{cases}
\exp(-1/[t(1-t)]), &0<t<1,\\
0,&\text{otherwise}.
\end{cases}
\]
It is C∞ on the real line, positive inside, all derivatives zero at both endpoints. On each J choose the angular lift starting at its left endpoint a and set
\[
\phi(\theta)=\exp(-1/\ell_J^2)\,\psi((\theta-a)/\ell_J).
\]
Set φ=0 on the contact set. This is well-defined even for the component containing the end of a coordinate interval by using the indicated angular lift, and extend π-periodically.

For each derivative order r, its supremum on J is bounded by \(C_r e^{-1/\ell_J^2}\ell_J^{-r}\). Distinct disjoint complementary arcs with lengths bounded below are finite in number because their total length is at most π; hence any infinite sequence of distinct arcs has lengths tending to zero. All derivatives on small arcs converge uniformly to zero, while on fixed arcs they vanish at endpoints. Thus each piecewise r-th derivative extends continuously with value zero on S. These continuous extensions really are the derivatives: at a contact point x, for y in a nearby complementary arc, its nearer endpoint along the segment from x to y is z∈S; the magnitude of the r-th extension at y is bounded by \(|y-z|\) times the supremum of the (r+1)-st extension between z and y by the ordinary mean-value estimate inside the arc (and continuity to its endpoint); this is at most \(|y-x|\) times a supremum tending to zero as y→x. If y∈S the quotient is already zero. Induct on r. Therefore φ∈C∞, π-periodic, and its zero set exactly S (on the 2π circle). This proves the regularity without an unproved claim about differentiating a series across the accumulation point.

For \(\eta>0\) sufficiently small define \(r(\theta)=1-\eta\phi(\theta)\) and let
\[
K=\{\rho(\cos\theta,\sin\theta):0\le\rho\le r(\theta),\ \theta\in\mathbb R/(2\pi\mathbb Z)\}.
\]
All derivatives of φ are bounded on the compact circle. By choosing η arbitrarily small we obtain \(\|r-1\|_{C^k}\) arbitrarily small for every prescribed finite k, hence membership in any prescribed Fréchet C∞ neighborhood (which specifies finitely many seminorms). Take in particular \(\eta\|\phi\|_{C^2}<1/10\) under the max norm. Then \(9/10<r\le1\), \(|r'|,|r''|<1/10\). The boundary \(\Gamma(\theta)=r(\theta)(\cos\theta,\sin\theta)\) is simple and regular, and is C∞. Since r is π-periodic, K is centrally symmetric. The contact identity is exact:
\[
K\cap S^1=\{e^{i\theta}:\theta\in S\}.
\tag{2}
\]
All other unit directions have radial bound strictly smaller than 1, not merely approximate exclusion.

## 3. Convexity and uniformly positive curvature

For the indicated radial graph with positive radius, the signed curvature of its counterclockwise parametrization is
\[
\kappa(\theta)=
\frac{r^2+2(r')^2-r r''}{(r^2+(r')^2)^{3/2}},
\]
by differentiating Γ in the radial/tangential orthonormal frame. Its numerator ≥(9/10)^2−1/10>0, denominator bounded above by \((1+1/100)^{3/2}\); hence curvature is uniformly positive.

Here is a direct convexity argument if one does not invoke the standard theorem that a simple regular positively curved closed plane curve bounds a strictly convex body. The tangent angle is a continuous lift of \(\theta+\arg(r'+i r)\), where r>0 keeps the argument inside (0,π); it increases by exactly 2π over one circuit, and its derivative is strictly positive by positive curvature. For any base point θ_0, the signed projection of \(\Gamma(\theta)-\Gamma(\theta_0)\) onto the inward unit normal at θ_0 has derivative equal to \(|\Gamma'(\theta)|\sin(\beta(\theta)-\beta(\theta_0))\). It starts at zero, increases strictly until the tangent angle difference is π, then decreases strictly to zero at the final full turn. Thus every other boundary point lies strictly in the inward open halfplane at θ_0. The origin is a midpoint of opposite boundary points by central symmetry and lies strictly in all these halfplanes. Every point of the radial filled set is on a segment from the origin to a boundary point, hence lies in all the closed supporting halfplanes. Conversely a point outside the radial set lies at distance \(\rho>r(\theta_0)\) on some outward ray. The outward normal along Γ(θ_0) has positive dot product with that ray, since it is proportional to \(r e_{\theta_0}-r'e_{\theta_0+\pi/2}\) and r>0. Hence that point violates the corresponding supporting halfplane. K is exactly this intersection of closed halfplanes, so convex. Each supporting tangent intersects K at only its tangency point; together with regularity this implies strict convexity (a nontrivial boundary segment would have a supporting tangent line intersecting multiple points). Thus K is a convex body with the required quantitative positive curvature and symmetry.

## 4. Rotation alone shatters the samples

For each n take \(P_n=\{e^{i i\epsilon_n}:1\le i\le n\}\), where the first i in the exponential is the imaginary unit and the second is the integer index. These points are distinct, all lie on the unit circle and are in strictly convex position. For any subset represented by A⊆[n], rotate K by angle \(-c_{n,A}\). The inverse rotation sends each sample point of index i to the contact candidate \(e^{i(c_{n,A}+i\epsilon_n)}\) inside W_{n,A}. By the exact coding and (2), this inverse point belongs to K if and only if i∈A; when it belongs it is a boundary point. Therefore the rotation witnesses (1) exactly. All labels are represented by rotations of one fixed K; the coded sets for different n coexist in that same body. This proves infinite VC dimension and in particular every pair can be isolated by rotation alone.

## 5. Scope and prior controls

The source's explicit arbitrary-rotation question is answered negatively for general shapes and, by this stronger rotation-only example, even smooth uniformly positively curved centrally symmetric shapes. The elementary prior triangle theorem is distinct and credited. The earlier companion construction with a zero-curvature point (or an everywhere strictly convex graph with corners) is no longer needed to establish the smooth positive-curvature obstruction; this contact-set mechanism is stronger.

Classical prior for related VC questions: Naszódi–Taschuk arXiv:0907.5223, *On the transversal number and VC-dimension of families of positive homothets of a convex body*, direct https://arxiv.org/pdf/0907.5223, treats positive homothets/translates without rotation in the plane and the different higher-dimensional counterexample setting; fixed planar positive homothets have VC dimension at most 3. This is not a result for rotations. The general class of all planar convex sets has infinite VC dimension, a standard example using arbitrary subsets of points on a circle; the present point is that one fixed smooth uniformly positively curved body suffices under rotations alone. Lindenbaum–Ben-David, *Applying VC-Dimension Analysis to Object Recognition* (ECCV1994), https://mlanthology.org/eccv/1994/lindenbaum1994eccv-applying/, studies capacity of semialgebraically described objects with geometric transformations, a different restriction. Our body has a countable nonisolated contact set, not a semialgebraic construction.

Focused current searches combining fixed convex body, rotations, smooth curvature, infinite VC dimension, circle contact, and BMT source returned these related facts, the general all-convex-sets example, and the known triangle answer, but no exact rotation-only smooth near-disk fixed-body shattering theorem was identified in those hits. Priority remains provisional and independent current checking required. The theorem has no claim about uniform bounds on the number of analytic pieces or analytic bodies; it uses C∞ nonanalytic flat contact behavior. No public edits.
