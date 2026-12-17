# The sharp Cheeger scale for shrinking chambers and large clusters in Euclidean products

## Abstract

For a compact base of dimension \(n\), the natural length of a chamber of small normalized volume \(m\) is \(m^{1/n}\). We prove that, up to constant factors, the threshold for product minimization is precisely
\[
                              h(Y)m^{1/n}\asymp1 ,
\]
where \(Y\) is the other factor and \(h\) its Cheeger constant. This holds with any fixed number of comparable prescribed chambers and one exterior. The same two-sided criterion holds at **all** scales on a Euclidean base and a Euclidean half-space. In particular on \(\mathbb R^n\times Y\), for any fixed compact connected fiber, every minimizing cluster of sufficiently large comparable volumes is exactly the product of a Euclidean minimizing cluster with \(Y\).

## 1. Statements

Use smooth connected compact positive-dimensional Riemannian manifolds, possibly with smooth boundary, and also the noncompact bases indicated below. All perimeters are relative to the interior and interfaces count once. Write \(S\) for a base of dimension \(n\ge1\), \(Y\) for a compact fiber,
\[
                h(Y)=\inf_{0<|A|\le|Y|/2}
                                  \operatorname{Per}_Y(A)/|A| .
\]
There are \(k\ge1\) prescribed labels and one exterior. For prescribed volumes \(a=(a_1,\ldots,a_k)\) let \(I_S(a)\) be the infimum of half the sum of all \(k+1\) perimeters, including the exterior; the exterior can have infinite volume. On \(S\times Y\) prescribe volumes \(|Y|a_i\). Thus \(a_i\) are normalized by fiber volume. Fix \(D\ge1\) and require
\[
                     m\le a_i\le D m,\qquad i=1,\ldots,k .          \tag{1}
\]

**Theorem 1 (shrinking chambers).** For a fixed compact \(S\), there exist \(m_0>0,\ 0<c<C<\infty\), depending on \(S,k,D\), such that for every \(0<m<m_0\) and every \(Y\):
* If \(h(Y)m^{1/n}>C\), then \(I_{S\times Y}(|Y|a)=|Y|I_S(a)\), and **all** minimizers are products of minimizing clusters on \(S\) with \(Y\).
* If \(h(Y)m^{1/n}<c\), then \(I_{S\times Y}(|Y|a)<|Y|I_S(a)\). No product of this form minimizes.

The dimension and shape of \(Y\) do not enter the constants. In particular for a fixed homothetically shrinking fiber \(sY\), the threshold normalized volume has order \(s^n\), or order \(s^{n+\dim Y}\) in actual product volume.

**Theorem 2 (Euclidean and half-space clusters).** For \(S=\mathbb R^n\) or \(\mathbb R^n_+=\{x_n\ge0\}\) the same conclusions hold for every \(m>0\) with constants depending only on \(n,k,D\). In the product regime the infimum is attained. For a fixed fiber, at sufficiently large comparable volumes the full classification therefore reduces to that of the unscaled Euclidean or free-boundary half-space problem. We do not assume a solution of that classification.

**Corollary (universal test at vanishing fractions).** Fix \(n,k,D\), a sequence \(\rho_j\downarrow0\) and fibers \(Y_j\). Then
\[
                      h(Y_j)\rho_j^{1/n}\longrightarrow\infty       \tag{2}
\]
if and only if for every fixed compact base \(S\) of dimension \(n\) all fractions \(a_i/|S|\in[\rho_j,D\rho_j]\) eventually have the exact product conclusion. Necessity requires just the minimum values at equal fractions on homothetic copies of one base.

Indeed sufficiency follows with \(m=|S|\rho_j\). If (2) fails, work along a subsequence where the expression is bounded. For a fixed base \(S_0\), applying the small-parameter failure in Theorem 1 to \(S_0\times(Y_j/L)\) with \(m=|S_0|\rho_j\) works for one sufficiently small fixed \(L>0\), since \(h(Y_j/L)=Lh(Y_j)\). Overall rescaling gives strict failure at fractions \(\rho_j\) on \((LS_0)\times Y_j\).

The constants above are not asserted to be optimal numerical thresholds, and for more than one finite chamber the comparison parameter \(D\) is essential to the scope of the proof. We do not give a uniform theorem for arbitrary unbounded ratios.

## 2. Rescaling and uniform volume correction

Write \(S_L\) for \(S\) rescaled by a factor \(L\) in length and let \(L\to\infty\). Until §7, \(S\) is compact. Work with the \(k\) finite volumes in a fixed box
\[
                            a_i\in[\alpha,\beta],
                  \qquad 0<\alpha<\beta<\infty .                    \tag{3}
\]
The exterior occupies the complement. Set \(I_L=I_{S_L}\). We will use the finite-mixture proof in [H, §§2–7]. Applying its theorem at each \(L\) is not sufficient: neither compactness of the base nor boundedness of its total volume is uniform. We give the uniform estimates and the changes to that proof.

For \(n\ge2\), on each fixed box (3) the cost of a minimum lies between two positive constants independent of large \(L\). For the upper bound use \(k\) separated coordinate balls, adjusting radii to achieve the specified volumes. On every fixed bounded radius, scaled normal charts about fixed interior points tend smoothly to Euclidean charts. For the lower bound use the small-volume relative isoperimetric inequality on the fixed compact \(S\), then scale: a set of volume \(v\) on \(S_L\) costs at least \(c_0 v^{(n-1)/n}\) when \(v/L^n\) is small. This follows from the BV Sobolev inequality on finitely many charts and half charts.

We record the compactness substitute. On any sequence \(L\to\infty\), from partitions of bounded perimeter satisfying (3) we can extract finitely many pointed limits, in Euclidean spaces or half-spaces, in which **each** finite label occurs with positive volume in at least one limit. In detail, a maximal unit-separated net of centers gives a unit-ball cover with bounded overlap also for balls of radius two. Uniform local estimates follow from the smooth compact geometry of \(S\): fixed-radius charts based at interior points going far from the wall converge to Euclidean charts; points within a bounded scaled distance of the wall can instead use charts based at nearest boundary points and flattening the boundary, converging to half-space charts. In particular, for \(U\) a finite label,
\[
 |U\cap B_1(p)|^{(n-1)/n}
      \le C\left(\operatorname{Per}(U;B_2(p)^\circ)+|U\cap B_2(p)|\right),
                                                                    \tag{4}
\]
with relative perimeter. Use a cutoff in the local BV Sobolev inequality, reflecting a half chart across its wall when needed. Scaled balls of each fixed small radius have two-sided volume bounds by the same charts, yielding the overlap bound by packing. Summing (4) shows that some unit ball has \(U\)-volume bounded below, since
\[
 |U|\le C\left(\sup_p|U\cap B_1(p)|\right)^{1/n}
                                  (\operatorname{Per}(U)+|U|).
\]
Select such a center for each label. After extraction group centers whose mutual distances remain bounded, with distances between groups tending to infinity. From a chart for each group use BV compactness on increasing bounded sets and a diagonal subsequence. These limits have total finite-label volume at most \(k\beta\) each, so the exterior has infinite volume there. Compactness up to the wall on bounded half boxes is the ordinary relative BV compactness on Lipschitz domains.

On these limits together the finite-volume derivatives of compactly supported interior flows span \(\mathbb R^k\). A vector annihilating all derivatives would give a linear combination of finite-label indicators constant on each connected limit interior, zero there because of the exterior, hence all coefficients zero. Select \(k\) independent fields in the limit interiors and transport them to the original charts. Their smooth norms stay bounded on fixed-size supports, and the derivative matrix converges to an invertible one.

Consequently all the volume corrections of [H, §2] have uniform constants for bounded-perimeter partitions with (3) and sufficiently close mean indicator vectors. More explicitly, the change of finite volumes for a common flow composition \(\psi\) is
\[
                 \left(\int \rho_i(\operatorname{Jac}\psi-1)\right)_{i=1}^k
\]
for mean densities \(\rho_i\). Its derivatives through order two in the times are uniformly bounded on the chart supports. Its first derivative stays uniformly invertible near the extracted limits by convergence in measure and stability under small \(L^1\) changes to the mean indicators. The inverse function theorem gives times \(O(|a'|)\) for any small requested correction \(a'\), multiplying perimeters and disagreement volumes by factors at most \(1+C|a'|\). Uniformity follows by contradiction: any sequence failing successively larger constants and successively smaller correction neighborhoods has the subsequence just described. In particular
\[
                  I_L(v)\ge I_L(x)-C|v-x|,\qquad x\text{ in (3)},   \tag{5}
\]
for every feasible \(v\) on \(S_L\). Use a slightly larger positive box for nearby volumes and the upper bound on \(I_L(x)\) for distant ones. No control of the perimeter at distant volumes is needed.

## 3. Uniform quadratic support on expanding bases

Retain \(n\ge2\). Write \(d(\mathcal U,\mathcal V)\) for volume of disagreement and \(\Phi(t)=\sqrt{1+t^2}-1\). We prove there is a single \(A\) for the box (3) and all sufficiently large \(L\) such that for each \(x\) in (3) and each reference partition \(\mathcal W\), there is \(|p|\le A\) satisfying, for every partition \(\mathcal F\) with finite-volume vector \(v\),
\[
 P(\mathcal F)\ge I_L(x)+p\cdot(v-x)
           -A\{\Phi(d(\mathcal F,\mathcal W))+\Phi(|v-x|)\}.          \tag{6}
\]
Unlike a bound quadratic at infinity, this can be averaged against the fiber estimate of [H] independently of \(|S_L|\).

### 3.1. The finite mixtures

For at most \(k+1\) partitions \(E_i\) with weights \(\lambda_i>0\) summing to one, let \(\lambda_1\) be largest. Here \(i\) indexes partitions and each includes all labels. Use \(v_i,P_i\) for their finite-volume vectors and perimeters, \(d_i=d(E_i,E_1)\), and put
\[
        x=\sum_i\lambda_i v_i,\quad
        \bar d=\sum_i\lambda_i d_i,\qquad D_\Phi=\sum_i\lambda_i\Phi(d_i).
\]
We claim that \(\sum_i\lambda_i P_i+A D_\Phi\ge I_L(x)\) for a uniform \(A\) and \(x\) in (3).

If not, choose \(L\to\infty,\ A\to\infty\) with violations, and minimize the penalized objective at the given weights and mean on each compact \(S_L\), as in [H, §3]. By (5),
\[
              A\Phi(\bar d)\le A D_\Phi\le C\bar d,
                 \qquad \bar d=O(1/A),\quad D_\Phi=O(1/A^2).
\]
The middle bound uses \(|v_i-x|\le\sqrt k(d_i+\bar d)\), and the conclusion follows from \(\Phi(t)=t^2/(\sqrt{1+t^2}+1)\). Thus \(P_1\le I_L(x)+C/A\) and \(v_1\) is in a slightly larger positive box. The mean indicator vector differs from that of \(E_1\) by \(O(1/A)\) in \(L^1\).

Replace member \(i>1\) by \(E_1\) and restore the mean by a common map from §2. The error and parameter size are \(O(\lambda_i d_i)\) even for vanishing weights. Since \(\Phi(bt)\le b^2\Phi(t)\) for \(b\ge1\), the full penalty is still controlled multiplicatively, and comparison gives
\[
                    P_i+A\Phi(d_i)\le P_1+C d_i .
\]
Then \(A\Phi(d_i)\le C(d_i+1/A)\), implying
\[
              \max_i d_i=O(1/A),\qquad
              \max_i|P_i-I_L(v_i)|=O(1/A).                          \tag{7}
\]
Indeed \(d_i\ge1\) would give a fixed positive lower bound for \(\Phi(d_i)/d_i\); below one use \(\Phi(d_i)\ge d_i^2/3\). These comparisons justify uniform first variation [H, (8)] for every member. In the calculation there, \(A\Phi'(d_i)\le A d_i=O(1)\), and \(\lambda_1\ge1/(k+1)\) controls variations of the anchor. The mean-correction maps are uniform by §2.

### 3.2. Local convergence without lost sheets

Use the pointed limits from §2 on \(E_1\); by (7) all members have the same local limits. We need **local convergence of perimeters**, not just lower semicontinuity. Take a ball compactly inside a limiting chart, identifying it with its coordinate ball in the approximants. After extraction almost every radius gives convergence of the traces in measure on the sphere by Fubini and can be chosen to carry no perimeter of the limit or the countably many approximants. Replace the partition of one member inside the ball by the limit there, leaving it unchanged outside. The gluing cost is \(o(1)\) by the traces, the volume change is \(o(1)\), and the new interior cost converges to that of the limit by smooth metric convergence. Restore the volumes at cost \(o(1)\) by §2; the replacement has bounded perimeter and remains close in measure to the original. Near minimality (7) bounds the limsup of the old interior costs by the limiting cost. Together with lower semicontinuity this gives equality. One can do this at a countable dense set of centers and dense continuity radii, which determines the local weak limit. This rules out additional sheet measure even if volumes elsewhere escape to other centers.

The union of the label adjacency graphs over the pointed limits connects each finite label to the exterior. In each limit this holds for the labels present there, by the zero-perimeter argument on a connected interior. Choose a spanning tree using a regular density-one point on each corresponding local interface. Thus the points may belong to different pointed charts. The local Allard argument of [H, §4] applies uniformly: first variations are bounded as above, the interface measures converge locally with multiplicity one and in a scaled smooth isometric embedding the second fundamental forms of the ambient manifolds are uniformly bounded. For the embedding one can smoothly extend the fixed manifold's metric across the boundary before embedding and scaling. On each fixed interior neighborhood the embeddings in centered coordinates converge smoothly after rotations to a plane. The limiting interfaces also have bounded generalized mean curvature, for example by applying the replacement argument above to compactly supported flow changes of the limit with volume restoration, or by the varifold limit described below.

For detail on the latter justification, the local perimeter convergence and lower semicontinuity of the individual variation measures give strict local BV convergence of each label on continuity balls. Norms in the varying metrics and limiting ones are uniformly equivalent with ratios tending to one. By the continuity theorem for strict BV convergence (Reshetnyak), integrating continuous functions of the unoriented tangent planes against the half-sum of variations gives convergence of the interface varifolds. The first variation bound therefore passes to the limit on compactly supported fields. Equivalently one may use Allard directly on the approximants at centers approaching density-one points of the limit. We only need interior neighborhoods.

There are now \(k\) disjoint volume-coordinate boxes on which all members are graphs over common cubes, with uniformly bounded slopes and the same label on each side of a sheet. Estimates of the metric derivatives through order two and ellipticity in the volume coordinates are uniform by smooth convergence. Apply the simultaneous smoothing argument of [H, §5]. We specify why its constants and signs still apply:

* Replacing all graphs \(u_i\) by \(\bar u+(1-\chi)(u_i-\bar u)\), for \(\bar u=\sum_i\lambda_i u_i\), preserves the mean volumes and decreases disagreement in each column. Thus the new penalty with \(\Phi\) does not increase.
* On these fixed boxes, [H, (9)–(11)] give the interior estimate \(\sum_i\lambda_i\int|\nabla(u_i-\bar u)|^2\le C\sum_i\lambda_i d_i^2\) on the smaller cubes. The proof uses only bounded slopes, local metric bounds, nonincrease of the penalty and \(\int|u_i-u_1|\le d_i\).
* Correct each member to \(x\) by the bumps there on the tree, dropping the exterior row of the incidence matrix. The weighted mean shifts vanish, their mean square is \(O(\sum_i\lambda_i d_i^2)\), and the mean square of the differences of the first area derivatives from those at the mean graphs has the same bound. Taylor expansion and cancellation as in [H, §5] give
\[
              I_L(x)\le\sum_i\lambda_i P_i+C\sum_i\lambda_i d_i^2
                            \le\sum_i\lambda_i P_i+3C D_\Phi ,
\]
using (7) for the last comparison. This contradicts \(A\to\infty\). All boxes were fixed after passing to a subsequence of the putative counterexamples, as needed for this contradiction.

### 3.3. Bounded affine slopes

As in [H, §6], the finite-mixture result extends to any finite family penalized by \(A'\sum_i\lambda_i\Phi(d(E_i,\mathcal W))\) at any fixed reference. Indeed \(\Phi(a+b)\le2(\Phi(a)+\Phi(b))\), so for at most \(k+1\) members the comparison to the anchor costs only a factor \(2(k+2)\) using \(\lambda_1\ge1/(k+1)\). Minimizing the resulting linear objective over weights at fixed mean reduces arbitrary finite families to at most \(k+1\) by the \(k\) volume constraints and the total-weight constraint.

If the total finite-label volume of \(\mathcal W\) is at most \(k(\beta+1)+1\), the convex function obtained by taking the infimum over these mixtures is uniformly bounded above on a fixed neighborhood of (3). Use a single bounded-cost competitor there: its disagreement with \(\mathcal W\) is at most the sum of their finite-label volumes. The function is nonnegative, and at \(x\) it is at least \(I_L(x)\). Thus a subgradient there is uniformly bounded. Supporting the function at \(x\) and using one-member mixtures yields (6), even without the last penalty term. For a larger reference, either \(|v-x|\ge1\) or \(d(\mathcal F,\mathcal W)\ge1\), by the difference of total finite-label volumes. Then (6) holds with \(p=0\) by increasing \(A\). This proves (6).

## 4. Sufficiency, and the one-dimensional case

For a partition of \(S_L\times Z\) with mean finite volumes \(x\) in (3), apply (6) to slices. The affine-penalized right side has a uniform upper bound \(M\ge1\) since \(I_L\) is bounded, \(|p|\le A\) and \(t-\Phi(t)\le1\). Use the notation \(\nu=g\lambda+\nu^s,\ \mathcal R=\int\Phi(g)\,d\lambda+\nu^s(Z)\) of [H, Theorem A and §7], where \(\lambda\) is the probability volume of \(Z\) and \(\nu\) is the projection of the fiber-normal component of the interface measure divided by \(|Z|\). In [H, (14)] we can retain \(M^{-1}\mathcal R\) besides the average lower support, by \(\sqrt{a^2+g^2}-a\ge\Phi(g)/M\) for \(0\le a\le M\).

First integrate for a fixed reference so the linear term cancels, then average with a second independent slice as reference. With \(d\) the disagreement of two independent slices, the mean penalty is at most \(A(1+k)\mathbb E\Phi(d)\) by Jensen and the bound \(\sqrt k\,d\) on the difference of their finite-volume vectors. Hence [H, (13)] yields
\[
 \frac{P}{|Z|}\ge I_L(x)+
                \left(\frac1M-\frac{20A(1+k)}{h(Z)-1}\right)\mathcal R,
                       \qquad h(Z)\ge4 .                           \tag{8}
\]
The estimate of [H, (13)] is independent of base volume. Thus \(h(Z)>C\) gives a positive uniform coefficient and product rigidity.

For \(n=1\) the base is a circle or interval, and for large \(L\) the minimum with all labels present is respectively \(k+1\) or \(k\). If a label disappears on a slice, its finite-volume vector differs from \(x\) by at least a fixed positive amount: for a finite label use \(\alpha\), and if the exterior disappears the total finite volume becomes \(|S_L|\). Hence (6) with \(p=0\) holds directly, and so does (8). No regularity or compactness estimates from §§2–3 are needed in this case.

Take \(L=m^{-1/n}\), \(Z=LY\). The normalized finite volumes on the rescaled product are \(a_i/m\in[1,D]\), and \(h(Z)=h(Y)m^{1/n}\). Equation (8) proves sufficiency in Theorem 1.

## 5. Uniform localization and the scaling derivative

Here we work with **actual base minimizers** on the expanding \(S_L\). We prove that their finite-label support can be covered by a bounded number of uniformly bounded packets, even with free outer walls. There is no need to show that the support is connected.

Write \(U\) for the union of the finite labels and take its closed measure support. Suppose \(n\ge2\). For small radii at a support point take coordinate balls \(B_s\), centered at that point, intersecting a flattened half chart if needed. All metric constants are uniform. Write \(w(s)=|U\cap B_s|\). For almost every radius replace the whole inside by exterior. The lost cost is at least \(\operatorname{Per}(U;B_s^\circ)\), the seam cost is at most \(C w'(s)\) by coarea, and the change of volumes has norm at most \(w(s)\). Uniform volume restoration from §2 costs \(O(w(s))\), since the modified partition is at disagreement distance \(w(s)\), the old cost is bounded and even the whole cutting sphere has uniformly bounded area. Thus
\[
       \operatorname{Per}(U;B_s^\circ)\le Cw'(s)+Cw(s),\qquad
        c_0 w(s)^{(n-1)/n}\le\operatorname{Per}(U;B_s^\circ)+Cw'(s),
\]
the second by relative isoperimetry on \(S_L\) applied to the truncated union. All perimeters ignore the wall. As \(w(s)\le C s^n\), for small fixed radii this implies \(w'(s)\ge c w(s)^{(n-1)/n}\). Since \(w(s)>0\) for \(s>0\), integration gives \(w(s)\ge c' s^n\). In particular each support point has a uniform amount of occupied mass in a ball of some fixed small metric radius \(r_0\).

Choose a maximal \(2r_0\)-separated set in the support. The balls of radius \(r_0\) are disjoint and there are at most \(N\) of them by the total occupied volume bound. Use the connected components of the union of the balls of radius \(4r_0\) as packet neighborhoods. Each has bounded diameter (at most \(8Nr_0\)) and the occupied support has a uniform margin from the complement of their union. The full interface measure is supported there as well. Each packet can be placed in a chart of bounded fixed size, either an interior normal chart or a chart based at the wall. Smooth cutoffs within the packet neighborhoods can be chosen identically one near the support; only their values and derivatives there affect the variations below.

Put \(\gamma=1\) with boundary and \(\gamma=2\) without boundary. In the packet charts the metrics are \(O(L^{-\gamma})\)-close in \(C^1\) to Euclidean on bounded sets. Indeed at the wall orthonormal flattened coordinates suffice; on a closed manifold normal coordinates have zero first metric derivatives at the origin. If the base has boundary, use boundary charts for packets within a fixed sufficiently large distance of it and interior charts otherwise.

Let \(p=(p_1,\ldots,p_k)\) be the pressures of a minimizing cluster relative to zero exterior pressure, in the convention \(\delta P=p\cdot\delta v\). Existence and a uniform bound follow from the fields of §2: the area derivative vanishes on the kernel of the volume map by exact restoration, and the derivatives on the selected fields are bounded by their smooth norms times the total perimeter. This first-variation identity also applies to variations tangent to the wall, using the same interior volume corrections.

In each packet use the Euclidean radial field in its chart, centered at the origin on the wall for boundary charts and cut off as above. This is tangent to the wall and its covariant derivative on the occupied support is the identity plus \(O(L^{-\gamma})\). Adding over packets gives derivatives \(n a+O(L^{-\gamma})\) of finite volumes and \((n-1)I_L(a)+O(L^{-\gamma})\) of perimeter, by volume and tangential divergence. Hence
\[
                \left|p\cdot a-\frac{n-1}{n}I_L(a)\right|
                                  \le C L^{-\gamma} .              \tag{9}
\]
For \(n=1\) this is immediate with zero pressures by the constant base score.

Rescale back to \(S\), now taking \(a\) as in (1). On \(1\le\sigma\le2\) apply (9) at the rescaled masses \(\sigma a/m\in[1,2D]^k\). The profile along this segment is positive and Lipschitz, and wherever its derivative exists, it equals the pressure derivative of **any** minimizing partition there. Indeed the volume-corrected variations give an upper touching differentiable score in both signs of the parameter. Since the rescaled score is bounded below, integrating the logarithmic derivative yields
\[
 \left|\log\frac{I_S(\sigma a)}{\sigma^{(n-1)/n}I_S(a)}\right|
                           \le C m^{\gamma/n}\log\sigma.             \tag{10}
\]
The factor \(\log\sigma\) matters: a relative error merely tending to zero without it would not control cuts of arbitrarily small fraction. In particular for small \(m\),
\[
                          I_S(\sigma a)\le
                               \sigma^{1-1/(2n)}I_S(a).             \tag{11}
\]

## 6. A strict countercompetitor at the opposite scale

Choose a set in \(Y\) of fraction \(0<\theta\le1/2\) and normalized perimeter at most \(2h(Y)\theta\). Use pure exterior over this set and a product of a base minimizer at volumes \(\sigma a\), \(\sigma=1/(1-\theta)\), over its complement. The normalized cost is bounded by
\[
 \begin{aligned}
 (1-\theta)I_S(\sigma a)+2h(Y)\theta\,\sigma\sum_i a_i
      &\le (1-\theta)^{1/(2n)} I_S(a)+4h(Y)\theta k D m\\
      &\le I_S(a)-\theta I_S(a)/(2n)+4h(Y)\theta k D m .
 \end{aligned}
\]
The seam is charged only on the union of the prescribed labels. We used (11) and concavity of the displayed power. Since \(I_S(a)\ge c_0 m^{(n-1)/n}\), this is strictly below \(I_S(a)\) whenever \(h(Y)m^{1/n}<c_0/(8nkD)\). This proves Theorem 1. The same inequality applies on either noncompact model in Theorem 2, using exact Euclidean scaling in place of (11) and the usual full-space or reflected half-space isoperimetric lower bound (the jump bound in dimension one).

## 7. Passage to Euclidean space and the half-space

Let \(X\) be either model. It suffices by rescaling the entire product to prove the assertion for \(a_i\in[1,D]\), keeping \(h(Y)>C\). Approximate \(X\) by the compact bases
\[
       T_L=(S^1_L)^n\quad\text{or}\quad
       T_L=(S^1_L)^{n-1}\times[0,L],
\]
respectively, with relative perimeter. These are expansions of fixed compact smooth bases. We first verify the needed facts about the base profiles.

### 7.1. Large flat periods and attainment

For \(n\ge2\), take any \(a\) in a compact positive box. By §5 every minimizing cluster on \(T_L\), for all sufficiently large \(L\), can be moved isometrically packet by packet into \(X\), with its support inside a box of bounded size independent of \(a,L\). Indeed the packet diameters are bounded, so their neighborhoods lift in all periodic directions and can meet at most one of the two walls in the second case. A packet near a wall can be placed with that wall on the model boundary, reflecting if needed. Other packets can be placed in the interior. Separate the finitely many packets by translations, parallel to the wall in the half-space case. The collars of pure exterior cost nothing to glue. Thus
\[
                              I_{T_L}(a)\ge I_X(a).                \tag{12}
\]
Conversely every finite-cost competitor in \(X\) can be approximated at the same volumes, with no limiting increase in perimeter, by bounded-support ones: truncate to expanding boxes with vanishing total occupied trace on the artificial faces, using finite volume and coarea. Extend by exterior and restore the missing volumes by disjoint balls away from the box. Their cost tends to zero since \(n\ge2\). Every fixed bounded-support competitor fits in \(T_L\) for all sufficiently large periods. Thus for each fixed \(a\), \(I_{T_L}(a)\to I_X(a)\). Compactness of the clusters lifted into the common bounded box in (12) now produces a minimizing cluster in \(X\). The same bounded box size can be used for every \(a\) in the chosen range. Embedding such a minimizer back gives equality in (12) uniformly for all sufficiently large periods. In particular \(I_X\) is continuous there by the compact volume estimates.

For \(n=1\), \(I_{\mathbb R}(a)=k+1\) and \(I_{[0,\infty)}(a)=k\). The finite labels can be placed consecutively, with two exterior tails on the line or one on the ray. The lower bounds follow by counting jumps, since any partition of finite perimeter on a line or ray is eventually constant at each infinite end and finite volumes force that label to be exterior. These values agree with the corresponding long circle and interval, and bounded minimizers again exist.

### 7.2. Transfer of the quantitative lower bound

Take any finite-cost partition of \(X\times Y\) at the given volumes. Cut on increasingly large nested boxes in \(X\) along levels where the occupied product trace on all artificial faces tends to zero. Such levels exist by coarea for the maximum norm, since total occupied volume is finite. In a half-space keep the free face uncut. Extend by exterior into \(T_L\times Y\), taking \(L\) sufficiently large for each box and placing its free face on the wall where applicable. The normalized volumes \(a'\) converge to \(a\) and the cost is at most the original plus a quantity tending to zero.

Apply (8) on the larger box of volume parameters \([1/2,2D]^k\), with a positive coefficient bounded below independent of \(L\) and \(Y\) for \(h(Y)>C\). By §7.1, \(I_{T_L}(a')\to I_X(a)\). Moreover the projected fiber variation of the truncated cluster is just that of the restriction to the box interior: the added seams have purely base normals. These projected measures increase to the original projected measure. Their absolutely continuous densities and singular parts increase to the respective parts of that measure, by monotonicity and a common null support for the countably many singular measures. Consequently the \(\mathcal R\) terms converge, using monotone convergence. We obtain
\[
                   P(X\times Y\text{ competitor})/|Y|
                               \ge I_X(a)+c_1\mathcal R
\]
for some \(c_1>0\). Equality with the base value forces independence of \(Y\), as in [H, §7]. The bounded-support minimizer of §7.1 supplies the product upper bound, completing Theorem 2.

## Dependencies, prior results and limitations

* [H] [Product isoperimetry without regularity assumptions: a Cheeger criterion for any finite number of chambers](https://github.com/blakestone-x/math/blob/d3e1995c15e5fc14d00c55821e6c0dcb93f062c9/Square-Partitions/hutchings-product-isoperimetry-cheeger-3487/theorem.md), SHA-256 `811056458976342601538e29947d4ed47abb0a96895171426fcbaf6338f5e502`. This proof uses its finite-mixture and Cheeger arguments, not merely its fixed-base statement. Its references [BV, G] cover the BV calculus, including strict convergence and the continuity theorem for variation integrals. For Allard regularity see [De Philippis–Gasparetto–Schulze, Theorem 2.1](https://arxiv.org/pdf/2306.02490v3#page=3).
* M. Ritoré and E. Vernadakis, [Large isoperimetric regions in the product of a compact manifold with Euclidean space](https://arxiv.org/pdf/1312.1581v2#page=1), Theorem 1.1, establish the large-volume cylinder conclusion for one finite region and a fixed compact factor without boundary. We do not count that conclusion as new. Theorem 2 treats multiple chambers, the free half-space, and both sides of a threshold uniform over fibers in terms of \(h(Y)\).
* E. Vernadakis, [Isoperimetric Regions in Anisotropically Scaled Product Manifolds](https://arxiv.org/pdf/2512.09490v1#page=12), Theorem 4.2, concerns a fixed fraction under a regularity hypothesis in the unscaled factor. J. M. Ruiz and A. Vázquez Juárez, [Isoperimetric estimates in the product of small and large volume manifolds](https://arxiv.org/pdf/2601.06421v2#page=2), discuss quantification of product behavior under scaling. Here (1) allows fractions tending to zero, subject to the scale and comparison conditions stated.
* For context on small clusters in **closed** bases, see [Nardulli–Pratelli](https://arxiv.org/abs/2504.20587) and [the metric-tension localization theorem](https://github.com/blakestone-x/math/blob/2c18d4d12a5afd7d79abdada9567d704daf0f5d4/Square-Partitions/small-metric-cluster-localization-and-connectedness-3415/theorem.md). These comparison references are not needed for the localization in §5. Our comparable-volume proof makes no claim to their full ratio ranges.

The December 17, 2026 literature screen covered small-factor isoperimetry, large cylinders, relative clusters and product thresholds. No priority, formal verification or external peer review is asserted.
