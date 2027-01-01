# Exact exponential base for greedy nested convex body chasing, and an equivalence with polygonal self-contracted curves

January 1, 2027.

## 1. Main statement and precise scope

We study the **greedy nearest-point projection rule**, not the optimal online algorithm, for nested convex body chasing in Euclidean space. For nonempty closed convex requests
\[
 K_1\supseteq K_2\supseteq\cdots\supseteq K_N\subseteq\mathbb R^d
\]
and starting point \(x_0\), the rule iterates \(x_i=P_{K_i}x_{i-1}\), where \(P_K\) is Euclidean metric projection. Its movement cost is \(\operatorname{ALG}=\sum_{i=1}^N|x_i-x_{i-1}|\). The optimal offline cost equals
\[
 \operatorname{OPT}=\min_{y\in K_N}|y-x_0|,
\]
since every feasible path ends in the final request and a nearest point there lies in every earlier request.

Let \(G_d\) be the supremal greedy ratio \(\operatorname{ALG}/\operatorname{OPT}\), over finite instances with positive offline cost. Define \(P_d\) to be the supremal ratio of length to endpoint distance for nonconstant continuous polygonal self-contracted paths in \(\mathbb R^d\), where self-contracted means that, for every fixed later point on the curve, its distance to the moving earlier point is nonincreasing.

**Theorem 1.** For all \(d\ge1\),
\[
 \boxed{G_d=P_d,\qquad
 2^{d-1}\le G_d\le
 2^d\sqrt{\pi/2}\,\mathbb E|Z_d|
 \le 2^d\sqrt{\pi d/2},}\tag{1}
\]
where \(Z_d\) is standard Gaussian in \(\mathbb R^d\). Hence
\[
 \lim_{d\to\infty}G_d^{1/d}=2.\tag{2}
\]
The equality of suprema \(G_d=P_d\) remains true if one restricts the online requests to compact full-dimensional polytopes, to strictly nested full-dimensional polytopes (each subsequent request contained in the interior of the preceding one), or to compact polyhedral prefix intersections obtained by adding one closed halfspace at each step to a fixed initial bounding polytope. For the last model the running feasible sets, not the individual arriving halfspaces, are the requests onto which the greedy algorithm projects. The exponential lower examples can additionally be taken with rational polyhedral data.

The known best competitive ratio of an *optimal* deterministic online algorithm for Euclidean nested chasing is only \(\Theta(\sqrt d)\); Chen–Liang–Wang [CLW, Theorem 1.1] settle its asymptotic order for every \(\ell_p^d\). Consequently (2) is a structural limitation of the simplest greedy rule, not an online lower bound against all algorithms.

Nor do we claim the first proof of singly exponential growth of greedy. Argue–Bubeck–Cohen–Gupta–Lee [ABCGL, p. 3, Theorem 1.3] identify the polygonal greedy path with a self-contracted curve, derive the older upper \(O(d^{(d+1)/2})\), and explicitly announce upcoming joint work of Bubeck with Angel and Nazarov giving exponential-order upper and lower bounds for greedy. The recent CLW preprint [CLW, Section 1.2] still quotes the older published \(O(d^{(d+1)/2})\) estimate for this rule. The present result gives the exact asymptotic exponential base, an exact finite-dimensional equivalence of worst-case ratios, and robust geometric realizations within the above restricted request classes. The geometric upper and lower inputs are respectively the independently proved continuous cone-angle bound [U, Sec. 2.1] and the earlier periodic-wrinkle lower [B-L] reconstructed and credited in [U, Sec. 5].

## 2. Polygonal self-contraction is exactly the projection condition

For a finite list \(x_0,\ldots,x_N\), let \(\Gamma\) denote its continuous polygonal interpolation in that order. Consecutive repeated points can be deleted. The following characterization is elementary:
\[
 \Gamma\text{ is self-contracted}\quad\Longleftrightarrow\quad
 (x_i-x_{i-1})\cdot(x_j-x_i)\ge0
 \quad(1\le i\le j\le N).\tag{3}
\]

Indeed, if the polygonal path is self-contracted, for any later vertex \(x_j\) its squared distance to that point is nonincreasing along the segment \(z(t)=x_{i-1}+t(x_i-x_{i-1})\), \(0\le t\le1\). Taking the derivative from the left at \(t=1\) gives (3).

Conversely, write \(d_i=x_i-x_{i-1}\). Fix a future point \(y\) on the path. For every earlier complete segment ending at \(x_i\), the point \(y\) is a convex combination of later vertices, so (3) gives \(d_i\cdot(y-x_i)\ge0\). Along that segment,
\[
 d_i\cdot(y-z(t))=d_i\cdot(y-x_i)+(1-t)|d_i|^2\ge0.
\]
The derivative of the squared distance to \(y\) is therefore nonpositive. For the partial segment containing \(y\), distances to \(y\) decrease as the parameter approaches it along that segment. Continuity across all intermediate vertices then gives full self-contraction.

Recall the standard Euclidean projection criterion
\[
 p=P_K(x)\quad\Longleftrightarrow\quad p\in K,\quad
 (p-x)\cdot(y-p)\ge0\quad(y\in K).\tag{4}
\]
This follows by differentiating the squared distance along segments in \(K\), with the converse from the squared norm expansion. For a nested greedy trajectory, all later vertices \(x_j\) belong to \(K_i\) when \(j\ge i\). Hence (4) gives (3). This proves the known implication used in [ABCGL, Theorem 1.3], now with the explicit polygonal interpolation check.

The converse gives a useful exact realization: whenever (3) holds, prescribe the requests
\[
 K_i^{\rm hull}=\operatorname{conv}\{x_i,\ldots,x_N\}.
\]
They are nested nonempty compact convex sets, and (3), extended by linearity to every point of each hull, implies \(x_i=P_{K_i^{\rm hull}}x_{i-1}\). The final request is the singleton \(\{x_N\}\). Thus the greedy algorithm traces the prescribed polygonal path exactly, and its offline cost is precisely the endpoint distance.

## 3. Exact identity of worst-case ratios

The preceding hull realization shows \(G_d\ge P_d\).

For the reverse inequality, consider an arbitrary nested greedy instance with positive offline cost. Let \(p=P_{K_N}(x_0)\) be its offline-optimal final point. Append one request \(\{p\}\), which is a subset of \(K_N\). The extended greedy trajectory now ends at \(p\), and its polygonal interpolation is self-contracted by (3)-(4). Its total length is at least the original online cost, while its endpoint distance is \(|p-x_0|=\operatorname{OPT}\). Hence
\[
 \operatorname{ALG}\le P_d\,\operatorname{OPT}.
\]
Taking suprema proves \(G_d=P_d\). This argument deliberately appends the optimal final point: it does not assume the actual greedy endpoint is itself nearest to the starting point.

Zero offline cost poses no difficulty. If \(\operatorname{OPT}=0\), then \(x_0\in K_N\), hence \(x_0\) lies in every request and the greedy algorithm never moves.

Apply the continuous self-contracted length estimate [U, Eq. (8a)] to each polygonal path. It states that length is at most \(2^d\sqrt{\pi/2}\mathbb E|Z_d|\) times endpoint distance (or containing-ball radius). This proves the upper in (1) by the exact equality of suprema. Alternatively the projection criterion gives a Fejér containing ball of radius \(\operatorname{OPT}\) centered at \(p\), because for all \(i\), \(p\in K_i\) and so \(|x_i-p|\le|x_{i-1}-p|\); the entire polygonal path stays in that same ball by convexity. This is the normalization already used in [ABCGL], and [U] replaces its older dimension constant with the sharp-base one. The last inequality follows from \(\mathbb E|Z_d|\le\sqrt d\).

## 4. Base-two lower from the prior one-coordinate wrinkle

We use the explicitly credited smooth one-sided geometric lower construction in [B-L] and its rigorous reproduction in [U, Sec. 5]. For every \(0<\epsilon<1\) and every dimension \(d\ge1\), it constructs a regular smooth path which, after constant-speed parameter normalization on \([0,1]\), satisfies
\[
 \gamma'(s)\cdot(\gamma(t)-\gamma(s))>0
 \quad(0\le s<t\le1),\qquad
 \frac{\operatorname{length}(\gamma)}{|\gamma(1)-\gamma(0)|}
 \ge (2-\epsilon)^{d-1}.\tag{5}
\]
In short, it begins from a straight segment and adds \(d-1\) smooth rapidly periodic single-coordinate wrinkles, each multiplying length by a factor arbitrarily close to two, preserving endpoint distance and strict forward tangent condition. The prior lower mechanism is not reproduced here at length: [U, Sec. 5] includes the full attributed proof (reciprocal slope profile, uniform smoothing margin, and repeated lift), and the directly read primary transcript [B-L] is also cited.

The new issue for chasing is that sampling a continuous self-contracted curve does not automatically make its polygonal interpolation self-contracted. Strict tangency and smoothness give exactly the additional estimate needed.

Let \(V>0\) be the constant speed of \(\gamma\), \(M\) a Lipschitz constant of \(\gamma'\). By smooth strict tangency on the compact parameter triangle there is \(\kappa>0\) such that
\[
 \gamma'(s)\cdot(\gamma(t)-\gamma(s))\ge\kappa(t-s)
 \quad(s<t).\tag{6}
\]
Indeed the divided function extends continuously to the diagonal with positive value \(V^2\). Choose a partition \(0=s_0<s_1<\cdots<s_N=1\), set \(x_i=\gamma(s_i)\), \(h_i=s_i-s_{i-1}\), and let \(h\) denote its mesh. Then
\[
 \left|\frac{x_i-x_{i-1}}{h_i}-\gamma'(s_i)\right|
 \le \tfrac12 M h_i
\]
by averaging the Lipschitz derivative on that interval. For \(j>i\) the chord bound \(|x_j-x_i|\le V(s_j-s_i)\) and (6) give
\[
 (x_i-x_{i-1})\cdot(x_j-x_i)
 \ge h_i(\kappa-\tfrac12 MVh_i)(s_j-s_i).\tag{7}
\]
Choose the mesh sufficiently small that the parenthesis is strictly positive (if \(M=0\) no restriction is needed for this). Then every inequality (3) is strict for \(j>i\), and the polygonal interpolation is self-contracted by the preceding lemma. The polygonal lengths converge to the smooth length as \(h\to0\), by uniform continuity of the derivative and Riemann approximation; the endpoint distance does not change.

Thus \(P_d\ge(2-\epsilon)^{d-1}\), taking the supremum over small meshes. Since the construction permits arbitrarily small \(\epsilon>0\) for each \(d\), this gives \(P_d\ge2^{d-1}\). Combined with Section 3 this proves (1)-(2). No claim is made that a particular instance attains the limiting lower value.

## 5. Robust request classes and rational examples

The hulls in Section 2 may have empty interior. Their exact projection realization nevertheless transfers to full-dimensional polytopes and to the important model of adding individual linear constraints.

First, for any finite polygonal self-contracted path, choose a fixed compact full-dimensional bounding polytope \(Q\) containing all vertices in its interior. For each nonzero step \(d_i=x_i-x_{i-1}\), put
\[
 H_i=\{y:d_i\cdot(y-x_i)\ge0\},\qquad
 K_i=Q\cap H_1\cap\cdots\cap H_i.
\]
Zero steps can be removed. Every future vertex \(x_j\) with \(j\ge i\) belongs to \(K_i\), by (3) for all earlier halfspaces. In particular \(x_i\in K_i\). Also \(K_i\subset H_i\). Since \(x_i\) is the Euclidean projection of \(x_{i-1}\) onto \(H_i\), projection onto the smaller set \(K_i\) containing \(x_i\) is the same point. Thus the entire path is realized by adding one halfspace constraint at a time. The final feasible set contains \(x_N\), so its offline-optimal distance from \(x_0\) is **at most** the chosen path's endpoint distance; its greedy ratio is at least the path's normalized length. Its offline cost is positive for a nonconstant path, since the first nonzero step gives \(d_1\cdot(x_0-x_1)=-|d_1|^2<0\), excluding \(x_0\) from \(H_1\) and therefore \(K_N\).

One can ensure full dimensionality without assuming it for the old feasible sets. For \(\delta>0\), enlarge every halfspace to
\[
 H_i^\delta=\{y:d_i\cdot(y-x_i)\ge-\delta\},\qquad
 K_i^\delta=Q\cap H_1^\delta\cap\cdots\cap H_i^\delta.
\]
Every such intersection contains \(x_N\) as an interior point: it lies in the interior of \(Q\) and satisfies each enlarged inequality strictly. They are compact full-dimensional polytopes, obtained again by adding exactly one constraint per step. As \(\delta\downarrow0\), each \(K_i^\delta\) converges in Hausdorff distance to \(K_i\): the compact sets decrease to \(K_i\); failure of Hausdorff convergence would produce a sequence of points in \(Q\) converging along a subsequence to a point satisfying all original inequalities but remaining at positive distance from \(K_i\), impossible. For sufficiently small \(\delta\), \(x_0\notin K_N^\delta\) by the strict first-step exclusion.

For clarity, the Euclidean projection operation is continuous in both the point and a compact convex target in Hausdorff distance. If \(y_n\to y\) and compact nonempty convex \(A_n\to A\), then the projections \(P_{A_n}(y_n)\) are uniformly bounded; any subsequential limit belongs to \(A\) and minimizes distance to \(y\) since every \(z\in A\) can be approximated by \(z_n\in A_n\). Uniqueness of Euclidean projection implies convergence of the full sequence. Applying this argument inductively over the finitely many requests proves convergence of all perturbed greedy vertices, their total movement, and the distance to the final request. Therefore the full-dimensional polyhedral prefix model has supremal greedy ratio at least \(P_d\) (arbitrarily approximate each realized ratio), and the reverse bound follows because it is a subclass of all nested requests. This proves equality, without falsely asserting that the enlarged feasible sets preserve the original exact projections.

Separately, strict interior nesting of compact full-dimensional polytope requests can be required without altering the supremum. Start from the hull requests of Section 2. Fix a compact convex polytope \(D\) having \(0\) in its interior and let
\[
 \widehat K_i^\delta=K_i^{\rm hull}+\delta(N+1-i)D,
\]
with \(+\) denoting Minkowski sum. These sets are full-dimensional compact polytopes; for \(i<N\), \(K_{i+1}^{\rm hull}\subset K_i^{\rm hull}\) and the positive extra buffer \(\delta D\) imply \(\widehat K_{i+1}^\delta\subset\operatorname{int}\widehat K_i^\delta\). More explicitly, adding a ball of some positive radius contained in \(\delta D\) to any point of \(\widehat K_{i+1}^\delta\) stays in \(\widehat K_i^\delta\), using convexity of \(D\) to identify the sum of scaled copies. Each \(\widehat K_i^\delta\to K_i^{\rm hull}\) in Hausdorff distance. The same projection continuity proof then gives greedy ratio tending to the originally prescribed polygonal ratio. This proves the strict-interior-nesting assertion of Theorem 1.

Finally, the lower samples of Section 4 satisfy strict inequalities in (7) for every pair \(j>i\). Such a finite list of positive polynomial inequalities in the vertex coordinates survives sufficiently small coordinate perturbations. Thus the vertices may be replaced by rational vertices with arbitrarily close length and endpoint distance, all nonzero consecutive differences retained, and condition (3) still valid. Choose \(Q,D\) with rational vertices and a positive rational enlargement parameter \(\delta\), small enough to approximate the desired ratio. All resulting polytope data are rational (in the prefix halfspace model their normals and offsets are explicitly rational). In particular the base-two lower is not an artifact of irrational or lower-dimensional request descriptions.

## 6. Sources and novelty scope

[ABCGL] C. J. Argue, S. Bubeck, M. B. Cohen, A. Gupta, Y. T. Lee, *A Nearly-Linear Bound for Chasing Nested Convex Bodies*, arXiv:1806.08865v2 (November 2018), Theorem 1.3 and immediately following paragraph on p. 3. https://arxiv.org/pdf/1806.08865. This is the direct earlier greedy/self-contracted polygonal path implication, Fejér-ball normalization and published superexponential upper; it explicitly announces an exponential-order greedy lower and upper in upcoming work with Angel and Nazarov. Both the geometric method and prior order claim are credited.

[CLW] Zhengbin Chen, Yunsen Liang, Xinyu Wang, *Chasing Nested Convex Bodies Optimally*, arXiv:2612.21049v1 (December 13, 2026), Theorem 1.1, §1.2 and Definition 2.1. https://arxiv.org/html/2612.21049v1. The main optimal-algorithm result is distinct from the greedy rule. Its Section 1.2 cites the earlier published greedy upper.

[B] Sébastien Bubeck, July 10, 2026 public account https://x.com/SebastienBubeck/status/2075596982622835006 (indexed full-text mirror https://bittide.aicompass.dev/article/87ccef35-516c-4c89-ac23-8b1535c11401). It reports the earlier self-contracted curve progress of Angel, Bubeck, Merchan Rodriguez and Nazarov; it credits the base-two lower to Merchan Rodriguez–Nazarov and subsequent rediscovery.

[B-L] July 2026 GPT-5.6 public lower proof, linked by Bubeck, https://chatgpt.com/s/t_6a50cb2a29488191b643ecb2426df87d. The actual rendered full transcript has been checked. The one-coordinate wrinkle geometric lower is credited here, not claimed new.

[B-U] July 2026 GPT-5.6 public upper proof, linked by Bubeck, https://chatgpt.com/share/6a50764e-3eec-83ea-97e6-3d1f30c07b64. Its exact acute-cone mean-width reduction already anticipates upper exponential base two given the then-conjectural optimal cone solid angle.

[U] Companion, *Sharp exponential base and improved path-length bounds for self-contracted curves and convex gradient methods*, January 1, 2027, §2.1 Eq. (8a) and §5. https://github.com/blakestone-x/math/blob/bc1245796b042817295cdd68c262ea00f7f9c657/Geometry/DumitrescuLangi-DaniilidisGupta-ExponentialDimensionUpperLength-SelfContractedCurves-NewSolidAngleTheorem-20270101/paper.pdf. The upper \(2^d\sqrt{\pi/2}\mathbb E|Z_d|\) is derived from the sharp recent Radchenko cone theorem via the Gaussian truncated-ray mean and support-function derivative; the complete prior periodic wrinkle lower and rigorous strict smoothing are reconstructed there.

[R] D. Radchenko, *The solid angle of a self-dual cone*, Hexagon:2612.02091v1 (December 14, 2026), p. 1 Corollary. https://hexagonmath.org/pdf/2612.02091v1. This recent theorem immediately completes the prior conditional base-two upper [B-U]; the improved continuous factor and arbitrary-list result are in [U].

We claim neither the first implication from greedy projections to self-contraction, nor the first exponential-order bound, nor the older geometric lower, nor an improvement in the optimal achievable online algorithm ratio. The quantitative scope is the exact greedy exponential base, the improved explicit upper factor inherited from [U], and the exact finite-dimensional supremum identity and robust classes of requests described above. In particular the conjectured exact finite-dimensional self-contracted length maximum is not solved.

## Verification and scoped prior receipt

Two independent cold proof reconstructions verified the endpoint derivative characterization, exact hull realization, appended nearest singleton normalization, fine-mesh strict tangent inequality, prefix-halfspace and strict Minkowski nesting constructions, projection continuity and rational perturbation. The actual ABCGL Theorem 1.3 and preceding/following paragraphs (p. 3), and CLW December 2026 Theorem 1.1, §1.2 and Definition 2.1 were directly checked. Earlier unpublished exponential-order greedy bounds are explicitly credited. The actual July lower and upper proof transcripts and the December Radchenko theorem are credited in the pinned companion [U]. The live registry screen (WRS 14,045; AIRR 5,284 records) yielded no matching exact greedy asymptotic base / polygonal-supremum identity. This is a scoped search and not a claim of exhaustive priority. The upper and lower geometric inputs are pinned; no additional conjectural input is used.

