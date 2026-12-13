# The six-area square: a lower bound of 2.91 without connectivity

Let $Q=(0,1)^2$ and partition $Q$ up to null sets into six measurable sets of area $a=1/6$ each. Write $L=\tfrac12\sum_i P(E_i;Q)$, counting internal interfaces once. Let $L_6$ be the infimum of $L$.

**Theorem (computer-assisted).**
$$
 2.91\ \le\ L_6\ <\ \frac{40969231951101781}{13935187500000000}\ <\ 2.94.
$$
No hypothesis on the number of connected components of a label is made. The upper bound is the [rational construction](theorem.md#6-a-rational-competitor). The gap remains open. The [connected-face topology theorem](topology.md) is separate: it does not assert connectivity of a minimizer.

This note strengthens the unconditional 2.85 bound in [the first note](theorem.md). It uses its geometric lemmas and those of [the topology note](topology.md), not an assumption that equal areas survive removal of small components. The new step is to retain **seven** connected cores rather than six whenever the small discarded-piece estimate alone would be insufficient.

## 1. A dichotomy for the discarded pieces

Use the finite-network class of [the first note, §1](theorem.md). Each label has a largest face, its core, with all other faces called satellites. Let $\delta_i$ denote the total satellite area of label $i$ and $\delta=\sum\delta_i$. Suppose $L<2.91$. In this note put
$$
 d=.04,\qquad b=.096,\qquad h=.004.
$$
All terminating decimals are exact rationals. In the notation of [the weighted corner bound](theorem.md#2-satellite-control-and-repair), set
$$
 E=\sum_F\sqrt{|F|}-6\sqrt a,\qquad
 V=\sum_{F\text{ off the walls}}\sqrt{|F|}.
$$
Keeping the unused part of the planar isoperimetric bound on every interior face gives
$$
 7.82>2L+2\ \ge\ (4c+2w)\sqrt a+wE+(2\sqrt\pi-w)V. \tag{1}
$$
The four corner discounts apply only to wall faces. In particular $E<.1933$.

Each label contributes at least $2.02\delta_i$ to $E$. Indeed for $y=\delta_i\le a/2$ its contribution is at least $\sqrt{a-y}+\sqrt y-\sqrt a$; the chord on $[0,a/2]$ has slope $2(\sqrt2-1)/\sqrt a>2.02$. For $y\ge a/2$ all pieces have area at most $a-y$, so the contribution is at least $a/\sqrt{a-y}-\sqrt a$. This convex function agrees with the previous bound at $a/2$ and has derivative $\sqrt2/\sqrt a>2.02$ there. Hence $\delta<b$.

Assume now $\delta\ge d$. Let $x$ be the area of a largest individual satellite. Concentrating the six core deficits gives
$$
 E\ \ge\ \sqrt{a-\delta}-\sqrt a+
             \sum_{F\text{ satellite}}\sqrt{|F|}, \tag{2}
$$
since the function $\sqrt a-\sqrt{a-y}$ is convex and zero at 0. If $x\le\delta/2$, the satellite sum is at least $\sqrt{2\delta}$. Together with the other term in (2) this exceeds $.1933$ at $d$ and $b$, hence on $[d,b]$ by concavity. Therefore $x>\delta/2$. Write $\eta=\delta-x$. If $\eta\ge h$, the satellite sum is at least
$$
 \sqrt{\delta-\eta}+\sqrt\eta\ \ge\
 \sqrt{\delta-h}+\sqrt h
$$
by monotonicity up to $\delta/2$. Again (2) exceeds $.1933$ at both endpoints, a contradiction. We have proved
$$
 \eta<h,\qquad .036<x\le a/2. \tag{3}
$$
The upper bound follows since the original core of that satellite's label has area at least $x$.

Already by (2), $E\ge\sqrt{a-\delta}+\sqrt\delta-\sqrt a>.1476$ on $[d,b]$, by the endpoints. Equation (1) then forces $V<\sqrt{a-h}$. The five cores of labels other than the largest satellite's label each have area at least $a-\eta$, and therefore all meet the wall. The largest satellite and its original core cannot both be off the walls, since their combined area is at least $a-\eta$. This proves the alternative:

* **Small:** $\delta\le d$, with six cores.
* **Large:** $d\le\delta<b$, with seven retained faces, at most one of them off the walls, and all other faces of total area $\eta<h$.

The overlap at $d$ is harmless. [dichotomy.py](dichotomy.py) checks the strict scalar inequalities.

## 2. Small case: uniform bounds for the repaired six chambers

Use the [six-core repair, (3)–(4)](theorem.md) with $y=\delta\in[0,d]$. It gives six connected chambers, each nominally of area $a$, with error vector in $\mathcal P_y$, at length $L'\le L-s(y)$ for $s(y)=\sqrt{\pi y}/5$. Put $p=\sqrt{\pi a}$ and $q=\sqrt{\pi(a-d)}$.

The component count in §3 of that note still applies. Here are the adjustments for this smaller error range and higher target.

1. With at least four components or a single component of cycle rank at least three, the count gives $2L'\ge7p+2q>5.82$. With three components or two including a cyclic one, a component with at least three groups must contain another component in a nonsingleton group. Its two sides have area at least $2a-d$ each. It can therefore pay at least $\sqrt{\pi(2a-d)}$ in place of one unit of $p$, by relative isoperimetry, or pay twice the new amount if off the walls. The count gives $2L'\ge5p+2q+\sqrt{\pi(2a-d)}>5.82$.
2. With two trees the bounds in the first note give $1.21+1.74$ or $2.27+\sqrt{\pi(a-y)}+s(y)$ for $L$. Both exceed $2.91$, the second by concavity and the endpoints.
3. For a single component of cycle rank two, any wall interval without a corner gains at least $(\sqrt2-1)q$ in the perimeter sum, by reflection in its one wall. Thus $2L'\ge6p+(1+\sqrt2)q>5.82$. Otherwise the four wall groups have one corner each; use the eight completed supergraphs of [the topology note, §2](topology.md).
4. The remaining cases are a six-tip tree and a five-tip graph with one interior group, exactly as in the first note.

### 2.1 Convex-body certificates

All cases in items 3–4 requiring graph tests use the same incidence enumeration and convex-body inequality (7) of the first note, with one exception: the star tree in §2.2. [small.py](small.py) checks the original polygons plus [19 additional lists](small_extra.json). For each of the 163 nonstar tree representatives, 156 one-interior representatives and eight two-interior supergraphs, the bound $B$ in (7) satisfies
$$
 B(A^0)\ge2.91,\qquad
 B(A^0+d(\mathbf e_i-\mathbf e_j))\ge2.8393.
$$
Here $A^0$ is the constant vector $a$. The least sum is attained by matching decreasing body areas against increasing group masses, by rearrangement: swapping a pair in the other order cannot increase the sum of products of the square roots. Thus only two sorted lists are needed, with numerator vectors $(25,25,25,25,25,25)$ and $(19,25,25,25,25,31)$ over 150. The zero transfer is already covered by the first list. Roots are rounded down after this matching. Since $s(d)>.0708$, concavity along every transfer direction followed by the convex hull description of $\mathcal P_y$ gives $L\ge B(A)+s(y)\ge2.91$. See the [replay](small_replay.txt).

### 2.2 The star with mass error

Use the star geometry, orientations, incidence matrix and the signed-area estimate (8) of [the topology note, §§3–5](topology.md). The following changes are implemented in [star_error.cpp](star_error.cpp).

* The target numerator is $T=\lceil 2.91 R\rceil$. Under an improvement $L'+s(y)<2.91$, use $T/R$ as an upper bound on $L'$ itself in all length-interval tests.
* A tip-to-tip path enclosing $j$ chambers now bounds area at least $j/6-d$. For zero or one corner the path bound becomes $\sqrt{(2-c)\pi(j/6-d)}$, where $c$ is the number of corners on that side. The opposite-side lower bound 1 remains unchanged. All lengths are rounded as before.
* For (9), let $r$ continue to denote the nominal residual. With chamber errors $e$ in boundary order, the edge area vector now maps under $B$ to $r+e_{0:4}$, where $e_{0:4}$ denotes the first five entries. Extend the five multipliers $p_i/H$ by a final zero and put $\sigma=\max_i p_i-\min_i p_i$. The extra scalar product is at least $-y\sigma/H$ by (4) of the first note. By concavity of $s$,
$$
 s(y)-y\sigma/H\ \ge\ -\max(0,.04\sigma/H-.0708).
$$
Hence from the integer score (10) in the topology note subtract
$$
 \left\lceil \frac{XR\max(0,400\sigma-708H)}{10000H}\right\rceil,
 \qquad X=24H^2R^2.
$$
This is a uniform lower bound on the corrected score for the entire error range. The span charge is constant on each box and preserves separate affinity.
* A second six-variable, clipped integer sweep can suggest alternative multipliers. Only directly checked ranges matter. The last multiplier is zero. The extra score numerator is below $2^{115}$ since $\sigma\le16H$, $R=2^{22}$, $H=256$. The additional suggestion matrix is a signed edge sum of at most nine weights, each below $2^{21}$, with iterates in $[0,453]$. Its sixth right-hand side is the negative sum of the first five, safely within signed 64 bits. The existing root, support and score guards are unchanged.

[Replay](star_error_replay.txt) visits 2,479,495 boxes, with 92,426 path leaves and 1,147,322 dual leaves, maximum depth 48. This finishes the small case.

## 3. Large case: seven cores and two exceptional singleton charges

Treat the largest satellite $A$ and its old core $B$ as distinct retained faces. Along with the other five cores they have nominal masses
$$
 x,\quad a-x,\quad a,\quad a,\quad a,\quad a,\quad a.
$$
Assign all remaining satellites successively across edges to already assigned faces, using seven distinct labels. Delete interfaces between equal new labels. This makes seven connected chambers of no greater length, and the total positive mass error relative to the nominal list is at most $\eta<h$, since only this much area is reassigned. The seven chambers retain all the wall intervals of their respective cores. By §1, at most one of the seven is off the walls. Here the letters $A,B$ refer to the two distinguished chambers; their nominal masses are tied to the *same* $x$ in every component.

For a graph component taken alone let $f$ be the number of groups as in §3 of the first note. Then $\sum(f-1)=6$. Every group consists of entire repaired chambers. At most one group can be off the walls, since each such group contains an off-wall chamber. Thus for $f\ge4$ the completed contact graphs are exactly covered by the tree and one-interior enumeration of §4 of that note with $f$ or $f-1$ boundary vertices, respectively. Those arguments apply without change to boundary sizes from 3 through 7. If a component does not reach the walls, all but one of its groups are interior, so it has $f=2$ here.

Flag a component with bit 1 if $A$ is a singleton group of that component, and bit 2 if $B$ is such a singleton. If a distinguished chamber is a singleton group, its whole nonempty relative boundary lies on that one component. Thus **each bit occurs in at most one component**. No other group has nominal mass less than $a$: a group containing both distinguished chambers has nominal mass at least $a$, as does any group containing an ordinary chamber. This avoids enumerating how components nest.

### 3.1 Local component costs

For $f=2$, use the square bound with a loss of $h$ in either group. For $f=3$, each group has nominal complement of mass at least $a$ (two other groups) and actual complement at least $a-h$. Hence a distinguished singleton can be charged $\sqrt{\pi(m-h)}$ for its nominal mass $m\in\{x,a-x\}$, and each ordinary group $\sqrt{\pi(a-h)}$. Divide the resulting perimeter sum by two. For $f=2$, a component cannot have both bits, and one uses the smaller nominal mass when a bit is present, or $a$ when neither is. At the endpoints $x=.036,a/2$ the three respective charges for $A,B$, ordinary, in thousandths, are bounded below by
$$
 (317,630,714),\qquad(499,499,714).
$$
These are constants for the individual relative perimeters; for $f=2$ complementary relative perimeters coincide.

For $4\le f\le7$, choose bodies for a completed graph exactly as in the first note. A component group of nominal mass $m$ has area at least $m-h$. In (7) we may therefore replace each area by $m-h$, even subtracting the full $h$ separately in every term. For fixed flags and placement of the flagged groups, the other nominal masses are at least $a$ and have a fixed sum. The function $\sum_i\sqrt{|K_i|}\sqrt{m_i-h}$ is concave on this simplex. It suffices to concentrate the surplus on one unflagged group: the vectors with all other unflagged groups at their lower bounds are precisely the simplex vertices. For $f=7$, there is one component, so both bits occur and there is no surplus.

Place the resulting masses against the bodies by the decreasing-versus-increasing rearrangement in §2.1. This is conservative even if the minimizing assignment would not respect the graph. The sorted list is the flagged masses in increasing order, then $a$ repeated, then the unflagged mass receiving the surplus. Its order is valid throughout $.036\le x\le a/2$. Each entry is affine in $x$. Subtracting $h$ leaves positive entries. In units $1/1500$, the two endpoint values of $x$ are 54 and 125, $a=250/1500$ and $h=6/1500$.

[seven.py](seven.py) checks (6) and (7) of the first note on all indicated lists. The files named `seven_fi.json` record the polygons indexed by group count $f$ and interior count $i$. The following are certified lower bounds for component length at **both** endpoints, with the same bodies used for every flag and mass arrangement in a given graph.

| Groups | Boundary-only orbits | One-interior orbits | Neither bit | $A$ only | $B$ only | Both |
|--:|--:|--:|--:|--:|--:|--:|
|4|14|4|1.770|1.440|1.590|1.380|
|5|38|30|2.300|2.010|2.150|1.930|
|6|164|156|2.780|2.500|2.630|2.450|
|7|640|922| | | |2.910|

### 3.2 Combining the components

Each of the local lower-bound expressions just used is concave in $x$ **before** integer rounding at the two endpoints. Thus each is bounded below by the linear interpolation of its two certified endpoint values. It is enough to add the constants at each common endpoint separately. With one component the last row suffices. With $k\ge2$ components enumerate nondecreasing lists $2\le f_i\le6$, $\sum_i(f_i-1)=6$, so $k\le6$. Place each bit on one component or omit it, forbidding both bits on a two-group component. This is a superset of the possible assignments; no assumption of independent realizability is used. The 191 sums at each endpoint have minima 2.947 and 2.973 respectively. See [the exact replay](seven_replay.txt), including all 1,968 graph representatives for $f\ge4$.

The repaired length is therefore at least $2.91$ in the large case as well. This contradicts a strict finite improvement in either case. Applying the [exact-area density bridge](theorem.md#5-exact-certificates) to six positive targets passes this lower bound to arbitrary measurable partitions. In particular the seven-core construction is only used in a finite-network contradiction, not to assert that seven chambers survive in a limit.

## 4. Reproduction

Run the checks in [the first note](theorem.md) and [the topology note](topology.md), then:

```sh
python3 -B dichotomy.py
python3 -B small.py > small_actual.txt && diff -u small_replay.txt small_actual.txt
python3 -B seven.py > seven_actual.txt && diff -u seven_replay.txt seven_actual.txt
g++ -O3 -std=c++17 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all star_error.cpp -o star_error
./star_error > star_error_actual.txt && diff -u star_error_replay.txt star_error_actual.txt
```

The accuracy of the numerical search used to propose convex bodies is not required for the proof. The checkers use integer and rational arithmetic. They neither search over sampled geometric competitors nor treat a failed numerical search as an exclusion.

