# A fixed smooth strictly convex body with positive curvature except one point still has zero two-point containment guarantee under arbitrary rotations

Candidate same-program companion, 27 December 2026. Dependency and attribution: Bose–Miraftab–Tuttle arXiv:2611.08835v1 §8 direct https://arxiv.org/pdf/2611.08835v1 asks the arbitrary-rotation extension. TrueTuring's 9 December exact triangle solution (commit8d10128 PR41995, https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Geometry/Polygons/TrianglePairContainment.html) already proves the earlier triangle case using shallow parabola samples, explicitly not all convex shapes. The contemporaneous parent candidate (14356 bytes, SHA a64ee1b42e6ab2ddae8ea4724bacd8b5d0745bf3f39c7d7bdd9438fba25080b6, Bose-Miraftab-Tuttle-Rotated-Convex-Containment-Section8-All-FlatFaces-and-Fixed-Strictly-Convex-Exact-Zero-Guarantee-PriorAware-Review-20261227.md) proves the general nonstrict case and one fixed nonsmooth strictly convex counterexample. Here we remove all boundary singularities; this is a distinct regularity strengthening, not a new count of source problems. No external acceptance or settled priority. Independent proof review required.

**Theorem.** There is a compact full-dimensional planar convex body K with smooth (C∞ embedded closed) strictly convex boundary, positive curvature at every boundary point except exactly one where the curvature is zero, and origin in its interior, such that for every n≥2 one n-point set P in strictly convex position has the following property: every pair p≠q is the exact intersection of P with some positive direct-similarity copy of K, and p,q are on the boundary of that copy. The same K works for all n. Thus even smooth strict convexity with a single flat-curvature point does not ensure a positive shape-dependent extra-point fraction under arbitrary rotations. Uniformly positive curvature is not covered.

## 1. Build a smooth curvature graph

Let \(F(x)=-\sqrt{1-x^2}\) on (−1,1), the lower unit semicircle, and \(B(x)=F''(x)=(1-x^2)^{-3/2}\). Put δ=1/4. Take a smooth even cutoff χ with 0≤χ≤1, equal to 1 on |x|≤δ/2 and 0 for |x|≥3δ/4. Set
\[
b(x)=\chi(x)e^{-1/x^2}+(1-\chi(x))B(x)
\]
with the exponential defined as zero at x=0. Then b is smooth and even, b(0)=0, positive elsewhere, b≤B, and identical to B for |x|≥3δ/4. In particular its integrated defect on [0,δ] is
\[
I=\int_0^\delta(B-b)\,dx \ge(\delta/2)(1-e^{-64})>1/16.
\]
Here on [0,δ/2], B≥1 and exponential ≤e^{-64}.

For each n≥2 set
\[
u_n=2^{-(n+5)},\quad \ell_n=u_n/10,\quad v_n=u_n+\ell_n,\quad
w_n=\ell_n/(10^4 n^2),\quad J_n=e^{-1/u_n}.
\]
The disjoint intervals [u_n−w_n,v_n+w_n] all lie in (0,δ/2), accumulate only at 0, and satisfy u_{n+1}≈u_n/2. Choose one fixed nonnegative C∞ bump supported in (0,1), integral 1 (e.g. normalized exp(−1/[x(1−x)]) on that interval, zero outside). Scale and translate it to functions \(j_n^-,j_n^+\) of respective supports inside (u_n−w_n,u_n), (v_n,v_n+w_n), each integral J_n. Explicitly the first is \(J_n w_n^{-1}\psi((x-(u_n-w_n))/w_n)\), and the second \(J_n w_n^{-1}\psi((x-v_n)/w_n)\). Reflect the bumps evenly to x<0. Define the nonnegative smooth addition h(x) as their sum (and h(0)=0).

For each derivative order r the supremum of each bump derivative is at most \(C_r J_n w_n^{-r-1}\). This tends to zero faster than any power of u_n, since J_n=e^{-1/u_n}, w_n=u_n/(10^5 n^2), and n=O(log(1/u_n)). On each interval x≈u_n, the same estimate divided by any fixed power |x| also tends to zero. The supports are pairwise disjoint on each side, so the sum and every derivative extend continuously with value 0 at x=0, and induction using the difference quotient establishes C∞ and all derivatives zero there. No convergence or smoothness difficulty elsewhere, where the sum is locally finite.

The total mass on [0,δ] is \(2\sum_{n\ge2}J_n<I\). Indeed \(1/u_n=2^{n+5}\ge n+10\) for n≥2, giving \(2\sum e^{-n-10}<1/16\). Add a nonnegative smooth even bump h_0 supported for positive x in (3δ/4,7δ/8), with positive-side integral \(I-2\sum J_n>0\). Such a bump is obtained by scaling the fixed normalized bump. Then
\[
q(x)=b(x)+h(x)+h_0(x)
\]
is even and C∞, q(x)>0 for x≠0, q(0)=0; q=B for |x|≥7δ/8; and \(\int_0^\delta q=\int_0^\delta B=F'(\delta)\).

Define f on (−1,1) by \(f''=q,\ f'(0)=0\), choosing additive constant f(0) so f(δ)=F(δ). Then f'(δ)=F'(δ), and because q=B near δ and beyond, f=F for x≥7δ/8 (integrate the equal second derivatives with matching value/first derivative). Evenness gives f=F for x≤−7δ/8. Thus f extends to [−1,1] by f(±1)=0, and f is smooth on the open interval. Because q≥0 and positive away from x=0, f is strictly convex; e.g. its derivative strictly increases on any nondegenerate interval. Strict convexity and endpoint values imply f(x)<0 for −1<x<1.

Set \(g(x)=\sqrt{1-x^2}\) on [−1,1], and \(K=\{(x,y):-1\le x\le1,\ f(x)\le y\le g(x)\}\). This is compact full-dimensional strictly convex (use strict inequalities for convex combinations of points of different x-coordinates, or strict between-graph combinations of points at the same x). Its origin is in the interior since f(0)<0<g(0). Its boundary is smooth as a graph away from the endpoints x=±1 and exactly the original circle near both endpoints, so it is a C∞ embedded closed curve. On the lower graph the curvature is \(q(x)/(1+f'(x)^2)^{3/2}\), positive except at 0. The upper semicircle has curvature 1 and the join near endpoints is exactly circular. Hence the only zero curvature point is (0,f(0)). The construction is of one fixed body, not a sequence depending on the requested sample size.

## 2. Normalized chord constraints with small intercept errors

Use chord endpoints \(A_n=(u_n,f(u_n)), B_n=(v_n,f(v_n))\). Let a be the chord slope, and T_n the direct similarity sending A_n to (0,0), B_n to (1,0). It has the coordinates from the parent:
\[
X=\frac{(x-u_n)+a(y-f(u_n))}{\ell_n(1+a^2)},\quad
Y=\frac{(y-f(u_n))-a(x-u_n)}{\ell_n(1+a^2)}.
\]
Since f' is increasing, f'(0)=0 and f'(δ)=δ/\sqrt{1-\delta^2}<1/2, all chord and support slopes used in [0,δ] lie in [0,1/2). In particular the denominators in the following supporting halfplane computations are positive and at least 1.

Write \(b_n^{\max}=\exp(-1/(v_n+w_n)^2)\); on the full interval [u_n−w_n,v_n+w_n] the baseline b equals exp(−1/x²) and is ≤b_n^{max}. We have \(v_n+w_n\le1.2u_n\), \(u_n\le1/128\), so
\[
b_n^{\max}/J_n\le \exp(-1/(1.44u_n^2)+1/u_n)
\le \exp(-1/(2u_n^2))\le (100 n^2)^{-1}.
\tag{1}
\]
For the last inequality, \(1/(2u_n^2)=2^{2n+9}\ge \log(100n^2)\) for every n≥2 (e.g. \(\log(100n^2)\le5+2n\)). The middle comparison uses \(u_n\le1/128<1/1.44−1/2\).

On [u_n,v_n] no curvature bumps occur, so \(f''\le b_n^{max}\) there. Denote its affine chord by L_n(x). Convexity gives f≥L_n outside [u_n,v_n], while Taylor comparison with the unique quadratic having constant second derivative \(b_n^{max}\) and the same endpoint values gives
\[
f(x)-L_n(x)\ge -b_n^{max}\ell_n^2/8
\quad (u_n\le x\le v_n).
\]
For clarity, subtract that comparison quadratic from f: its second derivative is nonpositive, and it is zero at the endpoints, hence nonnegative within. Since y≥f throughout K, the normalized body C_n=T_nK satisfies
\[
Y\ge -b_n^{max}\ell_n/8.
\tag{2}
\]

For an exterior supporting line use the lower graph tangent at x=u_n−w_n. Its slope \(s_-=f'(u_n-w_n)\) is at least J_n below f'(u_n) by the integrated left bump, hence a−s_-≥J_n. Relative to the chord endpoint A_n this tangent lies vertically below it by
\[
e_-=f(u_n)-f(u_n-w_n)-s_-w_n
=\int_{u_n-w_n}^{u_n}(f'(z)-s_-)\,dz
\le w_n(J_n+w_n b_n^{max})\le2J_n w_n .
\]
Its supporting halfplane for K is \(y-f(u_n)\ge s_-(x-u_n)-e_-\). In normalized coordinates it becomes
\[
Y\ge \sigma_-X-\eta_-,
\quad \sigma_-=(s_--a)/(1+a s_-)\le-J_n/2,\quad
0\le\eta_-=\frac{e_-}{\ell_n(1+a s_-)}\le2J_n w_n/\ell_n.
\tag{3}
\]
This follows directly by inverting the displayed affine coordinate map; rotation sends the upper halfplane to the stated side because 1+a s_->0. The right tangent at v_n+w_n gives in the same way
\[
Y\ge \sigma_+(X-1)-\eta_+,\quad
\sigma_+\ge J_n/2,\quad 0\le\eta_+\le2J_n w_n/\ell_n
\tag{4}
\]
using \(s_+=f'(v_n+w_n)\ge f'(v_n)+J_n\ge a+J_n\), and the tangent at v_n+w_n lies below B_n by the analogous integrated difference. In (3)–(4), the denominator \(1+a s_\pm<2\) for slope comparison, and ≥1 for intercept comparison. All constraints are global in C_n; no assumption about projecting to the interval is needed. The two endpoints are on the actual boundary, since they were graph points.

## 3. Same sample and every pair

For the chosen n let \(\epsilon=J_n/(100n)\) and P consist of \((k,\epsilon k^2)\), k=1,...,n. All n points are vertices of their convex hull and no three are collinear. For i<j, put d=j−i, m=epsilon(i+j), and use the direct similarity U sending the pair to (0,0),(1,0). For index k,
\[
X_k=\frac{(k-i)[1+m\epsilon(k+i)]}{d(1+m^2)},\quad
X_k-1=\frac{(k-j)[1+m\epsilon(k+j)]}{d(1+m^2)},\quad
Y_k=\frac{\epsilon(k-i)(k-j)}{d(1+m^2)}.
\]
Since 0≤m≤2epsilon n=J_n/50<1, the signs are exactly determined by k-i and k-j.

If i<k<j, then the integer product (k-i)(j-k)≥1 and d≤n, 1+m²≤2. Thus \(Y_k\le-J_n/(200n^2)\). From (1) and ℓ_n<1, the permissible lower bound in (2) is at least \(-J_n/(800n^2)\). The point strictly violates (2).

If k<i, put \(\xi=-X_k>0\). The coordinate formula implies \(\xi\ge1/(2n)\) and \(Y_k/\xi=\epsilon(j-k)/(1+m\epsilon(k+i))\le J_n/100\). Constraint (3), however, demands
\[
Y_k\ge (J_n/2)\xi-2J_n/(10^4n^2).
\]
The error is at most \(4J_n\xi/(10^4n)\le J_n\xi/100\) for n≥2, hence such a point would need \(Y_k\ge(1/2-1/100)J_n\xi>J_n\xi/100\), a contradiction. For k>j, use \(\xi=X_k-1\ge1/(2n)\) and \(Y_k/\xi=\epsilon(k-i)/(1+m\epsilon(k+j))\le J_n/100\); (4) gives the identical contradiction. All inequalities are strict even for the closest index and n=2 has no excluded indices.

The two pair endpoints belong to C_n on the boundary. Therefore \(U^{-1}T_n K\) is a positive orientation-preserving similarity copy whose intersection with the whole P is exactly the chosen pair. This holds for every pair of the same P and for every n with fixed K.

## 4. Scope and open next step

The construction uses one point of infinitely flat curvature and a sequence of curvature bumps tending to it with all derivatives zero in the limit. It establishes that eliminating corners and straight segments, even requiring C∞ boundary with positive curvature on its complement of one point, does not rescue the arbitrary-rotation guarantee. It does not settle all fixed shapes, nor does it establish a counterexample with uniformly positive curvature, or real-analytic boundary. The prior exact disk results demonstrate that no blanket claim of zero guarantee for every strictly convex body is correct. The countably many local chord configurations are the new regularity mechanism; the shallow parabola and triangle prior is explicitly credited. Focused earlier queries reported in parent returned no exact smooth extension; independent latest priority and mathematical audit are required before any external claim.
