# Exact products at arbitrary volume ratios for strictly triangular double bubbles and further metric tensions

## 1. Setting and theorem

Let \(B\) be a connected compact smooth \(n\)-dimensional Riemannian manifold, possibly with smooth boundary, or \(X=\mathbb R^n\) or \(\mathbb R^n_+\). Let \(Y\) be any connected positive-dimensional compact smooth Riemannian manifold, possibly with smooth boundary. Work with product metric and ordinary volume; all perimeters are relative to the interiors, so all existing walls are free. For a finite label set of size \(q\ge2\), assign a **constant** positive metric \(\sigma_{ij}\) on the labels, with \(\sigma_{ii}=0\). Each interface contributes its area times \(\sigma_{ij}\), counted once.

Use the following property of the metric, also for its restrictions. For every subset \(H\) having at least two labels and every \(i\in H\), there is a probability list \(p_{ij}>0\), \(j\in H\setminus\{i\}\), such that
\[
  \sigma_{ik}-\sum_{j\in H\setminus\{i\}}p_{ij}\sigma_{jk}>0
        \qquad(k\in H\setminus\{i\}).                    \tag{D}
\]
Positivity of all probabilities can equivalently be imposed after a small perturbation of a list satisfying just the strict savings. There are finitely many lists; in what follows their positive probabilities and savings have uniform lower bounds determined by the fixed metric and the chosen lists.

All strictly triangular metrics on three labels satisfy (D). In fact write \(\sigma_{ij}=h_i+h_j\), with \(h_i>0\) by the strict triangle inequalities. When deleting \(i\), take \(p_{ij}\) proportional to \(1/h_j\) on the other two labels; the displayed expected saving is exactly \(h_i\) for either neighboring label. The two-label restrictions are immediate. Conversely, a triangle equality with \(i\) between \(j,k\) is incompatible with strictly saving both \(i,j\) and \(i,k\) on that triple, by the triangle inequality after replacement. Thus (D) implies all triangles are strict. For general \(q\ge3\), another sufficient condition is \(\sigma_{\max}/\sigma_{\min}<(q-1)/(q-2)\), by uniform deletion on every restriction.

Write \(I^\sigma_B(x)\) for the fixed-volume minimum or infimum on the base. On a compact base \(x_i>0\) sum to \(|B|\) and count all labels; on \(X\) prescribe \(q-1\) positive finite \(x_i\) with one infinite exterior. Set \(m\) equal to the smallest entry, excluding the infinite exterior. Prescribe product volumes \(|Y|x_i\) and use the relative Cheeger constant \(h(Y)=\inf_{0<|S|\le |Y|/2}\operatorname{Per}_Y(S)/|S|\).

**Theorem.** If \(\sigma\) satisfies (D), there is a finite \(C=C(B,\sigma)\) such that
\[
 h(Y)m^{1/n}>C
 \quad\Longrightarrow\quad
 I^\sigma_{B\times Y}(|Y|x)=|Y|I^\sigma_B(x).             \tag{1}
\]
Both minima exist in this range. All minimizing product-space clusters are exactly the products of minimizing base clusters with \(Y\), modulo null sets. The constant is independent of all volume ratios and of the dimension, volume and other geometry of \(Y\). For either Euclidean model it depends only on \(n\) and the metric. In dimension one the conclusion holds for every constant positive label metric, without (D).

This is a sufficient criterion only. No converse, optimal constant, or weighted classification on the unscaled base is asserted. Spatially variable tensions, wall energies, degenerate triangle equalities in dimension at least two, and arbitrary metrics not satisfying (D) are not covered.

## 2. The inductive estimate on expanding compact bases

Take \(n\ge2\). Fix a compact smooth base \(S\), work on its length rescaling \(T=S_L\) for \(L\) large, and fix \(b>0\). All mean prescribed labels satisfy \(x_i\ge b\), with no upper bound independent of \(L\). Use the net cells and the Lipschitz nonnegative finite-range kernel of [U, §2]:
\[
 D_{st}=\{ \text{labels of }\mathcal E_s,\mathcal E_t\text{ disagree}\},
 \quad
 J(D)=\int_D\int_D k(\operatorname{dist}_T(p,z))\,dp\,dz.
\]
Take cells \(Q\) of diameter at most one, with boundedly many smooth coordinate faces of uniformly bounded area and uniformly bounded area for coordinate sweeps. The interaction \(J(D)\) is equivalent, with uniform factors, to \(\sum_Q|Q\cap D|^2\), and its fixed larger-range version is bounded above the same way. The equivalence also localizes by enlarging the balls a bounded amount. In particular none of these objects uses weighted interfaces to measure disagreement. Let \(\mu^\sigma_{\mathcal E}\) be the weighted interface measure.

Induct on the number of labels of the restrictions in (D). We prove together:
1. For every base minimizer and label \(i\),
\[
                 \operatorname{Per}(E_i)\le C x_i.                 \tag{2}
\]
2. There is a uniform \(A_0\) such that, for *arbitrary finite* mixtures at the prescribed mean \(x\),
\[
 I_T^\sigma(x)\le \sum_s\lambda_s P^\sigma(\mathcal E_s)
                    + A_0\sum_{s,t}\lambda_s\lambda_t J(D_{st}).     \tag{3}
\]
We will first obtain (3) for at most \(q\) positive weights, and then strengthen it to (3) for arbitrary mixtures and its capped fiber form. All constants depend only on \(S,\sigma,b\), not on the weights, \(L\), or a large component volume. With one label both claims are immediate. Base minima on each compact \(T\) exist by the metric interface lower semicontinuity and BV direct method in [W, §2.1]. Throughout, absolute comparisons of unweighted and weighted interface measures use the two fixed positive tension bounds.

### 2.1. Splitting one label out of a collapsed minimizer

For \(j\ne i\), abbreviate \(x'=x^{i\to j}\), the volume list with \(i\) removed and its volume added to \(j\), and \(\sigma'=\sigma|_{\{i\}^{c}}\). Induction gives
\[
              I_T^\sigma(x)\le I_T^{\sigma'}(x')+C x_i .            \tag{4}
\]
Here is the construction, including the cost on old interfaces. Choose a \(\sigma'\)-minimizer \(\mathcal W\), and denote its recipient chamber by \(W_j\), of measure \(x_i+x_j\). Recolor exactly \(x_i\) of that chamber to \(i\), using a common region made of whole cells and at most one cell cut by a coordinate sweep. In selecting the cells, choose ball radii in the net by coarea so that their faces are good trace faces with no charge by any old interface, and the sum of their traces of \(W_j\), counting both sides, is at most \(C(x_i+x_j)\). The enlarged net balls have bounded overlap, so the estimate follows by first averaging each radius in its fixed interval. The part of the old recipient boundary inside all cells has total area at most \(C(x_i+x_j)\) by the lower-label bound (2).

Charge each positive-mass cell a cost consisting of its recipient face trace plus its old recipient boundary area, and order by cost divided by mass. A whole-cell prefix of mass at most \(x_i\) has total charge at most \(C x_i\) by the weighted average ratio bound. Sweep the next cell if necessary; relative cut and boundary areas are uniformly bounded. The old perimeter of \(\mathcal W\) near this last cell is uniformly bounded too: overwrite a slightly larger fixed-size coordinate box by consecutive slabs of the exact old label volumes in the box, and use minimality and the bounded seam and interior areas. The box and cuts can be chosen up to a free wall. Thus the last cell costs \(O(1)\), absorbed by \(x_i\ge b\).

Across good cell faces the only new area is the charged trace. On old interfaces within recolored regions the tension may in fact change, but any positive change is bounded by \(\sigma_{\max}\) times the corresponding old \(j\)-boundary area, already charged. This last term is essential in the weighted case. The sweep realizes exactly \(x_i\), leaves other labels unaffected, and establishes (4). This argument is valid if the collapsed problem has one label, with zero old perimeter.

### 2.2. Strict randomized deletion gives labelwise control

For a fixed original label \(i\), collapse it into a **single common** label \(j\) in every member of the family. Write \(\mathcal E_s^{i\to j}\) and \(D_{st}^{i\to j}\) for the collapsed family and its disagreements; \(D_{st}^{i\to j}\subseteq D_{st}\) pointwise. The collapse saves the signed perimeter
\[
         \sum_{k\ne i}(\sigma_{ik}-\sigma_{jk})
                                \mathcal H^{n-1}(\Sigma_{s,ik}).
\]
For a single minimizing partition use (4) and compare against the collapsed partition, whose cost is at least \(I_T^{\sigma'}(x')\). Average this signed saving over the deletion list (D). Each incident interface saves at least a fixed positive amount per unit area in expectation, proving (2) at the current label count.

Now assume the at-most-\(q\) version of (3) fails. Choose \(L,A\to\infty\) and a family with fixed positive weights and mean on each \(T\) minimizing its own finite-mixture objective \(P^\sigma+A\sum_{s,t}\lambda_s\lambda_tJ(D_{st})\), strictly below \(I_T^\sigma(x)\), as in [U, §2]. Such minimizers exist by BV compactness, metric lower semicontinuity and continuity of the penalty. The *arbitrary-finite* form of induction's (3) applies to each collapsed family, which may still have \(q\) members but has one fewer label. For large \(A\) its collapsed objective is therefore at least \(I_T^{\sigma'}(x')\). By (4), for each \(j\) the signed weighted perimeter saving plus the nonnegative penalty saving is at most \(C x_i\).

Put \(D^i_{st}=E_{s,i}\triangle E_{t,i}\). At a point of \(D^i_{st}\) there is a recipient \(j\) for which the disagreement vanishes on collapse. Thus each original interaction \((p,z)\in D^i_{st}\times D^i_{st}\) is erased with probability at least \(\min_{j\ne i}p_{ij}>0\), by looking at the recipient for \(p\). Averaging also the perimeter saving gives
\[
 \sum_s\lambda_s\operatorname{Per}(E_{s,i})+
 A\sum_{s,t}\lambda_s\lambda_t J(D^i_{st})\le C x_i.                 \tag{5}
\]
This is the weighted version of [U, (7)]. No average of competitor volume vectors was substituted for exact volume constraints, and the induction did not use an upper bound on \(x_i+x_j\).

## 3. Local geometric proof with constant metric tensions

We give the changes and integrations into the exact proof of [U, §§3–7]. Apart from the weighted issues addressed below, use its BV, volume-restoration, opposite-comparison and graph arguments on the same rescaled base and cells. In particular the constants selected along an extracted violating sequence give a contradiction to all \(L,A\to\infty\) violations, hence the needed uniform constants. All comparisons are on that sequence until (3) is proved.

**Local objective and mean-volume repair.** A common local slab overwrite preserves the old mean inside its coordinate box, charges bounded weighted slab and seam cost, and removes all disagreements inside. Therefore [U, (5)–(6)] hold with weighted perimeter, and the unweighted local perimeter is bounded by constant comparison. Apply the per-label Sobolev argument of [U, §3.2] using (5): the weighted sum of symmetric-difference volumes is \(o(x_i)\), the largest-weight member has label volume at least \(x_i/2\) and its label perimeter at most \(C x_i\), so the anchor has a fixed positive local amount of each label. For each cut of labels use the continuous local mean of the anchor's union on that side to find a bounded ball with positive amounts on both sides. The distributional annihilator argument of [U, §3.3] gives a uniform set of mean-volume correcting interior fields on their pointed limits. Perimeter Jacobians are unchanged apart from multiplying each fixed tension, so correction costs \(C\) times the mean error for the weighted perimeter and for the finite-range penalty exactly as in [U, §3.3]. In particular this does not use the global weighted perimeter.

**Opposite comparison and individual estimates.** Replace one member by the anchor in a fixed ball and correct the mean. All estimates of [U, §4.1] are unchanged except for finite factors bounding the inserted weighted perimeter and trace cost. Dividing by the changed weight gives individual local perimeter bounds and initial \(O(A^{-1/2})\) disagreement. In the two separately corrected opposite comparisons, interior *weighted* perimeter changes cancel exactly because they are the same pair of members interchanged on the same ball. Their added seams are at most the trace of disagreement times \(2\sigma_{\max}\). Third-member penalty changes cancel in the interior and have exactly the same shell formula as [U, §4.2], which depends only on disagreement indicators and the common kernel. The fixed-step shell iteration thus gives, for all members, individual local perimeter bounds and \(|D_{s1}\cap B_1(p)|\le C/A\).

**Clearing a small union across a cut.** For a nonempty proper group \(G\), apply (D) successively to delete its labels into the remaining labels, using a common random relabel map in the comparison ball for all members. At each step every interface has nonincreasing expected cost. On an original interface joining \(i\in G\) to a label outside \(G\), both original labels are unchanged until the step deleting \(i\): the exterior side is never deleted, and earlier steps do not recolor a point not currently of their removed label. Thus that step pays at least a fixed positive amount per unit of the original such interface in expectation; further expected changes cannot increase cost. All points of \(G\) have left \(G\) at the end. The common map cannot increase pointwise disagreement or its penalty for *any* outcome. The mean error is bounded by a constant times \(g(r)=\sum_s\lambda_s|U_s\cap B_r^*|\), with \(U_s\) the union of \(G\), and its seam by \(Cg'(r)\) at good coarea radii. For each outcome separately the small mean can be restored at cost \(Cg(r)\); local weighted bounds persist because tensions have fixed two-sided bounds and the only additional seam has bounded area. Averaging gives the same inequality \(\sum_s\lambda_s f_s^{1-1/n}\le C(g'+g)\) as [U, §5.1]. Its rare-weight integration, rather than Jensen in the wrong direction, gives the same simultaneous clearing (10), uniformly over the weights.

**Weighted strict convergence and an interior two-label patch.** The infinitesimal first-variation argument [U, §5.2] gives the bound for \(\delta P^\sigma\) with right side \(C\int|Z|\,d\mu^\sigma\); the penalty change and mean correction estimates are identical because they use only the individual mismatch size and the finite range. For local strict convergence, take pointed chart limits using bounded individual perimeter and common \(O(1/A)\) mismatch. The metric lower semicontinuity of [W, §2.1] works with nonnegative local tests as well: the variations of \(\sum_j\sigma_{ij}\mathbf1_{E_j}\) are dominated by the weighted interface measure and attain its density on each \(i,j\) interface when that \(i\) is chosen. A common limiting overwrite in an interior continuity ball decreases interaction, with \(o(1)\) weighted seam and mean repair, so its weighted mass limits are exact for the anchor as in [U, §5.3]. Separately overwrite a rare member there by the anchor and divide by its weight; the individual mismatch estimate makes any positive exchange-penalty change \(O(1/A)\). Hence the weighted perimeter measures of every member converge locally to the common limit's weighted perimeter.

It is **not** necessary or valid to apply multiplicity-one regularity to the full varifold with different tension weights. At an interior reduced density-one point of a crossing \(a,b\) interface in the limit, use instead the strictly saving common retraction of [W, §3.1] onto \(a,b\) to clear all other labels in every member. For clarity, choose \(0<\gamma<1\) so that \(\gamma(\sigma_{aj}+\sigma_{jb})>\sigma_{ab}\) for all other labels, set \(q_a=1,q_b=0\), \(q_j=\min(1,\gamma\sigma_{bj}/\sigma_{ab})\), and use one common uniform number to send a label to \(a\) with threshold \(q_j\), to \(b\) otherwise. For interfaces \(j,k\ne a\) the expected new tension is
\(\sigma_{ab}|q_j-q_k|\le\gamma|\sigma_{bj}-\sigma_{bk}|\le\gamma\sigma_{jk}\).
For an \(a,j\) interface with \(j\ne a,b\) it is
\(\max(0,\sigma_{ab}-\gamma\sigma_{bj})\le\gamma\sigma_{aj}\).
The \(a,b\) interface is unchanged. Thus the same simultaneous clearing proof just given applies to the union of all other labels. Local convergence and density one make all their volumes sufficiently small on a fixed small ball about the chosen limit point, so the clearing gives a smaller common binary neighborhood. No boundary regularity is used: mixed volumes across a cut guarantee an interior reduced point in the connected pointed chart, even for a wall-centered limit.

On the resulting binary patch the weighted measure is a constant \(\sigma_{ab}\) times the multiplicity-one measure. The individual first-variation bound therefore gives bounded ordinary generalized mean curvature there and strict local convergence gives the precise mass ratios. Apply the primary Allard input of [U, §5.4] to get a common graphical box with bounded slopes. The same compactness-by-bad-centers argument as [U, §5.4] produces such a box uniformly close to every cell active for any cut: the first clearing (for arbitrary groups) and the local \(O(1/A)\) closeness supply positive limit amounts on both sides of its cut, and the binary clearing above then applies at a reduced crossing point. Additional boxes across every cut are available from the mean-volume witnesses. This explains why both deletion/clearing statements are needed.

**Routing and closing the finite-mixture bound.** Select separated boxes and use the maximum-weight spanning tree with edge weight equal to number of available boxes. The mean-zero signed cut errors, local mismatch volumes and cell counts are unchanged from [U, §6]; dividing each tree flow among its boxes gives zero mean shifts, size \(O(1/A)\), and total weighted squared shift at most \(C D_0\), where \(D_0\) is the weighted sum of squared cell mismatches with the anchor. Each graphical box is binary, with the same pair for every member, in volume coordinates. Thus its weighted graph integrand is the constant factor \(\sigma_{ab}\) times the area integrand in [U, §7]. The shift to the arithmetic mean preserves weighted mean label volumes and the kernel drift is unchanged (the penalty is unweighted mismatch). The positive slope Hessian, mean cancellation, cutoff estimate and hole-filling argument of [U, §7] apply uniformly because \(\sigma_{ab}\) is bounded above and below. Adding the original-box bumps then restores each individual volume list exactly and raises weighted mean perimeter by at most \(C D_0\) over the original mean. Since \(D_0\le C\sum_{s,t}\lambda_s\lambda_t J(D_{st})\), this contradicts violation as \(A\to\infty\). This establishes (3) for at most \(q\) members.

**Arbitrary mixtures and cap.** For a fixed reference partition replace pair interaction by \(C\sum_s\lambda_s\sum_Q|Q\cap D_{s,\mathrm{ref}}|^2\), using the cell square comparison and triangle inequality. With the reference fixed the expression at fixed mean is linear in the weights, so a minimizing set has at most \(q\) nonzero weights by the volume constraints. Averaging this bound over an independent reference and using the cell square equivalence yields (3) at the current label count for arbitrary finite mixtures. To cap, for each member overwrite cells whose \(\mu^\sigma(Q)\) exceeds \(M\) by slabs of its own volumes in the cell. New weighted cost per overwritten cell is bounded by \(\sigma_{\max}\) times the geometric slab and seam bound, while the increase of the fixed-reference cell squared mismatch is uniformly bounded. Taking \(M\) larger than these two bounds and using empirical approximation on each fixed \(T\), with the same smaller mean lower bound \(b/2\) as in [U, §8.1], gives
\[
 I_T^\sigma(x)\le
   \mathbb E\sum_Q \min(\mu^\sigma_{\mathcal E}(Q),M)
                +C\sum_Q\mathbb E|Q\cap D_{\mathcal E\mathcal E'}|^2 .        \tag{6}
\]
Here the two partitions are independent from the same mean-volume law. Actual cell perimeter measures are used; old interfaces on chosen cell boundaries are not counted again away from the overwritten seams. This completes the induction, including the arbitrary-finite version needed in §2.2.

## 4. Fiber comparison when \(n\ge2\)

For a competitor on \(T\times Z\), let \(\xi\) be normalized volume on \(Z\) and \(\mu^\sigma\) its weighted interface measure. On each cell let \(f_Q(z)=\mu^\sigma_{\mathcal E_z}(Q)\), and let \(g_Q\xi+\nu_Q^\perp\) be the projection to \(Z\) of \(\mathbf1_{Q\times Z}|N_Z|\mu^\sigma/|Z|\). Then exactly the projected vector-norm calculation of [U, §8.2] gives
\[
 \frac{\mu^\sigma(Q\times Z)}{|Z|}
       \ge \int\min(f_Q,M)\,d\xi+M^{-1}\mathcal R_Q,\quad
 \mathcal R_Q=\int\Phi(g_Q)\,d\xi+\nu_Q^\perp(Z),\quad
 \Phi(v)=\sqrt{1+v^2}-1 .                                         \tag{7}
\]
The unweighted vertical variation is bounded by the weighted one divided by \(\sigma_{\min}\). Apply the localized [H, (13)] estimate to unweighted slice disagreement on \(Q\); using \(\Phi(av)\le\max(a,a^2)\Phi(v)\) for fixed \(a>0\), it gives
\[
 \mathbb E\Phi(|Q\cap D_{st}|)\le \frac{C_\sigma}{h(Z)-1}\mathcal R_Q
                       \qquad(h(Z)\ge4).                          \tag{8}
\]
The domination is valid for both singular and absolutely continuous parts. Cell volumes are bounded, so \(v^2\le C\Phi(v)\) on their disagreement range. Summing (7) and applying (6),(8) gives, for a fixed sufficiently large \(h(Z)\),
\[
                P^\sigma(\mathcal E)/|Z|
                      \ge I_T^\sigma(x)+c\sum_Q\mathcal R_Q,
                             \qquad c>0\text{ uniform}.           \tag{9}
\]
The conclusions on \(T\times Z\) follow. Specifically, a product with a base minimizer gives equality, and equality forces zero vertical variation, hence each label is independent of almost every fiber point by connectedness of the fiber. 

For compact \(B\) originally, use \(S=B\), fix an admissible large expansion threshold \(L_0\), and rescale the whole product by \(L=\max(L_0,m^{-1/n})\). The smallest new base volume is at least one, so (9) applies with \(b=1\). Since \(m\le |B|/q\), the required lower bound on \(h(Y)/L\) follows from (1) with a fixed larger \(C\).

## 5. Infinite bases for \(n\ge2\)

After rescaling to smallest finite volume one, use the compact approximants \(T_L=(S_L^1)^n\) and \(T_L=(S_L^1)^{n-1}\times[0,L]\) for the two models. In either case the threshold in (9) depends only on \(n,\sigma\). The following base identification is needed on a fixed positive compact box of normalized finite volume lists about the list under consideration; its required period can depend on that box.

The bounded-list packet argument of [U0, §§5,7.1] applies to weighted base minimizers as follows. Disjoint interior ball trials give a uniform total cost bound for the finite labels in the fixed volume box. Exact volume corrections uniformly along expanding periods follow either from (2) and the pointed cut argument of §3, or directly from the pointed compactness and cut fields of [U0, §2]: all finite labels appear in some limit by the per-label local Sobolev estimate, and the exterior has infinite volume in each pointed limit since the fixed total finite volume is bounded. The elementary group-clearing comparison (delete all the occupied labels into the exterior inside a ball) and uniform repair give positive occupied density in fixed balls about its essential support, including half-wall charts, just as [U0, §5]. This uses only positivity of the tensions, or the one-member form of the clearing proof above. A separated net of occupied centers then has bounded cardinal by the occupied-volume bound. Its neighborhoods can be grouped into bounded-diameter packets separated by pure exterior collars. More explicitly, cover essential support by balls of radius \(r\) centered at a maximal \(r\)-separated occupied set, group centers connected by distances at most \(4r\), and use the unions of \(3r/2\)-balls as packet neighborhoods. Disjoint \(r/3\)-balls have uniform occupied mass; the packet boundaries have exterior collars because all occupied points are within \(r\) of net centers. Choose \(L\) larger than the resulting uniform bounds.

Each periodic packet lifts into ordinary space and meets at most one wall in the half-space case. Put distinct packets far apart in one fixed bounded box of \(\mathbb R^n\) or of the half-space, with a wall packet retaining its original free wall. In the latter model \(n\ge2\) gives a wall-parallel translation direction for separating multiple wall packets. Costs are unchanged since the tension is constant and the packet collars are exterior. This gives \(I^\sigma_{T_L}\ge I^\sigma_X\). Conversely truncate any finite-cost base competitor along artificial faces with small occupied trace and restore the lost finite volumes in disjoint balls in the exterior at cost tending to zero for \(n\ge2\); then use sufficiently large periods. Compactness of the lifted bounded packets gives a base minimizer for each volume list and a bounded common box containing one for each list in the fixed range. It follows that \(I^\sigma_{T_L}=I^\sigma_X\) uniformly for large period on that range, and \(I^\sigma_X\) is continuous there by the compact profile volume repair.

Truncate an arbitrary product competitor along large occupied-trace-small artificial faces, leaving the free wall untouched, and place it into periods large enough for the truncation and for the above base identification near the tested list. The finite normalized masses converge to the target, the added seam cost tends to zero, and the period exterior has volume large enough to satisfy the mean lower bound used in (9). Thus (9) gives the minimum-value lower bound and a base product attains it. If the original vertical variation is positive after division by \(|Z|\), a fixed bounded box carries positive mass. It meets at most a uniformly bounded number \(N\) of the cells, and this mass is unchanged on late truncations. Jensen and \(\Phi(v+w)\le\Phi(v)+w\) for \(v,w\ge0\) show \(\mathcal R_Q\ge\Phi(\nu_Q(Z))\) for the full normalized vertical measure \(\nu_Q\). Thus those cells contribute at least \(N\Phi(a/N)>0\) for any fixed amount \(a>0\) in the box. The surplus in (9) does not dilute in the limit. This establishes rigidity and the theorem on the two noncompact bases.

## 6. Dimension one and the half-line endpoint

No deletion assumption is needed here. A positive-volume one-dimensional partition is a finite walk through the label set whenever its weighted perimeter is finite. For a compact interval its least cost is the least sum of consecutive distances along any order listing each label once. For a circle include also the closing edge. For a line there are exterior tails at both ends, so take least cost among closed tours from the exterior through each finite label once and back to the exterior. For a half-line the far end is exterior, with no prescribed label next to the free endpoint, so take least cost among paths through each finite label once **ending** at the exterior. In each case the lower bound follows by retaining one visit per required label in their chronological order and shortcutting the removed portions by the triangle inequality (retain the terminal exterior when required, and both endpoint exteriors on the line). The ordered intervals realize every such order at the prescribed lengths; an arbitrary extra initial exterior visit on the half-line can be dropped at nonnegative cost. Finite perimeter implies finitely many jumps since all tensions have a fixed positive lower bound, and finite occupied lengths force exterior tails on the infinite ends. The compact interval and half-line profiles need not agree for a nonuniform metric, so no two-ended approximant is used for the half-line.

After scaling the least prescribed volume to one, let \(v\) be the slice volume list, using only the finite entries on an infinite base. At almost every slice these entries are finite and have the correct mean \(x\). If none is zero, the preceding jump bound gives the base value directly. A missing positive prescribed label yields \(|v-x|\ge1\). Therefore for one fixed \(M\ge1\) exceeding all walk minima,
\[
          \min(P^\sigma(\mathcal E_s),M)
                 \ge I^\sigma(x)-C_\sigma\Phi(|v_s-x|).
\]
Use (7),(8) with the *entire base* as one cell, retaining \(\Phi\) rather than bounding it by a square. Jensen and \(|v_s-v_t|\le2|D_{st}|\) bound the average error by \(C_\sigma\mathbb E\Phi(|D_{st}|)\). The one-cell fiber proof [H, §7] remains valid on the infinite models: almost every slice has finite occupied volume, the expected disagreement is integrable by the sum of the two occupied volumes, and the projected vertical variation is finite for a finite-cost competitor. The Fubini, BV and Cheeger estimates are therefore equally valid by exhaustion or directly on the integrable fiber function. The resulting uniform surplus of the whole vertical variation proves exact products and rigidity for sufficiently large rescaled \(h(Y)\), with no period identification or (D). This finishes (1) in dimension one.

## References and status

* [U] *Large clusters on products: an exact cylinder theorem without volume-ratio bounds*, [exact unweighted proof and local finite-range estimates](https://github.com/blakestone-x/math/blob/9d81baf6e6d1c97fdccbc61d0b76b60bd1813499/Square-Partitions/arbitrary-ratios-product-isoperimetry-3495/theorem.md). We use its finite-range localized Jensen proof as specified, not an unproved weighted version. The new induction, randomized deletion, weighted binary clearing, and half-line comparison are given above.
* [U0] [The sharp Cheeger scale for shrinking chambers and large clusters in Euclidean products](https://github.com/blakestone-x/math/blob/d1593da7f8337db714514354f60a3ceffc5b894b/Square-Partitions/sharp-cheeger-scale-euclidean-products-3489/theorem.md), §§2,5,7.1, for the fixed-list geometric compactification.
* [W] [Thin factors for weighted clusters: variable tensions, warped metrics and a local no-wetting criterion](https://github.com/blakestone-x/math/blob/651fa1307336084c7b256011bc2e3cf58eb34065/Square-Partitions/weighted-warped-product-isoperimetry-3491/theorem.md), §§2.1,3.1, for metric lower semicontinuity and the strictly saving pair retraction.
* [H] [Product isoperimetry without regularity assumptions: a Cheeger criterion for any finite number of chambers](https://github.com/blakestone-x/math/blob/d3e1995c15e5fc14d00c55821e6c0dcb93f062c9/Square-Partitions/hutchings-product-isoperimetry-cheeger-3487/theorem.md), §7 and (13)–(14).

No claim to priority, external peer review, or formal verification is made. The theorem is independent of any conjectural classification of base minimizers.
