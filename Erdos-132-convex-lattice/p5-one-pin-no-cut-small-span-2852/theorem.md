# The no-cut sole retained five-path with one pin and small seam span at order 21 (2852)

Let \(S\) be 21 distinct planar points with the two greatest realized distances normalized to \(D>1\) and one. A positive realized distance is *rare* if at most 21 unordered pairs realize it. Put \(m=\min_{X\ne Y}XY\), \(\sigma=D-1\). A pin is a diameter-isolate with no unit partner. A cut is a unit pair of diameter-isolates. A **selected seam** is an isolate unit to the two original extreme diameter mates of a pivot; its span is the distance between those mates. Retain original extreme mates and suppress only strictly intermediate fan leaves as in [1964][word].

**Theorem.** Suppose the original diameter graph has two components containing edges, exactly one a nonstar, and the nonstar's retained path has five vertices. Suppose there is exactly one pin, no cuts, and some selected seam has span \(\ell\) with \(\ell^2<D\sigma\). Then two distinct distances are rare.

The star may be a single edge or a multiedge star. There is no bare-path assumption. This is the strict small-span retained-five-path no-cut cell only: equality of the span with the threshold, larger spans, and multiple pins are outside the statement. The proof uses an exact integer interval certificate on four original coordinate parameters.

## 1. Original reductions and the saturated support polygon

Assume failure. The original diameter forest, ten actual ranks and short regime are [2795][seams], [2803][span]. In particular every nondiameter rank is rich, there is only one original label at most \(w=\sqrt{D^2-1/4}-\sqrt3/2\), and
\[
 \sigma<m<w<\ell<1,\qquad
 m=\sqrt{D^2-\ell^2/4}-\sqrt{1-\ell^2/4}.
\]
All selected displacements equal \(m\) and all selected spans equal \(\ell\). The original scale [2812, §1][short] gives \(16/15<D<7/6,\ 1/13<m<1/5\), before imposing its final no-pin hypothesis.

The local gates of [2836, §§1–2][scope] transfer to these actual components: adjacent retained pivots cannot both have a mixed minimum, since their span product is at least \(D\sigma\) by Ptolemy and any such span is at most \(\ell\) by [2803][span]. Let \(B\) count the actual nonleaf pivots not paying a mixed minimum. At least one of the nonstar's three retained pivots is blocked, so \(B\ge1\). Let \(C\) count supported minimum neighbors of the unique pin, and \(e\) count true-leaf sibling runs containing both a supported match and a pin match. The missing-supported-side injection of [2819][allruns] applies to the wholly original supported hull as explained in [2836, §1][scope]. Charge a distinct missing supported side for each successive pair of supported matches in a run. Then
\[
             \mu(m)\le 20+C+e-B,                                                 \tag{1}
\]
and any additional missing supported side not already charged reduces the right side by one. This counts the one original pin separately; no rich rank condition is assumed on the supported subset. All mutual supported minima are hull sides ([2249, §2][normal], using \(D+m<\sqrt3\)); at most one mixed minimum can use each active endpoint ([2797][mixed]).

Let \(s=0\) for the one-edge star and \(s=1\) for the multiedge star, which retains three vertices. Thus the number of multiedge components is \(\beta_0=1+s\). Write \(u\) for the omitted true leaves and \(j_s\) for selected internal seams. In the original no-cut ledger [2788, §1][ledger], putting \(i=1\) and \(N=\mu(1)\), we have
\[
 N-21=j_s+J-M-\beta_0-u-1-L_0,\qquad J-M\le2.                                  \tag{2}
\]
Here \(J\) counts ordinary selected doubles at the two vacant jumps, \(M\) missing crossed active legs at those jumps, and \(L_0\) missing actual internal switch marks. Per vacancy the contribution to \(J-M\) is at most one. This local ledger and its vacancy bound do not use minimum equality; the latter uses the original eight subunit labels in the local chart [2598][vacancy] as in [2788, §1][ledger]. Since \(N>21\), \(j_s\ge\beta_0+u\); but the independence of selected pivots in the retained paths gives \(j_s\le2+s=\beta_0+1\). Hence \(u\le1\).

Each \(e\)-charge in the nonstar consumes an omitted leaf: it needs at least two original true leaves at a pivot which also has a nonleaf mate, and at least one of those leaves is thus intermediate. By [2809][twoattach], when the pin has two active minimum neighbors their original diameter mates are adjacent and distinct; here \(2m<D\). Hence two charged runs cannot be in different components or at the same pivot. The single star pivot cannot supply two charges and the nonstar can spend at most \(u\le1\) hidden leaf, so \(e\le1\).

We show below that if \(e=1\), then \(C\le2\); if \(e=0\) the original local normal-cell count gives \(C\le3\) ([2249, §2][normal], or [2836, §1][scope], using \(D+3m<\sqrt3\)). Therefore in a failure \(C+e=3,\ B=1\), since \(m\) is rich. Equality in the necessary upper bound (1) means **every** supported hull side not already charged is itself a minimum. The original supported population is \(b=13-s-u\). A charged side in a run whose two matched leaves are \(k\) original sibling steps apart has length \(<(k+1)m\): its partner arc has width \(< (k+1)\delta\), \(\delta=2\arcsin(m/(2D))\), from [2819, §1][allruns]; chord monotonicity and sine concavity give the bound. Here \(k\le2\), since the sole hidden leaf can only create one nonstar fan with two true leaves or enlarge the star's true-leaf count to three. Summing these step counts over the charged sides gives at most \(s+u\). Indeed the step intervals within each original fan's runs are disjoint; the star pays at most its true-leaf count minus one, and the nonstar spends its one possible hidden leaf to form a two-leaf run. An edge component pays nothing. Thus the integer side budget of the supported hull is at most \(b+s+u=13\) in units of \(m\): give an uncharged side one, and a charged side \(k+1\).

## 2. Uniform two-neighbor bound for the pin when it touches a true leaf

Suppose the pin \(P\) meets a true leaf \(X\) at distance \(m\), with unique original diameter mate \(T\). For \(D<11/10\), [2836, §3][scope] proves \(C\le2\) using only that actual incidence and the small span. Here is an independent extension through \(11/10\le D<7/6\).

Write \(P=0,T=(r,0)\), \(f=\sqrt{1-\ell^2/4}\), \(H_0=\sqrt{D^2-\ell^2/4}\). The precise seam identity gives
\[
 \rho:=m-\sigma=\frac{\ell^2(\sigma+m)}{4(1+f)(D+H_0)}
 <\frac{m}{40},\qquad \rho<\frac{m^2}{2}.
\]
Indeed \(f>97/100,H_0>1,\ell^2<7/36\) give the first bound; the second follows using \(\ell^2<D\sigma,\sigma<m,(1+f)(D+H_0)>D\). Hence \(m<(40/39)\sigma<.172\) and \(1-\rho\le r<1,\ r>.995\). The ray \(X\) is within \(\kappa=\arcsin(\ell/2)<.223\) of \(-T\): its cosine toward that direction is \((D^2-r^2-m^2)/(2rm)\ge f\).

A supported original \(m\)-neighbor \(Y'\) of \(P\) lies in the open inward half-plane toward \(T\), since \(TY'\le1\) and \(r^2+m^2>1\). Suppose its absolute ray angle from \(+T\) is at most \(\pi/6\). Put \(L_1=TY'\). Then \(L_1>.823\) and \(L_1<1\) (square, use \(r<1\) and \(m^2-\sqrt3rm<0\)). Choose an actual unit partner \(R'\) of \(Y'\), necessarily \(R'\ne T\). Since \(X\) is a true leaf, \(XR'\le1\). For \(A=(Y'-X)/|Y'-X|\), \(Z_0=(T-Y')/L_1\) and \(N_0=Y'-R'\) (unit), we have
\[
 N_0\cdot A \ge |Y'-X|/2 > \cos(.374)/13 .
\]
The equal radius vectors \(Y',-X\) make the angle of their bisector \(A\) and their half-separation both less than \(\pi/12+\kappa/2<.374\). The ray \(Z_0\) is less than .105 radians from \(+T\), since it has positive first coordinate, and its angular sine is at most \(m/(2L_1)\). Thus the angle of \(A,Z_0\) is less than .479. Exact sine and cosine bounds give \(N_0\cdot Z_0>-.399\), so \(TR'^2=1+L_1^2+2L_1N_0\cdot Z_0>1\). The only remaining possibility would be \(TR'=D\).

In that case the other original diameter component gives \(XR'<2-D\) from the opposite-side strict diagonal sum for its diameter and this mate span. Therefore \(\angle XTR'<2\arcsin((2-D)/(2D))\). The angles of \(X-T,Y'-T\) from the outward direction \(-T\) are bounded via their sines by \(m\sin\kappa/D\) and \(m/(2L_1)\). The following strict rational upper bounds (the upper endpoint of each \(D\)-band may be included for these comparisons) are checked in `guards.py`. Columns after the span sine are angles measured in radians.
\[
\begin{array}{c|cc|rrrr}
D& m_{\rm up}&(\sin\kappa)_{\rm up}
 &\angle(-T,X-T)&\angle(-T,Y'-T)&\angle XTR'&\angle R'TY'\\
[1.10,1.12]&.124&.184&.021&.072&.844&.937\\
[1.12,1.14]&.144&.200&.026&.085&.810&.921\\
[1.14,1.16]&.165&.216&.032&.100&.775&.907\\
[1.16,7/6]&.172&.221&.033&.105&.743&.881
\end{array}
\]
Use \(L_1>.995-m_{\rm up}\) in each row. In every row its final cosine lower bound \(1-(\angle R'TY')_{\rm up}^2/2\) exceeds \(D/2\). Thus \(Y'R'^2<D^2+L_1^2-D^2L_1\le1\), since \(L_1\le1\) and \(D^2<1+L_1\). Again contradiction. The two open wings of width \(60^\circ\) are left; distinct supported minimum neighbors have rays separated by at least \(60^\circ\), so \(C\le2\). This proves the assertion used in §1 for all allowed \(D\).

## 3. The actual P5 and positive vacancy roles

The two terminal internal pivots of the retained P5 are selected. If \(u=1\), the lower \(j_s\ge\beta_0+1\) already reaches the independent maximum, forcing both without transferring any switch mark through a suppressed mate. If \(u=0\) and \(e=1\), its charge cannot lie in the nonstar (there is no omitted leaf). The star is then a bare three-vertex path whose two true leaves have sibling minimum \(m\); its extreme span \(m<\ell\) forbids a selected seam there. Thus \(j_s\ge2\) forces both terminal pivots of P5. Finally \(u=0,e=0,B=1\) means the two terminal pivots both have mixed minima: eligibility is independent along its three pivots. At least one is selected since \(j_s\ge\beta_0\) exceeds the number of star pivots. If \(j_s>\beta_0\), both are selected by the maximum count. If equality holds, (2) gives \(J-M=2,L_0=0\). With **no suppressed mate** the two actual switch marks are precisely the three-edge end chords of this P5, and both are unit.

For the latter case write \(v\) for the central turn and let a terminal turn be \(\alpha\) of span \(x=2D\sin(\alpha/2)\). The squared end chord of the corresponding three-edge path is
\[
                          D^2-2xL\cos((\alpha+v)/2),
\]
where \(L\) is the central span. This follows by expanding the alternating sum of its three oriented diameter vectors. Since
\[
 x\cos((\alpha+v)/2)=D\bigl(\sin(\alpha+v/2)-\sin(v/2)\bigr)
\]
strictly increases for \(\alpha,v<\pi/3\), equality of both switch distances implies equal terminal spans. Once one is selected, the other terminal’s mixed minimum and span equality force its own selection by [2803][span]. The angles lie in that domain because each span is below one and \(D>1\). This completes the structural reduction without any inference about marks when \(u>0\).

From (2), \(N>21\) and \(j_s\le\beta_0+1\) give \(J-M-L_0\ge1\). Thus some ordinary vacancy has local net \(J-M=1\). Since there are at most two ordinary doubles at a vacancy, this means one selected ordinary side and both cross legs unit, or two selected ordinary sides and exactly one cross leg unit. A vacancy lies between the facing terminal diameter edges of the two original component blocks. The ordinary sides connect consecutive visible active centers in the two gaps, and the crossed legs are the alternate pairs between the two ends of those facing edges [1964][word], [2788, §1][ledger]. In either case choose its actual double \(O\) on a side \(HT\) so that the other home endpoint \(K\) satisfies \(KT=1\), where \(H,K\) are the ends of the facing P5 diameter and \(T\) is the exterior support. If both sides are selected, choose the side containing the exterior endpoint of the marked cross leg; if just one is selected both cross legs are marked. Write \(Q\) for the exterior end opposite \(T\) of that facing diameter.

Let \(Y,Z\) be the two actual terminal seam isolates of P5. They are different by the supported mixed matching at distinct terminal pivots. Also \(O\notin\{Y,Z\}\): a supported minimum match's unit partners are diameter mates of the matched active by [2797][mixed], whereas \(T\) belongs to the other component. The angular and side constraints on these three supported hull sites are actual, not positions chosen from an approximate polygon. In particular their three separating boundary arcs partition the original supported hull cycle. By the integer side budget of §1,
\[
                   \lceil YZ/m\rceil+\lceil YO/m\rceil+\lceil ZO/m\rceil\le13 .     \tag{3}
\]
Each arc contributes its own integer budget, inclusive at equality. Finally \(O\) has no mixed minimum with any active, since its supports \(H,T\) lie in distinct components and could not both be diameter mates of a single matched active. So every \(O\)-active contact exceeds \(w\). Similarly all contacts from \(T,Q\) to the five home actives and to the matched \(Y,Z\) exceed \(w\) by [2787][siblings], [2797][mixed] and uniqueness of the original short rank. The two pairs \(OY,OZ\) are strictly below one (no cuts) and all candidate lengths are at least \(m\).

## 4. Four coordinates for the actual P5 and exterior support

Let \(x=\ell\) and \(L=|P_1P_3|\), with home \(P_0,\ldots,P_4\) as retained path order. A diameter of the exterior component properly crosses all home diameter edges. Each pair of home mates of a common pivot is on the same side of that exterior diameter, and both chords are opposite sides of a strict quadrilateral with cross-component diagonals at most one. Thus \(x,L<2-D\). The original Ptolemy inequality \(xL\ge D\sigma\) and strict \(x^2<D\sigma\) give
\[
                         \boxed{\,L>x\,}.                                      \tag{4}
\]
They also give \(L>4/15\), \(x\le\sqrt{D\sigma}<9/20\), and \(L<14/15\). These bounds hold even when \(x\) and \(L\) lie in overlapping interval images. The radial seam identity fixes \(m\) from original \(D,x\).

Use angles \(\alpha=2\arcsin(x/(2D))\), \(v=2\arcsin(L/(2D))\), and \(t=\alpha+v/2\). The rolling oriented home diameter vectors have successive bearings \(-t,-v/2,+v/2,+t\), oriented alternately along and against the graph path. Put
\[
 s=x/(2D),\quad c=\sqrt{1-s^2},\quad a=L/(2D),\quad b=\sqrt{1-a^2},\qquad
 S_0=sb+ca,\quad C_0=cb-sa.
\]
With \(P_2=0\) the actual original coordinates are
\[
 \begin{array}{ll}
 P_0=(xS_0,xC_0),& P_4=(xS_0,-xC_0),\\
 P_1=(Db,-L/2),&P_3=(Db,L/2),\\
 Y=(Db-mC_0,-L/2+mS_0),&Z=(Db-mC_0,L/2-mS_0).
 \end{array}
\]
For instance these follow by taking \(P_1=D e(-v/2)\), \(P_0=P_1-D e(-t)\), and subtracting \(m e(-(\alpha+v)/2)\) from \(P_1\) to the inward unit intersection. Reflection gives the other three coordinates. These coordinates describe actual sites, not a replacement by isolated centers.

By reflecting this whole marked picture, take \(T\) to have nonnegative ordinate and \(Q\) nonpositive ordinate; the opposite signs follow because \(TQ\) crosses both spokes \(P_2P_1,P_2P_3\) properly. The four possible home flags are
\[
       (H,K)=(P_0,P_1),(P_1,P_0),(P_3,P_4),(P_4,P_3).
\]
From the exact marked leg \(KT=1\), \(T=K+(\xi,\pm\sqrt{1-\xi^2})\), \(-1\le\xi\le1\). Thus the four independent parameters are \((D,x,L,\xi)\). Both signs and all four actual vacancy roles are retained if physically possible. All five known home actives lie to one side of \(HT\), since it is an ordinary side between consecutive visible centers in the retained active hull. An interval excludes a flag on this count only when one known active site must be strictly on one side and another strictly on the other.

### The exterior diameter enclosure

Let \(\psi=\arccos(1/D)\). In the original lifted word, the exterior direction of \(Q\to T\) lies between the two home extreme directions in their complementary half-period, with its path to either end using a whole ordinary gap. Both jumps cost at least \(2\psi\) by the direct exchanged-head argument (both cross distances at most one). Therefore its angle \(\theta\in[t+2\psi,\pi-t-2\psi]\), and the chart encloses \(c_\theta=\cos\theta,s_\theta=\sin\theta\) by
\[
 |c_\theta|\le\cos(t+2\psi),\qquad
                  \sin(t+2\psi)\le s_\theta\le1.
\]
If the interval for the cosine cannot be nonnegative, the angle budget is impossible. All cosine and sine expressions use the algebraic addition formulas with
\(\cos(2\psi)=2/D^2-1\), \(\sin(2\psi)=2\sqrt{D^2-1}/D^2\); no numerical angle routine is used. These bounds cover every original exterior diameter, in particular the one facing the chosen vacancy. Put \(Q=T-D(c_\theta,s_\theta)\). The checker tightens its direction by using each original constraint \(QG\le1\), where \(G\) is any of the five home actives or either matched isolate:
\[
 (T_x-G_x)c_\theta+(T_y-G_y)s_\theta
           \ge \frac{D^2-1+|T-G|^2}{2D}.
\]
Subtract an upper interval bound for the second term; when the first coefficient has fixed strict sign, division gives the proper outward lower or upper bound on \(c_\theta\). Intersect again with \(s_\theta=\sqrt{1-c_\theta^2}\). This is only interval propagation; not all the remaining directions need be realizable. The rectangles also obey the original distances \(P_2T,P_2Q\le1\), so \(T\) and \(Q\) have both coordinates in \([-1,1]\).

The supplementary midpoint comparisons are equally necessary. For either home end diameter, let its midpoint be \(M_i\), choosing its oriented vector \(e_i\) as \(P_3-P_4\) on one side and \(P_0-P_1\) on the other side (the endpoint-swapped first edge), and let \(M_Q\) be the exterior midpoint. Define \(\Delta_i=M_Q-M_i\), \(b_i=(D(c_\theta,s_\theta)+e_i)/2\). The two exchanged cross legs are \(b_i\pm\Delta_i\), both of length at most one, so
\[
                  |b_i|^2+|\Delta_i|^2+2|b_i\cdot\Delta_i|\le1.
\]
Also \(|\Delta_0|^2+|\Delta_1|^2\ge|M_0-M_1|^2/2\) and \(|b_0|^2+|b_1|^2=D^2+D^2\sin t\,s_\theta\). Their two midpoint ordinates are opposite, giving the inequality
\[
          2(M_{1,y})^2\le 2-D^2-D^2\sin t\,s_\theta .
\]
Intervals of these expressions prune only a necessary condition; choosing \(Q\) by an unconstrained orientation in the admitted band is otherwise an overcount.

For \(O\), use the actual two-circle intersections
\[
        O=\frac{T+H}{2}\ \pm \sqrt{1/|T-H|^2-1/4}\ J_0(T-H),
\]
where \(J_0(x,y)=(-y,x)\). The actual distance \(TH\le1\) and \(TH>w>0\) since both endpoints are active in different original components. The checker keeps both signs if either realizes its necessary bounds. Its original \(O\)-active lengths are clipped by the lower short band and unit upper bound from §3; \(OY,OZ\) are clipped by \(m\) and one and checked in the integer budget (3).

## 5. Ten actual ranks, strict two-slot credit, and exact evidence

The five home actives and their two seam isolates provide the following ten actual squared entries:
\[
 m^2,\quad 1,\quad D^2,\quad x^2,\quad L^2,\quad
 P_0P_3^2,\quad P_0P_4^2,\quad YZ^2,\quad YP_3^2,\quad YP_4^2 .
\]
All except \(D^2\) lie in \([m^2,1]\). There is no presumption that they are all distinct. The exact atlas also intersects and counts all actual displayed entries from \(T,Q\) to the five home actives and \(Y,Z\), then from \(O\) to the home actives, \(Y,Z\), and \(Q\) as applicable. The mandatory \(KT,OH,OT\) are already represented by the unit entry. A set of pairwise disjoint closed squared intervals gives that many different actual original distances. The directed routine also counts using (4), as follows: remove the two separate intervals for \(x^2,L^2\); put their union inside its convex interval hull, giving that hull a **weight of two**, because the two actual distances inside are strictly different. Count only other intervals disjoint from this entire hull and from each other. Each added interval proves one distance different from both weighted entries. This does not require their enclosures to be disjoint, or that any two lengths from intersecting unweighted intervals coincide. The strict inequality is an original theorem premise and Ptolemy consequence, not a rounding rule. It would be invalid in the span-equality branch, which is not claimed.

Where the ten home entries themselves certify ten distinct distances by either method, the entire original palette is those exact values. Only then may a further distance be required to meet one of the corresponding squared intervals; otherwise no such lookup is used. For an \(O\)-isolate contact the unit slot is excluded in this lookup because there is no cut. For \(T,Q\) and \(O\) against the applicable active roster the original short-rank restrictions apply as proved. Weak interval clipping of the strict inequalities is deliberately an overcount. The integer function for (3) takes ceilings of **lower** bounds for the lengths divided by the **upper** bound for \(m\); its demand can only be below the actual integer arc demand, even when a quotient is exactly integral.

The checker uses a fixed \(2^{-24}\) grid and closed outward operations. Sum, sign, subtraction, comparisons and all interval endpoints are integers. Directed division starts with an integer guess corrected against exact integer products; a BigInt fallback handles products outside the safe-integer range. Signed products likewise use exact safe integer products or BigInt; square-root initial approximations are followed by exact square corrections with that same fallback. Multiplication, division, and square-root round their lower and upper endpoints in opposite directions. No floating pilot, neighborhood rank ordering, or unverifiable sign is used to prune. Each split covers its common endpoint in both children. An unresolved depth or precision limit would create an open leaf, which is never accepted as an exclusion.

The exact cold [replay](replay.txt) has **91,169 nodes**, maximum depth 32, with 39,088 metric leaves, 590 angular leaves, 2,511 separated-rank leaves and 3,396 ordinary-witness leaves. There are zero open leaves. This contradicts the existence of the original witnesses established in §§1–3. Reproduce with Node 20+ and Python 3 stdlib:
```sh
env -u NODE_OPTIONS -u NODE_PATH node verify.js | diff -u replay.txt -
python3 -IB guards.py | diff -u guards-replay.txt -
```
The cut-free one-pin assumption, strict span threshold, original retained order and component requirements are all used. No proof for larger spans or several pins follows from this atlas.

[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[short]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[scope]: https://github.com/blakestone-x/math/blob/ead423236e32d98d5a926ac25b403d71cc562fe0/Erdos-132-convex-lattice/one-pin-two-nonstars-small-span-2836/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eight-low-f2-obstruction-rank-safe-2598/theorem.md
[allruns]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[twoattach]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
