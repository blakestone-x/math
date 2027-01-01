# Large Ginibre–Voronoi cells: an exact torsional variational principle and the maximum-area law

Blake Stone — January 1, 2027

## Abstract

For the infinite planar Ginibre process of intensity \(1/\pi\), write \(C\) for the ordinary Voronoi cell at the origin under its Palm law. We establish a full good large-deviation principle for the scaled typical cell in the Hausdorff topology, with a deterministic rate expressed through the torsion of its forbidden-nucleus flower. In particular we identify the exact logarithmic rate of its upper area tail:
\[
\lim_{v\to\infty}v^{-2}\log {\mathbb P}^{0}(|C|\ge v)=-I_*,
\qquad
I_*=\min_{\substack{K\subset\mathbb R^2\ {\rm compact,\ convex}\\0\in K,\ |K|=1}}
\frac2\pi\mathcal T\left(\bigcup_{x\in K}B(x,|x|)\right).
\]
Here \(\mathcal T\) is Dirichlet torsional rigidity with source normalized to one. The minimum is attained and \(4/(3\pi^2)\le I_*\le4/\pi^2\). The rescaled cell concentrates exponentially, conditionally on large area, around the compact minimizer set of this deterministic shape problem. For cells whose nuclei are in an expanding square of area \(A\), the maximum area divided by \(\sqrt{\log A}\) converges in probability to \(I_*^{-1/2}\). These are upper-tail results, as opposed to small-area Palm asymptotics and the minimum-cell process. The exact minimizing flower, including whether the centered disk minimizes the torsion, is left open.

## 1. Definitions and input

Write \(\Xi\) for the planar infinite Ginibre process. Its kernel relative to planar Lebesgue measure is
\[
G(z,w)=\pi^{-1}\exp(z\overline w-|z|^2/2-|w|^2/2).
\]
It is stationary, with intensity \(1/\pi\). Write \(\Xi^0\) for its reduced Palm process at the origin and add a nucleus at zero. The cell \(C\) is
\[
C=\bigcap_{z\in\Xi^0}\{y:2y\cdot z\le |z|^2\}.
\]
The standard reduced Palm kernel is \(G^0=G-q\otimes q\), where \(q(z)=\pi^{-1/2}e^{-|z|^2/2}\) and \(q\otimes q\) denotes the rank-one orthogonal projection onto \(q\). In particular the convention is that \(\Xi^0\) does not include zero. The corresponding full Palm law is denoted \(\mathbb P^0\).

For a bounded open set \(U\) write \(w_U\in H^1_0(U)\) for the unique weak solution of \(-\Delta w_U=1\) in \(U\). We extend by zero to the plane and put
\[
\mathcal T(U)=\int_U w_U
=\int_U|\nabla w_U|^2
=\sup_{f\in H^1_0(U)}\left(2\int_U f-\int_U|\nabla f|^2\right).
\tag{1}
\]
Existence follows from Poincaré on a larger containing disk and Lax–Milgram; testing by the negative part proves nonnegativity. Inclusion implies monotonicity both of torsion and of the extended solutions (by the weak comparison principle). Under dilation by \(a>0\), \(\mathcal T(aU)=a^4\mathcal T(U)\).

The principal probabilistic input is Adhikari–Reddy, *Hole probabilities for finite and infinite Ginibre ensembles*, arXiv:1604.08363v3, https://arxiv.org/pdf/1604.08363, Theorems 3, 4 and 6 and Section 2. Their hole theorem, for an open set \(U\) in the unit disk satisfying their outer approximation or exterior-ball hypothesis, gives
\[
\lim_{r\to\infty}r^{-4}\log\mathbb P(\Xi(rU)=0)
=-J(U),\qquad
J(U)=\frac12\left(\int_{\partial U}|z|^2\,d\nu(z)
-\frac1\pi\int_U|z|^2\,dz\right),
\tag{2}
\]
where \(\nu\) is the logarithmic balayage of \(\pi^{-1}\mathbf1_U\,dz\) onto the boundary. Their Theorem 4 applies if open outer approximations containing \(U\), still inside the unit disk, have balayages weakly converging to that of \(U\) (the approximations can be chosen nested). Their Section 2 states the dilation rule for \(J\) of degree four and gives the disk formula \(J(B(a,R))=R^4/4\).

Here and below all flower-type domains have the form
\[
U_\rho=\{t u:u\in S^1,\ 0<t<\rho(u)\}
\tag{3}
\]
for a nonnegative continuous Lipschitz function \(\rho\). This permits a puncture or sectors absent at zero. Such an open set has the required outer approximants. For maximum explicitness choose an initial constant dilation so its closure stays strictly inside the unit disk, and use the open Euclidean neighborhoods \(U^{(\delta)}=\{z:\operatorname{dist}(z,U)<\delta\}\) with \(\delta\downarrow0\). Their complements have distance at least \(\delta\) from \(U\), so this also gives the positive separation used in the proof of the source outer approximation theorem. The balayages of these neighborhoods converge weakly to that of \(U\), as we verify next. Disks not necessarily centered at zero satisfy the exterior-ball hypothesis, or simply use stationarity.

For these domains the balayage in (2) is the integral against initial density \(\pi^{-1}\mathbf1_U\) of the exit distribution of planar Brownian motion. In detail, away from zero a flower radial boundary is locally a Lipschitz graph in polar coordinates, because \(\rho>0\) at every nonzero boundary point. The boundary point zero may be disregarded: it is polar for planar Brownian motion. Averaging the harmonic measures from interior points gives a measure of mass \(|U|/\pi\) supported on the boundary. Its logarithmic potential agrees with that of the original measure off \(U\), with the usual potential-theoretic interpretation quasi everywhere on the boundary. This is the harmonic-measure characterization of logarithmic balayage used in (2). Equivalently, for an exterior point \(z\) away from the boundary, apply the stopped harmonic function \(x\mapsto\log|z-x|\); the boundary identity follows by the usual balayage extension. The same argument applies to disks. Disconnected flower components cause no change.

To check weak convergence for the chosen outer neighborhoods, couple one planar Brownian motion for all exit times. For a start \(x\in U\), the exit times \(\tau_{U^{(\delta)}}\) decrease as \(\delta\downarrow0\) and are bounded by the exit from a fixed containing disk. They converge almost surely to \(\tau_U\): for every realized finite \(\tau_U\), at its exit point other than zero the exterior cone condition implies that Brownian motion started at that point visits the open exterior \(\mathbb R^2\setminus\overline U\) at arbitrarily small positive times, almost surely (the standard exterior-cone boundary regularity and strong Markov property). The exceptional point zero is polar, so is not hit. Each such exterior visit lies outside all sufficiently small neighborhoods of \(U\). This proves the needed upper bound on the decreasing limit; the lower bound is immediate from inclusion. Continuity of paths gives convergence of exit locations. For \(x\notin\overline U\), eventually \(x\notin U^{(\delta)}\); and \(\partial U\) has area zero. For each bounded continuous test function, dominated convergence in the integral over starting positions proves the asserted weak convergence of averaged exit laws, hence of balayage. This argument uses the harmonic-measure characterization also on the open neighborhoods; that characterization holds for bounded open domains with irregular boundary exceptional sets polar. We can alternatively see the required balayage property directly by stopping the exterior logarithmic potentials; the averaged exit law charges no polar set. Undo the initial constant dilation by (2) and homogeneity. Thus (2) applies to all such flowers and trims, including those with a puncture at zero.

For Brownian generator \(\frac12\Delta\), the expected first exit time from \(U\) is \(2w_U\), either by the Green function representation or by the stopped Dirichlet problem, approximating by relatively compact smooth domains. Optional stopping of \(|B_t|^2-2t\) is justified by boundedness of \(U\), domination of the exit time by the first exit from a containing disk, and square integrability at the stopping time. Thus
\[
\int_{\partial U}|z|^2\,d\nu(z)-\frac1\pi\int_U|z|^2\,dz
=\frac2\pi\int_U\mathbb E_x\tau_U\,dx
=\frac4\pi\mathcal T(U).
\]
Consequently
\[
J(U)=\frac2\pi\mathcal T(U).
\tag{4}
\]
The normalization can be checked directly on a disk, for which \(w_{B(0,R)}(x)=(R^2-|x|^2)/4\) and \(\mathcal T(B(0,R))=\pi R^4/8\).

We shall also use the association/mixing theorem of Poinas, Delyon and Lavancier, *Mixing properties and central limit theorem for associated point processes*, Bernoulli 25 (2019), 1724–1754, https://doi.org/10.3150/18-BEJ1033, arXiv:1705.02276 https://arxiv.org/pdf/1705.02276, Proposition 2.8 (2.10), and their determinantal specialization. For disjoint bounded Borel sets \(D,E\) a negatively associated determinantal process with kernel \(G\) has, for arbitrary events measurable in the restrictions to these sets,
\[
|\mathbb P(\mathcal A\cap\mathcal B)-\mathbb P(\mathcal A)\mathbb P(\mathcal B)|
\le |D||E|\sup_{z\in D,w\in E}|G(z,w)|^2.
\tag{5}
\]
Indeed their general inequality is the bound by \(pq\sup |D(x,y)|\) for the corresponding alpha mixing coefficient, where \(D(x,y)=\rho_2(x,y)-\rho_1(x)\rho_1(y)\); for a Hermitian DPP \(D(x,y)=-|G(x,y)|^2\). The Ginibre modulus square is \(\pi^{-2}e^{-|z-w|^2}\). This bound concerns all restriction-measurable events, not just monotone events.

## 2. Exact Palm hole speed

If \(V\subset B(0,L)\) is measurable, let \(G_V\) be the integral operator compressed to \(L^2(V)\), and \(q_V\) the restriction of \(q\). The Fredholm determinant expressions for the Ginibre and reduced Palm voids and the rank-one determinant identity give
\[
\frac{\mathbb P^0(\Xi^0(V)=0)}{\mathbb P(\Xi(V)=0)}
=1+\langle (I-G_V)^{-1}q_V,q_V\rangle.
\tag{6}
\]
All inverses and denominators here exist. Indeed, on \(D=B(0,L)\) the restricted normalized monomials \(e^{-|z|^2/2}z^k/(\sqrt{\pi k!})\) are orthogonal, and the eigenvalues of the compressed kernel are
\[
\lambda_k=\frac1{k!}\int_0^{L^2}t^ke^{-t}\,dt
=1-e^{-L^2}\sum_{j=0}^k L^{2j}/j!.
\]
They decrease in \(k\), so \(\|G_D\|=1-e^{-L^2}<1\), and the same bound holds on \(V\) by compression. On \(D\), \(q_D\) is the first eigenfunction before normalization, with squared norm \(1-e^{-L^2}\).

For a strictly positive operator \(H\), the inverse quadratic form is the real variational supremum
\[
\langle H^{-1}q,q\rangle=\sup_f(2\operatorname{Re}\langle f,q\rangle-\langle Hf,f\rangle).
\]
By extending functions on \(V\) by zero into \(D\), the supremum in (6) is at most its disk counterpart. It is nonnegative. Therefore
\[
1\le\frac{\mathbb P^0(\Xi^0(V)=0)}{\mathbb P(\Xi(V)=0)}
\le1+\frac{1-e^{-L^2}}{e^{-L^2}}=e^{L^2}.
\tag{7}
\]
This comparison holds even when \(V\) omits zero. For \(V=rU\) with bounded fixed \(U\), take \(L=rL_0\). Its logarithmic correction is \(O(r^2)\), negligible on the fourth-power scale. From (2)–(4),
\[
\boxed{\ \lim_{r\to\infty}r^{-4}\log\mathbb P^0(\Xi^0(rU)=0)
=-\frac2\pi\mathcal T(U)\ }
\tag{8}
\]
for every flower-type domain (3) and for any fixed disk. We use this rate only for fixed deterministic sets, never for a random hole chosen after observing the process.

## 3. Flowers, radius control and compactness

For \(K\) nonempty compact convex with \(0\in K\), put
\[
h_K(u)=\max_{x\in K}x\cdot u,\qquad
F(K)=\bigcup_{x\in K} B(x,|x|).
\]
Open disks of radius zero are empty. Directly, \(t u\in B(x,|x|)\) for \(t>0\) iff \(t<2x\cdot u\). Thus
\[
F(K)=\{t u:0<t<2h_K(u)\},\qquad F(rK)=rF(K).
\tag{9}
\]
Since \(0\in K\), \(h_K\ge0\), and it is Lipschitz on \(S^1\) with constant at most the circumradius. The flower is precisely the union of forbidden nucleus positions:
\[
rK\subset C\quad\Longleftrightarrow\quad\Xi^0(rF(K))=0.
\tag{10}
\]
This equivalence holds with closed cells and open balls (equalities in the Voronoi inequalities are allowed).

Write \(R(C)=\sup_{x\in C}|x|\), allowing infinity. Choose a finite angular net \(u_j\) on \(S^1\) with every unit vector within distance \(1/2\) of some \(u_j\). If \(R(C)\ge Rr\), closedness and convexity imply \(Rru\in C\) for some unit vector \(u\) (in the unbounded case take any sufficiently distant point and the radial segment to it). Its forbidden disk \(B(Rru,Rr)\) contains \(B(Rru_j,Rr/2)\). Thus the union bound and (8) give
\[
\limsup_{r\to\infty}r^{-4}\log\mathbb P^0(R(C)\ge Rr)
\le -R^4/64,\qquad R>0.
\tag{11}
\]
In particular \(C\) is bounded almost surely, by taking \(R=1\), \(r\to\infty\). It contains an open neighborhood of zero almost surely: local finiteness and simplicity of the reduced Palm process imply that the distance from zero to the closest other nucleus is strictly positive (even if there were none in some disk). Infinitely many nuclei globally are not needed for this local assertion.

Define
\[
I(K)=\frac2\pi\mathcal T(F(K)).
\tag{12}
\]
It is homogeneous of degree four. It is lower semicontinuous in the Hausdorff metric among compact convex \(K\) containing zero. For any \(\delta>0\) use the interior trim
\[
U(K,\delta)=\{t u:0<t<2(h_K(u)-\delta)_+\}.
\tag{13}
\]
It increases to \(F(K)\) as \(\delta\downarrow0\). By (1), torsion is continuous under such an increasing exhaustion: each compactly supported smooth test function in the union is supported in one of the increasing domains. The Hausdorff distance equals the uniform distance of support functions, so
\[
d_H(H,K)<\delta\quad\Longrightarrow\quad U(K,\delta)\subset F(H).
\tag{14}
\]
Consequently \(\liminf_{H\to K}I(H)\ge I(K)\). The same trim has a Lipschitz radial function and (8) applies.

The circumradius \(R(K)=\max_{x\in K}|x|\) gives
\[
I(K)\ge R(K)^4/4,
\tag{15}
\]
because the flower contains the disk centered at a circumradius point with radius \(R(K)\). For area at least one, \(I(K)>0\). By Blaschke selection and continuity of volume, the circumradius bound confines a minimizing sequence with area at least one to a compact family
\[
\mathcal K_R=\{K:K\ {\rm compact,\ convex},\,0\in K,\,|K|\ge1,\ K\subset B[0,R]\}.
\]
Here \(B[0,R]\) denotes the closed disk. Thus the infimum is attained. Dilation down to area one strictly lowers \(I\) for any larger-area body. It follows that the same minimum \(I_*\) is obtained imposing area one and that its minimizer set \(\mathcal M\) is nonempty and compact.

A quantitative lower estimate independent of the minimizing shape is useful. For each \(x\in K\), the torsion function on its forbidden disk, extended by zero, is \((2y\cdot x-|y|^2)_+/4\). Torsional comparison on \(F(K)\) bounds \(w_{F(K)}\) below by this function almost everywhere. Take a countable dense subset of \(K\), then the supremum:
\[
w_{F(K)}(tu)\ge (2t h_K(u)-t^2)_+/4
\quad\text{a.e.}
\]
Using polar coordinates and elementary integration,
\[
\mathcal T(F(K))\ge \frac13\int_{S^1} h_K(u)^4\,du
\ge\frac1{6\pi}\left(\int_{S^1}h_K(u)^2\,du\right)^2.
\tag{16}
\]
In the last inequality the angular measure has total \(2\pi\). Each radial distance of \(K\) is at most its support function in that direction, even if zero lies on its boundary. Thus \(|K|\le \frac12\int h_K^2\). This yields \(I(K)\ge4|K|^2/(3\pi^2)\). Conversely the centered area-one disk has radial support \(1/\sqrt\pi\) and its flower is the punctured disk of radius \(2/\sqrt\pi\); a point is of zero \(H^1\) capacity in dimension two so torsion is unchanged. Its cost is \(4/\pi^2\) by (4). We obtain
\[
\boxed{\quad \frac4{3\pi^2}\le I_*\le\frac4{\pi^2}.\quad}
\tag{17}
\]

## 4. Full Hausdorff large-deviation principle

Let \(\mathcal K_0\) be the space of all nonempty compact convex subsets of the plane containing zero, endowed with the Hausdorff metric. We include degenerate bodies and the singleton \(\{0\}\). For arbitrary \(K\in\mathcal K_0\), define \(I(K)\) by (12), with \(I(\{0\})=0\).

**Theorem 0 (full shape large deviations).** The laws of \(C/r\), \(r\to\infty\), satisfy the good large-deviation principle on \(\mathcal K_0\) with speed \(r^4\) and rate \(I\). In other words, for every relatively closed set \(\mathcal D\subset\mathcal K_0\) and relatively open set \(\mathcal O\subset\mathcal K_0\),
\[
\begin{split}
\limsup_{r\to\infty}r^{-4}\log\mathbb P^0(C/r\in\mathcal D)&\le-\inf_{K\in\mathcal D}I(K),\\
\liminf_{r\to\infty}r^{-4}\log\mathbb P^0(C/r\in\mathcal O)&\ge-\inf_{K\in\mathcal O}I(K).
\end{split}
\tag{17a}
\]
For every deterministic \(K\in\mathcal K_0\) and \(\eta>0\), there exists \(g(K,\eta)>0\) such that
\[
\limsup_{r\to\infty}r^{-4}\log
\mathbb P^0\!\left(d_H(C/r,K)\ge\eta\,\middle|\,rK\subset C\right)
\le-g(K,\eta).
\tag{17b}
\]
Thus conditioning on an exact deterministic containment constraint places the full scaled cell exponentially near that constraint, not just inside an unrelated shape class.

*Proof.* The lower semicontinuity and circumradius coercivity already proved show that \(I\) is a good rate function (each finite sublevel is closed in the compact family of convex subsets of a fixed disk). The radius estimate (11) gives exponential tightness, since those whole fixed-disk families are compact and \(R^4/64\to\infty\).

For the upper bound take a closed \(\mathcal D\). If it is empty the claim is immediate. Otherwise \(a=\inf_{\mathcal D}I\) is finite, since every body is bounded and the torsion in (1) is finite. Given \(\epsilon>0\), take \(R\) with \(R^4/64>a+1\). Its intersection with the fixed-disk compact family is compact or empty. For each body in the compact intersection choose the trim (13) of cost at least \(a-\epsilon\), using increasing exhaustion. When \(a=0\), the desired upper bound follows directly from probability at most one, so all trim domains needed for the nontrivial case can be chosen nonempty. A finite cover by the neighborhoods (14), followed by (10), (8) and (11), gives upper rate at most \(-a+\epsilon\). If the compact intersection is empty use (11) alone. Let \(\epsilon\downarrow0\).

For the lower bound we first establish strict monotonicity in this space:
\[
K\subsetneq H\quad\Longrightarrow\quad I(K)<I(H).
\tag{17c}
\]
Indeed \(h_K\le h_H\) and one support inequality is strict. By continuity a nonempty open radial patch of \(F(H)\) lies outside \(\overline{F(K)}\); it contains a small open disk \(D\) with closure in that patch. The torsion variational principle (1) on \(F(H)\) can use the sum of arbitrary compactly supported smooth tests on \(F(K)\) and on \(D\). Their disjoint support makes both the linear and energy terms additive. Taking independently their suprema proves \(\mathcal T(F(H))\ge\mathcal T(F(K))+\mathcal T(D)>\mathcal T(F(K))\), even if \(K=\{0\}\).

Fix \(K\) and \(\eta>0\). Let \(\mathcal D_{K,\eta}=\{H\in\mathcal K_0:K\subset H,\ d_H(H,K)\ge\eta\}\), a closed set. Choose \(R\) with \(R^4/64>I(K)+1\). On the compact intersection with the fixed-disk family, every body has rate strictly greater than \(I(K)\) by (17c). Lower semicontinuity gives a strictly positive attained rate gap if the intersection is nonempty. The finite-trim upper-bound argument just used (or the radius cutoff if the intersection is empty) therefore gives
\[
\limsup_{r\to\infty}r^{-4}\log\mathbb P^0(C/r\in\mathcal D_{K,\eta})
\le-I(K)-g(K,\eta)
\]
for some positive gap. The containment probability has exact rate \(-I(K)\) by (8), (10); for \(K=\{0\}\) it equals one. Subtraction gives
\[
\liminf_{r\to\infty}r^{-4}\log\mathbb P^0(d_H(C/r,K)<\eta)
\ge-I(K).
\]
More explicitly the subtracted event is exponentially smaller than containment itself, so for large \(r\) the difference is at least half the containment probability. The same estimate, divided by the containment probability, is (17b). Every open neighborhood of \(K\) contains such an \(\eta\)-ball. Take the best lower bound over all \(K\in\mathcal O\) to obtain (17a). \(\square\)

## 5. Large-area Palm tail and conditional shape

**Theorem 1.** With the conventions above,
\[
\lim_{v\to\infty}v^{-2}\log\mathbb P^0(|C|\ge v)=-I_*.
\tag{18}
\]
For each \(\eta>0\) there exists a number \(c_\eta>0\) such that
\[
\limsup_{v\to\infty}v^{-2}\log
\mathbb P^0\!\left(d_H(C/\sqrt v,\mathcal M)\ge\eta\,\middle|\,|C|\ge v\right)
\le-c_\eta.
\tag{19}
\]
Here \(d_H(K,\mathcal M)=\inf_{H\in\mathcal M}d_H(K,H)\). The same logarithmic area tail holds with strict \(>v\). In particular for any \(t>0\),
\[
\lim_{v\to\infty}v^{-2}\log
\mathbb P^0(|C|\ge(1+t)v\mid |C|\ge v)
=-I_*((1+t)^2-1).
\tag{20}
\]

*Proof.* Set \(r=\sqrt v\). For any \(K_*\in\mathcal M\),
\[
\mathbb P^0(|C|\ge r^2)\ge\mathbb P^0(rK_*\subset C)
=\mathbb P^0(\Xi^0(rF(K_*))=0).
\]
Equation (8) gives the lower exponent. For a strict tail use \((1+\epsilon)K_*\) and let \(\epsilon\downarrow0\).

For the other direction fix \(R\) so large that \(R^4/64>I_*+1\). On the event \(|C|\ge r^2\) and \(R(C)\le Rr\), the scaled body \(C/r\) lies in \(\mathcal K_R\). Given any \(\epsilon>0\), for every \(K\in\mathcal K_R\) choose a trim \(U(K,\delta_K)\) with \(2\mathcal T(U(K,\delta_K))/\pi\ge I_*-\epsilon\) by increasing exhaustion. Its Hausdorff neighborhood from (14) implies that if \(C/r\) belongs to that neighborhood, \(\Xi^0(rU(K,\delta_K))=0\), by (10). The compactness of \(\mathcal K_R\) gives finitely many such neighborhoods covering the family. All resulting deterministic hole domains have (8). The finite union bound plus (11) bounds the logarithmic exponent above by \(-I_*+\epsilon\), with no growing net or complexity loss. Send \(\epsilon\downarrow0\). This proves (18).

For (19), take the closed subset \(\{K\in\mathcal K_R:d_H(K,\mathcal M)\ge\eta\}\). If it is nonempty, lower semicontinuity and compactness make its attained minimum strictly bigger than \(I_*\), because otherwise it would contain an element of \(\mathcal M\). If it is empty there is no localization event under the radius cutoff. If nonempty, take its rate gap \(g>0\) and use the same finite covering proof with trim costs at least \(I_*+g/2\). Combine with the radius cutoff to obtain an exponent at most \(-I_*-\min(g/2, R^4/64-I_*)\). In the empty case use just the latter gap. Divide probabilities by the event \(|C|\ge v\), whose exponent is (18). Finally (20) is the ratio of the two area tails, since the numerator event is contained in the denominator. \(\square\)

## 6. Interior approximation of a minimizing body

For a local construction of a large cell with a nucleus in a predetermined small disk we will want the prescribed body to contain a disk about zero. This is legitimate even if some optimizing shapes put zero on their boundary.

**Lemma 2.** For any compact convex \(K\ni0\) of positive area, writing \(K_\delta=K+\delta B[0,1]\), one has
\[
I(K_\delta)\downarrow I(K)\quad(\delta\downarrow0).
\tag{21}
\]

*Proof.* Its flower has radial function \(2(h_K+\delta)\), so these flower domains decrease to the closure of \(F(K)\) possibly with some boundary points omitted. Their intersection differs from \(F(K)\) only by a subset of its boundary. This boundary has planar measure zero: away from zero, it is a radial graph of a Lipschitz function locally bounded away from zero. The polar coordinate parametrization and a countable cover yield the assertion.

For clarity we give the outer-domain continuity argument in the variational formulation (1), avoiding any exit-time continuity assumption. Extend \(w_{F(K_\delta)}\) by zero to a common bounding disk \(D\). The \(H^1_0(D)\) norms are bounded, since (1) and Poincaré imply the energy identity and a uniform bound. Along a sequence \(\delta_j\downarrow0\), extract a weak \(H^1_0(D)\) limit \(w\) and a strong \(L^2(D)\) limit using Rellich. It is zero almost everywhere outside the closure of \(F(K)\), since any compact subset disjoint from that closure eventually lies outside \(F(K_{\delta_j})\). The boundary is null.

We justify \(w\in H^1_0(F(K))\). Away from zero the boundary is locally Lipschitz; the zero extension criterion on Lipschitz domains, used after multiplying by a smooth partition of unity supported away from zero, permits approximation by compactly supported smooth functions in the flower. At zero use its zero \(H^1\)-capacity: first truncate \(w\) at height \(M\), with convergence in \(H^1\) as \(M\to\infty\). For bounded truncation, multiply by a radial cutoff equal to zero inside \(B(0,\epsilon^2)\), equal to one outside \(B(0,\epsilon)\) and affine in \(\log |x|\) in between. Its Dirichlet energy is \(2\pi/|\log\epsilon|\). The \(H^1\) change in the product tends to zero by this bound and absolute continuity of the integral of \(|\nabla w|^2\) on shrinking disks. The same approximation can be made with smooth cutoffs and finite partitions on the remaining compact region, because the containing disk can be taken strictly larger. This yields the required closure membership. The argument also handles disconnected components which may accumulate only at the origin or which have locally Lipschitz boundary there excluded.

Now by strong \(L^2\) convergence, \(\int w_j\to\int w\); by lower semicontinuity of the gradient norm,
\[
\limsup_j\mathcal T(F(K_{\delta_j}))
=\limsup_j(2\int w_j-\int|\nabla w_j|^2)
\le2\int w-\int|\nabla w|^2\le\mathcal T(F(K)).
\]
The reverse bound is monotonicity, completing the proof. \(\square\)

Thus downscaling \(K_\delta\) to area one after taking a minimizer \(K_*\) gives area-one bodies with zero in their interior and cost converging to \(I_*\): area continuity gives scaling factors tending to one, and homogeneity gives the cost. This does not assert that every minimizer has zero in its interior.

## 7. Extreme maximum in the stationary tessellation

For a nucleus \(x\in\Xi\), let \(C_x\) be its full Voronoi cell in the infinite process (not clipped by an observation window). Let \(W_A\) be a square of area \(A\), with arbitrary deterministic translation, and
\[
M_A=\max_{x\in\Xi\cap W_A}|C_x|,
\]
set to zero if the window is empty.

**Theorem 3.** In probability,
\[
\boxed{\quad \frac{M_A}{\sqrt{\log A}}\longrightarrow I_*^{-1/2}\quad(A\to\infty).\quad}
\tag{22}
\]
In particular the limiting constant is in \([\pi/2,\sqrt3\,\pi/2]\).

*Proof.* Fix \(0<\epsilon<1\). At the upper threshold \(v_+=(1+\epsilon)\sqrt{\log A/I_*}\), stationarity and Campbell's formula give
\[
\mathbb P(M_A\ge v_+)\le \frac A\pi\mathbb P^0(|C|\ge v_+)
=A^{1-(1+\epsilon)^2+o(1)}\longrightarrow0
\tag{23}
\]
by (18). All cells with nuclei in a bounded observation window are almost surely bounded, also by the stationary Campbell formula and the Palm radius bound (11).

For the lower threshold \(v_-=(1-\epsilon)\sqrt{\log A/I_*}\), choose a fixed area-one convex body \(K\supset B[0,b]\) for some \(b>0\), using Lemma 2, such that
\[
\alpha:=I(K)(1-\epsilon)^2/I_*<1.
\tag{24}
\]
Let \(r=\sqrt{v_-}\). For any deterministic center \(z\) with the disk \(B(z,1)\subset W_A\), consider the event \(\mathcal A_z\) that some Ginibre nucleus \(x\in B(z,1)\) has \(x+rK\subset C_x\). This is equivalent to the existence of a nucleus \(x\) in that disk such that its translated \(rF(K)\) contains no other nucleus. The event is measurable in \(\Xi\cap B(z,L_r)\), where \(L_r=2R(K)r+1\). In fact all the candidate-dependent flowers lie in this containing disk. For \(r\) sufficiently large there is at most one qualifying nucleus in \(B(z,1)\): if \(x\) qualifies its cell contains \(x+B[0,br]\), hence no other nucleus at distance less than \(2br\) from \(x\); this exceeds the diameter two of \(B(z,1)\).

Accordingly the indicator of \(\mathcal A_z\) equals the stationary sum of qualifying nuclei in \(B(z,1)\), whose expectation is exact by Campbell and (10):
\[
p_A:=\mathbb P(\mathcal A_z)
=\pi^{-1}|B(z,1)|\,\mathbb P^0(\Xi^0(rF(K))=0)
=A^{-\alpha+o(1)}.
\tag{25}
\]
The factor \(\pi^{-1}|B(z,1)|\) equals one. We need no conditional lower bound for finding an isolated nucleus given a hole, since Palm plus uniqueness yields the unconditional event probability exactly.

Take a regular grid of spacing \(D_A=\sqrt{40\log A}\) with centers in \(W_A\) at least distance one from its boundary. Its cardinal \(N_A\) is comparable to \(A/\log A\) for all sufficiently large \(A\). The local regions \(B(z,L_r)\) have radius \(O((\log A)^{1/4})\) and hence pairwise separation at least \(D_A/2\) for large \(A\). By (5), for any distinct pair,
\[
|\operatorname{Cov}(\mathbf1_{\mathcal A_z},\mathbf1_{\mathcal A_{z'}})|
\le \pi^{-2}|B(z,L_r)||B(z',L_r)|e^{-D_A^2/4}
=O((\log A) A^{-10}).
\tag{26}
\]
Let \(S_A\) count these successful events. Its mean \(N_Ap_A\to\infty\) by \(\alpha<1\). Using (26) gives
\[
\frac{\operatorname{Var}S_A}{(\mathbb E S_A)^2}
\le \frac1{N_Ap_A}
+O\left(\frac{(\log A)A^{-10}}{p_A^2}\right)\longrightarrow0.
\tag{27}
\]
Thus with probability tending to one some \(\mathcal A_z\) occurs, and its qualifying nucleus lies in \(W_A\) and has cell area at least \(r^2|K|=v_-\). Combined with (23), this proves (22). The interval for the constant follows from (17). \(\square\)

## 8. Consequence, limitations and references

The exact constant in the upper-area exponent is the same as that determining the extreme maximum, although the latter involves random numbers of correlated cells and no independent-cell model. The conditional shape theorem localizes around an actual nonempty compact family of minimizers rather than merely selecting a formal optimal shape. Establishing the sharp deterministic inequality
\[
\mathcal T(F(K))\ge 2|K|^2/\pi
\tag{28}
\]
for all compact convex planar \(K\ni0\), with equality characterization, would yield \(I_*=4/\pi^2\), the limiting maximum constant \(\pi/2\), and a disk-shape law if the disk were the unique minimizer. We have not proved (28) and do not claim the disk is the minimizing flower. This remaining geometric variational problem is not the ordinary Saint-Venant isoperimetric inequality: Saint-Venant is an upper bound at fixed area of the torsion domain, whereas in (28) area is fixed for the convex generator, not its union of forbidden disks.

The theorem is for the planar infinite Ginibre process, not arbitrary determinantal processes and not an arbitrary thinning scaling. The maximum convergence is in probability; no Gumbel or second-order extreme claim is made.

Primary antecedents:

- K. Adhikari and N. K. Reddy, *Hole probabilities for finite and infinite Ginibre ensembles*, International Mathematics Research Notices (2017), arXiv:1604.08363v3, Theorems 3–6, Section 2. https://arxiv.org/pdf/1604.08363. The continuum logarithmic balayage rate is their theorem. Equations (4) and (8) express it in the normalization needed here and transfer it to the reduced Palm process.
- A. Goldman, *The Palm measure and the Voronoi tessellation for the Ginibre process*, Annals of Applied Probability 20 (2010), 90–128, DOI 10.1214/09-AAP620, arXiv:math/0610243. https://arxiv.org/pdf/math/0610243. The reduced Palm process and typical cell are classical; Goldman's moment formulas concern a different statistic.
- A. Poinas, B. Delyon and F. Lavancier, *Mixing properties and central limit theorem for associated point processes*, Bernoulli 25 (2019), 1724–1754, DOI 10.3150/18-BEJ1033, Proposition 2.8. https://arxiv.org/pdf/1705.02276.
- Xia's survey arXiv:2608.13615 §VI(D), Remark 3(3), discusses typical-volume directions for repulsive processes beyond the Poisson setting. The large-area problem here is distinct from the small-area and marked minimum-cell results.

The contribution is the full Hausdorff-space shape LDP at fourth-power speed in length scale, including exponential conditioning on arbitrary deterministic convex containment, the attained upper-area torsional flower variational constant, the corresponding exact conditional shape concentration, and the stationary maximum-area law. The source hole LDP and the mixing theorem are used as stated. The compactness and deterministic flower optimization do not follow from merely applying a disk-hole estimate.
