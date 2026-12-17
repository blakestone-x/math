# Large clusters on products: an exact cylinder theorem without volume-ratio bounds

## Abstract

Let \(B\) be a compact connected Riemannian manifold of dimension \(n\), Euclidean space, or a Euclidean half-space. Write \(m\) for the **least** of the prescribed chamber volumes divided by the volume of the other factor \(Y\); count the exterior too when \(B\) is compact. For any fixed number of chambers, if \(h(Y)m^{1/n}\) is sufficiently large, every perimeter-minimizing cluster on \(B\times Y\) is exactly a product with \(Y\). The threshold depends on the base and number of labels alone. In particular on \(\mathbb R^n\times Y\) with fixed compact connected \(Y\), one only needs the smallest prescribed volume to be large. The others may grow arbitrarily faster.

The principal estimate is a localized Jensen inequality for perimeter under **mean** volume constraints on expanding bases. Instead of one global penalty for disagreement we use a quadratic interaction of range three. Opposite local comparisons give uniform control even on arbitrarily improbable members of a mixture. A common deletion argument prevents infiltration of phases, and a maximum-weight spanning tree spreads the volume corrections over as many regular patches as needed. The proof uses neither a global classification of minimizers nor global interface regularity.

## 1. Main theorem and scale

Let \(q\ge2\) be fixed. Manifolds are smooth and connected, and may have smooth boundary. Use relative perimeters in the interior (all walls free), the ordinary Riemannian measures, equal interface costs and the product metric. Take \(B\) as in the abstract, \(n\ge1\), and \(Y\) any positive-dimensional compact manifold as above. Write
\[
                 h(Y)=\inf_{0<|U|\le |Y|/2}
                                 \operatorname{Per}_Y(U)/|U|.
\]
Use \(q\) labels. On a compact base prescribe \(x_i>0\) summing to \(|B|\). On either noncompact model prescribe \(q-1\) positive finite \(x_i\), with the last label the infinite exterior. On the product prescribe \(|Y|x_i\). Put \(m=\min_i x_i\), omitting the infinite entry. Let \(I_B(x)\) be the infimum of \(P(\mathcal E)=\frac12\sum_i\operatorname{Per}(E_i)\) over such base partitions \(\mathcal E\).

**Theorem.** There is \(C=C(B,q)<\infty\) such that
\[
 h(Y)m^{1/n}>C
       \quad\Longrightarrow\quad
                 I_{B\times Y}(|Y|x)=|Y|I_B(x).                     \tag{1}
\]
In this range both minima exist and the minimizing product-space partitions are **exactly** \(\mathcal E\times Y\) for base minimizers \(\mathcal E\), up to null sets. There is no upper bound on any ratio \(x_i/x_j\) of finite entries, and no dependence on the dimension or other geometry of \(Y\).

The sufficient scale is sharp in order as a **uniform** assertion. For example, for a sequence \(\rho_j\downarrow0\) and compact fibers \(Y_j\), the eventual conclusion for **every** fixed compact connected \(n\)-dimensional base and **all** fractions at least \(\rho_j\) holds if and only if
\[
                           h(Y_j)\rho_j^{1/n}\longrightarrow\infty .
\]
Indeed (1) gives sufficiency; necessity already follows from the equal small fractions test in [S, §1] on homothetic copies of one base. On the noncompact models [S, Theorem 2] gives strict failure for sufficiently small \(h(Y)m^{1/n}\) when the finite volumes are equal. We do **not** infer a matching obstruction at each individual vector of unbounded ratios, or identify an optimal numerical constant.

We use [H] for the graph, BV and fiber arguments and [S] for noncompact base profiles; immutable references are at the end. Their respective hypotheses of a compact positive fraction range or a bounded ratio of finite chambers would not prove (1). The issue here is that after rescaling the smallest chamber to volume one, both total perimeter and other prescribed volumes can diverge.

## 2. Localized Jensen inequality

Fix a compact base \(S\), write \(T=S_L\) for its rescaling by the factor \(L\) in length, and take \(L\to\infty\). Work first with \(n\ge2\). Fix any \(b>0\). Constants in §§2–8 may depend on \(S,q,b\) but not on large \(L\), the upper sizes of the volumes or the probabilities of individual partitions.

Use the interface measure \(\mu_{\mathcal E}=\frac12\sum_i|D\mathbf1_{E_i}|\) on \(T\), extended by zero to the wall. Put \(v(\mathcal E)=(|E_i|)_i\) and write \(D_{\mathcal E\mathcal F}\) for the set of points where the labels disagree. Fix a nonnegative Lipschitz \(k\le1\), equal to one on \([0,2]\) and zero on \([3,\infty)\). Set
\[
 K(p,z)=k(\operatorname{dist}_T(p,z)),\qquad
 J(D)=\int_D\int_D K(p,z)\,dz\,dp .
\]
The base distance is intrinsic. All fixed-radius balls have uniform volume bounds above and below for large \(L\), with bounds proportional to the \(n\)-th power of the radius for bounded radii. On any fixed scale the charts of [S, §2] tend smoothly to Euclidean or half-space charts, using wall charts if scaled distance to the wall stays bounded. We use these elementary consequences of smooth compact geometry throughout.

Choose a Borel partition into cells \(Q\) by a maximal \(1/4\)-separated net of centers, taking balls of radii in \([1/4,1/2]\) and removing earlier balls, assigning faces consistently. One can use ordinary coordinate balls intersected with \(T\), with radii in \([1/3, 2/5]\) in asymptotically orthonormal charts, so each contains its intrinsic \(1/4\)-ball and is contained in the intrinsic \(1/2\)-ball. We use this latter convention when face regularity is needed. The cells have diameter at most one, their boundaries in the interior lie on boundedly many smooth faces of bounded area, and coordinate sweeps within any cell have uniformly bounded relative cut area. A ball of any fixed radius meets boundedly many cells by packing. In particular
\[
 \sum_Q |Q\cap D|^2\le J(D)\le C\sum_Q |Q\cap D|^2 .                \tag{2}
\]
The upper bound follows by summing products over boundedly many nearby cells and using \(2uv\le u^2+v^2\). It still holds for the indicator kernel of any fixed larger range with a constant depending on the range. These comparisons also localize by enlarging the region under consideration a bounded amount.

**Lemma 1.** For all sufficiently large \(L\) and every random finite-perimeter partition \(\mathcal E\) on \(T\) with \(\mathbb E v(\mathcal E)=x,\ \min x_i\ge b\), there are uniform \(A_*,M\ge1\) such that
\[
 I_T(x)\le \mathbb E\sum_Q\min\{\mu_{\mathcal E}(Q),M\}
         +A_*\sum_Q\mathbb E |Q\cap D_{\mathcal E\mathcal E'}|^2,    \tag{3}
\]
where \(\mathcal E'\) is an independent copy. The random quantities are understood to be measurable; we only need the lemma for BV slices.

First prove the following uncapped finite-mixture inequality for at most \(q\) members, with any fixed lower bound \(b\) on mean volumes. Use indices \(s,t\) for members and \(i,j\) for labels. Let \(\lambda_s>0\) sum to one, \(\lambda_1=\max_s\lambda_s\). Write \(D_{st}=D_{\mathcal E_s\mathcal E_t}\), \(P_s=P(\mathcal E_s)\). The claim is
\[
 \sum_s\lambda_s P_s+A\sum_{s,t}\lambda_s\lambda_t J(D_{st})
            \ \ge\ I_T(x),\qquad x=\sum_s\lambda_s v(\mathcal E_s), \tag{4}
\]
with one finite \(A\) for all sufficiently large \(L\). We pass to arbitrary laws and the cap in §8.

Suppose (4) fails. Take \(L\to\infty,\ A\to\infty\) with violations and, on each base, minimize the left side at the given weights and prescribed mean volumes. Compactness and lower semicontinuity of BV and continuity of the penalty in measure give a minimum; each individual weight is positive at that stage. Its value is strictly below \(I_T(x)\). We write the minimizing families with the same notation, taking subsequences as needed. The number of members can be kept fixed, and \(\lambda_1\ge1/q\). The two members of a comparison need not have the same individual volumes.

## 3. Mean geometry and uniform corrections

### 3.1. Local energy

In any fixed-size ball the **weighted** perimeter and local penalty are bounded:
\[
 \sum_s\lambda_s\mu_s(B_R)+
      A\sum_{s,t}\lambda_s\lambda_t J(D_{st}\cap B_R)\le C_R,       \tag{5}
\]
where \(\mu_s=\mu_{\mathcal E_s}\). In a slightly larger coordinate box overwrite all members by one common partition having the old mean volumes inside the box. Consecutive coordinate slabs suffice. The interior and gluing costs are bounded independently of the positions of the cuts. The penalty loses all interactions touching the box and gains none. The box may be a half box at a wall; the faces can be chosen to be continuity and trace faces for the finitely many partitions. This proves (5).

In particular on every such ball
\[
      \sum_s\lambda_s|D_{s1}\cap B_R|^2\le C_R/A                    \tag{6}
\]
by (2), or by covering with boundedly many sets of diameter at most two. The mean densities \(\rho_i=\sum_s\lambda_s\mathbf1_{E_{s,i}}\) are locally \(O_R(A^{-1/2})\)-close in \(L^1\) to the indicators of member 1, called the anchor. Its local perimeter is bounded by (5).

### 3.2. No label vanishes from all pointed limits

A global estimate **for each label separately** is needed, since total volume can be unbounded. Put \(D^i_{st}=E_{s,i}\triangle E_{t,i}\). We have
\[
 \sum_s\lambda_s\operatorname{Per}(E_{s,i})+
 A\sum_{s,t}\lambda_s\lambda_t J(D^i_{st})\le C x_i .               \tag{7}
\]

To see this, merge label \(i\) into the same label \(j\ne i\) in all members. This removes each \(i,j\) interface and all disagreements between those two labels, creating no new ones. In the merged label \(j\) rename the part in a single common region \(U\) back to \(i\) with mean volume \(x_i\). This last step changes no disagreement set: the pointwise relabeling is injective among the remaining labels. Its mean cut cost can be bounded by \(C(x_i+1)\le C_b x_i\), as follows.

Take an auxiliary net partition as in §2, choosing the ball radii by coarea so that the sum of the integrals of \(\rho_i+\rho_j\) on the cell faces, counting both sides, is at most \(C(x_i+x_j)\). Indeed each random radius in the fixed interval costs in expectation at most a constant times the mass in the enlarged ball, with bounded overlap. Radii may be taken at common BV trace levels with no perimeter charge on the faces. Count for each cell its merged mean mass and its merged face cost, the integral of that density over its interior boundary. Order the positive-mass cells by increasing ratio of cost to mass. The full cells in a prefix of mass at most \(x_i\) then cost at most \(C x_i\), by the weighted average ratio bound. Stop at the target, cutting at most one further cell by a coordinate plane for exact mean volume; this charges at most a constant, including all that cell's faces. The sweep is continuous in mass and even an exceptional cut costs no more than its full face area in addition to original perimeter. Take \(U\) to be this union of whole and partial cells. Across the good faces of the whole cells only merged-label trace can add perimeter. This proves the stated bound.

For each \(j\), minimality therefore bounds the sum of the removed weighted perimeter and \(A\) times removed interaction by \(C x_i\). Summing over \(j\ne i\) counts precisely the \(i\)-perimeters. At a point of \(D^i_{st}\) one choice of \(j\) removes the disagreement, hence all its interactions with \(D^i_{st}\) are among the removed terms. Positivity gives (7).

For \(D=D^i_{st}\), the uniform local BV Sobolev inequality with cutoffs in balls or half charts gives
\[
 |D\cap Q|^{1-1/n}\le C(\operatorname{Per}(D;B_2(Q))+|D\cap B_2(Q)|).
\]
Here \(B_2(Q)\) denotes the radius-two neighborhood, with relative perimeter; see [S, (4)]. On cells with \(|D\cap Q|\le\epsilon\) multiply by \(\epsilon^{1/n}\); on the others bound \(|D\cap Q|\le |D\cap Q|^2/\epsilon\). Summing with bounded overlap and using (2), (7) and the BV symmetric-difference bound yields
\[
 \sum_{s,t}\lambda_s\lambda_t |D^i_{st}|
               \le C(\epsilon^{1/n}+1/(A\epsilon))x_i=o(x_i),
\]
taking, for example, \(\epsilon=A^{-1/2}\). Thus the anchor has label \(i\) volume at least \(x_i/2\) eventually, and its perimeter of that label is at most \(C x_i\). Applying the same local Sobolev bound to that label and summing shows that some unit ball has anchor volume of label \(i\) at least a fixed positive constant. Otherwise its volume would be at most \(C(\sup_Q |E_{1,i}\cap Q|)^{1/n}x_i=o(x_i)\).

### 3.3. One system of mean-volume fields

For every nonempty proper cut \(G\) of the labels there is a ball of bounded radius with anchor volumes on both sides uniformly positive. Indeed a continuous local average of the indicator of the union on side \(G\), using a bump equal to one on a unit ball and supported in a radius-two ball, divided by the integral of the bump, attains a value bounded away from zero at one center and a value bounded away from one at another. If neither is already mixed, use connectedness to interpolate between them.

Choose one such center per cut and take pointed limits on increasing balls, using (5), the local charts and BV compactness, including up to a wall. There are finitely many limit charts to consider; overlap between them is harmless. The limits are genuine partitions by (6). The mean-volume derivatives of compactly supported smooth interior fields over all these charts span
\[
                         \mathcal T=\{z\in\mathbb R^q:\sum_i z_i=0\}.
\]
In fact an annihilator would give a linear combination of limiting label indicators constant on each connected chart interior, by zero distributional derivative. If its coefficients differed, cutting between two distinct levels would contradict the chart witnessing that cut. Select \(q-1\) fields and transport them to \(T\); their supports lie in boundedly many fixed-radius balls, and they have bounded smooth norms. Their derivative matrix stays uniformly invertible onto \(\mathcal T\) for mean densities sufficiently close on these supports, by local convergence.

As in [H, §2], a small mean-volume error \(a\in\mathcal T\) can now be corrected exactly with one common diffeomorphism, with times \(O(|a|)\). Indeed the volume derivatives are integrals against derivatives of the Jacobian, with uniformly bounded second derivatives in the times; use the inverse function theorem. We will apply this when changes of the mean densities are small in \(L^1\) and the local weighted bounds (5) hold, possibly with enlarged constants. The increase of the **whole objective** is then at most \(C|a|\). For perimeter use the surface Jacobians on the supports. In the penalty use the two volume Jacobians and the \(O(|a|)\) change of the kernel by displacement, only for pairs within distance four with at least one entry in the fixed support neighborhoods. Their weighted interaction with the indicator kernel of range four, multiplied by \(A\), is locally bounded by (2), (5) on enlarged neighborhoods. Thus this cost estimate does not contain the total volume, global perimeter or a factor \(A\). A bounded number of supports with the stated bounds suffice even if they overlap.

## 4. Opposite local comparisons

The important improvement of (6) is an **individual** bound:
\[
            \mu_s(B_1(p))\le C,\qquad
             |D_{s1}\cap B_1(p)|\le C/A                         \tag{8}
\]
for every member and center, however small \(\lambda_s\) is. Fixed larger balls then have analogous bounds by covering. Fix \(s\ne1\), put \(D=D_{s1}\) and \(\delta=\sup_p |D\cap B_1(p)|\).

### 4.1. A first individual bound

Replace just member \(s\) by the anchor in a ball \(U=B_r(p)\), \(1<r<2\), and correct the mean by §3.3. Choose \(r\) at a good trace level with bounded face area by coarea. The change of mean densities in \(L^1\) is at most \(2\lambda_s|D\cap U|=o(1)\) by (6). The local weighted bounds needed for correction stay valid: the inserted anchor has bounded perimeter there, and the new disagreement with any member \(t\) is contained in \(D_{st}\cup D_{1t}\). Apply (2) with the squared triangle inequality and use \(\lambda_1\ge1/q\) in (5). Thus correction costs \(O(\lambda_s |D\cap U|)\).

Divide the comparison by \(\lambda_s\). The inserted perimeter and seam cost at most \(C\). In the penalty the ordered-pair contribution for a change of \(s\) has coefficient \(2A\lambda_t\) for each \(t\ne s\). Against \(t=1\) the change saves at least \(2A\lambda_1 J(D\cap U)\). For \(t\ne1,s\) the interactions internal to \(U\) after replacement contribute at most \(C\) in total by (5). For interactions crossing the boundary of \(U\), discard the old term. The new one is bounded by
\[
       C A\sum_t\lambda_t |D_{1t}\cap B_5(p)|
                                     |D_{st}\cap B_5(p)|
                         \le C+C\sqrt{A}\,\delta
\]
by (6), \(D_{st}\subset D\cup D_{1t}\) and bounded covering. Hence
\[
 \mu_s(B_1(p))+c A |D\cap B_1(p)|^2\le C+C\sqrt A\,\delta .
\]
Taking the supremum first gives \(\sqrt A\,\delta\le C\), and then the perimeter bound in (8). In particular all the local energy bounds in (5) now hold even without the weights, separately for every member and pair.

### 4.2. Cancellation in the two directions

Take \(U=B_r(p)\) of any bounded fixed radius at good trace levels. Test both the preceding replacement and the reverse one (anchor replaced by \(s\) in \(U\)), **separately**. For either change the mean error and \(L^1\) change of mean densities are bounded by twice the weight of the changed member times \(|D\cap U|=O_r(A^{-1/2})\). The post-change local weighted bounds in the correction neighborhoods hold in both directions. To avoid any need for a uniform local area bound on an arbitrary distance sphere, the following more precise convention can be used. For \(r\) in a unit interval of fixed bounded radii take a level with sphere area at most \(C_r\) and seam disagreement at most four times the integral of the disagreement over that annulus. Such levels exist by coarea and Markov's inequality, choosing \(C_r\) four times an upper bound on the annulus volume. All constants in the volume-restoration costs may depend on this fixed radius range.

Divide each comparison by the corresponding changed weight and add. The changes of the two interior perimeters cancel; the seams charge at most twice the disagreement on the sphere. For every \(t\notin\{s,1\}\) write \(b=\mathbf1_{D_{st}}\) and \(c'=\mathbf1_{D_{1t}}\). The sum of the two changes in their \(J\)-terms equals
\[
      -2\int_{U\times U^c} K(p',z)
                    (b-c')(p')(b-c')(z)\,dp'\,dz ,
\]
since the two inside restrictions are exchanged. Its absolute value is bounded by twice the interaction of \(D\cap U\) with \(D\setminus U\). The mutual terms save at least \(2A(\lambda_s+\lambda_1)J(D\cap U)\). Consequently
\[
 A J(D\cap U)\le
   C A\int_{(D\cap U)\times(D\setminus U)} K
                 + C_r\delta .                                     \tag{9}
\]
Here \(C\) in the first term is independent of the radius range. Intrinsic distance levels may be used throughout: coarea applies with gradient of norm one almost everywhere off the center in the interior, and at almost every radius the BV traces and zero sphere charge conditions hold.

To absorb the shell term let
\[
             T_j=\sum_{\operatorname{dist}(p,p_Q)\le j}
                                   |Q\cap D|^2
\]
with \(p_Q\) the net center. Use radii in \((j+5,j+6)\) in (9) for integer \(j\ge2\). The left side dominates \(A T_j\). All cells of interacting points across the sphere have centers at distance strictly between \(j\) and \(j+11\), and boundedly many neighbors. The first term is thus at most \(C'A(T_{j+11}-T_j)\), by (2). Hence
\[
                  A T_j\le\vartheta A T_{j+11}+C_j\delta ,
                     \qquad 0<\vartheta<1 ,
\]
with one \(\vartheta\). For every fixed \(J\ge2\) and sufficiently large \(L\), \(T_J\le C(1+J)^n\delta^2\) by packing, with \(C\) independent of \(J\) since each fixed bounded scale is asymptotically Euclidean or a half-space. Also \(|D\cap B_1(p)|^2\le C T_2\). Iterate a **fixed** number \(N\) of times with \(J=2+11N\), chosen so that the resulting \(C(1+J)^n\vartheta^N<1/2\). Taking the supremum over \(p\) yields \(A\delta^2\le C_N\delta+\tfrac12 A\delta^2\). This proves (8).

## 5. Absence, first variation and regular sheets

### 5.1. Simultaneous clearing

For a nonempty proper set \(G\) of labels put \(U_s=\bigcup_{i\in G}E_{s,i}\). In fixed-size local coordinates centered at any point, including near a wall, take coordinate balls \(B_r^*\) intersected with the base. A uniform sufficiently small \(r_0>0\) can be chosen so that the following holds for some \(\epsilon_0>0\):
\[
   \max_s |U_s\cap B_{r_0}^*|<\epsilon_0
             \quad\Longrightarrow\quad
           |U_s\cap B_{r_0/2}^*|=0\quad\text{for all }s.             \tag{10}
\]
Use a half-space chart when necessary; the ball center need not lie on the wall.

Write \(f_s(r)=|U_s\cap B_r^*|\), \(g(r)=\sum_s\lambda_s f_s(r)\). Inside \(B_r^*\), merge all labels of \(G\) in every member into the same label outside \(G\) chosen to maximize weighted contact with \(G\) there. The penalty cannot increase. At least \(1/q\) of the weighted perimeter of the \(U_s\) in the ball is saved. At almost every radius the seam costs at most \(C g'(r)\) by coarea in these smooth coordinates. The mean is restored for cost at most \(C g(r)\) by §3.3, choosing \(r_0\) small for the mean change. Indeed local weighted costs stay bounded, the total added face area is bounded and the penalty only decreases. Applying a uniform relative BV Sobolev bound to \(U_s\cap B_r^*\), including the spherical cut in the perimeter, gives
\[
          \sum_s\lambda_s f_s^{1-1/n}\le C(g'+g).
\]
This Sobolev bound is local in the larger chart, with reflection at a free wall. Taking \(r_0\) small absorbs \(C g\) by the uniform upper bound \(f_s\le C r_0^n\).

One cannot use Jensen in the wrong direction here; the weights can vanish along the sequence. Suppose \(f_s(r_0)\le\epsilon\) for all \(s\). Whenever \(g>0\), some \(s\) has \(\lambda_s f_s\ge g/q\). Consequently, almost everywhere there,
\[
  1\ \le\ C g'\,g^{-1+1/n}
              \sum_{s:g\le q\lambda_s\epsilon}\lambda_s^{-1/n}.
\]
If \(g(r_0/2)>0\), integrating gives
\[
 \frac{r_0}{2}\le
 C\sum_s\lambda_s^{-1/n}
              \int_0^{q\lambda_s\epsilon} t^{-1+1/n}\,dt
           \le C'\epsilon^{1/n}.
\]
The cancellation is uniform over all positive weights. This is impossible for sufficiently small \(\epsilon\), proving (10).

### 5.2. First variation

For each member the multiplicity-one interface varifold satisfies, in the interior,
\[
                 |\delta\mu_s(Z)|\le C\int |Z|\,d\mu_s               \tag{11}
\]
for smooth compactly supported fields. It suffices first to use fields in a unit ball. Change that member only by the flow for time \(t\), and write \(e(t)\) for the volume where the member changes labels. By (8) and the range of \(K\), the increase in penalty is at most
\[
                 C\lambda_s\big(e(t)+ A e(t)^2\big).
\]
Indeed the new local disagreement against any other member is contained in the old one together with the change set; expand the two factors of \(J\). The correction costs \(O(\lambda_s e(t))\) by §3.3. Here first take \(t\to0\) at fixed \(A\), so the local bounds for correction persist. Apply [H, (4)] to \(e(t)\), divide by the weight and use both signs to obtain (11). A nonnegative partition of unity extends it to general interior fields. The infinitesimal argument alone would not have supplied (10), because the term \(A e(t)^2\) need not be negligible in a finite modification.

### 5.3. Local strict convergence

From any sequence of centers take pointed charts as in §3. Up to subsequences all members converge locally in measure to one partition by (5), (8) and compactness. On bounded sets compactly contained in the limiting interior their perimeter measures converge to its interface measure. To prove the upper bound, use coordinate balls compactly inside. After extraction almost every radius gives convergence in measure of the labels on the sphere by Fubini, with no perimeter charge there for the limit or any approximant. Insert the **same limiting partition** inside the ball for every member. The weighted seam is \(o(1)\), the mean error is \(o(1)\), the inserted cost converges to that of the limit by smooth metric convergence, and the penalty cannot increase. After correction by §3.3 the weighted limsup of the old costs inside is at most the limiting cost. Lower semicontinuity and \(\lambda_1\ge1/q\) therefore give convergence for the anchor.

For the other members replace just member \(s\) by the anchor in this ball. After division by its weight the seam is \(o(1)\), correction costs \(o(1)\), and all positive penalty changes are \(O(1/A)\) by (8) on the enlarged ball. Hence each old interior cost has limsup at most the anchor's limit. Together with lower semicontinuity this proves the assertion, using a countable dense set of centers and dense continuity radii. The argument works on any fixed bounded scale, not merely a single unit ball.

### 5.4. A patch near every active cell and cut

For a cut \(G\), call a cell \(Q\) active if for some \(s\) the groups \(G,G^c\) of member \(s\) and of the anchor disagree on a set of positive volume in \(Q\). Choose a density point of that disagreement. Both groups occur in the family arbitrarily near it. By (10) applied to each group, and (8), the anchor has a uniformly positive amount of each in a bounded surrounding ball. This argument is needed even if the observed mismatch has extremely small volume.

There is a regular sheet crossing this cut within uniformly bounded distance of every active cell, in the following precise sense. On a fixed-size interior box all members are single graphs with uniformly bounded slopes, in common coordinates, with the same two labels \(i\in G,j\notin G\) on the two sides. The box contains a fixed-radius ball about a point of the anchor interface. One may assume the coordinates have volume element \(dy\,dz\), the metric and its inverse have uniform bounds through two derivatives, and the graphs stay a uniform distance from the horizontal top and bottom. The base domains are cubes on which we have room to pass to smaller concentric cubes.

Here and below these uniform constants are needed along the extracted violating sequence. Indeed if no uniform choice existed, take bad cells and a fixed cut by extraction. In a connected limiting chart about them both groups occur with positive volume. Their union interface has positive interior measure, since otherwise a nonconstant indicator would have zero distributional derivative. Pick a density-one reduced-interface point on a crossing label pair. By (11), local strict convergence and Allard regularity, every member has a common graph patch of the asserted type near it for all large indices, a contradiction. More explicitly, use [H, §4] and [S, §3.2]: in the rescaled smooth embeddings the ambient curvature term is bounded; at a sufficiently small fixed continuity radius about the density-one point the mass ratio and the radius times the first-variation bound meet Allard's smallness assumptions. Centers on each approximating support tend to the point. On smaller balls the resulting single sheets converge after extraction in \(C^1\) to the same sheet, identified by convergence of the measures. Label agreement on the sides follows by convergence in measure and zero perimeter off each sheet. Integrating the coordinate volume density in the vertical coordinate gives the stated volume coordinates. Only interior points are used, even when the limiting chart is a half-space.

We will also ensure at least one crossing patch for every cut, whether active or not, using the mixed centers of §3.3 and the same argument. There are finitely many cuts.

## 6. Routing over regular sheets

Take one candidate patch per active cell and cut and the extra ones of §5.4. Select a maximal separated subfamily of centers for each unordered label pair, at a fixed small separation. Different pairs already have their centers separated by a uniform distance: the ball about one center has only its two labels and a single sheet, whereas the other center is a two-label interface point of the anchor. Shrink all boxes to a common smaller size so that the selected boxes are disjoint. This is possible because the centers are on the anchor sheets and the other heights differ uniformly by \(o(1)\) on smaller domains: the slopes are bounded and the integral of each absolute height difference from the anchor is \(O(1/A)\) by (8). There are still uniform margins and size, and a bounded number of selected centers in every bounded ball.

Let \(N_{ij}\) be the number of selected patches for the pair \(i,j\), \(N(G)=\sum_{i\in G,j\notin G}N_{ij}\). For every cut \(N(G)>0\), and its number of active cells is at most \(C N(G)\). In fact each of their candidate centers is near a selected center of the same pair, and one bounded ball meets only boundedly many cells. These bounds are independent of the total number of cells.

Write
\[
   d_{sQ}=|D_{s1}\cap Q|,\qquad
   \bar d_Q=\sum_s\lambda_s d_{sQ},\qquad
   D_0=\sum_{s,Q}\lambda_s d_{sQ}^2 .
\]
We have \(d_{sQ}\le C/A\) by (8), and \(D_0\le q\sum_{s,t}\lambda_s\lambda_t J(D_{st})\) by (2) and the anchor weight. The volume errors \(z_s=x-v(\mathcal E_s)\in\mathcal T\) have mean zero. For any cut,
\[
 \begin{split}
   \left|\sum_{i\in G} z_{s,i}\right|
      &\le\sum_{Q\ \mathrm{active\ for}\ G}(d_{sQ}+\bar d_Q)
       \le C N(G)/A,\\
   \left|\sum_{i\in G} z_{s,i}\right|^2
      &\le C N(G)\sum_Q(d_{sQ}^2+\bar d_Q^2).                      \tag{12}
 \end{split}
\]
These are bounds on **signed aggregate** errors; exchanges internal to a group do not count.

Choose a maximum-total-weight spanning tree on the label graph with positive edge weights \(N_{ij}\). For a tree edge \(e\), delete it to get its fundamental cut \(G_e\). Every edge crossing this cut has weight at most \(N_e\), or the tree could be improved. Hence \(N(G_e)\le q^2 N_e\). Route \(z_s\) on the tree: the oriented flow on \(e\) is the signed sum over \(G_e\), since the incidence matrix of a tree is an isomorphism onto \(\mathcal T\). Divide this flow equally among the \(N_e\) patches for \(e\), reversing signs as necessary so that positive bump height increases the lower label. Denote these individual shifts by \(a_{s\ell}\), zero on unused patches. By (12)
\[
    \sum_s\lambda_s a_{s\ell}=0,\qquad
    \max_{s,\ell}|a_{s\ell}|\le C/A,\qquad
    \sum_{s,\ell}\lambda_s |a_{s\ell}|^2\le C D_0 .                  \tag{13}
\]
For the last estimate divide each squared cut error by \(N_e\), sum over the \(q-1\) tree edges and use \(\sum_Q\bar d_Q^2\le D_0\). This avoids any upper bound on a chamber's volume or the absolute error to be corrected.

## 7. Simultaneous smoothing with a nonconstant kernel

On a selected box write \(z=u_s(y)\) for its graphs over \(Q_{2r}=(-2r,2r)^{n-1}\), with \(0<r\le1/2\) independent of the box, and put
\[
                \bar u=\sum_s\lambda_s u_s,\qquad w_s=u_s-\bar u,
       \qquad D_\ell=\sum_s\lambda_s |D_{s1}\cap\mathrm{box}_\ell|^2 .
\]
The disagreement of two members in the box is precisely between their graphs. Thus
\[
 \sum_s\lambda_s\left(\int_{Q_{2r}} |w_s|\right)^2\le4D_\ell,
                       \qquad \sum_\ell D_\ell\le C D_0             \tag{14}
\]
by bounded packing and (2)'s cell comparison (each box meets boundedly many cells and conversely).

As in [H, §5], smooth all members in this box toward their pointwise mean,
\[
               u_s^*=\bar u+(1-\chi)w_s ,
\]
where \(0\le\chi\le1\) is a smooth cutoff inside the cube. The mean volumes are unchanged exactly. The kernel in this paper need not decrease pointwise, so we verify the needed estimate for the interaction. In any column the disagreement interval for \(s,t\) is sent to its new interval by
\[
        (y,z)\mapsto(y,(1-\chi(y))z+\chi(y)\bar u(y)).
\]
On the old interval its displacement is at most \(C\chi(|w_s|+|w_t|)\) in base distance, and its volume multiplier is \(1-\chi\). This is a columnwise integration formula, also when the new interval has length zero. Use identity outside the box. For the upper bound on new interaction one may discard the multipliers since \(K\ge0\). The change of \(K\) is bounded by a constant times the sum of the two displacements, and can be nonzero only if at least one point moved and the other is in a bounded neighborhood of it. The old disagreement volume there is \(O(1/A)\) for every pair by (8). Therefore the **increase** of the whole penalty is bounded by
\[
 C\sum_{s,t}\lambda_s\lambda_t
             \int \chi |u_s-u_t|(|w_s|+|w_t|)
                  \ \le\ C'\sum_s\lambda_s\int\chi w_s^2 .           \tag{15}
\]
No gradient of the cutoff is needed for this cost.

For clarity the graph argument gives
\[
              \sum_s\lambda_s\int_{Q_r}|\nabla w_s|^2\le C D_\ell .  \tag{16}
\]
Indeed in volume coordinates of metric \(G\) the area integrand is
\(F(y,z,p)=\sqrt{(-p,1)^T G^{-1}(y,z)(-p,1)}\).
On the uniform bounded slope and height ranges its Hessian in \((z,p)\) is bounded below as a quadratic form by \(c|\dot p|^2-C|\dot z|^2\). The \(pp\)-block is also bounded above on all slopes. For \(r\le r'<R\le2r\) take \(\chi=1\) on \(Q_{r'}\), supported in \(Q_R\), with \(|\nabla\chi|^2\le C\chi/(R-r')^2\). Before adding the slope term \(-w_s\nabla\chi\), the weighted area decrease per horizontal point is at least
\(\chi\sum_s\lambda_s(c|\nabla w_s|^2-Cw_s^2)\) by convex interpolation with that Hessian lower bound. In the linear slope term subtract \(F_p(y,\bar u,\nabla\bar u)\), since the \(w_s\) have weighted sum zero. The residual and the quadratic slope cost are at most
\(\sum_s\lambda_s(c\chi|\nabla w_s|^2/2+C w_s^2/(R-r')^2)\)
by the same derivative bounds and Young's inequality. Minimality, including (15), gives
\[
 T(r'):=\sum_s\lambda_s\int_{Q_{r'}}|\nabla w_s|^2
           \le C(R-r')^{-2}\sum_s\lambda_s\int_{Q_R} w_s^2 .
\]
Subdivide \(Q_R\) into cubes of side comparable to \(\kappa(R-r')\). Poincaré on each cube and (14) yield
\[
                T(r')\le C\kappa^2 T(R)+
                            C\kappa^{-(n-1)}(R-r')^{-(n+1)} D_\ell .
\]
Take \(C\kappa^2<2^{-n-2}\) and iterate on radii \(2r-2^{-j}r\), using bounded slopes for the last term. This is (16).

Now add \(a_{s\ell}\psi_\ell\) to each **original** graph, where the smooth bump is supported in \(Q_r\), has integral one and uniformly bounded smooth norms. By (13) the changes stay within the boxes and give precisely the required volume vector \(x\) in each member. Let \(L_{s\ell}\) be the unperturbed first area derivative for this bump and \(\bar L_\ell\) its expression on the mean graph. The derivative integrates \(F_z\psi_\ell+F_p\cdot\nabla\psi_\ell\); hence (14), (16) give
\[
                \sum_{s,\ell}\lambda_s |L_{s\ell}-\bar L_\ell|^2
                              \le C D_0 .
\]
Bounded second derivatives on the relevant ranges, disjointness, Taylor expansion and cancellation of the mean shifts in (13) show
\[
 \begin{aligned}
 I_T(x)&\le\sum_s\lambda_s P_s+
       \sum_{s,\ell}\lambda_s (L_{s\ell}-\bar L_\ell)a_{s\ell}
                           +C\sum_{s,\ell}\lambda_s a_{s\ell}^2\\
       &\le\sum_s\lambda_s P_s+C D_0 .
 \end{aligned}
\]
This contradicts strict violation for \(A\to\infty\), proving (4). Although some constants were selected after extraction, a violating sequence with \(A,L\to\infty\) would have admitted exactly this extraction, so uniform finite constants exist.

## 8. Arbitrary mixtures, capping and fibers

### 8.1. Proof of Lemma 1

Fix any reference partition \(\mathcal W\). Apply (4) with lower mean bound \(b/2\). By the triangle inequality for disagreement volumes in each cell and (2), a uniform \(A_*\) gives
\[
   I_T(x)\le\sum_s\lambda_s
         \left(P_s+A_*\sum_Q |Q\cap D_{\mathcal E_s\mathcal W}|^2\right)
                                                                    \tag{17}
\]
for at most \(q\) members at mean \(x_i\ge b/2\). This holds for arbitrary finite families: minimize this linear expression over weights at the given mean. An extreme minimizing choice has at most \(q\) positive weights, since the \(q\) volume equations already fix total weight.

For each member replace its partition in every cell with \(\mu_s(Q)>M\) by consecutive coordinate slabs with **its own** label volumes in the cell. This costs at most a fixed constant \(C\) per such cell in new perimeter, including seams, and preserves all volumes. Indeed outside the closures of the replaced cells one keeps original perimeter, bounded by the sum charged to unreplaced cells. The interior slab cuts and boundaries of replaced cells have bounded area each; any perimeter on those boundaries is at most their area by multiplicity one. The same reasoning works if old interfaces coincide with cell faces, which were assigned in the Borel partition. In the squared-distance part of (17) the new contribution on each replaced cell is at most \(A_*\sup_Q|Q|^2\). Taking \(M\) larger than the sum of these two bounds shows that (17) holds with \(P_s\) replaced by \(\sum_Q\min\{\mu_s(Q),M\}\), using the original disagreement term.

For an arbitrary law with \(\min x_i\ge b\), approximate by finite empirical laws so the mean and the expected capped expression at the fixed reference converge, by the law of large numbers. All quantities are bounded on this fixed compact \(T\) and the mean volumes eventually exceed \(b/2\). The profile is continuous at positive volumes by the volume correction of [H, §2], or use just lower semicontinuity. This proves the corresponding integral bound for every fixed \(\mathcal W\). Average with an independent copy as reference to obtain (3).

### 8.2. Fiber control cell by cell

Now take a competitor on \(T\times Z\), with \(Z\) a compact connected fiber, prescribed volumes \(|Z|x\) for \(\min x_i\ge b\), finite perimeter measure \(\mu\), and product normal components \(N_T,N_Z\). Write \(\xi=d\mathrm{vol}_Z/|Z|\), \(h=h(Z)\), and \(\pi\) for projection onto \(Z\). For each cell put
\[
 f_Q(s)=\mu_{\mathcal E_s}(Q),\quad
 \nu_Q=|Z|^{-1}\pi_\#(\mathbf1_{Q\times Z}|N_Z|\mu)=g_Q\xi+\nu_Q^\perp ,
 \quad
 \mathcal R_Q=\int \Phi(g_Q)\,d\xi+\nu_Q^\perp(Z),\qquad
 \Phi(u)=\sqrt{1+u^2}-1 .
\]
Here \(\mathcal E_s\) is a slice on \(T\), and \(\nu_Q^\perp\) is singular to \(\xi\). BV slicing identifies the analogous projected measure for \(|N_T|\) with \(f_Q\xi\). No cell seam is added: these are restrictions of the actual measures to the Borel cells. The norm inequality for the projection of the two components, [H, (14)], gives
\[
 \frac{\mu(Q\times Z)}{|Z|}
   \ge \int\sqrt{f_Q^2+g_Q^2}\,d\xi+\nu_Q^\perp(Z)
   \ge \int\min(f_Q,M)\,d\xi+M^{-1}\mathcal R_Q .                   \tag{18}
\]
The last step uses monotonicity in \(f_Q\), and
\(\sqrt{M^2+g^2}-M\ge \Phi(g)/M\) for \(M\ge1\).

For independent \(s,t\) of law \(\xi\), [H, (13)] gives, when \(h\ge4\),
\[
             \mathbb E\Phi(|Q\cap D_{st}|)\le
                            \frac{20}{h-1}\mathcal R_Q .             \tag{19}
\]
Indeed the proof there uses only the fiber variations and integrals in the base variable. Restrict these integrals to \(Q\): the function \(w(s)=\int |Q\cap D_{st}|\,d\xi(t)\) has normalized variation at most \(\nu_Q\), by subtracting \(1/2\) from the averaged label coefficients as the indicators sum to one. The fiber Cheeger inequality gives \(\mathbb E w\le2\nu_Q(Z)/h\); the median, chain rule and triangle argument in [H] is unchanged. In particular differentiating in the fiber never differentiates the cell indicator.

Since the cell volumes are bounded, \(u^2\le C\Phi(u)\) on \(0\le u\le |Q|\). Summing (18) and using (3), (19) proves for \(h\) above a fixed constant
\[
          \frac{P(\mathcal E)}{|Z|}\ge I_T(x)+c\sum_Q\mathcal R_Q,
                        \qquad c>0\text{ uniform}.                 \tag{20}
\]
A product realizes the minimum by the compact base direct method. Equality with \(I_T(x)\) forces all fiber variations to vanish, hence constant labeling on almost every fiber up to null sets by connectedness, as required.

### 8.3. Dimension one

On a sufficiently long circle or interval all-positive volumes cost \(q\) or \(q-1\), respectively. For any slice with volume vector \(v\) and \(\min x_i\ge b\), its score is at least \(I_T(x)-C_b\Phi(|v-x|)\): the original jump bound applies unless a label is missing, in which case \(|v-x|\ge b\). By convexity, \(x=\mathbb E v\), and \(|v_s-v_t|\le\sqrt q |D_{st}|\), the average error is at most \(C_{b,q}\mathbb E\Phi(|D_{st}|)\). Apply (18)–(19) with the single cell \(T\) and \(M=q\), since capping at \(q\) retains the same jump bound; no bound on \(|T|\) is needed here. This proves the analogue of (20).

## 9. Scaling back and passing to infinite bases

For compact \(B\), take \(L=m^{-1/n}\) and scale the entire product by \(L\). The base becomes \(B_L\), the least volume normalized by the new fiber volume is one, and the fiber Cheeger constant becomes \(h(Y)/L\). For sufficiently small \(m\), (20) applies with \(b=1\). For the remaining \(m\) use [H, Theorem A] on a compact positive volume range, increasing the constant in (1) since \(m\le |B|/q\). This proves (1) on compact bases.

For \(X=\mathbb R^n\) or \(\mathbb R^n_+\), rescale in the same manner to \(m=1\). Write \(Z\) for the rescaled fiber. Apply (20) with \(b=1/2\) on
\[
             T_L=(S^1_L)^n\qquad\text{or}\qquad
             T_L=(S^1_L)^{n-1}\times[0,L]
\]
respectively, where the circles have length \(L\). For the **fixed** finite list of normalized volumes now being tested, [S, §7.1] gives attainment on \(X\), continuity at that list, and equality of the base values on \(T_L\) and \(X\) throughout a neighborhood of that list for all large \(L\). This use of [S] permits the necessary period to depend on the list's largest entry. The threshold on \(h(Z)\) and the coefficient in (20) do not depend on it.

Take any finite-cost partition of \(X\times Z\) with these volumes. As in [S, §7.2] truncate on increasing boxes along levels with occupied trace tending to zero on the artificial faces, by coarea and finite total occupied volume. Keep the free wall uncut if present. Extend by exterior into \(T_L\times Z\) with \(L\) sufficiently large at each stage. The normalized finite volumes converge to the prescribed list and the exterior volume diverges. The normalized perimeter is at most the original plus \(o(1)\). Thus (20) proves the minimum-value lower bound, and the product supplies equality.

For rigidity one must not dilute a nonzero vertical cost among arbitrarily many cells. If the original vertical variation were positive, it would have positive mass \(a>0\), after division by \(|Z|\), over some fixed bounded base box. Its restriction to this box is unchanged eventually. The box meets at most a fixed number \(N\) of cells for every large period by packing. Each \(\mathcal R_Q\) dominates \(\Phi(\nu_Q(Z))\) by Jensen and the 1-Lipschitz property. Consequently their sum is at least \(N\Phi(a/N)>0\), also valid with the single cell in dimension one. The gap in (20) would persist, excluding a minimizer. Hence all minimizers are products. Scaling back proves the theorem.

## Sources, dependencies and scope

* [H] [Product isoperimetry without regularity assumptions: a Cheeger criterion for any finite number of chambers](https://github.com/blakestone-x/math/blob/d3e1995c15e5fc14d00c55821e6c0dcb93f062c9/Square-Partitions/hutchings-product-isoperimetry-cheeger-3487/theorem.md). We use its fixed-volume-range theorem on compact bases, interior regularity, simultaneous smoothing and fiber inequalities. Its BV references include Ambrosio–Fusco–Pallara and Maggi. For the local bounded-mean-curvature version of Allard regularity see [De Philippis–Gasparetto–Schulze, Theorem 2.1](https://arxiv.org/pdf/2306.02490v3#page=3).
* [S] [The sharp Cheeger scale for shrinking chambers and large clusters in Euclidean products](https://github.com/blakestone-x/math/blob/d1593da7f8337db714514354f60a3ceffc5b894b/Square-Partitions/sharp-cheeger-scale-euclidean-products-3489/theorem.md). We use its local chart and regularity details, large-period base identification, and for the stated uniform sharpness only, its obstruction at comparable volumes. The constants from its bounded-box base identification do not enter the uniform Cheeger threshold here.
* M. Ritoré and E. Vernadakis, [Large isoperimetric regions in the product of a compact manifold with Euclidean space](https://arxiv.org/pdf/1312.1581v2#page=1), Theorem 1.1, establish the large-cylinder conclusion for one finite region and a fixed compact factor without boundary. E. Vernadakis, [Isoperimetric Regions in Anisotropically Scaled Product Manifolds](https://arxiv.org/pdf/2512.09490v1#page=12), Theorem 4.2, treats a fixed fraction with a regularity hypothesis in the unscaled factor. See also J. M. Ruiz and A. Vázquez Juárez, [Isoperimetric estimates in the product of small and large volume manifolds](https://arxiv.org/pdf/2601.06421v2#page=2).

A December 17, 2026 literature screen covered large cylinders, product isoperimetry, cluster problems and Cheeger thresholds. The point of this argument is uniform control with no comparability of prescribed volumes. We do not claim historical priority, formal proof verification or external peer review.
