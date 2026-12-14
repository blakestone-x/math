# An occupied jump and a retained six-vertex component at order 21 (2903)

Normalize the two largest realized distances to $D>1$ and one. A positive length on 21 distinct planar sites is **rare** if at most 21 unordered pairs realize it. Use the original occupied jump (a paired component gap containing a unit pair of diameter-isolates) and retention (omit only true leaves strictly intermediate in original diameter fans) of [2897][lists].

**Theorem.** Suppose exactly two original diameter components contain edges, exactly one jump is occupied and some retained component has at least six vertices. Then two distinct distances are rare.

The only extra retained order beyond [2897][lists] is six. No span or pin restriction is imposed. The remaining retained-five case and the no-cut branch are not claimed. All contacts and labels below are original ones.

## 1. Original populations

Suppose there is a failure. By [2897, theorem and §§2–3][lists] the only row to consider has exactly the bare diameter path $P_0,\ldots,P_5$ plus a disjoint diameter $P_6P_7$ among the actives. It has no suppressed leaves and $i=2$ or 3 pins (isolates with no unit partner). The other $B=13-i$ isolates are supported, including all cut endpoints. We have $16/15<D<1.090$, $m<.103$ for the minimum $m$, a common selected span $x$, and exactly ten actual distances. A selected pivot has an inward isolate at distance $m$ unit from the two actual diameter mates, and
$$
           m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
$$
The number $s$ of selected pivots is at least $i$ by [2897, (5)][lists]. We treat the different pin counts by separate blockers.

## 2. Two pins: unbroken boundary transitions

Let $h$ count minimum pairs of an active and a supported isolate, $f$ the number of nonminimum sides of the supported polygon. The mixed pairs form a matching with each isolate's unit partners among the diameter mates of its matched active and no isolate unit partner. Formula (7) of [2897][lists] counts pin contacts (including pin–active) separately and gives
$$
                 22\le h+11-f+6,\qquad 5+f\le h\le8.
$$
Here no active minimum is possible, because there are no true leaf siblings. The supported polygon contains both ends $U,V$ of a true cut, so its perimeter is at least two; $f=0$ is impossible.

If $f=1$ its minimum sides give one path on all 11 supports. At most two actives are unmatched, so of the four disjoint diameters $P_0P_1,P_2P_3,P_4P_5,P_6P_7$ at least two have both endpoints matched. Each corresponding pair on the supported path spans at least nine steps, since its separation is at least $D-2m>8m$. The cut endpoints span at least ten steps since $1>9m$. The three pairs are disjoint. Their index gaps sum to at most $3(11-3)=24$ by taking the three largest indices minus the three smallest, contradicting $28\le24$.

If $f=2$ or $3$, all eight actives are matched except possibly one, and in case of one unmatched active $f=2$. Use **all** diameter edges induced by the matched actives; ignore any isolated vertices of this induced graph. Let $k$ be the remaining vertex count, $z$ the number of remaining path components. The ordered diameter cells change both ends at the $z-1$ internal component boundaries and at the two transitions to the chosen cut in its half-period, and just one end within each component. Indeed a contiguous incident interval at each active and crossing of every disjoint pair give the coordinatewise order; no component can be split by a two-end advance. The exchanged lengths at a two-end internal transition are at most one because this is the full induced list, as in [2897, §1][lists]. These components are only for the boundary inequality, not a new hypothesis on the original diameter graph.

Within each remaining path with $v$ vertices there are $\lfloor(v-2)/2\rfloor$ disjoint pairs of adjacent turns, each from a three-edge path. For each pair one mate span is at least $\sqrt{D(D-1)}$ by Ptolemy. Let $p_*$ be the sum of these floors. By [2897, (1), (6)][lists] with $l=0$, the two cut weights are at least three, the $z-1$ internal disjoint weights at least four, and the $p_*$ chosen shared-end weights at least two each. Drop the largest $f$ of these lower weights (conservative since a sum of the smallest weights is coordinatewise nondecreasing). The remainder must be at most $11-k-2$.

| Unmatched active | $(k,z,p_*)$ | maximum $f$ | remainder at least | available |
|---|---|---|---|---|
| none | $(8,2,2)$ | 3 | 4 | 1 |
| $P_0,P_5$ (either) | $(7,2,1)$ | 2 | 5 | 2 |
| $P_1,P_4$ (either) | $(6,2,1)$ | 2 | 5 | 3 |
| $P_2,P_3$ (either) | $(7,3,0)$ | 2 | 6 | 2 |
| $P_6,P_7$ (either) | $(6,1,2)$ | 2 | 4 | 3 |

All rows contradict the boundary inequality.

## 3. Three pins: a saturated-turn obstruction

Let $L$ count missing actual internal switch marks among the three pairs $P_jP_{j+3}$ for $j=0,1,2$. The unit ledger [2897, (2)][lists] gives $L\le s-3$ since the one vacant jump contributes at most one net unit. Thus $s=3$ or 4. If $s=3$, all three switches are unit, so the four full turns repeat two apart by the strictly increasing adjacent-angle equation of [2897, §5][lists]. Three of the four are selected with the common span $x$, meeting both parities; hence all four turns agree. If $s=4$ they already agree and at least two switches are unit. There are no hidden spokes. These arguments require no full four-seam classification.

Write $\alpha$ for the common turn and $c=\cos\alpha>1/2$. The path vectors $P_{j+1}-P_j$ have length $D$ and a common signed step $\pi+\alpha$ modulo $2\pi$, after reflection if necessary, by the positive alternating diameter order. Hence the six sites lie on a circle of radius $R=D/\sqrt{2(1+c)}$ with that step: start with a radius vector whose rotated difference equals the first path vector, and the successive differences then agree. The three-step chord is $D(2c-1)$ by the triple-angle formula. At least one such chord is unit, giving
$$
                  c=(D+1)/(2D),\qquad x^2=D(D-1).
$$
The ray to a selected inward isolate bisects the extreme mate rays by the angle bound of [2897, §1][lists] with equality in both unit tests. It therefore points toward the center, so the isolate has radius $\lambda R$ on the same ray from the center with $\lambda=1-m/R\in(0,1)$. In particular all such isolates are distinct.

In squared distances let $A_j$ be the outer chord at path index gap $j$, $B_j$ the inward–inward chord, $C_j$ the outer–inward chord. The required values are
$$
 \begin{array}{lll}
 A_1=D^2,& A_2=x^2,& A_3=1,\\
 A_4=4c^2 A_2,& A_5=A_1(4c^2-2c-1)^2,&\\
 B_j=\lambda^2 A_j\quad(j=1,2),&
 C_j=m^2+\lambda A_j\quad(j=0,2,3,4),& A_0=0.
 \end{array}
$$
These follow by doubling the two-step chord angle, using the five-step sine multiple, and expanding the two radii. Every listed nonzero entry occurs: any three indices from $1,2,3,4$ realize both gaps one and two. They include at least one of $1,4$, giving gap four to the opposite outer endpoint; each chosen index has outer vertices at gaps two and three and its own gap zero.

Throughout $16/15\le D\le109/100$ the strict order is
$$
 C_0<B_2<C_2<A_2<C_4<A_4<A_5<B_1<C_3<A_3<A_1 .
$$
For reproducibility, partition this closed range into 128 equal closed intervals $[d,e]$. Enclose $c$ decreasing and $x^2=D(D-1)$ increasing by endpoint values. For $R$ use the smaller numerator and larger denominator for the lower bound and reverse for the upper. For $m$ use $d$ and the upper $x^2$ in the first root and the lower $x^2$ in the subtracted root for the lower bound, reversing all for the upper. This loses correlation safely. Then divide positive bounds to enclose $\lambda$ and evaluate the displayed positive products and sums, observing $4c^2-2c-1$ is positive and increasing here. In [verify.py](verify.py) every radical is enclosed by the two consecutive multiples of $10^{-10}$ given by the integer square root from below and one further unit; all other operations are exact rational ones. Each lower bound exceeds the preceding upper bound, with minimum gap greater than $.004$. Thus eleven distinct distances are required. This contradicts ten, finishing the proof.

Reproduce the finite inequalities and the nine possible induced-path patterns with standard Python 3.9 or newer, assertions enabled: `python3 -IB verify.py | diff -u replay.txt -`. No unlisted point positions are presumed and no rank is padded.

[lists]: https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/theorem.md
