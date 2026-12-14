# Seven prescribed areas: explicit rectangle neighborhood, stability and a rational counterexample

## 1. Results

In a rectangle $R_r=(0,W)\times(0,H)$ with $W=e^r,\ H=e^{-r}$, consider all measurable labeled partitions $F=(F_i)_{i=0}^6$ up to area-zero changes. For a vector $m$ of target areas summing to one put
$$
 L(F)=\tfrac12\sum_i {\rm Per}(F_i;R_r),\qquad
 e_m(F)=\tfrac12\sum_i\big||F_i|-m_i\big|,\qquad
 d(F,G)=\tfrac12\sum_i |F_i\triangle G_i|.
$$
Thus $L$ counts interior interfaces once, the walls not at all; $d$ is the area that changes label. Let $I(r,m)$ be the infimum of $L$ at $e_m=0$. Set $a=1/7$, $\mathbf a=(a,\ldots,a)$, and $e_\circ=e_{\mathbf a}$. Throughout use the **closed** parameter region
$$
 \varepsilon=10^{-6},\quad S=1+\varepsilon,\qquad
 \max(W,H)\le S,\qquad \max_i|m_i-a|\le\varepsilon,\qquad \sum_i m_i=1. \tag{1}
$$
The corresponding long-to-short aspect ratio is at most $S^2$, not $S$; $r$ is the log width. No regularity, connectedness or topology hypothesis is made about $F$.

**Theorem (computer-assisted).** There is an explicit finite list $A_j=A_j(r,m)$ of analytic embedded circular-arc or straight-edge wheels at the prescribed areas. Include both choices of opposite double-tip walls and all assignments of labels to slots, allowing duplicates. For **every** $F$ with $e_\circ(F)\le .00175$,
$$
 \boxed{\quad L(F)+9e_m(F)\ \ge\
 \min_j\left\{L(A_j)+\frac{d(F,A_j)^2}{30000}\right\}.\quad} \tag{2}
$$
The inequality is strict off this list. In particular the exact-area minimum is attained and equals $\min_j L(A_j)$, and its minimizers are **exactly** the shortest listed wheels. The same is true for $L+9e_m$ minimized over this tube. Formula (2) retains even a losing branch's length in its own comparison. It does not replace the right side by the optimum plus a uniform quadratic cost to the winning set alone across switches.

If $r\ne0$ the longer sides have the double tips. At the square either orientation occurs. The two smallest areas go to the single-wall chambers (caps), the third smallest to the center and the four largest to the corners. The [assignment tests](profile.md) apply including ties. Moreover,
$$
 I(r,\mathbf a)-I(r,m)\ge .49\cdot\tfrac12\sum_i|m_i-a|,
 \qquad I(0,m)-I(r,m)\ge .433 |r|. \tag{3}
$$
When the two smallest areas coincide, write the sorted vector as $(c,c,d_0,x_1,x_2,x_3,x_4)$, and $m^{\rm flat}$ for the vector replacing the last four entries by their mean. In a frame with the double tips on the horizontal sides, the optimal corner matrix, up to reflections, is
$$
 \begin{pmatrix}x_1&x_4\\ x_2&x_3\end{pmatrix}.
$$
Allow arbitrary labels within a tie. With $\Delta=(x_2-x_1)^2+(x_4-x_3)^2$,
$$
 .264\Delta\le I(r,m)-I(r,m^{\rm flat})\le .414\Delta, \tag{4}
$$
both inequalities strict for $\Delta>0$. For $\Delta=0$ the equality comes from translation changing the **target volumes**, not a flat direction at fixed volumes.

**Explicit violation of concavity and Schur-concavity.** At every rectangle in (1), take the following vectors divided by $70\,000\,000$:
$$
\begin{aligned}
 m^+ &: (9999965,9999965,9999986,10000028,10000014,10000021,10000021),\\
 m^- &: (9999965,9999965,9999986,10000014,10000028,10000021,10000021),\\
 m^0 &: (9999965,9999965,9999986,10000021,10000021,10000021,10000021).
\end{aligned}
$$
Then
$$
 I(r,m^+)=I(r,m^-)>I(r,m^0)+\frac{528}{10^{17}}. \tag{5}
$$
Here $m^0$ is their midpoint, and is majorized by $m^+$.

More generally, for $0<s\le10^{-7}$ and $0<t<5s$ put
$$
 c=a-5s,\qquad d_0=a-2s,\qquad b=a+3s,\qquad
 m^\pm=(c,c,d_0,b\pm t,b\mp t,b,b),\qquad m^0=(c,c,d_0,b,b,b,b).
$$
For either sign
$$
 \frac{I(r,m^\pm)-I(r,m^0)}{t^2}>.528,\qquad
 \lim_{\substack{|r|+s\to0\\0<t<5s}}\frac{I(r,m^\pm)-I(r,m^0)}{t^2}
 =\frac{J-K}{2}\in[.528995185,.528995187], \tag{6}
$$
where $J,K$ are equal-square Hessian combinations defined in [profile §4](profile.md). This is a **joint** limit; it does not identify the infinitesimal coefficient at fixed nonzero log width. The numerical example (5) is $s=t=10^{-7}$.

The equal-square numerical candidate is due to [Cox and Flikkema, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf). The single-set square relative profile in [Brezis and Bruckstein, Theorem 1](https://comptes-rendus.academie-sciences.fr/mathematique/item/10.5802/crmath.243.pdf#page=2) is concave. Our counterexample concerns a seven-component **prescribed mass vector in a container**, not unrestricted Euclidean space. The proof below uses just the earlier equal-square inputs specified in §5. In particular it does not deduce a numerical neighborhood from an implicit function theorem or from a qualitative continuation result.

## 2. Selection on the nominal tube

The [wheel calculation](wheel.md) constructs every $A_j$ independently of a global optimization, and proves the following two estimates on (1):
* Every such branch has length $<W_0=3.280734$.
* For any regular embedded wheel $P$ of the indicated opposite-double-tip incidence, **at the target areas**, with length at most $T=3.2808$, triple angles $120^\circ$, orthogonal open-wall tips, and common pressures satisfying $|\kappa-(p_{\rm left}-p_{\rm right})|\le\eta\le10^{-4}$ a.e., the branch $A$ with those slots and orientation satisfies
$$
 d(P,A)\le10\eta,\qquad L(P)\ge L(A)-70\eta^2. \tag{7}
$$
The $C^{1,1}$ arcs of $P$ need not be circular. The quadratic error in (7) uses **equality of both networks' masses**, not just a linear estimate for the change of lengths.

Set
$$
 \Phi_m=L+9e_m,\quad \tau=.00175,\quad \gamma=1/700,\quad
 U=3.280769,\quad \lambda=1/20000 .
$$
If $\Phi_m(F)\ge U$, (2) is strict because $W_0+1/30000<U$ and $d\le1$. Suppose $\Phi_m(F)<U$ and $e_\circ(F)\le\tau$. Minimize
$$
 \Phi_m(P)+\lambda d(P,F)^2\quad\text{subject to}\quad e_\circ(P)\le\tau. \tag{8}
$$
A minimizer exists by $BV$ compactness of the indicators, preservation of the partition under $L^1$ convergence, lower semicontinuity of perimeter and continuity of the other terms. Take any such $P$. Comparison with $F$ gives $\Phi_m(P)\le\Phi_m(F)<U$.

Let $\delta=\frac12\sum_i|m_i-a|$. Since positive and negative errors have equal sums in magnitude and one sign occurs at most three times, $\delta\le3\varepsilon$. Pull $P$ back to the unit square by $(x,y)\mapsto (x/W,y/H)$, writing $\widetilde P$ for the result. Areas are unchanged and $L(\widetilde P)\le S L(P)$ by linear change of variables for perimeter. Therefore
$$
 L(\widetilde P)+9e_\circ(\widetilde P)
 \le S\Phi_m(P)+9\delta < SU+27\varepsilon <T . \tag{9}
$$
By the finite approximation consequence in 2418 §2 this forces $e_\circ(P)\le\gamma<\tau$. This use of the affine map does **not** require the difference of the two perimeter functionals to be Lipschitz in changed area.

### Physical regularity and satellites

The nonperimeter terms in (8) are $(9+2\lambda)$-Lipschitz in $d$ on the tube. Reflect $P$ evenly to the nine tiles of $(-W,2W)\times(-H,2H)$ and continue the seventh label as exterior outside this larger rectangle. Matching traces give finite perimeter with zero charge on the internal mirrors. A competitor differing compactly in a ball of radius $h$ in the larger rectangle, $\pi h^2<\tau-\gamma$, restricts on each tile to an admissible competitor after reflecting it back. Sum the nine comparisons to $P$; all new seam charges are nonnegative. Cancel away from the change. In the ball the old cluster perimeter is at most the new one plus $(9+2\lambda)/2$ times the sum of all seven symmetric-difference areas, including the exterior. This argument uses no locality of the squared distance term.

Thus [Cicalese, Leonardi and Maggi, (1.12), (1.15), Definition 5.1, Theorem 5.2](https://arxiv.org/pdf/1409.6652) give locally finite $C^{1,1}$ arcs and only triples with three $120^\circ$ sectors. A triple on a mirror would exchange two distinct sector labels under reflection. At a regular mirror contact an invariant tangent parallel to the mirror would exchange the labels, so only perpendicular contact is possible. The two mirrors prevent a contact at any corner. Local finiteness, compactness and transversality give a finite network in the physical closed rectangle with distinct open-wall tips.

Apply the finite gate of 2418 §1 to the pulled-back network; angles are not required. For precision, one may first take inscribed polygonal approximations as in 2453 §2. Retain endpoints and all incidences: disjoint cones at junctions, transverse tip neighborhoods, local monotone projections on regular subarcs and positive separation away from these local pairs ensure no new intersections for fine subdivisions, also in cyclic charts on loops. Lengths converge; by small embedded deformations or winding numbers, labels off the original arcs eventually agree. The error converges, so eventually it is below $.002$ and (9) still holds with the strict $T$ cutoff.

In each network keep a largest face of each label and let $z_n$ be the total area of all remaining faces, called satellites. Then $z_n\to z$ for the original network by continuity of finite maxima. The gate gives $z_n+e_{\circ,n}<\gamma$. It absorbs the satellites into the retained faces by relabeling area at most $z_n$, leaving a wheel with the stated opposite double tips and saving at least $\sqrt{\pi z_n}/4$ in square length. In particular the repaired nominal error is below $\gamma$. These savings are **deletions** of old interface pieces, not a comparison between two unrelated lengths: 2418, small §1 assigns each satellite block to a core neighbor, merging edges without adding any interface. On returning to the physical rectangle the saving is thus at least $\sqrt{\pi z_n}/(4S)$, since every deleted segment stretches by at least $1/S$.

If $z>0$, use the repaired physical networks as competitors in (8). Their objective minus the value at $P$ has upper limit at most
$$
 (9+2\lambda)z-\sqrt{\pi z}/(4S)<0,
$$
since $z\le\gamma$ and $16S^2(9+2\lambda)^2\gamma<\pi$. This contradicts minimality. Hence $z=0$, and every label has a single face since all faces are open. The approximations preserve this incidence, so no repair is performed and the wheel conclusion holds for $P$ itself. No mass-preserving absorption was assumed.

## 3. Exact prescribed masses

Put $D=d(P,F)$ and $\eta=2\lambda D\le10^{-4}$. Orient each interface and take signed curvature positive for turning to the left; $v_e$ denotes normal speed out of the chamber on the left. For smooth fields compactly supported in the rectangle, write $\ell'$ and $b_i$ for the length and area derivatives. Along the flow $P_h$,
$$
 d(P_h,P)\le |h|\sum_e\int_e |v_e|+o(|h|).
$$
Indeed disagreements lie in the swept images up to null sets, and the area formula bounds these by the integral of the absolute Jacobian, initially $|v_e|$ in arc length. Consequently the change of the squared-distance term in (8) has absolute value at most $\eta |h|\sum_e\int_e|v_e|+o(|h|)$, including $D=0$.

For the labels of exact target mass put $Z_0=\{i:|P_i|=m_i\}$, and elsewhere let $\sigma_i=\operatorname{sgn}(|P_i|-m_i)$. Both flow signs are feasible since the nominal tube is strict. They imply
$$
 \left|\ell'+\tfrac92\sum_{i\notin Z_0}\sigma_i b_i\right|
 \le\tfrac92\sum_{i\in Z_0}|b_i|+\eta\sum_e\int_e|v_e| .
$$
The linear functional inside the absolute value thus factors through the image of the field in $\mathbb R^{Z_0}\oplus L^1(\bigsqcup_e e)$ given by the indicated $b_i$ and speeds. Extend by Hahn–Banach with this weighted norm, omitting the speed factor when $\eta=0$. By duality,
$$
 \ell'=\sum_i p_i b_i+\sum_e\int_e\psi_e v_e,\qquad
 p_i=-\tfrac92\sigma_i\ (i\notin Z_0),\quad |p_i|\le\tfrac92\ (i\in Z_0),\quad
 |\psi_e|\le\eta\ \text{a.e.}
$$
Integration by parts gives $\ell'=\sum_e\int_e\kappa_e v_e$ since triple endpoint terms cancel, and the area term uses the jumps $p_{\rm left}-p_{\rm right}$. Localization on each open subarc therefore gives $|\kappa_e-(p_{\rm left}-p_{\rm right})|\le\eta$ a.e., for one pressure list throughout. If $e_m(P)>0$ there are both excess and deficit labels, so this list has span nine.

The chamber boundaries are Jordan curves. Their integrated curvatures on interfaces, in positive boundary orientation, have loads $0,\pi/3,-\pi/6$ for the center, each cap and each corner chamber respectively. Subtract from $2\pi$ the six triple turns at the center, or the two triple turns, two tip turns and any wall corner turn in a peripheral face. Order pressures decreasingly. For the union of the first $k$ chambers the load sum is at least $(\Delta_k-\eta)P_k$, with $\Delta_k$ the drop to the next pressure and $P_k$ the relative cut perimeter. Indeed the internal signed curvature integrals cancel exactly; **only the cut** incurs an error.

Set $r_1=\sqrt{\pi(a-.002)}$, $r_2=\sqrt{\pi(2a-.002)}$. The square cut lower bounds of 2418 §3 are $\sqrt2r_1,r_2,1,1,r_2,r_1$ when the first chamber is a cap (reflect that cap in its sole wall). They apply to the pullback since every subset's mass deviation is at most $e_\circ(P)\le\gamma<.002$. If the first chamber is not a cap its nonpositive load directly gives $\Delta_1\le\eta$. Physical cut bounds are the square bounds divided by $S$. Bounding each sum of loads by the corresponding sum of largest loads now gives
$$
 \operatorname{span}p\le 6\eta+
 S\left(\frac{\pi/3}{\sqrt2r_1}+\frac{2\pi/3}{r_2}+
 \frac{2\pi}{3}+\frac{\pi}{2}+\frac{\pi/3}{r_2}+\frac{\pi/6}{r_1}\right)
 <6\eta+8.894S<9.
$$
The contradiction proves $e_m(P)=0$. In particular (7) now applies with **these exact target volumes**.

## 4. Returning to all competitors

Take the matching $A$ of (7). From comparison in (8) and (7),
$$
 \Phi_m(F)\ge L(P)+\lambda D^2
 \ge L(A)+(\lambda-280\lambda^2)D^2,\qquad
 d(F,A)\le (1+20\lambda)D.
$$
The strict inequality $\lambda-280\lambda^2>(1+20\lambda)^2/30000$ proves (2) whenever $D>0$, strictly. At $D=0$ we have $\eta=0$, hence $F=P=A$ up to null sets. This handles all sublevels including the earlier far comparison. Every exact-area partition belongs to the nominal tube by $\delta\le3\varepsilon$. Every $A_j$ is feasible with zero target penalty. Therefore (2) proves all minimum and minimizer assertions, without restricting the initial competitors to regular networks. The [profile analysis](profile.md) proves (3)–(6) and the assignment rule.

## 5. Inputs and reproduction

We use the following pinned square results and the analytic references therein.

* [2406](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-bounds-and-connected-topology-2406/theorem.md): square relative profile bound and generic finite approximation.
* [2418](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-minimizer-topology-2418/theorem.md): finite gate, including the corrected large-satellite exclusion, the deletion absorption in [small §1](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-minimizer-topology-2418/small.md), approximation consequence and scalar pressure bound.
* [2425](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/theorem.md): equal-square root enclosure and length, polygon witnesses, system and interval methods.
* [2453](https://github.com/blakestone-x/math/blob/acef0180b472aa852054f7b2184734e29fb4ac90/Square-Partitions/seven-equal-area-square-quadratic-stability-2453/theorem.md): perturbed-wheel inequalities and exact support lists, not its equal-square conclusion applied outside its scope.

|Packet|SHA-256 of numbered manifest|
|---|---|
|2406|`ff6c41c60c734fc090d3d0dec4e355c6dcc22fe4041d18c68b4d755f8b567757`|
|2418|`96bb2af0ac92f305532b5fb06c6af34b70c9c8dee64759a017740b8115733eb9`|
|2425|`2dca46329f02805ebcbfca7f0771062f2081838ed5f5cc2f857ad2dbbdaad2c1`|
|2453|`d83c1e5ab0e89b18cf099fdc0c6cb1529720285e17e97917277f56cd5c4ed203`|

For the new check place unchanged 2425 and 2453 directories as siblings of this one or in the corresponding parallel `freeze_NNNN` directories. The [checker](verify.py) checks the file hashes against the included [2425](2425.sha256) and [2453](2453.sha256) manifests before importing. Use Python 3.10+ with assertions enabled, standard library only. From this directory in Bash:

```bash
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
```

The [exact output](verify.txt) includes the support and contraction checks, signed bounds, embedding margins, explicit tuples and gap. For full verification of the imported square results use each earlier packet's own replay in numerical order. No numerical optimizer output is used as proof.
