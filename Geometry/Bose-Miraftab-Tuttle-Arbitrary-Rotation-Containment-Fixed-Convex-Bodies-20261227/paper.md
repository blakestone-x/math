# Arbitrary rotations destroy two-point containment for all convex bodies with a flat face and even for one fixed strictly convex body

Candidate mathematical companion, 27 December 2026. Independent review and current priority screening required; no claim of first resolution of the triangle case.

## 1. Exact source and established prior answer for triangles

Prosenjit Bose, Bobby Miraftab, Tyler Tuttle, *Containment Problems in Convex Sets*, arXiv:2611.08835v1, 6 November 2026, https://arxiv.org/pdf/2611.08835v1. In §8, printed and physical p.21, the authors propose studying the case in which rotations by any angle are permitted, immediately following their positive result with a fixed triangle and its half-turn (Theorem 15). Their general setup uses a fixed planar compact convex body with the origin in its interior. The quantity is the minimum number of additional points captured by a positive homothet containing the two chosen points; the rotation extension permits translations, positive scale and arbitrary rotations. We consider closed copies, with exact boundary membership.

Important direct priority: the TrueTuring project, 9 December 2026, commit 8d10128, PR41995, has already addressed precisely the triangle case of §8 with a machine-checked Lean result, using shallow parabola samples. See https://www.trureturing.org/research/bose-2026-triangle-containment-arbitrary-rotation/ and direct theorem dossier https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Geometry/Polygons/TrianglePairContainment.html . The theorem D5.S3.Geometry.Polygons.TrianglePairContainment.exists_generalPosition_exact_pair_intersections states that for every fixed nondegenerate triangle and every sample size n≥2, one sample in general position has an empty similarity copy through every pair, also avoiding secants parallel to original edges. The proof uses one shallow parabola for all pairs, placing a suitable triangle base on the pair chord. The problem dossier explicitly leaves other convex bodies outside its settlement. We credit this earlier exact triangle answer and parabola mechanism; it is not a new result claimed below. The present extension treats all non-strictly-convex bodies (not merely polygons) and, more importantly, produces a single strictly convex body with the same zero guarantee for all finite sizes, using infinitely many different chord profiles. No claim is made for every strictly convex body: disks retain the familiar positive guarantee.

## 2. Definitions and theorem

For a full-dimensional planar compact convex body K and finite point set P of cardinality n≥2, define
\[
d_K(P)=\max_{p\ne q\in P}\ \min_{\substack{a>0,\ R\in SO(2),\,z\in\mathbb R^2\\p,q\in aRK+z}}
\bigl(|P\cap(aRK+z)|-2\bigr).
\]
The minimum is well-defined because the class contains a sufficiently large copy capturing the whole sample, and the expression takes nonnegative integer values. For every fixed K the worst-case guaranteed count is inf over all P of size n.

**Theorem A.** If K has a nontrivial line segment on its boundary, then for every n≥2 there exists one set P of n points in strictly convex position for which d_K(P)=0. In fact every pair is on the boundary of its witnessing direct-similarity copy, with no other point in the closed copy.

**Theorem B.** There is one fixed full-dimensional strictly convex compact planar body K with the origin in its interior such that for every n≥2 there exists one set P of n points in strictly convex position for which d_K(P)=0, again with every pair simultaneously on the boundary of its own witnessing copy. The body is independent of n; it has no nontrivial boundary segments. It can be constructed with an everywhere strongly convex lower graph, but its boundary need not be smooth.

In both theorems a rigid rotation of the entire sample can additionally avoid any prescribed finite collection of secant directions, without changing the conclusion, since the witness class permits all direct similarities. This includes the original finite edge-direction avoidance when K is polygonal.

## 3. Proof of Theorem A: maximal exposed face and a finite limiting argument

Choose a nontrivial boundary segment of K. It lies in a supporting line: apply the supporting hyperplane theorem to its relative midpoint, and linearity forces both endpoints to be in the supporting line. The intersection of K with the line is a maximal compact face interval with distinct endpoints A,B. Relabel the endpoints so that the body is on the left of the oriented line from A to B. After an orientation-preserving similarity we may assume A=(0,0), B=(1,0), K contained in the upper halfplane, and
\[
K\cap(\mathbb R\times\{0\})=[0,1]\times\{0\}.
\]
We can normalize in this way because replacing K by one fixed direct-similarity copy leaves its full direct-similarity family unchanged.

For epsilon>0 let \(P_\epsilon=\{p_k=(k,\epsilon k^2):1\le k\le n\}\). Strict convexity of the parabola puts all n points in convex position, with no collinear triple (the tangent at any point is strictly below all other points).

For each pair i<j there is a unique direct similarity S_{ij,epsilon} taking (0,0) to p_i and (1,0) to p_j. In complex notation it is multiplication by \(p_j-p_i\), followed by addition of p_i. Its positive scale is the chord length and its rotation has determinant +1. The copy \(S_{ij,\epsilon}K\) is on or above the pair chord and contains the endpoints on its boundary. For i<k<j the strict secant inequality puts p_k below this chord, so p_k is excluded.

For k<i or k>j, the pullback \(S_{ij,\epsilon}^{-1}p_k\) tends as epsilon↓0 to \(((k-i)/(j-i),0)\), whose first coordinate is strictly outside [0,1]. The maximal-face identity says this limit is outside K. Since K is closed, each such triple has a positive epsilon tolerance on which the pullback remains outside K. There are only finitely many triples for the chosen n, so choose one common epsilon>0 for all. Thus every pair has the required exact closed-copy intersection. This proves A. This limit proof does not require that K fit in a strip perpendicular to its exposed face, or that the two adjacent boundary arcs at the face endpoints have nonzero angles. In particular it covers arbitrarily smooth transitions from a flat face to curved boundary.

## 4. Fixed strictly convex construction: graph with many almost-flat chords and sharp endpoint support changes

For every integer n≥2 set
\[
u_n=2^{-n},\quad J_n=2^{-n}/100,\quad
\ell_n=J_n/(1000n^2),\quad v_n=u_n+\ell_n .
\]
The closed intervals I_n=[u_n,v_n] are pairwise disjoint inside (0,1). For example, v_{n+1}<2^{-(n+1)}(1+1/100000)<u_n. Define on [0,1], with r_+=max(r,0),
\[
f(x)=\frac{x^2-x}{8}
+\sum_{m=2}^{\infty}J_m
\left((x-u_m)_++(x-v_m)_+-x(2-u_m-v_m)\right).
\]
Every summand in parentheses is convex, vanishes at 0 and 1, and has absolute value and Lipschitz constant at most 2 on [0,1]. Since \(\sum J_m=1/200\), the series converges uniformly to a continuous convex function, and f is strictly convex because of the added quadratic. It satisfies f(0)=f(1)=0, f(x)<0 in (0,1), and all its one-sided derivatives belong to [−1/8−2/200,1/8+2/200]⊂(−1/2,1/2). At u_n and v_n the respective derivative jumps are exactly J_n (other terms are locally linear there since the intervals are disjoint and the only accumulation point is 0). On I_n the terms in the series are affine, including endpoint continuity, so f there has the form x²/8+ax+b exactly.

Let \(g(x)=x(1-x)\), and
\[
K_0=\{(x,y):0\le x\le1,\ f(x)\le y\le g(x)\}.
\]
It is compact and convex with nonempty interior. It is strictly convex: for two different first coordinates, the strict convexity of f and strict concavity of g put every nontrivial convex combination strictly between the graphs at a first coordinate in (0,1); for the same first coordinate and different y, that coordinate necessarily belongs to (0,1), since each endpoint fiber is a singleton, and each nontrivial combination is again strictly between the graphs. These strict inequalities give actual interior points in the plane. Translate K_0 by −(1/2,0) to obtain K with origin in its interior; the direct-similarity family is unchanged. No segment on the boundary is used in this construction.

Fix n and take the chord of the lower graph from A_n=(u_n,f(u_n)) to B_n=(v_n,f(v_n)). Write a for its slope; |a|<1/2 by the uniform Lipschitz bound. Normalize by the orientation-preserving similarity T_n taking A_n to (0,0), B_n to (1,0). In coordinates,
\[
X=\frac{(x-u_n)+a(y-f(u_n))}{\ell_n(1+a^2)},\qquad
Y=\frac{(y-f(u_n))-a(x-u_n)}{\ell_n(1+a^2)} .
\]
The normalized body \(C_n=T_n K_0\) has the following three global constraints:
\[
Y\ge -\ell_n/32,\qquad
Y\ge \sigma^-_n X,\qquad
Y\ge \sigma^+_n(X-1),
\tag{1}
\]
where \(\sigma^-_n\le -J_n/2\) and \(\sigma^+_n\ge J_n/2\).

To establish the first, let L_n(x) denote the original affine chord through A_n,B_n. Convexity gives f(x)≥L_n(x) outside I_n. Within I_n the quadratic identity gives \(f(x)-L_n(x)=(x-u_n)(x-v_n)/8\ge-\ell_n^2/32\). Since y≥f(x), divide by \(\ell_n(1+a^2)\) to obtain the first bound throughout K_0.

For the second, the line with slope b_-=f'_-(u_n) through A_n is globally supporting to the epigraph of f. The chord slope a≥f'_+(u_n)=b_-+J_n by convexity. The transformed line slope is
\[
\sigma^-_n=(b_--a)/(1+ab_-).
\]
Since |b_-|,|a|<1/2, the denominator is positive and less than 2, giving \(\sigma^-_n\le-J_n/2\). The halfplane y≥support is transformed to Y≥σ^-_n X because the coefficient of Y in the original inequality after inverse rotation is positive (1+ab_->0). The third bound follows the same way with slope b_+=f'_+(v_n), which is at least a+J_n, and the supporting line through B_n. This proves (1). In the normalized body both chord endpoints are boundary points but the intervening open chord lies strictly inside, as required by strict convexity; the inequalities do not pretend that the chord itself is a face.

## 5. One sample per size, all pair witnesses for this same body

Use \(\epsilon=\epsilon_n=J_n/(100n)\) and \(P_n=\{p_k=(k,\epsilon k^2):1\le k\le n\}\). Fix i<j and normalize its chord to (0,0),(1,0), using the direct similarity U_{ij}=S_{ij,epsilon}^{-1} with d=j−i and m=epsilon(i+j). For any k the normalized coordinates are
\[
X_k=\frac{(k-i)[1+m\epsilon(k+i)]}{d(1+m^2)},\qquad
Y_k=\frac{\epsilon(k-i)(k-j)}{d(1+m^2)}.
\tag{2}
\]
Also directly,
\[
X_k-1=\frac{(k-j)[1+m\epsilon(k+j)]}{d(1+m^2)}.
\tag{3}
\]
The common denominator is positive, and m≥0 with \(m\le2\epsilon n=J_n/50<1\). Thus indices outside the pair interval satisfy X_k<0 or X_k>1 as appropriate.

For i<k<j the integer product \((k-i)(j-k)\ge1\), d≤n, and 1+m²≤2, so
\[
Y_k\le -\epsilon/(2n)=-J_n/(200n^2)<-J_n/(32000n^2)=-\ell_n/32.
\]
This strictly violates the first constraint of (1), excluding all intermediate indices.

For k<i, Y_k>0 and X_k<0. Divide (2) to obtain
\[
Y_k/(-X_k)=\epsilon(j-k)/(1+m\epsilon(k+i))\le \epsilon n=J_n/100.
\]
But the second constraint in (1) implies \(Y_k\ge (J_n/2)(-X_k)\) for X_k<0. Hence p_k's pullback lies strictly outside C_n. For k>j, (2)–(3) give \(Y_k/(X_k-1)=\epsilon(k-i)/(1+m\epsilon(k+j))\le J_n/100\), contradicting the third constraint in the same way.

All k other than i,j have now been excluded, and U_{ij}p_i=(0,0), U_{ij}p_j=(1,0) belong to C_n's boundary. Consequently the direct similarity \(U_{ij}^{-1}T_n\) applied to K_0 (or composed with the fixed translation for K) intersects P_n in exactly \(\{p_i,p_j\}\). Both maps are orientation-preserving and have positive scales. The construction works for every finite n with the same K_0 and all pairs of the common P_n. The exclusion margins are strict, including boundary exclusions, and n=2 follows directly even though there are no other indices. This proves B.

## 6. Scope, priority, and further question

Theorem A extends the earlier explicit triangle/parabola mechanism to every non-strictly-convex compact planar body, using the maximal exposed face rather than a finite polygon vertex estimate. Theorem B does not follow by outer approximation of a fixed triangle: its fixed strictly convex body must work for arbitrarily large n, which uses a countable sequence of chord patches with within-chord sag negligible compared with the endpoint slope gap and required sample geometry. It is a strictly convex counterexample to a positive containment fraction allowed to depend on the fixed K. It does not contradict the positive disk theorem or the source fixed-orientation theorems. It shows that strict convexity alone cannot rescue the rotation extension. Whether additional uniform curvature hypotheses (e.g. smoothness and uniformly positive curvature) restore a positive shape-dependent fraction is not resolved here. No smooth-boundary or universal all-body classification claim.

The source's Theorems 1 and 3 concern *fixed* orientation, with strictly convex bound about n/5 and general bound about n/(6e). For closed copies, any correct strictly-convex fixed-orientation bound at any n transfers to arbitrary compact convex K by outer strictly-convex Hausdorff approximation and a finite pair subsequence: a fixed copy aK+z containing the chosen pair is contained in aK_j+z, and all finitely many sample points outside the former remain outside the latter eventually. Thus no loss in this one-sided closed-copy setting. This observation is prior-derived from the source and not needed for A or B; the exact small-n/off-by-one wording in source Theorem1 cannot literally hold when n=2. We do not assert the same transfer for interior-only counts or the two-sided boundary theorem, and no further named result is claimed for this observation.

Current primary source v1 and §8 directly inspected; repository exact-ID query 2611.08835 and Bose homothet returned no direct source packet (default branch snapshot f4a451d0339817ff1c1569e84c6ed8976891cbc5 at query). Focused conventional and public proof-tracker queries retrieved the TrueTuring exact prior above, which is expressly limited to triangles, plus source and older fixed-orientation literature; no exact fixed strictly convex counterexample was identified in those hits. This is provisional, not settled priority. Explicit independent cold review required. No public edits.
