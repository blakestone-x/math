# The endpoint \((1,1)\)-Poincaré inequality on colored-strip enlargements

Blake Stone — January 1, 2027

## Abstract

The compact finite-coordinate colored-strip enlargement of every compact space of Assouad dimension strictly below an integer q is Ahlfors q-regular, quasiconvex and has isometric Euclidean q-pieces at every scale. We prove that the same enlargement in fact supports the endpoint \((1,1)\)-Poincaré inequality and therefore every \((1,p)\)-Poincaré inequality for \(p\ge1\). The essential global estimate is that the total volume of all descendants routed through a scale-s parent edge is \(O(s^q)\). Combining this with an elementary cylinder-to-endpoint trace-mean estimate of order \(s^{1-q}\) bounds the total integrated oscillation by radius times the integral of the upper gradient. A separate local argument handles arbitrarily small balls near shared fiber disks and tent corners. In conjunction with the reported OpenAI compact Lang–Plaut obstruction, this gives compact Hilbert subsets that are simultaneously Ahlfors regular, uniformly rectifiable and \((1,1)\)-PI but admit no bi-Lipschitz embedding into any finite-dimensional normed space. The same conclusion holds in every infinite-dimensional real Banach space. The geometric construction and nonembedding input are credited; no proof of the latter is claimed.


In this typeset edition, \(\operatorname{AvgInt}_A f\,d\mu=\mu(A)^{-1}\int_A f\,d\mu\) denotes the normalized integral.

## 1. Exact setting

We refer to the companion *Quasiconvex Ahlfors-regular enlargements with uniformly Euclidean pieces*, Sections 2–6, and restate the properties of its precise construction needed here. A second companion, *Poincaré inequalities on the quasiconvex regular enlargements*, proves the stronger pointwise Morrey estimate for \(p>q\). The present endpoint theorem is an integrated estimate for all \(p\ge1\); it does not assert a pointwise Morrey inequality at \(p\le q\), nor derive PI from quasiconvexity alone.

Let \(X\) be compact with \(\dim_A X<q\), \(q\) a positive integer, and \(\operatorname{diam}X\le1\). Embed X isometrically in a real normed space B. Fix \(\dim_A X<a<q\) and an Assouad covering constant. The dyadic levels are \(\mathcal S=\{2^{-j}:j\ge0\}\), with a finite s-separated s-net \(A_s\) at each scale. In particular for every ambient ball, even centered outside X,
\[
\#(A_s\cap B_B(b,R))\le C\max(1,(R/s)^a)
\quad\text{if the intersection is nonempty}.
\tag{1}
\]
The constant incorporates recentering on X.

The vertices \((x,s)\), \(x\in A_s\), are joined by parent edges from s to \(2s\), with B-coordinate displacement at most \(2s\), and by horizontal edges at s joining distinct anchors within \(8s\). The scale of either edge is its lower height s. Its representative is a lower-height endpoint (an arbitrary prescribed endpoint for a horizontal edge). At each scale there are uniformly boundedly many edges per representative. Scale-s edges carry colors from a finite palette, with disjoint palettes at neighboring dyadic levels; distinct edges at the same scale with the same color have representatives farther than \(40s\) apart.

For each scale-s edge e, its tent centerline has the straight affine segment between its vertices in \(B\oplus_2\mathbb R_{\mathrm{height}}\) together with the color coordinate \(2s\min(u,1-u)e_c\), for the parameter \(u\in[0,1]\) and its color basis vector \(e_c\). The two straight halves meet at the apex. Its strip \(S_e\) is the product of this centerline with the closed radius-s Euclidean disk in a common orthogonal \(\mathbb R^{q-1}_{\mathrm{fiber}}\). Each half-strip is isometric to the Euclidean cylinder
\[
T=[0,\ell]\times\overline B^{q-1}(0,s),\qquad s\le\ell\le5s .
\tag{2}
\]
At graph vertices the endpoint fiber disks from the incident edges are concentric; at height h their radii are either h or h/2. The strip has height in \([s,2s]\) and its B-coordinate stays within \(8s\) of its representative.

The complete set \(Y\) is the union of these strips and the embedded base \(X_0=\{(x,0,0,0):x\in X\}\); it is compact. Denote by \(\mu_e\) the sum of the intrinsic Euclidean q-volumes of the two halves of \(S_e\), pushed forward to Y, and by \(\mu=\sum_e\mu_e\) their sum. This definition explicitly allows multiplicities on overlaps. By the companion theorem, \(\mu\) is finite and comparable to \(\mathcal H^q|_Y\), and is Ahlfors q-regular:
\[
c r^q\le\mu(B_Y(y,r))\le C r^q,\qquad
 0<r\le\operatorname{diam}Y\le4.
\tag{3}
\]
The base \(X_0\) has zero \(\mu\)-measure, and each edge has \(\mu_e(S_e)\asymp s^q\). All constants in what follows depend only on q, a and the Assouad covering constant, unless stated otherwise.

For a real Lipschitz function f on Y, a nonnegative Borel upper gradient g has the property
\[
|f(x)-f(x')|\le \int_\gamma g\,ds
\tag{4}
\]
along every rectifiable curve \(\gamma\) from x to x'. This is the standard metric upper-gradient condition; our proof treats such g directly, not just the local Lipschitz constant of f.

**Theorem.** There exist constants \(C,L<\infty\) such that, for every f and g as above and every ball \(A=B_Y(y,r)\) of positive radius,
\[
\operatorname{AvgInt}_A|f-f_A|\,d\mu
 \le Cr\operatorname{AvgInt}_{B_Y(y,Lr)}g\,d\mu ,
 \qquad f_A=\operatorname{AvgInt}_A f\,d\mu.
\tag{5}
\]
The inequality also holds for \(\mathcal H^q|_Y\), and implies the \((1,p)\)-Poincaré inequality for every real \(p\ge1\) by Hölder's inequality. This is the usual Lipschitz-test version of PI; on complete doubling metric measure spaces it is equivalent to the standard upper-gradient formulation. See Heinonen–Koskela–Shanmugalingam–Tyson, *Sobolev Spaces on Metric Measure Spaces*, Cambridge University Press (2015), for the terminology and standard formulations. We give a direct proof of (5), with all test functions Lipschitz and all g satisfying (4).

## 2. Convex-set and cylinder trace-mean estimates

We need two elementary integrated estimates. Write \(|\cdot|\) for Euclidean Lebesgue measure in the indicated dimension; in dimension zero a singleton has measure one.

First let \(Q\subset\mathbb R^q\) be a bounded convex set of positive q-volume, and suppose f and g obey (4) on its straight segments. Then
\[
\int_Q|f-f_Q|\le C_q\operatorname{diam}(Q)\int_Qg .
\tag{6}
\]
Indeed averaging \(|f(x)-f(y)|\) over the pair \(x,y\in Q\) bounds the left side after dividing by \(|Q|\). Each difference is bounded by
\(\operatorname{diam}(Q)\int_0^1 g((1-t)x+ty)\,dt\).
For \(t\le1/2\), fix y and change variable \(x\mapsto(1-t)x+ty\) in the x-integral; the determinant is \((1-t)^q\ge2^{-q}\) and convexity puts the image inside Q. Thus the pair integral is at most \(2^q|Q|\int_Q g\). For \(t\ge1/2\) exchange x and y. Integrating t and dividing by \(|Q|\) gives (6). The argument uses only nonnegative Borel integration, so remains valid if some line integrals are infinite.

Next fix a positive scale h and a Euclidean cylinder
\[
Q=[0,\ell]\times K,\qquad
 c_1h\le \ell\le C_1h ,
\]
with K a convex subset of \(\mathbb R^{q-1}\), diameter at most \(C_1h\), containing a Euclidean disk D of radius \(c_2h\) and contained in a disk of radius \(C_1h\). We allow a closed disk or a measurable convex intersection; endpoints and boundaries have zero q-volume, and all paths used below are in the indicated set. When \(q=1\), both K and D are the singleton. Denote by \(F_D\) the normalized \((q-1)\)-dimensional average of f over \(\{0\}\times D\). Then uniformly for such Q,
\[
\frac1{|Q|}\int_Q|f-F_D|
 \le C h^{1-q}\int_Qg .
\tag{7}
\]
The same holds with the disk at the other endpoint.

For the proof put \(Q'=[0,\ell]\times D\); its q-volume is comparable to \(h^q\), as is that of Q. From (6),
\[
|f_Q-f_{Q'}|
 \le \frac1{|Q'|}\int_{Q'}|f-f_Q|
 \le C h^{1-q}\int_Q g .
\]
For each \(z\in D\), integrate the segment estimate
\(|f(t,z)-f(0,z)|\le\int_0^t g(u,z)\,du\)
over \(t\in[0,\ell]\) and z. After normalization by \(\ell|D|\), Tonelli yields
\[
|f_{Q'}-F_D|\le |D|^{-1}\int_{Q'}g
 \le C h^{1-q}\int_Qg .
\]
Combining these and the normalized version of (6) proves (7). The normalized endpoint mean is well-defined because f is Lipschitz even on the lower-dimensional face; the proof does not assume any ambient q-measure at the face. It averages along a full family of Euclidean segments through the cylinder. In particular these estimates pass to the isometric half-strip and its convex subcylinders.

A useful consequence applies to full graph edges. At each graph vertex v of height h let \(F(v)\) denote the normalized average of f on its canonical endpoint fiber disk of radius h/2 (which lies in every incident strip). At the apex of an edge of scale s let \(F_{\mathrm{mid}}(e)\) denote the average over its radius-s fiber disk, common to its two halves. Applying (7) with scale s to either half of (2), using first the canonical endpoint disk and then the full apex disk, gives
\[
|F(v)-F_{\mathrm{mid}}(e)|\le
 C s^{1-q}\int_{\text{half at }v}g\,d\mu_e .
\]
Here and below an integral over a half means its own pushed-forward volume; the notation with \(\mu_e\) may only increase this nonnegative upper bound when overlaps occur. The same applies to the other endpoint w. Therefore
\[
|F(v)-F(w)|\le C s^{1-q}\int_{S_e}g\,d\mu_e,
\qquad
\int_{S_e}|f-F(v)|\,d\mu_e\le C s\int_{S_e}g\,d\mu_e .
\tag{8}
\]
For the last assertion use (7) directly on the near half with endpoint v, and use the apex disk on the far half, adding its volume times the preceding bound for \(|F(v)-F_{\mathrm{mid}}(e)|\). The near and far integrals are the two summands of \(\mu_e\); this argument does not require disjointness. Both endpoints can serve as v.

## 3. Coarse balls: exact descendant congestion

Fix \(0<r\le\operatorname{diam}Y\), \(A=B_Y(y,r)\), and let t be the height of y. We first handle
\[
r\ge t/100000
\tag{9}
\]
including t=0. If t>0 choose any strip containing y and let \(x_0\in X\) be its representative anchor. If t=0 let \(x_0\) be its base point. In either case the B-coordinate of y is at distance \(\le8t\) from \(x_0\).

Let \(\mathcal E_A\) be the set of all edges whose strips meet A. A scale-s edge in this set satisfies \(s\le t+r\), and its representative anchor is at distance at most \(r+8s+8t\le16(t+r)\) from \(x_0\). Choose a dyadic level S at least \(32(t+r)\), the least such level if it exists, and otherwise set S=1. Then
\[
s\le S,\qquad S\le C_0 r
\tag{10}
\]
for all selected edges; s≤1 always, and the upper bound follows from (9), with a fixed large numerical constant \(C_0\), also in the capped case. Choose a reference vertex \(v_*\) at height S whose anchor is within S of \(x_0\).

For each \(e\in\mathcal E_A\), start at its representative vertex \(v_e\) of height s. Ascend the chosen parent edges to height S; parent maps are fixed globally by the companion construction. The B-coordinate movement up to S is at most \(2S\), from summing \(2h\) at the scales \(h<S\). If S is uncapped, the representative anchor begins within S/2 of \(x_0\), so its ancestor at height S is within \(2S+S/2+S<8S\) of the reference's anchor. Hence they coincide or are joined by a horizontal edge of scale S. At the capped level S=1 every pair of anchors is at distance at most 1, so the same holds. Append that single horizontal edge when needed. This is a finite comparison route \(\mathcal P_e\) from \(v_e\) to \(v_*\), using at most one parent edge at each height and at most one horizontal edge at S.

Every strip of every such route, and every initially selected strip, is contained in an enlarged ball \(A^*=B_Y(y,L_0r)\) for a fixed \(L_0\). To verify this, representatives of the selected strips are within \(16(t+r)\) of \(x_0\); their scale is at most S and their height, color and fiber norms are at most \(2S,S,S\). The B-coordinate of a parent route vertex is within another \(2S\) of its starting anchor, and along any associated parent or horizontal strip the B-coordinate stays within \(8S\) of a route endpoint. The reference anchor is within S of \(x_0\). Thus all route-strip B-coordinates are \(O(t+r+S)\) from the center B-coordinate, all their extra coordinates differ by \(O(t+r+S)\) as well, and (9)–(10) prove the assertion. In the capped case these same coarse bounds remain valid.

Bound the descendant weight for a route edge \(d\) of scale h by
\[
W_d=\sum_{\substack{e\in\mathcal E_A\\ d\in\mathcal P_e}}\mu_e(S_e).
\]
We claim
\[
W_d\le C h^q.
\tag{11}
\]
If d is a parent edge at scale h, every selected edge e whose route uses d starts at a level \(s\le h\), at the prescribed representative vertex of e. Its ancestor at height h equals the lower endpoint of d. The B-coordinate displacement from its representative to that ancestor is at most \(2h\). For any fixed s≤h, by (1) there are at most \(C(h/s)^a\) possible representatives of these selected edges, with only a bounded number of edges per representative. Their total \(\mu_e\)-mass is at most \(C (h/s)^a s^q\). Sum over all dyadic s≤h to obtain
\[
W_d\le C h^a\sum_{s\le h}s^{q-a}\le C' h^q,
\]
since q>a. No independence, uniqueness of geometric strip intersections, or disjointness of descendants is used; this counts each designated starting edge once. If d is a horizontal edge of scale S, bound its weight by the total mass of all selected strips. At each scale s≤S their representatives lie in a radius \(O(S)\) ball about \(x_0\): in the uncapped case this follows from the preceding \(16(t+r)\le S/2\), and in the capped case all anchors lie in X of diameter at most 1=S. The same use of (1) and summation gives total mass \(O(S^q)\). This proves (11) for every possible route edge.

Now compare f to the single scalar \(F(v_*)\). The base is \(\mu\)-null, and by definition \(\mu\) is the sum of the \(\mu_e\). Thus
\[
\begin{split}
\int_A|f-F(v_*)|\,d\mu
&\le\sum_{e\in\mathcal E_A}
 \left(\int_{S_e}|f-F(v_e)|\,d\mu_e
 +\mu_e(S_e)|F(v_e)-F(v_*)|\right)\\
&\le C\sum_{e\in\mathcal E_A}s(e)\int_{S_e}g\,d\mu_e
 +C\sum_d W_d\,h(d)^{1-q}\int_{S_d}g\,d\mu_d .
\end{split}
\tag{12}
\]
The second line is (8) first on the selected strip and then along the comparison route, followed by Tonelli on the nonnegative sums. Every initial or route scale is at most S, every used strip is in \(A^*\), and (11) gives \(W_d h(d)^{1-q}\le Ch(d)\le CS\). Since \(\sum_e\mu_e=\mu\), each of the two displayed sums is therefore bounded by \(CS\int_{A^*}g\,d\mu\), even when different strips overlap. Equation (10) yields
\[
\int_A|f-F(v_*)|\,d\mu\le C r\int_{A^*}g\,d\mu .
\tag{13}
\]
This closes the coarse estimate. The key is the Assouad-dimension gap in (11); the proof does not infer that all children of a vertex are geometrically disjoint.

## 4. Fine balls: all local pieces and boundary disks

Now assume \(0<r<t/100000\), so y has positive height. Choose a scale-\(s_0\) strip \(S_{e_0}\) containing y; write \(z_0\) for its fiber coordinate, \(u_0\) for the tent parameter there. Every selected strip meeting A has scale \(s\) with \((t-r)/2\le s\le t+r\), hence \(s\ge t/3\) and \(s\le2t\). There are only boundedly many selected strips by the fine-ball packing estimate in the companion (or directly by (1) recentered within \(O(t)\) of the B-coordinate of y). The small radius also ensures that \(20r<s\) for all of them.

The main point is to find, for all selected local pieces, one scalar face average to which (7) applies in cylinders of scale r. We discuss every possibility, treating the singleton q=1 fiber with its zero-dimensional measure.

### 4.1 Only the chosen edge is encountered

If A meets only one half-strip of \(e_0\), including the case where y lies on its endpoint but not at the tent apex, that half can be treated by itself. The preimage of A in the half containing y is the Euclidean cylinder (2) intersected with the radius-r ball about the preimage of y. This is convex, has positive q-volume (by the local cylinder disk lower bound), and diameter at most \(2r\). Apply (6) in this convex intersection to get
\[
\int_A|f-f_A|\,d\mu\le Cr\int_Ag\,d\mu
\]
because only that half contributes to \(\mu|_A\). If the other half meets A in even a single point we may instead use the next case.

Suppose both halves of the chosen edge meet A, but no other edge does. The first-two-coordinate projection of the tent is the affine segment between its two distinct vertices; their distance is at least \(s_0\). Thus any point of \(S_{e_0}\cap A\) with tent parameter u satisfies
\[
s_0|u-u_0|\le d(y,y')<r .
\]
Since A meets both halves, \(|u_0-1/2|\le r/s_0\); every point of A is consequently at centerline path length at most \(20r\) from the apex when the fiber is held fixed. This uses the centerline speed bound \(10s_0\) on either half.

For each half define the local cylinder Q from the apex along that half for centerline length \(20r\), with fiber set
\[
K=\overline B^{q-1}(0,s_0)\cap\overline B^{q-1}(z_0,20r).
\]
The length is available because each half has length at least \(s_0>20r\). The set K is convex, contains all fiber coordinates of points of A, and has diameter at most \(40r\). Choose a disk D of radius r inside K by moving \(z_0\) into the concentric radius-\((s_0-r)\) disk if needed; the move is at most r and D is within \(2r\) of \(z_0\). For q=1 take D=K={0}. The two local cylinders contain \(A\cap\) their respective halves. Each cylinder is contained in an enlarged ball of radius \(C r\) about y (move from y to the apex holding the fiber, at cost at most \(10r\); then the longitudinal and fiber ranges have diameter \(O(r)\)). They are convex Euclidean cylinders of scale r and share D at the apex. Let \(F_D\) be the same face average there. By (7), \(|Q|\asymp r^q\), so
\[
 \int_Q|f-F_D|\le C r\int_Qg .
\]
Sum this over the two half-strip cylinders to get \(\int_A|f-F_D|\,d\mu\le Cr\int_{B_Y(y,L_1r)}g\,d\mu\). The measures here are the individual summand volumes; at any overlap they are counted as in \(\mu\).

### 4.2 At least one distinct edge is encountered

For every selected edge \(e\ne e_0\), choose any point \(y_e\in S_e\cap A\). Its distance to y is less than r, which is below \(S/1000\) for \(S=\max(s_0,s(e))\): indeed \(S\ge t/2\) and \(r<t/100000\). The companion's close-color argument therefore applies. The edges have different colors, each tent-color norm at the selected points is at most their distance, and their nearest endpoint vertices coincide; the tent path length from each point to that common vertex, holding its fiber, is at most five times their distance. We spell out the implication for all points, not just the chosen \(y_e\).

For a distinct edge e, apply that argument to y and **any** point \(y'\in S_e\cap A\). It gives the same common vertex v, because the nearest vertex of \(e_0\)'s tent to y in the tent parameter is unique: its color norm is at most \(r\ll s_0\), so y is not at the apex. This endpoint is therefore fixed independently of e and of \(y'\). In particular every selected edge contains v and all its points in A are within tent path length \(5r\) of v when holding their fiber coordinate fixed. For points of \(e_0\) itself in A, the affine parameter projection as in Section 4.1 gives a tent travel length at most \(10r\) from y; y is already within \(5r\) of v, so these points too are within \(15r\) of v holding the fiber. No selected local point can be on the half away from this vertex, since every selected scale is much larger than \(20r\).

Let \(s_{\min}\) be the smallest scale among the (finitely many) selected edges. The endpoint fiber disks are concentric and that smallest radius disk is present at v. Some point of A on an edge of scale \(s_{\min}\) has fiber norm at most \(s_{\min}\) and its fiber coordinate is within r of \(z_0\). Consequently the distance of \(z_0\) from the closed radius-\(s_{\min}\) disk is at most r. Project \(z_0\) onto the disk of radius \(s_{\min}-r\), which is positive by the scale bound; the displacement is at most \(2r\). The disk D of radius r about this projected point lies in every incident selected disk, and lies within \(3r\) of \(z_0\). This is valid even if \(z_0\) is at the outer boundary of a large disk or outside the smallest selected disk. For the zero-dimensional fiber, use its singleton.

On each selected edge e, define the local cylinder \(Q_e\) from v along its adjacent half for length \(20r\), with fiber set
\[
K_e=\overline B^{q-1}(0,s(e))\cap\overline B^{q-1}(z_0,20r).
\]
The length fits the half, K_e is convex, contains D, and has diameter at most \(40r\). By the preceding bounds, \(Q_e\) contains every point in \(S_e\cap A\) (with the intrinsic half-cylinder coordinate), and \(Q_e\subset B_Y(y,L_2r)\) for a fixed numerical constant: from y move to the shared vertex at its own fiber in distance at most \(5r\), then the points in \(Q_e\) are within \(20r\) longitudinal distance and \(20r\) fiber displacement of that position. This last metric bound needs no assumption that the fiber \(z_0\) belongs to the smaller disk; it is a distance estimate in the ambient Euclidean sum. At v the selected D is common to all \(Q_e\), so its f-average is one scalar \(F_D\).

Use (7) for each \(Q_e\) at scale r. Each has volume comparable to \(r^q\), so \(\int_{Q_e}|f-F_D|\le Cr\int_{Q_e}g\). Sum over the selected edges/half-strip measures. This gives
\[
\int_A |f-F_D|\,d\mu\le Cr\int_{B_Y(y,L_2r)}g\,d\mu .
\tag{14}
\]
All integrations over pieces use their summand volumes. If some strips overlap geometrically the summation is still exactly bounded by the full summed measure. There is no assumption of pairwise interior disjointness. This completes the fine-ball argument, including arbitrarily small balls at vertex boundaries or tent corners.

## 5. Deduction of the global endpoint PI inequality

Equations (13), (14), and the one-edge local estimates show that for every ball \(A=B_Y(y,r)\), \(0<r\le\operatorname{diam}Y\), there is a scalar \(c_A\) for which
\[
\int_A|f-c_A|\,d\mu\le Cr\int_{B_Y(y,Lr)}g\,d\mu .
\]
For any finite positive-measure ball, the elementary averaging bound
\[
\int_A|f-f_A|\,d\mu\le2\int_A|f-c_A|\,d\mu
\]
follows from \(|f_A-c_A|\le\operatorname{AvgInt}_A|f-c_A|\,d\mu\). Divide by \(\mu(A)>0\). The ratio \(\mu(B_Y(y,Lr))/\mu(A)\) is bounded by a constant depending on L and (3) (including enlarged radii exceeding the diameter, using total mass). We obtain (5). For r greater than the diameter the ball is all of Y; use the same bound with a fixed radius slightly above the diameter, or with a coarse reference route exactly as Section 3 with S=1, then use r larger than the diameter. To justify this without any boundary convention, the coarse proof (9)–(13) also applies directly to any larger ball: then S=1, (10) and all inclusions remain valid because the positive diameter is bounded below by the difference of top and base heights, namely at least 1.

By Hausdorff comparability and the same elementary averaging inequality, replace \(\mu\) by \(\mathcal H^q|_Y\) at the cost of controlled constants. Hölder's inequality for the normalized enlarged-ball average gives all \((1,p)\) inequalities for \(p\ge1\). This is an endpoint integrated estimate; the previously established pointwise Morrey comparison for \(p>q\) remains a distinct stronger statement in that range.

## 6. Consequence for Hilbert and Banach dimension reduction

The companion enlargement includes the original compact X isometrically, is quasiconvex, and every ball contains an isometric Euclidean q-disk of comparable radius before return to an arbitrary Banach ambient. For integer q this directly satisfies the metric uniform rectifiability criterion of quantitatively big pieces of Lipschitz and bi-Lipschitz images (Bate–Hyde–Schul, arXiv:2306.12933). The present theorem adds the \((1,1)\)-Poincaré inequality.

Use the reported OpenAI *A doubling Hilbert subset with no finite-dimensional bi-Lipschitz embedding*, September 25, 2026, Corollary 6, whose compact nonembedding subset in every infinite-dimensional real Banach space has a universal doubling constant \(\Lambda\). The primary and its formal scope note are pinned at
https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/A-doubling-Hilbert-subset-with-no-finite-dimensional-bi-Lipschitz-embedding-September-25-2026/main.pdf
and
https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/098.md .
Choose the original compact obstruction of Assouad dimension at most \(\log_2\Lambda\) in Hilbert space and apply the companion construction with any positive integer \(q>\log_2\Lambda\). Its Euclidean-coordinate extension remains Hilbert, and the resulting Y is compact, quasiconvex, Ahlfors q-regular, uniformly q-rectifiable, and supports all \((1,p)\)-Poincaré inequalities \(p\ge1\). It still admits no finite-dimensional bi-Lipschitz embedding since X remains as a subspace. Every conull subset is dense by Ahlfors regularity and would extend any such embedding to Y by completeness of the finite-dimensional normed target. Thus nonembedding survives every null deletion, while PI is asserted for Y itself.

For any prescribed infinite-dimensional Banach space use the complemented kernel of a uniformly finite-dimensional Auerbach coordinate subspace as in the companion, choose the source obstruction in that kernel, and transport the enlargement back by the linear bi-Lipschitz coordinate isomorphism. The Poincaré inequality is preserved by such a map: pulling back an upper gradient multiplies it by at most the map's Lipschitz constant and comparing the induced balls and pushed-forward measure to the Hausdorff measure uses the two bi-Lipschitz bounds. Quasiconvexity, Ahlfors regularity and uniformly bi-Lipschitz Euclidean pieces are similarly retained. The original X in the kernel is retained isometrically. All constants can be chosen in terms of q and the universal doubling constant.

We do not independently prove the original Lang–Plaut obstruction, already answered by the credited source, and do not claim priority for connected rectifiable doubling counterexamples as such (see Kang's October 2026 MathDB self-post and the companion's scope discussion). The classical PI-space counterexamples excluded from all Radon–Nikodym Banach targets are different: they cannot even embed into Hilbert space. The exact distinct geometric contribution here is the explicit isometric enlargement with *endpoint* \((1,1)\)-PI, retaining quantitative Euclidean pieces and the original metric in the larger ambient. No assertion of a topological manifold, uniform domain, or any stronger smooth structure is made.

The exact geometric companion is available at immutable repository commit [`331746315efae93423eb405eb83ce016fc5f4d19`](https://github.com/blakestone-x/math/commit/331746315efae93423eb405eb83ce016fc5f4d19), containing both the general Ahlfors extension and the finite-coordinate quasiconvex integer-dimensional construction used here.
