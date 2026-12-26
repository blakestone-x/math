# Exact hitting time for sequential lateration in Euclidean random geometric graphs

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `d301057416aed0c5d54ee4b97fbf98724546177ff17503f78b2f34363b4fa0a0`. No external peer review or settled priority.

Internally audited mathematical theorem, 26 December 2026; no human peer review or settled priority.

## Statement, source and precise priority scope

A. Javanmard and A. Montanari, *Localization from incomplete noisy distance measurements*, Foundations of Computational Mathematics 13 (2013), 297–345, arXiv:1103.1417, Conjecture 1 in §3.1, preprint printed p7, asks for a sharp leading-radius phase transition for global rigidity of n iid uniform points in a d-dimensional cube. The original leading-order existence question is now a direct consequence of two prior results: Penrose, *On k-connectivity for a geometric random graph* (Random Structures & Algorithms 15 (1999), 145–164) and *Random Geometric Graphs* (Oxford 2003), and Villányi, *Every d(d+1)-connected graph is globally rigid in R^d* (arXiv:2312.02028, JCTB 2025). The leading constant is the same for fixed connectivity orders. We do NOT claim this corollary as new.

We establish a more detailed process-level result at the exact first edge that reaches the required minimum degree, via a sharper deterministic certificate than global rigidity. Geometry input is credited to Bal, Bennett, Pérez-Giménez and Prałat, *Rainbow perfect matchings and Hamilton cycles in the random geometric graph*, Random Structures & Algorithms 51 (2017), 587–606, arXiv:1602.05169, §2 Lemmas 9 and 11 (adapted from Müller, Pérez-Giménez and Wormald, arXiv:0907.4459). The new step is the disappearance of all multiple-vertex obstructions to the k-neighbor closure of the giant dense-cell core at the degree threshold.

**Theorem.** Let d≥2 and k≥1 be fixed integers, X_1,...,X_n iid uniform on Q=[0,1]^d, and G(r) the geometric graph with Euclidean distance at most r. Define τ_k=inf{r:δ(G(r))≥k}. For n>k, call a graph k-laterating if it has an ordering whose first k vertices make a clique, and every subsequent vertex has at least k neighbors earlier in the order. With probability tending to one, simultaneously:
1. G(τ_k) is k-laterating, and hence the hitting time for k-lateration equals τ_k.
2. For k=d+1, the actual random framework at τ_{d+1} is universally rigid: in any Euclidean dimension, every realization of its given edge lengths has the same all-pair distances as X. Its global rigidity and its universal rigidity hitting times both equal τ_{d+1}.
3. For k=d, the actual framework is infinitesimally rigid at τ_d, with exact infinitesimal rigidity hitting time τ_d.

The statements for any finitely many fixed k hold simultaneously by a union bound. In particular the original conjecture's leading constant satisfies
\[
 C_*(d)=\left(\frac{2^{d-1}}{d\,\kappa_d}\right)^{1/d}
\]
where κ_d denotes the Euclidean unit ball volume. For d=1 the original sharp leading-order assertion actually needs separate treatment: max gap controls connectivity, τ_2 order is again log n/n; our theorem below is only d≥2 because the crucial pair exponent is 1-d. We do not assert the process theorem for d=1. The theorem is for iid uniform cube points, fixed d,k and Euclidean metric, not arbitrary geometric graphs, growing dimension, adversarial sampling, or noise stability.

## 1. A uniform two-ball estimate including all boundary strata

For x∈Q write A_x=B(x,r)∩Q, v(x)=|A_x|, λ=κ_d n r^d. We always take r→0. Uniformly in x,
\[
 \kappa_d r^d/2^d\le v(x)\le\kappa_d r^d.
\]
Indeed the orthant of radius r from x directed toward the farther opposing face in each coordinate lies inside Q once r<1/2.

Let x,y∈Q with h=|y-x|=rt>0 and t≤2. There exist constants c,C>0 depending only on d such that
\[
 |A_x\cup A_y|\ge \min(v(x),v(y))+c r^d\min(t,1),\quad
 |A_x\setminus A_y|+|A_y\setminus A_x|\le C r^d\min(t,1).
 \tag{1}
\]
For the upper bound, the symmetric difference of the untruncated balls is contained in radial shells of thickness h around their boundaries, hence volume O(r^{d-1}h) if h≤r and O(r^d) always; clipping cannot increase the difference.

For the lower bound choose a single coordinate orthant of directions pointing toward a cube face of distance at least r from both x and y in every coordinate. Such a common orthant exists for small r: if x_i≤1/2 choose the positive direction, else negative; |y_i−x_i|≤2r leaves distance ≥1/2−2r≥r to the chosen face. For e=(y−x)/h choose a coordinate j with |e_j|≥1/√d. A fixed spherical-cap neighborhood of the jth signed coordinate direction, intersected with this common orthant, has positive surface measure depending only on d and on that neighborhood, not x,y. Every direction u in it has the same sign of u·e and |u·e|≥1/(2√d), by taking its Euclidean angular radius <1/(2√d). If u·e<0, consider the radial shell centered at x with directions u and radii ρ∈[r−a min(h,r),r]. These points belong to A_x by construction. Their squared distances from y are ρ²+h²−2ρh u·e, which exceed r² except possibly boundary, for a sufficiently small constant a>0 depending only on d: ρ≥(1−a)r, squared loss r²−ρ²≤2ar min(h,r), and the cross term ≥(1−a)rh/√d. Thus a shell of volume ≥c' r^d min(t,1) is in A_x\A_y. If the dot product is positive, use the analogous shell from y, which belongs to A_y\A_x. The identity |A_x∪A_y|=(v(x)+v(y)+|A_x△A_y|)/2 proves (1), reducing c if necessary.

For t≤δ with δ>0 sufficiently small depending only on d, remove the same ball D=closed ball B̄(x,rt) from both A_x,A_y. Then
\[
 |(A_x\cup A_y)\setminus D|\ge\min(v(x),v(y))+\tfrac c2 r^d t ,
 \tag{2}
\]
because |D|≤κ_d r^d t^d≤(c/2)r^d t for t≤δ and d≥2. The two exclusive parts can only decrease, so their upper bounds from (1) persist. This is why a pair in a tiny unknown cluster can be estimated without conditioning on its size or exact point pattern.

## 2. A deterministic lower comparison radius and its low-degree statistic

Fix k≥2 (k=1 follows directly from the deterministic 1-lateration characterization as connectedness and Penrose's hitting theorem). Let L_n(r) be the number of vertices of degree at most k−1 in G(r), let m_n(r)=E L_n(r), and put
\[
 a_d=2^{d-1}/d,\qquad M_n=\log\log n
\]
for n large. The map m_n(r) is continuous and nonincreasing from n at r=0 to 0 when r reaches the cube diameter. Choose a deterministic r_-=r_{-,n} satisfying m_n(r_-)=M_n. We establish:
\[
 \lambda_-=\kappa_d n r_-^d=(a_d+o(1))\log n,\qquad
 P(L_n(r_-)>0)\longrightarrow1.                     \tag{3}
\]

For any r with λ asymptotic to a positive constant times log n, the conditional probability that a specified vertex at x is low degree is
\[
 q_r(x)=P(\operatorname{Bin}(n-1,v(x))\le k-1)
 \asymp_k \lambda^{k-1}e^{-n v(x)},                 \tag{4}
\]
uniform in x. This follows from the finite binomial sum and the above comparability v(x)≈r^d: its highest term dominates as n v(x)→∞, and n v(x)^2=O((log n)^2/n)=o(1), so the exponential binomial factor has relative error 1+o(1), uniformly. Consequently m_n(r)=n∫_Q q_r(x)dx.

Partition Q according to the number i of distinct coordinate boundary faces at distance less than r. For small r the nearest such faces cannot be opposite, so i∈{0,...,d}. This region has volume O_d(r^i), and v(x)≥2^{-i}κ_d r^d by keeping inward directions from those faces only. Thus
\[
 m_n(r)\le C\lambda^{k-1}\sum_{i=0}^d n r^i e^{-\lambda/2^i}.
\]
For λ=(a_d+ε)log n each term tends to zero because max_i 2^i(1−i/d)=2^{d-1}/d (the maximum is attained at i=d−2,d−1). Conversely take i=d−2 and a rectangular region with the selected i coordinates in [0,r/λ], and remaining coordinates in [2r,1−2r]. It has volume comparable to (r/λ)^i, and v(x)≤2^{-i}κ_d r^d+O(r^d/λ), by adding at most i slabs of thickness r/λ to the orthant ball. Equation (4) implies
\[
 m_n(r)\ge c n (r/\lambda)^i\lambda^{k-1}e^{-\lambda/2^i}.
 \tag{5}
\]
For λ=(a_d−ε)log n this grows as a positive power of n times powers of log n. Monotonicity and the definition of r_- yield the first part of (3).

We give the variance and pair estimates explicitly instead of relying on a fixed-k critical-window formula.

## 3. Pair bound and variance

Condition on specified distinct sample labels at x,y, and regard the other n−2 iid uniform points. In this section use r=r_- and λ=λ_-. For any three disjoint measurable sets with respective volumes u_0,u_1,u_2 and total u=O(r^d), the probability that each set contains at most k−1 of those n−2 points is at most
\[
 C_k e^{-nu}\prod_{i=0}^2(1+n u_i)^{k-1}.              \tag{6}
\]
Indeed sum the finitely many multinomial terms, use (n−2)_j≤n^j, (1−u)^{n−2−j}≤e^{-nu}e^{(2+j)u}, with j≤3(k−1), and bound sums of powers by constants times (1+nu_i)^{k−1}. Uniform since u→0.

First, let E_xy be the event both x,y are low-degree vertices at r. For h≤2r partition A_x∪A_y into overlap and two respective exclusive parts. If E_xy holds, counts in all three parts among the remaining n−2 are each ≤k−1. This bound can forget the neighbor x or y itself, which only enlarges the event. Combining (1) and (6), the conditional probability is at most
\[
 C\lambda^{k-1}(1+\lambda\min(t,1))^{2(k-1)}
 e^{-n\min(v(x),v(y))-c_1\lambda\min(t,1)}.
 \tag{7}
\]
For all x,y take the two orientations according to which v is smaller, doubling the integral if we forget that restriction. For fixed smaller-volume root x, integrate over all y with h≤2r in Euclidean polar coordinates (extending integration beyond Q only increases it). The radial integral factor is bounded by
\[
 C r^d \int_0^2 t^{d-1}(1+\lambda\min(t,1))^{2(k-1)}
 e^{-c_1\lambda\min(t,1)}dt
 \le C' r^d\lambda^{-d}.
\]
For t≤1 substitute u=λt and extend to infinity; for t∈[1,2] an exponential dominates all powers. Thus expected number of ordered close low-degree pairs is ≤
\[
 C n^2 r^d\lambda^{-d}\int_Q \lambda^{k-1}e^{-nv(x)}dx
 \le C' M_n\lambda^{1-d}=o(1),                     \tag{8}
\]
using (4), n r^d=λ/κ_d, and d≥2.

For |x−y|>2r the two clipped balls are disjoint and neither root is a neighbor of the other. Conditional joint probability of both low degrees is at most (1+o(1))q_r(x)q_r(y), uniformly. To see the relative error, for each pair integer counts 0≤j,l≤k−1, compare multinomial probability
\[
 \frac{(n-2)_{j+l}}{j!l!}v(x)^j v(y)^l(1-v(x)-v(y))^{n-2-j-l}
\]
to the product of binomial masses with n−1 trials. Their factorial prefactors are ratio 1+O(1/n); taking logarithms of the powers produces O(v(x)+v(y)+n(v(x)+v(y))^2)=o(1) uniformly. Sum the finitely many terms. It follows from the second factorial moment and (8) that Var(L_n(r_-))≤M_n+o(1)+o(M_n²)=o(M_n²). Chebyshev proves the second assertion in (3), so τ_k≥r_- with probability tending to one.

## 4. Uniform exclusion of tiny residual pairs

For x,y at h=rt with 0<t≤δ, define E'_xy to be the event that each of A_x\D, A_y\D contains at most k−1 of the remaining vertices, where D=closed ball B̄(x,h). These sets depend deterministically on the pair's positions, irrespective of other points. Partition their union into overlap and two exclusive parts. By (2) and (6), the same bound (7) holds with c_1 replaced by a smaller constant. Again orient by the smaller v; if D is centered at the larger-volume root no change is needed to the geometric lower bound, since (2) used only its volume. Integrating both orientations gives E(number of ordered pairs satisfying E'_xy, 0<h≤δr)≤C M_n λ^{1-d}=o(1) exactly as in (8). Markov yields, with probability tending to one, the following simultaneous uniform property:
\[
 \text{No ordered distinct pair }(x,y)\text{ at }|x-y|\le\delta r_-
 \text{ has both outside-ball counts at most }k-1.       \tag{9}
\]

Unlike a bound for fixed candidate subsets, (9) covers every possible adaptive residual cluster, any cardinality, all radii r≥r_-, without extra union bounds. We use it at the random hitting time.

## 5. Established tessellation and localization of possible obstructions

Here explicitly retain the previously published deterministic comparison radius in Bal–Bennett–Pérez-Giménez–Prałat 2017 (arXiv:1602.05169), displayed §2 before (6),
\[
 \kappa_d n r_0^d=a_d\log n+2^{d-2}(3-d-2/d)\log\log n-\omega_n,
\]
where ω_n→∞ sufficiently slowly and ω_n=o(log log n). Their cell side s∼(2εd κ_d)^{1/d}r_0/2, with fixed sufficiently small ε depending on d, and all adjacency distances are Euclidean (their range 1<p≤∞ includes p=2). Cells are adjacent whenever their Euclidean set distance is at most r_0−2ds, so any points from adjacent cells are joined in G(r_0). A dense cell contains at least ε³ log n points; good cells form the largest connected component of the dense-cell graph; bad cells touch a good cell; all remaining cells ugly. Good cells are dense. Each good-cell union's graph is connected by complete joins of cliques. Their Lemmas 9,11 (with Definition3 and Lemma10 for the unique large core) assert with probability tending to one:
* Every component of the cell graph induced by ugly cells has ℓ∞ diameter ≤4d²s.
* Any ugly cells in different components have set-distance at least A r_0, for any chosen fixed constant A>0 (event for that A).
* A nonempty connected good-cell core exists. This also follows because some cell is dense by n points and o(n) cells.

Using (5) at r_0 and i=d−2, one obtains
\[
 m_n(r_0)\ge c(\log n)^{k-1}e^{\omega_n/2^{d-2}},
\]
since r_0^i n and e^{-a_d\log n/2^i} cancel powers of n, and i/d−i+k−1−(3−d−2/d)=k−1. For k≥2 this exceeds M_n eventually. Thus r_-≥r_0 without requiring any new version of the prior tessellation lemmas. Also r_-/r_0→1 by (3).

Choose a fixed upper radius r_+ with κ_d n r_+^d=(2^d+1)log n. From (4) and n v(x)≥λ_+/2^d, m_n(r_+)≤C n(log n)^{k−1}e^{-λ_+/2^d}=o(1). Hence τ_k≤r_+ with high probability. The ratio r_+/r_0 stays bounded. Fix A larger than this bound to ensure that no two points from distinct ugly-cell components are adjacent at any r≤r_+. Choose ε so small that the Euclidean diameter of the union of cells in each ugly component (including cell widths) is at most √d(4d²+2)s≤δ r_0≤δ r_-. This is possible because s/r_0=O_d(ε^{1/d}) and δ is the fixed geometric constant of §1. The events of prior tessellation, lower and upper radius bounds, and pair exclusion (9) then hold simultaneously with probability 1-o(1).

## 6. Deterministic lateration completion at the random threshold

Work on the above intersection event at r=τ_k. Start with k vertices from any good dense cell, possible since ε³ log n→∞. They make a clique. Add every other point of that cell, and then all vertices of every good cell by traversing a spanning tree of its connected cell graph: each new cell's points are adjacent to every vertex in the preceding good cell, including at least k already added. After all good cells, add all vertices of every bad cell, since each is adjacent to an entire good cell. This produces a valid k-neighbor ordering of all nonugly vertices at radius r_0, hence at τ_k.

Now repeatedly append any remaining vertex having ≥k earlier neighbors at radius τ_k until no such vertex remains. Let J be the set of unappended vertices. They all belong to ugly cells. If nonempty, take any component of the ugly-cell graph that meets J and let J_C be those residual vertices in that component. No vertex of J_C has a neighbor in J\J_C at τ_k by separation. Every vertex of J_C has at most k−1 neighbors outside J_C because all such neighbors are earlier in the ordering, or belong to J\J_C and hence do not exist. Since minimum degree is ≥k, each must have a neighbor in J_C, so |J_C|≥2. Choose a pair x,y attaining the diameter h>0 of J_C (all positions are distinct almost surely). Then every point of J_C lies in D=closed ball B̄(x,h), and h≤δr_- by the cell-component diameter bound. At radius r_-≤τ_k each of x,y has at most k−1 neighbors outside D, since every such neighbor lies outside J_C. Hence this pair satisfies E'_xy, contradicting (9). Therefore J is empty, proving k-lateration at τ_k.

For n>k, a k-laterating graph necessarily has minimum degree ≥k: every nonseed vertex has ≥k earlier neighbors; each seed vertex has k−1 seed neighbors and is connected to the first nonseed vertex (whose k earlier neighbors must all be seeds). Monotonicity proves exact hitting-time equality, not merely one-sided radius comparison. For k=1, 1-lateration is connectedness by spanning-tree traversal and hitting-time equality is Penrose's theorem. The graph-only result is independent of any generic rigidity theorem.

## 7. Rigidity and reconstruction implications

With probability one every d+1 distinct sample points are affinely independent: the determinant of affine coordinate differences is a nonzero polynomial, and the iid joint law has a density. At k=d+1, the first clique determines a d-simplex up to congruence in any Euclidean dimension. Suppose earlier vertices have been identified up to a common Euclidean isometry of their d-dimensional affine span in a hypothetical alternative realization. Each new vertex has edge distances to d+1 affinely independent earlier anchors. Subtract squared-distance equations against one anchor. These fix its orthogonal projection onto the d-dimensional anchor span uniquely, at the true vertex's image. The remaining distance fixes its perpendicular squared norm as zero, since the true point is in that span. Thus every alternative realization, even higher dimension, gives the same position relative to previous vertices. This inductively proves universal rigidity. Conversely a vertex of degree ≤d can be reflected across the affine hull of its neighbors (or a hyperplane containing them but not the vertex); other vertices stay fixed and all incident edge lengths are preserved. Choose the reflection hyperplane within R^d through the neighbors omitting the generic vertex. The change cannot be a global congruence because the other n−1 points include d+1 affinely independent anchors for n≥d+2. Equivalently choose any hyperplane through neighbors if ≤d, and not through vertex, which generic independence permits. Thus global and universal rigidity both require minimum degree ≥d+1 for all sufficiently large n, and their exact hitting times coincide.

For infinitesimal rigidity at k=d, the first d points make an affinely independent (d−1)-simplex. Its infinitesimal motions extend to infinitesimal Euclidean rigid motions in R^d. One direct proof is to translate the first point to the origin and subtract its velocity; the d−1 independent difference vectors u_i have velocities v_i satisfying u_i·v_j+u_j·v_i=0; the resulting skew map on their span extends to a skew-symmetric map on R^d by defining the normal cross entries as negative transposes. Subtract this common infinitesimal Euclidean motion so that seed velocities vanish. Every new point has d earlier neighbors, and the d difference vectors from it to those neighbors form a basis by affine genericity. Its velocity is orthogonal to all these vectors from edge constraints, hence zero. Induction proves infinitesimal rigidity. A point with ≤d−1 neighbors admits a nonzero velocity orthogonal to all its incident differences, with all other velocities zero; this is not a trivial motion once the other points affinely span R^d. This proves equality of infinitesimal rigidity hitting time and τ_d.

Finally (3) bounds τ_k from below at leading radius. For any fixed ε>0 the leading expectation upper bound in §2 shows δ≥k at λ=(a_d+ε)log n, bounding τ_k above. The original sharp leading transition follows with C_*(d) stated above, but is already a direct consequence of the credited prior connectivity and Villányi results. Our stronger exact hitting theorem also gives a constructive lateration witness for the observed random framework, without a stress-matrix existence argument. It does not imply stable recovery under noisy distances or any specific physical sensor performance.

## References and priority scope

- Javanmard–Montanari arXiv:1103.1417, preprint pp5–7, Conjecture1, actual iid uniform cube model.
- Villányi arXiv:2312.02028, global rigidity for d(d+1)-connected graphs, so sharp leading phase is prior implied.
- Penrose 1999 exact k-connectivity/degree hitting theorem and Penrose 2003 fixed-degree threshold; standard geometric graph probability.
- Bal–Bennett–Pérez-Giménez–Prałat arXiv:1602.05169, §2 Definition1, Definition3, Lemmas9–11, fixed geometry and exact r0; these nontrivial geometric tessellation facts are used as credited input, not proved anew.
- Müller–Pérez-Giménez–Wormald arXiv:0907.4459, original bad-cell component argument and related rare local configurations.
- Arias-Castro et al., *Stability of Sequential Lateration and of Stress Minimization in the Presence of Noise*, arXiv:2310.10900, sequential lateration and sufficiently dense random graph result; not a claimed exact hitting time in the located source. Source-specific priority remains provisional.
- Direct repo source-ID search 1103.1417 found no prior internal packet; conventional source/author-specific and explicit exact-lateration-hitting searches, including current aiXiv/TrueTuring/Hexagon domains, located the above prior works but no exact same hitting-time theorem. No claim external peer review or absolute priority. The new result is all-fixed-k exact closure hitting times and d,d+1 rigidity consequences, not the original leading-order existence corollary.
