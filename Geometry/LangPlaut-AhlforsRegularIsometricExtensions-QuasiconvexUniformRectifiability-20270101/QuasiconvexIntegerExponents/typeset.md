# Quasiconvex Ahlfors-regular enlargements with uniformly Euclidean pieces

Blake Stone — January 1, 2027

## Abstract

Every compact metric space X of finite Assouad dimension has an isometric enlargement to a compact quasiconvex Ahlfors q-regular metric space, for every integer q strictly exceeding its Assouad dimension. Each ball of the enlargement contains an isometric Euclidean q-ball of comparable radius. If X is embedded isometrically in a real Hilbert space H, the enlargement lies in H with finitely many Euclidean coordinates appended. A quantitative separation coloring of a dyadic net graph gives finitely many coordinates in which to separate edges, including at arbitrarily small scales. As an application of OpenAI's September 2026 compact Lang–Plaut counterexample, every infinite-dimensional real Banach space contains compact quasiconvex Ahlfors q-regular uniformly q-rectifiable subsets (for all integers q above a universal threshold) that admit no bi-Lipschitz embedding into any finite-dimensional normed space, even after removal of any null set. The Hilbert examples have isometric Euclidean pieces at every location and scale. The underlying nonembedding input, not proved here, is explicitly credited.

## 1. The enlargement theorem

Let X be a nonempty compact metric space, let q be a positive integer and suppose that \(\dim_A X<q\). By the definition of Assouad dimension there are \(0<a<q\) and \(C_a\) such that every ball of radius R about a point of X has an s-ball cover of size at most \(C_a(R/s)^a\) for \(0<s\le R\). If the dimension is zero we may choose any positive such a. All constants below depend only on \(q,a,C_a\), apart from fixed numerical constants.

**Theorem.** Suppose X is embedded isometrically into a real normed space B. There exists an integer M bounded in terms of \(q,C_a,a\), and a compact subset
\[
Y\subset B\oplus_2\mathbf R^M
\]
containing the original X isometrically, satisfying the following properties.

1. Y is quasiconvex in its indicated norm distance: any two points are joined within Y by a rectifiable curve whose length is at most a constant times their distance.
2. Y is Ahlfors q-regular with respect to its q-dimensional Hausdorff measure. In particular the embedded X is a closed null subset.
3. Every ball of radius \(0<r\le\operatorname{diam}Y\) in Y contains a uniformly bi-Lipschitz image of a Euclidean closed q-ball of radius \(c r\), with uniform bi-Lipschitz constants.

If B is Hilbert the images in (3) can be chosen isometric. The finite-coordinate space is a Euclidean direct sum: \(\|(b,\xi)\|=(\|b\|_B^2+|\xi|^2)^{1/2}\). The number of coordinates includes a q-dependent Euclidean fiber, so the asserted bound for M is \(M\le N(a,C_a)+q\), where N does not depend on q.

In particular this theorem holds for every compact metric X by using its elementary isometric embedding into the Banach space \(C(X)\), \(x\mapsto [z\mapsto d_X(x,z)]\). The theorem requires only the normed-space embedding of X, not completeness of B.

We prove the theorem directly. By a simultaneous rescaling normalize the diameter of X to at most 1 (a singleton is allowed). This normalization will be reversed in the final embedding.

## 2. A dyadic graph, with colors

Let \(\mathcal S=\{2^{-j}:j=0,1,\ldots\}\). For each s in \(\mathcal S\) let \(A_s\) be a finite maximal s-separated subset of X. It is an s-net. A basic counting estimate is
\[
\#(A_s\cap B_X(x,R))\le C \max(1,(R/s)^a),\qquad x\in X,\ R>0 .
\tag{1}
\]
Indeed cover the ball, enlarged to radius at least s, by balls of radius s/3; each contains at most one anchor. If a ball is centered in the larger normed space instead, the same estimate with radius doubled holds whenever it meets X, by recentering on any point of X in that ball. This also applies to a ball with only one anchor as its point of recentering.

Make a vertex \(v=(x,s)\) for each \(x\in A_s\). The ambient coordinates of this vertex are initially its B-coordinate x and height s. Two types of undirected graph edges will be used:
- At each height s, join distinct anchors whose B-distance is at most \(8s\).
- At each s<1, for each anchor \(x\in A_s\), choose a parent \(p_s(x)\in A_{2s}\) with distance at most \(2s\), and join \((x,s)\) to \((p_s(x),2s)\).

The scale of an edge is s for either type (the lower height for a parent edge). For each edge choose one anchor at its lower height as representative; for a horizontal edge choose either endpoint once and for all. The number of scale-s edges represented by any anchor is uniformly bounded: there is at most one parent edge with this child, and the number of horizontal neighbors is bounded by (1) with R=8s. Each scale-s edge joins distinct vertices in \(B\oplus_2\mathbf R\). The distance of its endpoints is at least s, by separation at equal height or by the height difference, and at most \(8s\) for horizontal edges and \(\sqrt5s\) for parent edges. Thus uniformly it lies in \([s,8s]\).

For each fixed s color the scale-s edges so that distinct edges with representatives at B-distance at most \(40s\) have different colors. The conflict graph has bounded degree \(D=D(a,C_a)\), by (1) and the uniform bound on represented edges. Since it is finite it admits a greedy coloring with at most D+1 colors. At scales \(s=2^{-j}\) of different parity j use disjoint palettes even if the numerical colors are the same. We obtain one palette of \(P=2(D+1)\) possible colors. Write \(e_c\) for the unit coordinate vectors of \(\mathbf R^P\).

The role of this coloring is not graph properness at all scales; rather, any two sufficiently close points on distinct edges of comparable scale will lie on different color axes, unless they are at their vertices. This is essential for metric quasiconvexity, and avoids using infinitely many orthogonal directions.

## 3. Strips in a finite-coordinate enlargement

Use the ambient normed space
\[
\mathcal B=B\oplus_2\mathbf R_{\rm height}\oplus_2\mathbf R^P_{\rm color}\oplus_2\mathbf R^{q-1}_{\rm fiber}.
\]
Here \(q=1\) means the last space is the zero space. For a scale-s graph edge e with vertices \(v=(x,h), w=(x',h')\), give it the centerline
\[
\gamma_e(u)=\big((1-u)x+ux',(1-u)h+uh',\,2s\min(u,1-u)e_{c(e)}\big),\quad 0\le u\le1 .
\tag{2}
\]
This is a two-segment path in the first three coordinates. Each half has length between s and \(5s\): the projection to the first two coordinates has length between s/2 and 4s, and the color-coordinate change is s. This uses the Euclidean sum norm, so remains exact for an arbitrary B.

Put a common closed Euclidean \((q-1)\)-ball of radius s in the last coordinates all along this path, producing the strip
\[
S_e=\{(\gamma_e(u),z):0\le u\le1,\ |z|\le s\}.
\tag{3}
\]
The zero-dimensional fiber is a singleton. Each half of a strip, with its induced metric, is isometric to \([0,\ell]\times\overline B^{q-1}(0,s)\) in the Euclidean q-dimensional metric, where \(s\le\ell\le5s\). Indeed the first-coordinate difference along that half is a scalar multiple of one fixed normed-space vector, so its norm is length times the parameter difference and the last coordinate is an orthogonal Euclidean sum. Thus this assertion actually holds in every \(\mathcal B\) before returning to an original Banach ambient. Every strip is compact and path connected.

Define
\[
X_0=\{(x,0,0,0):x\in X\},\qquad
Y=X_0\cup\bigcup_e S_e .
\tag{4}
\]
Every graph vertex, equipped with zero color and fiber, belongs to some strip: a non-top vertex has its parent link, and at height 1 all vertices are mutually joined if there is more than one. If there is exactly one top vertex, it receives at least one child from scale 1/2. At any vertex, coincident endpoint disks from incident strips have the same last-coordinate center; their radii may differ.

All B-coordinates lie in the convex hull of X of diameter at most 1, heights in [0,1], color norms at most 1, and fiber norms at most 1. Consequently \(0<\operatorname{diam}Y\le4\). A sequence in strips with scales bounded below has a subsequence in one of finitely many compact strips. If the scales tend to zero, each point is at distance \(O(s)\) from the embedded representative anchor in \(X_0\), so compactness of X yields a subsequence converging to a point of \(X_0\). A sequence in \(X_0\) itself also has a convergent subsequence. Thus Y is compact without requiring compactness of the ambient convex hull.

The vertices and strips lie in \(M=1+P+(q-1)=P+q\) added coordinates. Rescaling the entire construction, including these coordinates, returns an isometric copy of the original X.

## 4. All ball measures and Euclidean pieces

Let \(\mu\) be the sum, over both halves of every strip, of the corresponding q-dimensional Euclidean volumes pushed forward by their isometries. We allow multiplicities at overlaps; this defines a Borel measure. Each edge contributes between \(c_q s^q\) and \(C_q s^q\), and each level has \(O(s^{-a})\) edges. Hence the sum is finite. No mass is assigned to X by this definition since the positive heights of strips exclude \(X_0\).

We will prove for all \(y\in Y\) and \(0<r\le\operatorname{diam}Y\)
\[
c r^q\le\mu(B_Y(y,r))\le C r^q,
\tag{5}
\]
and simultaneously that each such ball contains an isometric Euclidean q-ball of radius \(cr\).

Write t for the height of y, either zero on \(X_0\) or positive in a strip. A scale-s strip has height in \([s,2s]\), and every point in it has B-coordinate at distance at most \(8s\) from its representative. For the upper bound when \(r<t/8\), an intersecting strip has scale satisfying
\[
(t-r)/2\le s\le t+r ,
\]
so there are only a bounded number of possible scales \(s\asymp t\). Its representative lies within \(r+8s=O(t)\) of the B-coordinate of y. By (1), after recentering, there are \(O(1)\) representatives at each such scale, and \(O(1)\) edges per representative. In any single half-strip the intersection with the radius-r ambient ball, if nonempty, is contained in its radius-\(2r\) intrinsic Euclidean ball about any point of that intersection, by the ambient triangle inequality and the isometry on that half-strip. Thus it contributes at most \(C_qr^q\). Summation proves the upper bound in this case.

When \(r\ge t/8\), including the case t=0, intersecting strips have scale \(s\le t+r\le9r\); their representatives are within \(r+8s\le73r\) of the B-coordinate of the center. Equation (1) bounds the number of candidates at a given scale by \(C\max(1,(r/s)^a)\), with the constant absorbing the factor 73. The finitely many dyadic scales in \((r,9r]\) contribute \(O(r^q)\), and the smaller scales contribute at most
\[
C r^a\sum_{s\in\mathcal S,\ s\le r}s^{q-a}=O(r^q)
\]
because q>a. This proves the other upper bound of (5).

For the lower bound consider first t>0 and \(r\le100t\). Choose a strip containing y; its scale \(s\ge t/2\ge r/200\). Choose either half of that strip containing y (at the kink either will do). The half is isometric to \([0,\ell]\times\overline B^{q-1}(0,s)\), \(\ell\ge s\). For
\[
u=\min(r/8,s/4)
\]
move the interval coordinate of y into \([u,\ell-u]\) by distance at most u, and move its fiber coordinate into the concentric disk of radius \(s-u\) by distance at most u (no move for a zero-dimensional fiber). The Euclidean q-ball of radius u about the new center belongs to the cylinder and its points have intrinsic, hence ambient, distance at most \((\sqrt2+1)u<r\) from y. Since \(u\ge r/800\), this supplies an isometric q-disk and at least its volume under the corresponding half-strip measure.

Otherwise \(t<r/100\) (possibly zero). Choose a point \(x\in X\) that is the representative anchor of one strip containing y if t>0, and the point itself if t=0. The distance from y to \((x,0,0,0)\) is at most \(12t\): the B-coordinate error is at most \(8s\le8t\), height t, color and fiber norms at most s≤t. Choose a dyadic scale \(h\in[r/64,r/32]\); since the diameter is at most 4, \(h\le1/8<1\). Choose an anchor \(x'\in A_h\) within h of x and use its parent edge. Its entire strip is within distance \(7h\) of \((x,0,0,0)\): the B-coordinate is within \(h+2h=3h\), height at most \(2h\), and color and fiber each at most h. Consequently the entire strip is contained in the original radius-r ball, since \(12t+7h<r\). Either half contains an isometric q-ball of radius \(h/4\) and has volume \(\gtrsim h^q\). This establishes (5) and the embedded disk property at every center including every point of \(X_0\).

Since (5) holds on the compact metric space, the usual mass-distribution and covering arguments compare \(\mu\) and \(\mathcal H^q|_Y\) on all Borel sets: for the lower measure bound on Hausdorff measure use \(\mu(U)\lesssim(\operatorname{diam}U)^q\), and for the opposite use a disjoint-ball selection at arbitrarily fine radii with \(\mu(B)\gtrsim r^q\) and outer regularity. Thus Ahlfors regularity holds in Hausdorff measure. Alternatively the lower bound follows immediately from the embedded disks and the upper from the upper bound just proved and the standard covering argument. Also \(X_0\) has zero q-Hausdorff measure since its s-ball covers have size \(O(s^{-a})\) and a<q.

## 5. Quasiconvexity: the vertex graph

Write \(d_0\) for the norm metric in the first two ambient coordinates. For two distinct graph vertices \(v=(x,s)\), \(w=(x',s')\), let \(\delta=d_0(v,w)>0\). Then \(\max(s,s')\le2\delta\). Indeed if s=s', distinct anchors have distance at least s; if \(s\ne s'\), dyadic heights differ by at least half their maximum.

Choose a dyadic scale \(S\) at least \(\max(s,s')\) with \(\delta\le S<2\delta\), unless these conditions would require S>1, in which case choose S=1; to guarantee existence in the first case one may take the smallest dyadic scale at least \(\max(s,s',\delta)\), which satisfies \(S<4\delta\). If S=1 then \(S\le4\delta\) as well. Ascend parent edges from v and w to anchors at height S. Their centerline lengths by (2) are at most \(10\sum_{s\le h<S}h\le10S\) each. Their B-coordinate displacements are at most \(2\sum_{h<S}h\le2S\) each.

If S<1, the two resulting anchors have B-distance at most \(\delta+4S\le5S\); if S=1 all anchors are at distance at most 1 anyway. Thus the pair is equal or joined by a horizontal edge of scale S. Traverse its centerline (length \(\le10S\)). This provides within the zero-fiber union of strips a path between the original graph vertices of length \(\le30S\le120\delta\). The norm distance of vertices in the full space equals \(d_0\), so we have a uniform graph-vertex quasiconvexity estimate.

## 6. Quasiconvexity: arbitrary strip points

Let \(y=(\gamma_e(u),z)\in S_e\) and \(y'=(\gamma_{e'}(u'),z')\in S_{e'}\), and let \(\delta=\|y-y'\|>0\). The choice of strips containing the points may be arbitrary at overlaps. Write s,s' for their respective scales and \(S=\max(s,s')\). We construct a path of length at most \(C\delta\) by three cases.

**Case I: the same edge.** If \(e=e'\), their first-two-coordinate difference has norm
\[
|u-u'|d_0(v,w)\ge s|u-u'|.
\]
The length of the portion of the tent path between them is at most \(10s|u-u'|\), even if it crosses the apex, because each half has length at most 5s over a parameter interval of length 1/2. Move along this tent at the fixed fiber z and then along the fiber disk to z'. This is a strip path of length at most \(10\delta+\delta=11\delta\). Thus the kink poses no small-distance problem.

**Case II: coarse separation.** Suppose \(e\ne e'\) and \(\delta\ge S/1000\). Move each point along its fiber disk to zero fiber and then along its own tent to either endpoint. Each such move has length \(O(S)\le O(\delta)\). The two reached graph vertices have mutual norm distance at most \(O(\delta)\) by the triangle inequality. Use the vertex estimate of Section 5 between them and reverse the second initial move. Total length is \(O(\delta)\).

**Case III: distinct edges at small separation.** Assume \(e\ne e'\) and \(\delta<S/1000\). Since the heights in a scale-s edge belong to \([s,2s]\), the scale ratio is at most 2: if the smaller scale were at most \(S/4\), the heights would differ by at least \(S/2\), contradicting \(\delta<S/1000\).

If s≠s', the two adjacent dyadic levels have distinct parity, hence colors from disjoint palettes. If s=s'=S and the two edges have the same color, their representative B-distance is greater than \(40S\). Every point of each strip has B-distance at most \(8S\) from its representative, so the two selected points would be at distance greater than \(24S\), again impossible. Therefore in the small-separation case the two distinct edges necessarily have different colors.

The two color vectors belong to distinct orthogonal coordinate axes; each of their norms is bounded by \(\delta\). For a scale-s tent, color norm \(b=2s\min(u,1-u)\) precisely measures distance in the parameter from the nearer endpoint. The portion of tent to that endpoint has length at most \(5b\), since one half's length is at most \(5s\). Thus the first point can be brought to its nearest graph vertex with its fiber coordinate z unchanged, at length at most \(5\delta\), and similarly the second with z'. Call these vertices v,w (before adjoining their fibers). Their distance in the first two coordinates satisfies \(d_0(v,w)\le11\delta\): use projection of the two short paths and the original point-to-point distance. Their heights are chosen from \(\{S/2,S,2S\}\). Distinct vertices at these heights have distance at least \(S/2\), by same-level separation and distinct-height gaps. But \(11\delta<S/2\). Therefore the two nearest vertices coincide.

At the common vertex the incident strip endpoint disks are concentric in the common fiber coordinates, of radii s and s'. Their union contains the straight segment between z and z' (the larger disk contains both). Connect the endpoint fibers along this segment, of length \(|z-z'|\le\delta\), and follow the second short path in reverse. This remains in Y and has total length at most \(11\delta\). In particular none of the possible near crossings in the B-coordinate projection creates a metric shortcut that defeats quasiconvexity.

These cases prove uniform quasiconvexity for all points in the union of positive-height strips. The norm metric on Y is inherited, and Y is compact. Every \(x\in X_0\) is the limit of graph vertices with zero extra coordinates except height (choose an anchor in the scale-s net at distance ≤s). Thus the positive-height strip union is dense in Y. For any two points of Y choose approximating positive-height endpoints. The curves just constructed have lengths bounded by a uniform constant times the approximating distances. Parametrize each curve on [0,1] with constant speed, allowing stationary segments if necessary. The family is equicontinuous with bounded speeds in the compact target; by Arzelà–Ascoli a subsequence converges uniformly to a curve in Y with the desired endpoints and Lipschitz constant at most \(C\) times their limiting distance. In particular its length satisfies the claimed quasiconvex bound. The identical-point case uses a constant curve.

This completes the proof of the enlargement theorem. In the Euclidean-sum extension over any B the local images are in fact isometric, as shown in Section 3. The weaker uniformly bi-Lipschitz statement is useful for placing the construction back in a prescribed infinite-dimensional Banach space.

## 7. Application to the 2026 Lang–Plaut counterexample

Lang and Plaut, *Bilipschitz embeddings of metric spaces into space forms*, Geometriae Dedicata 87 (2001), 285–307, DOI 10.1023/A:1012093209450, Question 2.4, asked about bi-Lipschitz finite-dimensional reduction of doubling subsets of Hilbert space. OpenAI, *A doubling Hilbert subset with no finite-dimensional bi-Lipschitz embedding*, September 25, 2026, answers the original question negatively. We invoke exactly its compact version, Corollary 6, with its universal doubling constant for every infinite-dimensional real Banach space, as stated in the pinned primary manuscript and its formal scope note:

https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/A-doubling-Hilbert-subset-with-no-finite-dimensional-bi-Lipschitz-embedding-September-25-2026/main.pdf

https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/098.md

If \(\Lambda\) is the universal doubling constant, repeated ball-halving bounds Assouad dimension by \(\log_2\Lambda\); set \(q_0=\log_2\Lambda\). For any integer \(q>q_0\), choose \(a\) strictly between \(q_0\) and q, and use the uniform covering constants obtained from the same ball-halving. Hence the number of added coordinates and quantitative constants above can be taken to depend only on q and the universal source constant.

Choose a compact nonembedding subset X in a Hilbert space, and apply the theorem. Its extension is in a Hilbert direct sum with finitely many Euclidean coordinates, and remains nonembeddable into any finite-dimensional normed space because any such map restricts to one of X. The space is Ahlfors q-regular and quasiconvex, and every ball contains an isometric Euclidean q-disk of comparable radius. In particular it satisfies both metric big pieces of Lipschitz images and of bi-Lipschitz images. For the first condition, the isometric disk map extends to the entire radius-r Euclidean disk by first projecting nonexpansively onto the smaller disk; the center and image can be translated in the Euclidean parameter domain. Thus it meets the usual metric uniform-q-rectifiability criterion quantitatively. See Bate–Hyde–Schul, *Uniformly rectifiable metric spaces: Lipschitz images, bi-lateral weak geometric lemma and corona decompositions*, arXiv:2306.12933, for this formulation. We do not assert a Poincaré inequality or topological-manifold structure.

To place such a space inside any prescribed infinite-dimensional real Banach space B, let \(M=P+q\) be the uniform coordinate bound obtained above. Choose an M-dimensional subspace V with an Auerbach basis \(v_1,\ldots,v_M\). Its norm-one biorthogonal functionals extend to B by Hahn–Banach and give a bounded projection \(P_V:B\to V\) of norm at most M. Its kernel \(B_0\) is a closed infinite-dimensional Banach space. Apply the source compact obstruction in \(B_0\) and the enlargement theorem in \(B_0\oplus_2\mathbf R^M\) (unused coordinates may be padded). The map
\[
(b,\xi)\longmapsto b+\sum_{i=1}^M \xi_i v_i
\]
is a linear isomorphism into B with bi-Lipschitz constants bounded solely by M: for example \(\|\sum \xi_i v_i\|\le\sqrt M|\xi|\), and the coordinate functionals bound each \(|\xi_i|\) by the norm of the output, while \(\|b\|\le(1+M)\) times that norm. It is isometric on the original \(B_0\) copy. Therefore its image is compact, quasiconvex, Ahlfors q-regular and has big pieces of uniformly bi-Lipschitz Euclidean disks in each ball, all with controlled constants. Quasiconvexity follows by the two Lipschitz bounds on endpoints and curve lengths; Ahlfors regularity and the disk condition follow from the standard bi-Lipschitz ball inclusion and Hausdorff measure comparison (for radii comparable to the diameter, use a ball of fixed comparable radius). Thus the same universal q range is available in each prescribed infinite-dimensional Banach ambient.

Finally let E be any conull subset of Y in its q-Hausdorff measure. Every ball has positive measure, so E is dense. A bi-Lipschitz map from E into a finite-dimensional normed space extends uniquely to Y by completeness of the target, and both Lipschitz inequalities pass to limits. It would contradict nonembedding of Y. Thus even an arbitrarily chosen conull subset cannot be embedded in finite dimensions. The quasiconvex property here is a statement about Y itself; we do not require it to survive arbitrary null deletion.

## 8. Prior scope and distinctions

The companion isometric Ahlfors regular extension using separated dyadic model copies allows all real \(q>\dim_A X\), but is generally disconnected. The present integer-dimensional construction replaces those copies with finite-coordinate colored graph strips, retaining every-ball Euclidean pieces and adding quantitative quasiconvexity. No claim is made here about noninteger q in the connected version.

The use of scaled regular pieces has a historical analogue in Järvenpää et al., *Packing dimension and Ahlfors regularity of porous sets in metric spaces*, Theorem 5.3, https://cc.oulu.fi/~vsuomala/jjkrrs.pdf. That theorem starts with a complete s-regular ambient space and characterizes uniformly porous subsets through containment in a t-regular set for some t<s; its construction attaches regular measures in holes. It is not the arbitrary-doubling enlargement theorem proved here with prescribed integer q and quantitative quasiconvexity.

A related October 2026 author submission by Kang on MathDB, https://mathdb.com/p/b2b22d91b14b/bi-lipschitz-embeddings-hilbert-spaces-vs-finite-dimensional, advertises a conditional connected rectifiable doubling curve with no such finite-dimensional embedding, linked to a Zenodo record 10.5281/zenodo.23432132. We do not claim priority for connected doubling counterexamples as such or for the original Lang–Plaut question. The submission's advertised scope does not assert Ahlfors regularity, quasiconvexity, or every-ball quantitatively isometric Euclidean q-pieces; the full linked record was not accessible in our source check. The theorem proved here is the exact isometric enlargement and its stronger simultaneous metric regularity properties. Any broader prior claim should be compared against that precise statement.

No nonembedding theorem is independently reproved. Its use here is a logically explicit downstream application; the geometric enlargement theorem, including the graph coloring and close-point estimates, is independent of that input.
