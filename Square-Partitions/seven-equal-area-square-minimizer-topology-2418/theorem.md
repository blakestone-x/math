# Seven equal areas in the square: the topology of every minimizer

This argument is conditional on the exact [seven-area bounds and constructions, 2406](../seven-equal-area-square-bounds-and-connected-topology-2406/theorem.md) pinned by [2406.sha256](2406.sha256). The numerical geometry is credited to [Cox and Flikkema, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf). Their rounded value is not a proof input.

Let $Q=(0,1)^2$, $a=1/7$, and let
$$
 L(P)=\tfrac12\sum_{i=1}^7 P(E_i;Q)
$$
for a measurable labeled partition $P=(E_1,\ldots,E_7)$ of $Q$ up to null sets. Thus interior interfaces count once, the wall not at all. Let $L_7$ be the infimum at the seven equal areas.

**Theorem (computer-assisted, given 2406).** There exists a minimizer, and every minimizer has, up to null sets, relabeling and square symmetries, the following form:

* There is one interior chamber with a cycle of six edges. Each cycle vertex has one unbranched arm to an open wall.
* Two opposite sides have two tips each and the other two sides have one each. Thus there are four corner chambers and two single-wall chambers called caps.
* All chambers are connected. Interfaces are circular arcs or segments with pressure differences as their signed curvatures. They meet three at a time at $120^\circ$ and meet walls perpendicularly.

In particular
$$
 3.2735\le L_7 < 3.280726464272935999978910.
$$
The lower endpoint uses the finite connected-chamber bound of 2406, the upper endpoint its [separate construction](../seven-equal-area-square-bounds-and-connected-topology-2406/construction.md). This does **not** prove symmetry of the minimizing geometry, uniqueness, or that the constructed equilibrium is the optimum. No claim about another chamber count is required.

## 1. A penalty and a finite-network gate

Use the exact constants
$$
 e(P)=\tfrac12\sum_i\big||E_i|-a\big|,\quad
 \Phi(P)=L(P)+9e(P),\quad T=3.2808,\quad
 \gamma=1/700<\tau=.00175<E=.002 .
$$
Changing labels on area $v$ changes $e$ by at most $v$.

In a finite network we use the conventions of 2406, §1: each complementary face has one label, different across an edge. Interior vertices are trivalent apart from bends, tips are distinct on open sides with no other wall contacts, and isolated simple closed curves are allowed. No angles are imposed. Choose a largest face of each label as core. Call the other faces satellites, and let $z$ be their total area.

**Finite-network gate.** Suppose $e\le E$ and $\Phi<T$. Then
$$
 z+e<\gamma. \tag{1}
$$
One can absorb the satellites into the cores, obtaining the stated hexagonal wheel and saving at least $\sqrt{\pi z}/4$ in length. The new error is at most $z+e$; it need not be zero.

The [large-satellite exclusion](large.md) proves $z<.045$ by retaining one additional face if necessary. The [small-satellite calculation](small.md) proves (1) and the wheel conclusion on $0\le z\le.045$. The two ranges overlap at the endpoint. Both arguments are for arbitrary finite networks, not merely equilibria or minimizers. The area-error allowance $E$ exceeds the constraint radius $\tau$, which in turn strictly exceeds the forced gate $\gamma$.

The penalty strategy is related to the [earlier square topology method](https://github.com/blakestone-x/math/blob/4eb97baccadbb4d91db3b3bbb2795bdbd6adb96e/Square-Partitions/six-equal-area-square-minimizer-topology-2383/penalty.md); the estimates here are for seven labels, including a different pressure load, a coupled two-component bound and the eight-face exclusion. We do not use a stability estimate or an inverse calculation.

## 2. From finite networks to the constrained minimizer

Minimize $\Phi$ subject to $e\le\tau$. There is a minimizer by $BV$ compactness and lower semicontinuity of the seven relative perimeters. The seven indicators converge jointly along a bounded-energy minimizing subsequence in $L^1$, preserve the partition constraint, and give convergence of the areas. By the admissible construction the minimum is below $T$.

For any finite-perimeter partition with $e\le\tau$ and $\Phi<T$, the polyhedral approximation and local resolution in 2406, §5 produce finite networks with lengths and areas tending to those of the partition. Eventually $e<E$ and $\Phi<T$ for the networks. Their errors are below $\gamma$ by (1), so the original partition has $e\le\gamma<\tau$. Only convergence, not exact preservation, of the areas is used. In particular a minimizer of the penalized problem is strictly interior to its constraint.

### Regularity up to the square boundary

For such a penalized minimizer reflect all labels evenly into the other eight tiles of $A=(-1,2)^2$. Regard six labels as the bounded chambers and the seventh as the exterior of a planar cluster, using only that exterior outside $A$. This produces a finite-perimeter cluster: the square has Lipschitz boundary, and matching traces on the internal mirror lines give no additional perimeter. Take $r_0>0$ with $\pi r_0^2<\tau-e$.

The reflected cluster is a perimeter $(9,r_0)$-minimizer in $A$. Indeed consider a competing cluster differing compactly in a ball $B\Subset A$ of radius below $r_0$. Transport its restriction on each tile separately back to $Q$. The area whose labels change in any tile is at most $|B|<\tau-e$, so this transported partition is admissible for the penalized problem. The old relative perimeter there is at most the new one plus nine times the relabeled area. Summing over tiles, the old perimeter on the mirrors is zero and the competitor's mirror charges are nonnegative. Cancel the parts away from the change to obtain
$$
 P(\mathcal E;B)\le P(\mathcal F;B)
           +\frac92\sum_{i=1}^7|\mathcal E_i\triangle\mathcal F_i|.
$$
The sum includes the exterior. Apply [Cicalese, Leonardi and Maggi, (1.12), (1.15), Definition 5.1 and Theorem 5.2](https://arxiv.org/pdf/1409.6652). The regular representatives have locally finite $C^{1,1}$ arcs and only triple points with three $120^\circ$ sectors.

A triple point cannot lie on a mirror: the three sectors have pairwise distinct labels, and a reflection preserving the tangent triod exchanges two of them, whereas the extension preserves each label. At a regular point on a mirror the tangent line is reflection-invariant and cannot coincide with the mirror, which would exchange the two labels. Thus it is perpendicular. At a corner the two mirror conditions are incompatible. There are only finitely many crossings on the closed square by local finiteness and transversality: an accumulation would give a singular or nontransverse point on the mirror. Hence restriction to $Q$ gives precisely a finite network of the required kind, up to null sets.

Apply (1) again, this time to the actual regular representative. If $z>0$, the repaired partition remains admissible since its error is at most $e+z<\gamma$. Its objective minus the old one is at most
$$
 9z-\sqrt{\pi z}/4<0
$$
because $16\cdot9^2\gamma<\pi$. This contradicts minimality. Thus $z=0$ and the network is the wheel itself.

## 3. Exactness of the nonsmooth penalty

For a smooth field compactly supported inside $Q$, let $b$ be the vector of area derivatives along its flow and $\ell$ the length derivative. These are linear functions of the field. Every vector $b$ of sum zero occurs: on a regular open subarc a field localized there transfers first-order area only between that pair, and the adjacency graph is connected. When $b=0$ the penalty changes by $o(|s|)$ in flow time $s$; both time signs are allowed since the tube constraint is strict. Hence $\ell=0$. It follows that
$$
 \ell=\sum_i p_i b_i
$$
for pressures $p_i$ defined up to a common additive constant. With chamber $i$ on the left, the signed curvature of an arc shared with $j$ is $p_i-p_j$. Indeed the first variation on a subarc integrates signed curvature times outward normal speed for length, and outward speed for area. Testing on arbitrary subarcs gives the curvature identity almost everywhere. Constant signed curvature on a $C^{1,1}$ arc makes it a segment or a circular arc.

If $e>0$, take an excess label $i$ and deficit label $j$, and choose $b=\mathbf e_i-\mathbf e_j$. The derivative of $e$ in this variation is one: the two nonzero entries are at strict errors, and the entries of $b$ at all exact masses vanish, contributing only $o(|s|)$. Thus minimality would give $p_i-p_j=-9$. We shall show that the pressure span is strictly less than nine.

Let $\ell_{ij}$ be the common length, zero if there is no interface. The total turning of each positively oriented chamber boundary gives
$$
 \sum_j\ell_{ij}(p_i-p_j)=q_i,\qquad
 q_{\rm center}=0,\quad q_{\rm each\ cap}=\pi/3,\quad
 q_{\rm each\ corner}=-\pi/6.
 \tag{2}
$$
These are Jordan boundaries by the wheel incidence. The center has six triple turns of $\pi/3$ each. Each exterior chamber has two triple turns and two right-angle tip turns, with a further right-angle turn for a corner. Wall segments have zero curvature.

Order the pressures decreasingly. For the first $k$ chambers, summing (2) gives a flux at least their relative cut perimeter times the successive pressure drop. A maximum-pressure chamber must be a cap: a corner has negative load, and a maximizing center of load zero would force all six of its neighbors to have the same pressure as the center, inconsistent with (2). The first cut has perimeter at least $\sqrt2\,r_1$ by reflecting a cap in its sole wall, with
$$
 r_1=\sqrt{\pi(a-E)},\qquad r_2=\sqrt{\pi(2a-E)} .
$$
For the remaining five cuts the square relative perimeter bound in 2406 gives $r_2,1,1,r_2,r_1$ respectively. Indeed each subset of $k$ labels has area at least $ka-E$, and the same applies to its complement; $\pi(2a-E)<1<\pi(3a-E)$. The flux for each rank is bounded above by the sum of the $k$ largest **loads**, irrespective of how pressures are ordered. Therefore
$$
 \max_i p_i-\min_i p_i\le
 \frac{\pi/3}{\sqrt2\,r_1}+
 \frac{2\pi/3}{r_2}+
 \frac{2\pi}3+\frac\pi2+
 \frac{\pi/3}{r_2}+\frac{\pi/6}{r_1}
 <8.894<9.
$$
Pressure ties cause no problem since their drop is zero. This contradicts the consequence of $e>0$; thus every penalized minimizer has all seven exact areas. All exact-area competitors are in the tube with zero penalty, so the original and penalized minima coincide. In particular **every** exact-area minimizer minimizes the penalized problem too. This proves the theorem using the two finite gates.

## 4. Reproduction and dependencies

The imported 2406 assertions are: the pressure-balanced admissible construction and its upper bound from the construction note; the finite-network conventions, support inequality and component bound (1)–(3) in §1; the group, tip, cycle-rank, singleton and relative-perimeter facts in §2, including the error hull (6); the exhaustive disk completion, enumeration, wall-word equivalences, integer polygon test and no-fork implication in §3; the geometric clipping, opposite-wall slicing, nested-corner filling and deletion arguments in §4, recalculated for the constants used here; the generic finite approximation in §5; and the connected-network floor $3.2735$ for the final numerical corollary. The earlier unrestricted $3.18$ bound is not needed. The imported scripts supply interval arithmetic and constants, hulls, graph and orbit lists, and the original per-orbit polygons; all changed bounds on those polygons are rechecked.

Check the [2406 manifest](2406.sha256) in the dependency directory and run its three checks first. All data are text and the proof computations use only the Python standard library. From this directory in Bash:

```bash
set -e -o pipefail
manifest="$PWD/2406.sha256"
name=seven-equal-area-square-bounds-and-connected-topology-2406
base="../$name"
if ! test -d "$base"; then base="../../freeze_2406/$name"; fi
(cd "$base"; sha256sum -c "$manifest"; for f in upper scalars check; do python3 -B "$f.py" | diff -u "$f.txt" -; done)
for f in guards eight small; do python3 -B "$f.py" | diff -u "$f.txt" -; done
```

The [scalar guards](guards.py) include the pressure, wall and discarded-area inequalities. The [large](eight.py) and [small](small.py) checks verify rational polygon inequalities independently of the numerical search that suggested the polygons. No approximate optimization status, unknown minimizer regularity or sampled continuum comparison is a proof input.

