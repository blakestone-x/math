# One positive vacancy at a wide selected five-path (2913)

On 21 distinct planar sites call a realized positive distance *rare* if at most 21 unordered pairs realize it. Normalize the greatest and second greatest distinct distances to $D>1$ and one. The diameter endpoints are active. A diameter-isolate with no unit partner is a pin, and a cut is a unit pair of diameter-isolates. Retain a diameter component by omitting just the true leaves strictly intermediate in an original diameter fan. A selected pivot is an active with an isolate unit from two of its diameter mates; their separation is the selected span.

**Theorem.** Suppose the original diameter graph has exactly two components containing edges, exactly one a nonstar, and that nonstar retains a path on exactly five vertices. Suppose there are no cuts, at least two pins, and a selected span $x$ with
$$
                              x^2\ge D(D-1).
$$
Then two distinct distances are rare.

This is the wide and equality branch complementary to the strict hypothesis of [2860][narrow]. Two positive vacancies are not assumed. We use just one, including when a switch is missing or the exterior star has a suppressed leaf. There is no assertion here about the one-pin case, other retained orders or unrestricted order 21.

## 1. A positive vacancy on the original sites

Assume failure. Write $m$ for the minimum, $p=D^2-1$ and $w=\sqrt{D^2-1/4}-\sqrt3/2$. By [2795][minimum], [2803][span], the pin-independent scale in [2812, §1][scale] and the original ten-label reduction of [2788, §1][ledger], the diameter graph is a forest and there are ten actual distances. Each nondiameter distance has at least 22 pairs. We have
$$
 16/15<D<7/6,\qquad 1/13<m<w<1/5.
$$
Every selected pivot uses its two original extreme mates (all its mates must be inside the unit disk of the selecting isolate on that fan). The span $x$ is common, and the inward isolate has distance
$$
                 m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}
$$
from its pivot. By [1319][ratio] the second smallest distance $\lambda_2$ satisfies
$\lambda_2^2\le(2+\sqrt3)m^2<37321m^2/10000$.

Use the cyclic list of original oriented diameters, with endpoint reversal after a half-turn [1964, §1][word]. Its successive single-coordinate steps within a component form runs, each run the turn at a pivot between the two extreme spokes. Repeated steps of the same kind account for the suppressed true leaves; a switch of kinds gives a three-spoke path whose end chord can be a unit mark. Both jumps between components are vacant because there are no cuts. At each such jump two crossed active legs can be unit and two ordinary sides can each have a double, an isolate unit from the two active ends of that side.

Write $P_0,\ldots,P_4$ for the retained home path. Let $b$ be zero for an exterior edge, one for a multiedge exterior star; $u$ the total number of omitted leaves; $i$ the pins. Of the $s$ original selected pivots let $s_H$ be at home. Then $s\le s_H+b$ and $s_H\le3$. Let $J$ count ordinary doubles, $M$ missing crossed legs, and $L_0$ missing switch marks. By the original no-cut identity and local vacancy bound of [2788, §1][ledger] (before its equality assumption is used), the unit count $N$ satisfies
$$
 1\le N-21=s+(J-M)-(1+b)-u-i-L_0,\qquad
 \text{each jump contributes at most one to }J-M .
$$
In particular
$$
         2+u+i+L_0-s_H\le J-M\le2,\qquad
         s_H\ge i+u+L_0,\qquad J-M\ge1.                      \tag{1}
$$
Thus at least two home pivots are selected and $u+L_0\le1$.

Choose a jump contributing one. Its actual facing diameters are a home terminal edge and an exterior terminal edge. Name their endpoints $H,K$ and $T,Q$ so that $HT,KQ$ are the two ordinary sides and $KT,HQ$ the crossed legs. We can choose these labels so that
$$
                 KT=1,\qquad OH=OT=1                         \tag{2}
$$
for an original ordinary double $O$. Indeed if there is one double, neither crossed leg is missing; choose $HT$ as the doubled side. With two doubles exactly one crossed leg is unit; choose $T$ its exterior endpoint. This uses actual extremal spokes of both components. If the exterior star has intermediate leaves the facing edge is still an original diameter incident to the extreme facing leaf. We do not demand a second double or a unit contact at $Q$.

The exterior active $T$ is farther than $w$ from all home actives by [2787 A][siblings]. It is farther than $w$ from their inward isolates as well: otherwise [2797, part 1][mixed] would place both of their home unit supports among its diameter mates. By the same result $O$ is farther than $w$ from every active since its two unit supports lie in different components. The inward isolates are distinct by [2797, part 2][mixed], and $O$ cannot coincide with one of them. In particular these witnesses are valid on the original set regardless of omissions.

## 2. Three exhaustive home patterns

All full turns are positive and below $\pi/3$. Indeed each mate span is $<2-D$: its ends together with an exterior diameter form a strict quadrilateral with these as opposite sides, since the exterior diameter crosses both spokes, and the diagonals are at most one. The positive bearing order is that of the rotating extreme projections [2812, §1][scale]. Traversing a path alternates signs of its oriented diameters. Consequently a unit switch gives, for the two positive turns $z,\eta$ between its three consecutive original spokes,
$$
            p=8D^2\sin(z/2)\sin(\eta/2)\cos((z+\eta)/2).      \tag{3}
$$
This follows by squaring the alternating three-vector sum; the derivative in $z$ on the right has the sign of $\cos(z+\eta/2)>0$, and similarly for $\eta$. In a split fan only the actual bordering subangle participates.

Let $\alpha=2\arcsin(x/(2D))$. The full turns at $P_1,P_2,P_3$ have the form $\alpha,v,\alpha$ in every case below. Set $L=2D\sin(v/2)=P_1P_3$.

1. **Terminals.** No home omission and just $P_1,P_3$ selected at home. Equation (1) forces both switches unit, so (3) holds at $(\alpha,v)$. Also $xL\ge D(D-1)$ by Ptolemy, since $P_0P_1,P_2P_3$ cross and the end chord $P_0P_3$ is at most one. Do not use strict separation of the ranks $x,L$.
2. **Adjacent.** No home omission and a selected adjacent pair. If exactly two, take $P_1,P_2$ by reversal. Both switches are unit by (1), so strict monotonicity in (3) forces the third angle to be $\alpha$ too. If all three are selected they are already equal, and at least one switch is unit. This includes any exterior omission: then $u=1,s_H=3,L_0=0$. Thus $L=x$ and (3) gives $p=2x^2-x^4/D^2$, whence $x^2=D(D-1)$ (the other root exceeds one). Use just the inward isolates at $P_1,P_2$.
3. **Split.** One home omission. Then $u=1,s_H=3,L_0=0$. A terminal split would put a proper subangle of $\alpha$ against $\alpha$ at one switch, but $\alpha$ against $\alpha$ at the other. This contradicts strict monotonicity in (3). Only the center can split, and its two subangles are equal by the same monotonicity, so both are $\alpha/2$. The full $v=\alpha$, $L=x$, but (3) uses $(\alpha,\alpha/2)$.

It follows that the two facing possibilities are indeed $P_0P_1$ or $P_3P_4$, also in split mode. We test each and both assignments to $H,K$.

## 3. Exact local exclusion

Use the centered frame of [2860, §2][narrow]. Write $a=x/(2D)$, $c=\sqrt{1-a^2}$, $b'=L/(2D)$, $d=\sqrt{1-b'^2}$, $s_0=ad+cb'$, $c_0=cd-ab'$. Put $P_2=(0,0)$, with oriented retained bearings $-\alpha-v/2,-v/2,v/2,\alpha+v/2$. Then
$$
 \begin{array}{ll}
 P_0=(xs_0,xc_0),& P_4=(xs_0,-xc_0),\\
 P_1=(Dd,-L/2), & P_3=(Dd,L/2),\\
 Y_1=P_1+m(-c_0,s_0), & Y_3=P_3+m(-c_0,-s_0),\\
 Y_2=(m,0).&
 \end{array}
$$
Use the inward $Y$ sites given by the angle bisectors at indices $1,3$ for terminals, $1,2$ for adjacent and all three for split. In split mode also include the actual middle leaf $(D,0)$; the end chords of the retained three-step paths are not assumed to be unit.

In terminals and split use (3) for $\eta=v$ or $\eta=\alpha/2$ respectively. As $\eta+\alpha/2<\pi/2$, product-to-sum gives
$$
 V=\sin(\eta+\alpha/2)=a+\frac{p}{2Dx},\qquad W=\sqrt{1-V^2},
 \qquad\sin\eta=Vc-Wa,\quad\cos\eta=Wc+Va .
$$
For split impose $\sin\eta=a$. For terminals intersect the enclosures of $\sin(v/2)$ from $\sqrt{(1-\cos\eta)/2}$ and $\sin\eta/\sqrt{2(1+\cos\eta)}$, and clip $L$ to $[D(D-1)/x,2-D]$.

By (2) the other two witnesses are covered by
$$
 T=K+(\xi,\pm\sqrt{1-\xi^2}),\qquad
 O=\frac{H+T}{2}\ \pm\ \sqrt{\frac1{|H-T|^2}-\frac14}\ R(T-H),
$$
where $R(u,v)=(-v,u)$. Both signs in both formulas are tested independently, with no hull-side pruning. The second formula covers both intersections of the unit circles, since $w<HT\le1$.

The [test](verify.js) starts at $16/15\le D\le7/6$, $1/4\le x\le14/15$, $-1\le\xi\le1$. The span range includes the full hypothesis since $\sqrt{(16/15)(1/15)}>1/4$ and $x<2-D$. In adjacent mode $x=\sqrt{D(D-1)}$ is derived from $D$; otherwise clip to $\sqrt{D(D-1)}\le x\le 2-D$. Enclose $m$ by its formula and $[1/13,1/5]$.

Start the label list with $m^2,D^2,1,x^2,L^2$. Add the squared distances among all named home sites except known diameter pairs. All these additions lie in $[m^2,1]$: extra home diameters would give a cycle. To these add the squared distances from $T$ to all named home sites except $K$, in $[w^2,1]$. Finally add those from $O$ to every named home site except $H$, in $[w^2,1]$ to actives or $[m^2,1]$ to isolates. The skipped contacts are already among the initial labels. These ranges are deliberately closed.

Reject empty intervals. Sort squared-label enclosures by right endpoint, retaining the first and then each one with left endpoint strictly above the last retained right endpoint. The retained intervals are disjoint and need different original labels. Eleven suffice for rejection. Nine suffice after restricting to those certainly above $37321m^2/10000$, by the two smallest original labels. It is valid to test before adding extra constraints.

The fixed-point denominator is $2^{24}$ with outward floors and ceilings. Products use safe integers or arbitrary-precision integers, division corrects tentative floors by product comparisons, and roots are checked by integer squares. Radicands may be relaxed to a nonnegative lower bound of zero. Each search box tracks all eight combinations of $K$ and the sign at $T$. A bit survives whenever at least one sign at $O$ passes; both $O$ signs are reconsidered in each child of a surviving bit. If any bit survives, bisect a coordinate into two closed covering intervals and pass all surviving bits to both children. An unresolved depth or precision limit raises an error. The [complete replay](replay.txt) gives

| form | boxes | maximum depth | unresolved |
|---|---:|---:|---:|
| adjacent | 1,791 | 16 | 0 |
| split | 4,013 | 18 | 0 |
| terminals | 77,039 | 27 | 0 |

No possible witness (2) remains. This proves the theorem. See [inputs and controls](sources.md) for pinned dependencies and reproduction.

[narrow]: https://github.com/blakestone-x/math/blob/2dab8cb0261e6a15fc74626e159487f55244ea98/Erdos-132-convex-lattice/p5-two-pins-no-cut-small-span-2860/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
