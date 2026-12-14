# Least interior interface for nine equal areas in a square

**Conditional synthesis for verification.** The proof below depends on the five pinned mathematical inputs in §4. Their computational checks can be run together here. Those checks are not a substitute for the analytic arguments or an independent review.

## 1. Problem, result and reference configuration

Let $Q=(0,1)^2$. A partition $\mathcal F=(F_0,\ldots,F_8)$ consists of measurable sets disjoint and covering $Q$ up to area-zero sets. Write
$$
 L(\mathcal F)=\frac12\sum_{i=0}^8\operatorname{Per}(F_i;Q),\qquad
 e(\mathcal F)=\frac12\sum_{i=0}^8\left||F_i|-\frac19\right|.
$$
Perimeter is the De Giorgi relative perimeter, possibly infinite. Thus shared interfaces are counted once and the four walls cost nothing. No connectivity, regularity or prescribed topology is assumed.

Let $\mathcal A$ denote the adjacent-fork configuration of [2495](../nine-equal-area-square-six-constructions-2495/theorem.md) with $J=\{1,3\}$. For an exact specification, take the unique zero of its 24 equations in the closed coordinate cube of radius $10^{-31}$ about the third integer center in [centers.json](../nine-equal-area-square-six-constructions-2495/centers.json) divided by $10^{43}$. The first 16 coordinates are the arc lengths $x_r$, the last eight normalized pressure coordinates. The lengths, positions, arc directions and exact areas are furnished by 2495. Set
$$
 L_*=\sum_{r=0}^{15}x_r,\qquad
 3.900960118029777144210855<L_*<3.900960118029777144210856.
$$
The inequalities enclose an exactly defined number; neither endpoint is substituted for the sharp constant.

**Theorem (assuming the pinned inputs).** Every partition with $|F_i|=1/9$ satisfies $L(\mathcal F)\ge L_*$. Equality holds precisely for $\mathcal A$ and its images by square isometries, relabeling and changes on null sets. In the fixed square, ignoring labels, there are exactly four minimizing configurations, one per side, constituting one class modulo square symmetries.

More generally, on the whole tube $e\le .0032$ one has
$$
 L(\mathcal F)+\frac{29}{4} e(\mathcal F)\ge L_*,
$$
with exactly the same equality cases. This is a penalized inequality, not an assertion that the unpenalized perimeter is minimized by the same drawing when the nine target areas vary.

![Reference network: two forks at the right-hand corners with stems in orange. The six-edge cycle enclosing chamber 8 is shaded blue.](adjacent.svg)

*Illustration from the root center, not a proof input.* Number the wall tips counterclockwise from the leftmost bottom tip. Chamber $i<8$ occupies the interval $T_i$ to $T_{i+1}$ modulo eight. At each of corners 1 and 3 the two nearest tip arms end at a common junction; one short stem connects that junction to the central cycle. The remaining four arms attach directly. This side-specific pairing distinguishes the four orientations.

## 2. Provenance and normalization

D. El-Khechen's [2009 thesis, Figure 44](https://spectrum.library.concordia.ca/id/eprint/976664/1/NR63446.pdf#page=111) illustrates a different, one-fork candidate. S. J. Cox and E. Flikkema's [2010 paper, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) gives the adjacent-fork pattern numerically; see also [Cox's table](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4). Their unit area per chamber scales lengths by three, and counting the exterior boundary once gives
$$
 23.702880<3(4+L_*)<23.702881.
$$
This agrees with their $23.703$ at the tabulated precision. The geometry is not being claimed as a new numerical discovery. The question addressed here is global optimality and classification among all finite-perimeter partitions. No priority or external-review assertion is made.

## 3. Proof

### A. A feasible partition clears the threshold strictly

Write $T=3.901$ and $\Phi=L+(29/4)e$. By 2495, $\mathcal A$ is embedded in the square, all nine masses are exactly $1/9$ and its length is strictly in the interval of §1. In particular
$$
 \Phi(\mathcal A)=L_*<T.
$$
This input uses both the local root and the embedding checks. A formal root or a comparison of a few numerical lengths would not suffice.

Minimize $\Phi$ over **all** measurable partitions with $e\le .0032$. There exists a minimizer: a minimizing sequence can be taken of uniformly bounded total relative perimeter by the comparison with $\mathcal A$. Apply compactness in $BV(Q)$ to each of the nine indicators, the closure of the partition condition under $L^1$ convergence, continuity of $e$ and lower semicontinuity of perimeter. Every minimizer $\mathcal G$ has
$$
 \Phi(\mathcal G)\le\Phi(\mathcal A)<T.
$$

### B. Why every minimizer falls under the stationary classification

Apply the variational reduction [2514](../nine-equal-area-square-repeated-label-reduction-2514/theorem.md) to this arbitrary $\mathcal G$. Its conclusion is that $e(\mathcal G)=0$ and the standard representative is an embedded, pressure-balanced network of nine Jordan faces on one of three incidences, with positive simple arcs or segments, $120^\circ$ triples and perpendicular wall contacts. The logical dependencies of this step are important:

1. The finite comparison of 2514 allows repeated labels. Its allowance is $e\le .0033$, with the same **strict** $\Phi<T$. The estimate $e+z<.00315$, where $z$ is the discarded true area, passes only as $e\le .00315<.0032$ under BV approximation. Hence the tube constraint is inactive. The minimizer's own boundary regularity is obtained separately by reflection and the planar cluster theorem.
2. In the finite argument, the [2504 connected-face threshold](../nine-equal-area-square-connected-chamber-topology-2504/theorem.md) is invoked **after** block repair, with $e'\le .04$ and $L'+6e'<3.9011$. The saving then exceeds $(29/4)z$ for positive $z$; the repair is admissible for the actual minimizer, so $z=0$. No mass-preserving repair or connectedness of an arbitrary competitor is assumed.
3. The regular minimizing network has one pressure list by interior first variation. Its error is below $.04$, and $L+(11/5)e\le\Phi<T$. The [2509 pressure bounds](../nine-equal-area-square-pressure-bridge-2509/theorem.md) give span $<2.585$. At any nonzero mass error, two-sided interior variations increasing one excess and decreasing one deficit would require span at least $29/4$. This forces the exact areas.

The incidence now has two tips on each open side, eight peripheral chambers and one interior chamber. Up to symmetries and relabeling the options are $J=\{1,3\},\{1,5\},\{1,3,5\}$. These are all included in the [2498 stationary classification](../nine-equal-area-square-stationary-forks-2498/theorem.md). Its **inclusive** length cutoff is met, since $L(\mathcal G)=\Phi(\mathcal G)<3.901$. It excludes the last two incidences and gives at most one drawing for each choice of adjacent fork side. The verified $\mathcal A$ realizes the reference side, and rotations realize the others. It follows that every minimizer $\mathcal G$ of the penalized problem is an image of $\mathcal A$, and the penalized minimum equals $L_*$.

### C. Global equality cases and their count

Any equal-area partition has $e=0$, hence lies in the tube with $\Phi=L$. Thus it has length at least $L_*$, attained by $\mathcal A$. If it attains equality, it too minimizes $\Phi$ on the full tube, so Part B applies to it without assuming that it began as a regular graph. Conversely the whole stated orbit attains equality. For infinite perimeter the lower bound is strict.

For each of the two fork corners, the incident tip arms join each other before they meet the cycle. At the other two corners they do not. This is an invariant of the actual embedded unlabelled network. The network is recoverable up to the boundary by taking the closure of the support of the relative perimeter measures, so a null modification cannot change these corner pairings. Consequently the four rotations are distinct as unlabelled measurable partitions in the fixed square. A reflection fixing the selected side cannot yield another drawing for that side by 2498. Since all chambers have positive area, there are $4\cdot 9!=1,451,520$ labeled minimizers up to null modifications. This proves the theorem.

## 4. Exact inputs and reproduction

Each linked manifest is a list of SHA-256 digests of all files in the corresponding proof packet. The digest in the last column pins the manifest itself.

|Mathematical input|Manifest|SHA-256|
|---|---|---|
|[2495](../nine-equal-area-square-six-constructions-2495/theorem.md)|[7 files](2495.sha256)|`b8d06af919194056a6b7cea24dcaf36677641811109ec74a6e5583e8e03965dc`|
|[2498](../nine-equal-area-square-stationary-forks-2498/theorem.md)|[33 files](2498.sha256)|`44009b18ea75e02c7345cbe8f223a217a14d1182ea324c7bb83734ff265beb69`|
|[2504](../nine-equal-area-square-connected-chamber-topology-2504/theorem.md)|[20 files](2504.sha256)|`2b31d72b05d2ba1e50a92e740cf3aa95617a5d3e13fbe189902c71e1826ef6c9`|
|[2509](../nine-equal-area-square-pressure-bridge-2509/theorem.md)|[4 files](2509.sha256)|`2aa19bacbb880e46515c539dc4d8b4bd56eb6eae1f206b8b3aced0f928327e07`|
|[2514](../nine-equal-area-square-repeated-label-reduction-2514/theorem.md)|[40 files](2514.sha256)|`35247efebca60dd1504ac1e01edb4240720ba03552b0842728af05eed451df56`|

The dependency order is not circular. The stationary uniqueness check of 2498 does not invoke global minimality; 2495 supplies its separate existence input. The connected-face comparison in 2504 is nonstationary. The pressure calculation of 2509 uses six signed-body files of 2498, rechecking them without using uniqueness. The arbitrary-label reduction in 2514 uses 2504 and 2509 and requires only some subthreshold feasible partition. Step A supplies one.

Place the five exact input directories as siblings of this one, or use parallel `freeze_NNNN` directories. Run here with Python 3.10 or later and assertions enabled:

~~~bash
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
~~~

[The replay driver](verify.py) checks 104 file entries and cross-pins, then runs `upper9.py` in 2495 and `verify.py` in each of the other four inputs, comparing outputs byte for byte. It also checks the strict decimal, scale and cutoff inequalities. See [expected output](verify.txt). The five mathematical proofs, including the concentration and graph-completeness arguments and limits of minimizing partitions, remain necessary beyond a successful replay.
