# A wide retained five-path with one pin and no cuts (2919)

On 21 distinct planar sites call a realized positive distance *rare* if at most 21 unordered pairs realize it. Normalize the two greatest distances to $D>1$ and one. Diameter endpoints are **active**. Among diameter-isolates a **pin** has no unit partner, and a **cut** is a unit pair of isolates. Retention means suppressing just the true leaves strictly intermediate in an original diameter fan. An active pivot is selected if an isolate is unit from two of the pivot's diameter mates; their separation is a selected span.

**Theorem.** Suppose there are exactly two original diameter components containing edges, exactly one a nonstar. Suppose that nonstar retains a path on exactly five vertices, there are no cuts and there is exactly one pin. If some selected span $x$ satisfies
$$
                        x^2\ge D(D-1),
$$
then two distinct distances are rare.

This includes equality. It imposes no bare-path assumption. The argument uses three different local tests: supported minimum partners, a true hidden leaf, or one positive vacancy. In particular it does not treat a single selector as a pair of selectors, nor does it assume a unit mark across a suppressed spoke. It makes no claim here for smaller spans, longer paths, cuts, or arbitrary 21-site sets.

## 1. Original incidence budget

Assume failure. Use [2795][minimum], [2803][span], the pin-independent scale of [2812, §1][scale], and the original forest and ten-label reduction of [2788, §1][ledger]. Put $p=D^2-1$, $w=\sqrt{D^2-1/4}-\sqrt3/2$ and write $m$ for the minimum. We have
$$
 16/15<D<7/6,\qquad D-1<m<w<1/5,\qquad m>1/13.
$$
The diameter graph is a forest. There are ten lengths, each nondiameter length occurring at least 22 times. Only $m$ is at most $w$. By [1319][ratio] the second smallest length has square at most $(2+\sqrt3)m^2<37321m^2/10000$. The selected mates are original extremes: the other mates must be on the arc cut out by the unit disk about the selecting isolate. Every selection has the same span $w<x<2-D$ and the inward isolate is at distance
$$
               m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}
$$
from its pivot. In fact any mate span is $<2-D$ since its two spokes cross an exterior diameter, making the mate span and that diameter opposite sides of a strict convex quadrilateral with both diagonals at most one.

Let $P_0,\ldots,P_4$ be the retained **home** path. Put $b=0$ for an exterior edge and $b=1$ for a multiedge exterior star. Let $s$ count selectors at $P_1,P_2,P_3$ and $b-e$ the selectors in the exterior component. Thus $e\ge0$, and $e=0$ means the exterior star is selected if it has a pivot. Let $u$ be the total omitted true leaves in both components.

Read the original half-turn diameter list [1964][word], [2812, §1][scale]. A run of single-coordinate steps corresponds to a fan with its extreme spokes retained; the internal spokes, if any, are precisely the omissions. The two switches in the home block are between consecutive runs of different kinds, with a unit mark exactly when the end chord of the corresponding three consecutive **original** diameter cells is unit. The exterior star contributes no switches. Let $L_0$ be the missing switches. Both component jumps are vacant since there are no cuts. Count ordinary doubles $J$ at their ordinary sides (isolates unit from the two named active ends), and missing crossed active legs $M$.

With one pin the original identity and the local vacancy bound of [2788, §1][ledger], before its minimum-equality assumption is used, give
$$
 \begin{split}
 1\le N-21&=s+(b-e)+(J-M)-(1+b)-u-1-L_0,\\
           3-s+e+u+L_0 &\le J-M\le2,                         \tag{1}
 \end{split}
$$
where $N$ counts unit pairs. Each vacancy contributes at most one to $J-M$. In particular $s\ge1$. Call a vacancy **positive** if it contributes one.

## 2. The three tests

### M: four supported minimum matches in the bare rows

Use this test only when $u=e=0$. Thus the actual home component is a bare five-path, the exterior component an edge or a selected three-path. Let $a=7+b$ count actives and $B=20-a$ supported isolates, meaning isolates with a unit partner. No pair of actives is at $m$: by [2787 A][siblings] they would be true leaves at a common pivot, possible only on the three-path, whose extreme span $x$ exceeds $m$.

We claim at least four distinct home actives have supported partners at distance $m$. Here are details of the necessary count; the local normal argument is related to [2897, §3][normal] but uses no true cut or occupied-gap bound.

For each supported isolate $Z$ choose any unit support $R_Z$ and set $n_Z=Z-R_Z$. For every other isolate $W$,
$$
 n_Z\cdot(Z-W)\ge |Z-W|^2/2,\qquad
 |n_Z-n_{Z'}|\le D+|Z-Z'|.
$$
The supported sites are strictly exposed among the isolates. A supported pair at $m$ is a side of their convex polygon. Otherwise a third supported site on one side of that chord sees an angle at most $60^\circ$ at itself, since the chord is shortest. The endpoint normals along that side have angular separation greater than the two base angles combined, hence greater than $120^\circ$: indeed, orient the chord horizontally from left to right and use a site above it. The left normal has argument in $(90^\circ,270^\circ)$ greater than $90^\circ$ plus the left base angle, and the right one in $(-90^\circ,90^\circ)$ less than $90^\circ$ minus the right base angle, by strict exposure. A site below gives the opposite-arc bound. This contradicts $D+m<\sqrt3$. Thus supported pairs at the minimum number at most $B$.

The pin $Q$ has at most one active minimum neighbor. By [2809][shared] two would have to be true leaves with adjacent distinct mates, since $2m<D$. No such three-edge path with true leaf ends exists here.

The pin has at most three minimum neighbors in total. In the following argument minimum rays from $Q$ are separated by at least $60^\circ$. For a supported minimum neighbor $Z$ its normal strictly prefers the ray $QZ$ over every other **isolate** minimum ray, by the displayed inequality. Thus among these rays the normal lies in the open angular cell of its ray, cut out by consecutive gap bisectors.

* Without an active minimum neighbor, four supported neighbors would have normals in a common arc shorter than $120^\circ$, since the distances between the normals are at most $D+2m<\sqrt3$. To see the arc statement, lift the normals to within $120^\circ$ on both sides of one of them; a span in $[120^\circ,240^\circ)$ is impossible. But an arc meeting four distinct cells contains two whole intervening cells, each of width at least $60^\circ$.
* If $QX=m$ for an active $X$, choose a diameter mate $T_0$ of $X$ and let $r=QT_0\in[D-m,1]$, $v=(T_0-Q)/r$. Every isolate minimum ray, written as a unit vector $d$, obeys
$$
 v\cdot d\ge\frac{r^2+m^2-1}{2rm}
 \ge\frac{p-2Dm+2m^2}{2(D-m)m}>-1/6.
$$
Here the first bound uses the unit disk at $T_0$ for isolates, the second monotonicity in $r$, and the last uses $p>m^2+\sqrt3 m$, $D<1+m$ and $D-m>13/15$. For a supported minimum neighbor $Z$, $|rv+n_Z|\le D+m$ by the triangle inequality, so
$$
                 n_Z\cdot v\le(4Dm-1)/(2r)<0 .
$$
Three isolate rays would lie within $105^\circ$ on either side of $v$; in that lift the normal of the middle one would be between the two adjacent bisectors, hence within $75^\circ$ of $v$. There is no other pin, so the middle one is supported, a contradiction.

Consequently supported mixed minimum pairs number at least $22-B-3=a-1$. They form a matching by [2797][mixed]. This proves the claim. In test M the selected pivots are automatically matched. If some **unselected** pivot has full mate span $x$, it cannot have a minimum isolate partner, by the equality assertion of [2803][span].

### H: an original hidden leaf

In certain rows a unique intermediate original leaf has a determined direction. Include the actual leaf, with its actual pivot as its only diameter mate. Use no other witness condition.

### V: a doubled side and a crossed leg

In a positive vacancy name the actual facing diameters $HK$ at home and $TQ'$ outside, with $HT,KQ'$ the two ordinary sides. By interchanging the labels on both edges if necessary there is an ordinary isolate $O$ with
$$
                  KT=1,\qquad TO=HO=1.                        \tag{2}
$$
Indeed, with one double both crossed legs are unit; choose that doubled side as $HT$. With two doubles exactly one crossed leg is unit; take its exterior endpoint as $T$ and the double on its own ordinary side. This is the positive-vacancy argument of [2913, §1][positive], not its pin-count conclusion. The jump uses an actual terminal diameter of each block, never a fictitious edge to an omitted leaf. In particular $H,K$ are $P_0,P_1$ or $P_3,P_4$ in either order, even in a split terminal fan: the first and last spokes in the original block are retained extremes.

By [2787 A][siblings] the exterior active $T$ has distance $>w$ from every home active, and by [2797][mixed] also from every inward isolate since its two supports are in the home component. Likewise $O$ is farther than $w$ from every active: its two supports lie in different components. The inward isolates are distinct by the original matching, and none can be $O$.

## 3. Exhaustive profiles

Write $\alpha=2\arcsin(x/(2D))$, $\tau=\arccos((D+1)/(2D))$. Every full turn is below $\pi/3$ by the strict span bound. The original oriented diameter bearings advance positively with the two hull supports, and traversal through a switch alternates vector signs. For two bordering turns $z,y$ at an actual switch the end chord is one exactly when
$$
 p=F(z,y):=8D^2\sin(z/2)\sin(y/2)\cos((z+y)/2) .              \tag{3}
$$
This is the expansion of the alternating three-vector sum. In a split fan (3) uses the actual bordering **subangle**. The derivative in $z$ of $F$ has sign $\cos(z+y/2)>0$, and similarly in $y$. When required, let $\Phi(z)$ be the unique $0<y<\pi/3$ solving (3); if none exists that profile is impossible. Put $\eta=\Phi(\alpha)$ when used. By symmetry $\Phi(\eta)=\alpha$. The equality $F(\alpha,\alpha)=p$ forces $\alpha=\tau$ and $x^2=D(D-1)$, by $p=2x^2-x^4/D^2$ and $x<1$.

Here are the full turns at $P_1,P_2,P_3$ in path order; indices in the second column are the home selectors.

| profile | indices | full turns | additional condition | test |
|---|---|---|---|---|
| first | 1 | $\alpha,\eta,\alpha$ | opposite terminal pivot unmatchable | M |
| mid | 2 | $\eta,\alpha,\eta$ | | M |
| twoa | 1,2 | $\alpha,\alpha,\eta$ | first switch missing | M |
| nolegs | 1,2,3 | $\tau,\tau,\tau$ | no positive vacancy | M |
| twosplit | 1,3 | $\alpha,2\eta,\alpha$ | center split into $\eta,\eta$ | H |
| twoah | 1,2 | $\alpha,\alpha,\eta$ | first turn split, last part $\eta$ | H |
| twoasplit | 1,2 | $\alpha,\alpha,\Phi(\alpha-\eta)$ | center split into $\eta,\alpha-\eta$ | H |
| twot | 1,3 | $\alpha,\eta,\alpha$ | | V |
| last | 1,2 | $\tau,\tau,\beta$ | arbitrary feasible $\beta$ | V |
| all | 1,2,3 | $\alpha,\alpha,\alpha$ | positive vacancy | V |

The name “nolegs” imposes **no** absence of unit legs, just no positive vacancy. We verify coverage.

* If $s=1$, (1) forces $e=u=L_0=0$. Both switches are marked, giving first or mid by (3) after possible reversal. In first the unselected $P_3$ has full span $x$ and consumes the one allowed unmatched site in M.
* If $s=3$ and there is a positive vacancy, use all. No assumption is made about the actual switch marks or the location of any omissions. If neither vacancy is positive, (1) forces $e=u=L_0=0$. Both marked switches force $\alpha=\tau$, giving nolegs.
* If $s=2$, some vacancy is positive and $e+u+L_0\le1$. For selected terminals $1,3$, if there is no home omission at least one switch is marked, giving twot. With a home omission both switches are marked; splitting the first or last turn would put two unequal bordering turns against the same center turn, impossible by strict monotonicity. A center split has to be $\eta,\eta$, giving twosplit.
* For adjacent selections reverse the path if needed to select $1,2$. If the first switch uses their full angles and is marked, it forces $\alpha=\tau$; use last, irrespective of the third angle or an omission in that third turn. In last the third full span is at least $x$ by Ptolemy on the retained path $P_1,\ldots,P_4$, since the middle span equals $x$, the two outside diameters cross and the end chord is at most one. If the first switch is missing, (1) forces $e=u=0$, the second is marked and we get twoa. Otherwise a single omission splits the first or second turn, and both switches are marked. A first split forces its part bordering the first switch to be $\eta$ and the full third turn to be $\eta$ (twoah). A second split forces its first part to be $\eta$ and the third turn to be $\Phi(\alpha-\eta)$ (twoasplit).

This allows an exterior omission whenever it is compatible with (1). A test may discard extra incidence requirements, never an original witness needed by that test.

In twosplit we also use $D<1.13$. Indeed $F(\alpha,\eta)\le F((\alpha+\eta)/2,(\alpha+\eta)/2)$ by the product of sines at fixed sum, so $\alpha+\eta\ge2\tau$. Both component jumps spend at least $2\psi$ with $\psi=\arccos(1/D)$: exchange heads between the two facing oriented diameters to bound the norm of their sum by two. Thus $4\tau+4\psi\le\pi$ by the original half-turn. At $D=113/100$, $\cos\tau=213/226$, $\cos\psi=100/113$, $\sin\tau>75/226$ and $\sin\psi>52/113$; hence $\cos(\tau+\psi)<.7$. Both angles increase with $D$, proving the bound.

## 4. Exact local charts

Let $t_j=2D\sin(\theta_j/2)$ for the three full turns $\theta_j$. For (3) with given chord $y=2D\sin(z/2)$, set $s_0=y/(2D)$, $c_0=\sqrt{1-s_0^2}$ and
$$
 V=s_0+\frac{p}{2Dy}=\sin(\Phi(z)+z/2),\qquad W=\sqrt{1-V^2}.
$$
The equality follows by product-to-sum; the angle is in $(0,\pi/2)$. Write $S'=Vc_0-Ws_0$ and $C'=Wc_0+Vs_0$, the sine and cosine of $\Phi(z)$. Compute the sine of its half angle both as $\sqrt{(1-C')/2}$ and as $S'/\sqrt{2(1+C')}$ and intersect the enclosures. For any actual switch with given chord $y$ the resulting chord is at least $D(D-1)/y$ by Ptolemy on the three actual spokes, including for a subangle. All actual chords used this way are in $[m,2-D]$. These are the operations of the function called *mate*. In twoasplit, form $2D\sin((\alpha-\eta)/2)$ by subtraction of angles before the second application.

Set $P_2=(0,0)$ and let $v=\sin(\theta_2/2)$, $d=\sqrt{1-v^2}$. For $j=1,3$ use signs $r=+1,-1$, respectively, and put $s_j=\sin((\theta_j+\theta_2)/2)$, $c_j=\cos((\theta_j+\theta_2)/2)$. Then
$$
 P_j=(Dd,-rDv),\qquad P_{j-r}=(t_js_j,rt_jc_j).
$$
These are the alternating diameter vectors at bearings $-\theta_1-\theta_2/2,-\theta_2/2,\theta_2/2,\theta_2/2+\theta_3$. At a selected index include $Y_j=P_j+m(-c_j,rs_j)$ for $j=1,3$, or $Y_2=(m,0)$, from the inward bisector.

* In H include the omitted site. It is $(D,0)$ in twosplit, $P_1+R_{-\eta}(P_2-P_1)$ in twoah, and $R_\eta P_1$ in twoasplit, where $R_\theta$ denotes counterclockwise rotation through $\theta$.
* In M choose the further partners needed to match at least four home sites. For an additional matched $X$, [2797][mixed] gives a unit support among its diameter mates $Z$, all present in the bare path. The partner must be
$$
                 X+mR_{\pm\alpha/2}((Z-X)/D),
$$
since its offset has cosine $(p+m^2)/(2Dm)=\cos(\alpha/2)$. Enumerate each mate and both signs. The recursion may omit at most one remaining index, except that first already omits $P_3$. It tests mutual distances between all chosen partners, with no presumed distinctness of their distance labels.
* In V take $K=P_j$ for $j=0,1,3,4$, with $H$ at index $1,0,4,3$, respectively. For $-1\le\xi\le1$ use both signs independently in
$$
 T=K+(\xi,\pm\sqrt{1-\xi^2}),\qquad
 O=\frac{H+T}{2}\pm\sqrt{\frac1{|H-T|^2}-\frac14}\ R_{\pi/2}(T-H).
$$
These are (2) and both actual circle intersections, with $w<HT\le1$.

The [verifier](verify.js) allows $D\in[16/15,7/6]$, tightened as above for twosplit. Its second coordinate in $[1/4,14/15]$ is $x$ except that last uses it for $t_3$ and nolegs does not use it. Indeed $\sqrt{(16/15)(1/15)}>1/4$ and all three full spans are $<2-D$. Clip $x$ from below by $\sqrt{D(D-1)}$, deriving it exactly from $D$ for last and nolegs. Test V also splits $\xi$.

Keep squared-label intervals starting with $m^2,D^2,1,t_1^2,t_2^2,t_3^2$. Include all distances among the home sites used, with known diameter pairs skipped. Additional diameters among these actives would create cycles. The other squared distances have closed relaxation $[m^2,1]$. In M the named minimum and unit of each new partner need not be repeated; its distance to every other active exceeds $w$ by matching and uniqueness of the short label. In V both added sites have distances above $w$ to home actives, and $T$ also to inward isolates; omit the named units. For these stronger constraints use $[w^2,1]$ on squared distances.

Reject an empty necessary interval. Sort enclosures by right endpoint and keep an interval whenever its left endpoint strictly exceeds the last retained right endpoint, starting with the first. These disjoint intervals force different labels. Eleven reject, or nine if restricted to intervals certainly above $37321m^2/10000$, since then the two smallest actual lengths are additional. Rejection on a sublist is sufficient. A box in M may close by this rule or by elimination of every matching. In V use all eight combinations of $K$ and vertical sign of $T$; a bit survives if either sign at $O$ passes. Only impossible bits are dropped, and surviving bits pass to both children. H uses the named home sites alone.

All enclosures use denominator $2^{24}$ and directed floors and ceilings, exact safe-integer products or arbitrary-precision fallback, division checked by products and square roots checked by integer squares. Negative lower radicand bounds relax to zero. Surviving boxes are bisected with closed covering children. Hitting an unresolved depth or precision limit is a hard error.

The [replay](replay.txt) gives the following box counts in table order, each with zero unresolved:
$$
 \begin{array}{c|rrrr}
 {\rm M}&1585&18973&8899&65\\
 {\rm H}&3845&15499&11325&\\
 {\rm V}&77037&20627&17061&
 \end{array}
$$
Thus every necessary profile fails. This proves the stated theorem. See [source comparisons and controls](sources.md).

[minimum]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/theorem.md
[shared]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[positive]: https://github.com/blakestone-x/math/blob/8fad863a0fd92c067d9275ff6c6de06f3711a7ee/Erdos-132-convex-lattice/n21-no-cut-p5-positive-vacancy-2913/theorem.md
