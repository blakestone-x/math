# Poincaré inequalities on the quasiconvex regular enlargements

Blake Stone — January 1, 2027

## Abstract

The finite-coordinate colored-strip enlargement theorem gives a compact quasiconvex Ahlfors q-regular extension of every compact space of Assouad dimension strictly below the positive integer q. We prove that the same enlarged metric measure space satisfies a global pointwise Morrey inequality and hence a \((1,p)\)-Poincaré inequality for every real \(p>q\). This is not inferred from quasiconvexity alone: it uses the isometric Euclidean half-strips, the separation of differently colored edges, the shared endpoint fiber disks, and a geometric-scale bound on parent paths. Applied to the reported 2026 compact Lang–Plaut obstruction, this gives compact Ahlfors regular uniformly rectifiable PI subsets of Hilbert space, and of every infinite-dimensional real Banach space, which admit no bi-Lipschitz embedding into any finite-dimensional normed space. The nonembedding input and the base enlargement theorem are explicitly credited. No Poincaré claim at the endpoint \(p=q\) or below is made.


In this typeset edition, \(\operatorname{AvgInt}_A f\,d\mu=\mu(A)^{-1}\int_A f\,d\mu\) denotes the normalized integral.

## 1. Setting and result

We use the precise construction from the companion, *Quasiconvex Ahlfors-regular enlargements with uniformly Euclidean pieces*, Sections 2–6. For a compact space \(X\) with \(\dim_A X<q\), embedded in a real normed space \(B\), that construction gives a compact subset \(Y\) of a finite Euclidean-coordinate direct sum over B. The notation below is recalled to specify exactly what is needed.

At each dyadic scale \(s=2^{-j}\), the scale-s graph vertices use an s-net of X at height s. Its parent edges ascend from s to \(2s\), with B-distance displacement at most \(2s\). Horizontal edges join same-height distinct anchors within \(8s\). The centerline of each edge is a two-piece tent raised by s in a coordinate indexed by its color, with distinct palettes at neighboring scales and a bounded-degree conflict coloring at each scale. Its scale-s strip is the product of the centerline with a common \((q-1)\)-dimensional closed Euclidean disk of radius s in the extra fiber coordinates. Each half-strip is isometric to the Euclidean cylinder
\[
[0,\ell]\times \overline B^{q-1}(0,s),\qquad s\le\ell\le5s .
\tag{1}
\]
When \(q=1\) the fiber is a singleton. Incident strips have concentric fiber disks at a shared endpoint. The union of all these strips with the original X at height zero is Y. The measure \(\mu\) is the sum over the Euclidean q-volumes of all half-strips (with allowed multiplicities at overlaps); it is comparable to \(\mathcal H^q|_Y\), and
\[
c r^q\le\mu(B_Y(y,r))\le C r^q
\quad (y\in Y,\ 0<r\le\operatorname{diam}Y).
\tag{2}
\]
The set \(X\) at height zero is null and is contained in the closure of the positive-height strips.

Use the usual metric upper-gradient convention: a nonnegative Borel function \(g\) is an upper gradient of a real function \(f\) if for every rectifiable curve \(\gamma\) in Y,
\[
|f(\gamma(0))-f(\gamma(1))|\le \int_\gamma g\,ds.
\tag{3}
\]
The integrals may be infinite.

**Theorem.** For every real \(p>q\) there are constants \(C,L<\infty\) such that every real Lipschitz function \(f\) on Y, every upper gradient \(g\) of \(f\), and all distinct \(y,y'\in Y\) satisfy
\[
|f(y)-f(y')|
 \le C\,d(y,y')^{1-q/p}
 \left(\int_{B_Y(y,Ld(y,y'))}g^p\,d\mu\right)^{1/p}.
\tag{4}
\]
Constants depend only on p, q, the intermediate Assouad exponent, and the Assouad covering constant used in the base enlargement construction. Consequently \(Y\) satisfies the global \((1,p)\)-Poincaré inequality
\[
\operatorname{AvgInt}_{B_Y(y,r)} |f-f_{B_Y(y,r)}|\,d\mu
 \le C'\,r
 \left(\operatorname{AvgInt}_{B_Y(y,L'r)}g^p\,d\mu\right)^{1/p},
\tag{5}
\]
where \(f_A=\operatorname{AvgInt}_A f\,d\mu\), with a fixed dilation \(L'\), for all balls of positive radius. The inequality also holds with \(\mathcal H^q|_Y\) in place of \(\mu\).

We use the usual Lipschitz-test version of the Poincaré inequality on a doubling metric measure space; equivalent formulations using all integrable functions and weak upper gradients in complete doubling PI spaces are not needed for the proof. For general terminology and this standard Lipschitz-test formulation see Heinonen–Koskela–Shanmugalingam–Tyson, *Sobolev Spaces on Metric Measure Spaces* (Cambridge University Press, 2015), and the overview *Geometric characterizations of PI spaces: An overview of some modern techniques* (2025), section on pointwise Poincaré inequalities. Our proof is direct and does not invoke an implication from quasiconvexity to PI.

## 2. Uniform local Morrey estimate inside a half-strip

Let \(T=[0,\ell]\times\overline B^{q-1}(0,s)\subset\mathbb R^q\) with \(s\le\ell\le5s\). Let \(x,x'\in T\) and \(d=|x-x'|>0\); then \(d\le6s\). We claim
\[
|f(x)-f(x')|\le C_{q,p}d^{1-q/p}
\left(\int_{T\cap B(x,4d)}g(w)^p\,dw\right)^{1/p}
\tag{6}
\]
when f is Lipschitz on T and its differences along segments in T obey (3) with their Euclidean lengths.

Choose \(u=\min(d/8,s/4)\ge d/24\). Move the interval and fiber coordinates of x inward by distances at most u each, as in the disk argument of the companion, obtaining a point \(\bar x\) with \(\overline B(\bar x,u)\subset T\) and \(|\bar x-x|\le\sqrt2u\). Let \(D=B(\bar x,u)\). Then \(D\subset B(x,d/2)\), \(|D|\ge c_qd^q\) and \(D\subset B(x',2d)\). Convexity of T ensures all segments from either point to a point in D belong to T. All these segments are contained in \(B(x,4d)\). From (3), averaging their endpoint differences gives
\[
|f(x)-f(x')|
 \le |D|^{-1}\int_D
 \left(\int_{[x,w]}g\,ds+\int_{[x',w]}g\,ds\right)dw .
\tag{7}
\]
For either initial point \(v\in\{x,x'\}\), extend \(g\mathbf1_{T\cap B(x,4d)}\) by zero to \(\mathbb R^q\). Using polar coordinates about v and Tonelli, the integral of segment integrals over \(w\in D\) is at most the corresponding integral over \(w\in B(v,2d)\), because D is inside that ball and the extended function is nonnegative. The resulting bound is
\[
\begin{split}
\int_{S^{q-1}}\int_0^{2d}\rho^{q-1}\int_0^\rho g_0(v+t\omega)\,dt\,d\rho\,d\omega
 &\le C_q d^q\int_{B(v,2d)}g_0(z)|z-v|^{1-q}\,dz .
\end{split}
\]
In dimension one the same proof simply sums the two possible directions. Divide by \(|D|\ge c_qd^q\). Let \(p'=p/(p-1)\). Since \(p>q\), \((q-1)p'<q\), and polar integration gives
\[
\left(\int_{B(v,2d)}|z-v|^{(1-q)p'}\,dz\right)^{1/p'}
 \le C_{q,p}d^{1-q/p}.
\]
Hölder in (7) proves (6), with the identity of the half-strip Euclidean measure understood. The argument works for all nonnegative Borel upper gradients, including infinite values, by Tonelli and the trivial interpretation when the \(L^p\)-integral is infinite.

Transfer (6) using the isometry (1) to any half-strip of Y. Its Euclidean measure is a summand of \(\mu\), so the same estimate is bounded by the \(g^p\)-integral against \(\mu\) in the ambient ball of radius \(4d\) around the initial point. We shall use this estimate even for half-strip boundary points, including the endpoint fiber disks and kinks (each kink belongs to both halves of its edge). No lower-dimensional endpoint measure is needed.

## 3. Chaining the half-strip comparisons

Set \(\nu=1-q/p>0\). For two distinct points of the positive-height strip union, write \(\delta=d(y,y')\). We construct a finite chain of point pairs, each in a single half-strip, from y to y', such that all comparison balls in (6) lie in \(B_Y(y,L\delta)\) for an absolute L, and the sum of the \(\nu\)-th powers of their lengths is at most \(C_\nu\delta^\nu\). These are stronger bookkeeping properties of the earlier quasiconvex construction, proved explicitly here.

**Same edge.** If both points lie in the same strip of scale s, their tent parameters \(u,u'\) satisfy \(s|u-u'|\le\delta\) by projection to the first two coordinates. Traverse the centerline from u to \(u'\) preserving the first point's fiber coordinate, splitting at the apex if necessary, then move linearly in the fiber disk at \(u'\) to the second coordinate. This is a chain of at most three pairs each lying in a common half-strip. The sum of its lengths is at most \(10\delta+\delta\); each is \(O(\delta)\), and all their (6) balls lie in \(B_Y(y,L\delta)\). Thus the sum of length powers is \(O_\nu(\delta^\nu)\).

**Different edges and small separation.** Suppose the selected edges are distinct, with scales s,s', and \(\delta<S/1000\), \(S=\max(s,s')\). The companion's close-point argument (Section 6) gives the following exact facts. Their scales differ by at most a factor two from the height bands. Their colors differ, because adjacent levels have disjoint palettes and same-level same-color edges have representatives farther than \(40S\) apart while each B-coordinate stays within \(8S\) of its representative. Consequently both color norms are at most \(\delta\). On each tent there is a nearer endpoint at tent path length at most \(5\delta\); the first-two-coordinate distance of these two vertices is at most \(11\delta<S/2\). Distinct graph vertices at the relevant heights \(S/2,S,2S\) are at distance at least \(S/2\); hence the nearer endpoints coincide.

Move each point to its common endpoint preserving its fiber coordinate, then connect the two fibers in the larger of the two concentric endpoint disks and reverse the second move. Each move lies in a single half-strip, including the fiber comparison at the endpoint using the half-strip whose endpoint disk is larger. The three comparison lengths sum to at most \(11\delta\), proving both desired chain bounds. In particular no issue arises from a near intersection of projected uncolored centerlines or from differing fiber radii.

**Different edges and coarse separation.** Otherwise \(\delta\ge S/1000\). Move each point first to zero fiber in its own strip and then to an endpoint of its tent, splitting the tent move at the apex as needed. Each such half-strip pair has length \(O(s)\) or \(O(s')\); there are at most three on each side. Their total length is \(O(S)=O(\delta)\). The resulting graph vertices have heights \(\le2S\) and mutual distance \(O(\delta)\).

If the two graph vertices are identical there is nothing further to compare. Otherwise use the graph-vertex path of the companion Section 5. It ascends parent edges on both sides to a common dyadic height \(h\) no larger than a fixed multiple of the distance between these vertices, hence \(h=O(\delta)\). At that level the two resulting anchors are equal or joined by a horizontal edge, which is traversed once. Explicitly the vertex distance bounds the greater initial height up to factor two; round the maximum of that distance and those heights upward to a dyadic scale, capped by 1. The B-coordinate displacements on ascent sum to at most \(2h\) on each side, so the resulting vertices are neighbors within \(8h\) (at the capped top level the whole set has diameter at most one).

Every ascending parent step uses one scale, and each path uses each scale at most once; there is just one possible horizontal edge at height h. Split every tent traversal into its two half-strips. At any given dyadic scale there are at most a fixed number of comparisons, including the initial and final fiber/endpoint moves. Each length is at most \(C\) times its own scale, and the maximal scale is \(O(\delta)\). Thus the sum of powers is bounded by
\[
 C_\nu\sum_{\substack{s\in\mathcal S\\ s\le C_0\delta}}s^\nu
 \le C'_\nu\delta^\nu .
\tag{8}
\]
This is the point where \(p>q\) is used in addition to the local Morrey kernel integrability: the geometric sum is convergent uniformly in the number of ascending levels.

The entire concatenated chain has total ordinary length \(O(\delta)\) from the same geometric sum with exponent one. In particular every point in it is within \(O(\delta)\) of the first point. Every constituent comparison has length \(O(\delta)\), so its enlarged ball from (6) is in a single ball \(B_Y(y,L\delta)\) for an absolute L. This proves the remaining chain bounds.

Now sum (6) over this finite chain and bound each local \(L^p\)-integral by the full integral over \(B_Y(y,L\delta)\). The preceding three cases and (8) give (4) for all pairs in the positive-height union. Zero-length comparisons are simply omitted.

## 4. Limits at the exceptional subset and the PI inequality

The positive-height strip union is dense in compact Y, including at every point of the embedded null X. For any distinct pair \(y,y'\in Y\), take positive-height approximating sequences \(y_j\to y,\ y'_j\to y'\). Their distances \(\delta_j\to\delta>0\); for all sufficiently large j the associated balls \(B_Y(y_j,L\delta_j)\) lie inside \(B_Y(y,(2L+2)\delta)\). Apply the already proved pointwise inequality with this fixed larger containing ball. Lipschitz continuity of f passes the left side to the desired difference, while the \(L^p\)-integral on the right is the same fixed integral for all j. This proves (4) after enlarging L uniformly. No continuity assumption on g is used, and if that integral is infinite the conclusion is automatic.

For a ball \(A=B_Y(y,r)\), any two of its points have distance at most \(2r\); the respective comparison balls in (4) lie inside \(B_Y(y,(2L+1)r)\). Thus, with \(A^*=B_Y(y,L'r)\), \(L'=2L+1\), for all \(u,v\in A\),
\[
|f(u)-f(v)|\le C r^{1-q/p}\left(\int_{A^*}g^p\,d\mu\right)^{1/p}.
\]
Integrate this inequality over \(u,v\) with normalized measure on A. Because \(|f(u)-f_A|\le\operatorname{AvgInt}_A|f(u)-f(v)|\,d\mu(v)\), the result bounds the left side of (5). The upper volume bound \(\mu(A^*)\le C'(L'r)^q\) converts the right side into the expression in (5), also for \(L'r\) greater than the diameter by the finite total mass bound. For radii r greater than the diameter the same estimate directly follows using the diameter in the pointwise comparison and the monotonic larger factor r. The lower ball measure bound (2) ensures normalized averages are well-defined. This proves the global PI inequality.

The construction's measure \(\mu\) is comparable to \(\mathcal H^q|_Y\) with uniform constants, so the pointwise estimate and the PI inequality hold with Hausdorff measure as well.

## 5. Downstream nonembedding PI spaces

Apply the companion extension theorem with the compact obstruction X from the reported OpenAI result, *A doubling Hilbert subset with no finite-dimensional bi-Lipschitz embedding*, September 25, 2026, Corollary 6. The universal doubling constant \(\Lambda\) there bounds \(\dim_A X\le\log_2\Lambda\). Hence for each positive integer \(q>\log_2\Lambda\) the same compact enlargement Y satisfies simultaneously:

- quasiconvexity and Ahlfors q-regularity;
- uniformly q-rectifiable, indeed each ball contains a comparable isometric q-disk in its Hilbert ambient extension;
- a \((1,p)\)-Poincaré inequality for every \(p>q\);
- no bi-Lipschitz embedding into any finite-dimensional normed space, even after removing any q-Hausdorff null subset.

The last assertion is a consequence of the original nonembedding and completeness of finite-dimensional normed targets, exactly as in the companion. This theorem only claims PI for Y itself; a conull subset with its restricted metric need not remain PI.

For any prescribed infinite-dimensional real Banach space use the companion's complemented finite-dimensional Auerbach coordinate subspace and the source obstruction in its infinite-dimensional kernel. The strip product is carried into the prescribed space by a linear bi-Lipschitz isomorphism, with uniform constants. Under a bi-Lipschitz map the \((1,p)\)-PI is preserved: ball inclusions, measure comparison, and multiplication of upper gradients by the inverse map's Lipschitz constant give (5) with controlled constants. Consequently the Banach examples satisfy the same PI and nonembedding conclusions, with uniformly bi-Lipschitz rather than necessarily isometric disk images in that original ambient.

The original compact Lang–Plaut counterexample and its universal Banach version are not proved here. The exact input is the pinned source
https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/A-doubling-Hilbert-subset-with-no-finite-dimensional-bi-Lipschitz-embedding-September-25-2026/main.pdf
and its formal scope note
https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/098.md .
The result of this note is the high-p Poincaré and Morrey strengthening of the isometric enlargement itself, independently of that external input.

Related classical PI-space nonembedding phenomena may exclude embeddings into any Radon–Nikodym Banach space, including Hilbert; that is a different mechanism and does not yield the Hilbert subset asserted here. We do not claim a new general Morrey theorem for Euclidean domains, a new characterization of PI spaces, or a Poincaré inequality from unrestricted quasiconvexity. The historical Lang–Plaut statement is already answered by the credited source, and the previous connected doubling curve submission by Kang (MathDB October 2026; Zenodo 10.5281/zenodo.23432132) was separately noted in the companion; its advertised scope does not assert PI or Ahlfors regularity, and its linked full body was not available in our search. The precise distinct scope is the explicit enlargement that supports a Poincaré inequality for every \(p>q\), at a dimension prescribed strictly above the base Assouad dimension, with quantitative Euclidean pieces and the original metric retained.

The exact geometric companion is available at immutable repository commit [`331746315efae93423eb405eb83ce016fc5f4d19`](https://github.com/blakestone-x/math/commit/331746315efae93423eb405eb83ce016fc5f4d19), containing both the general Ahlfors extension and the finite-coordinate quasiconvex integer-dimensional construction used here.
