# Pinned distances across arbitrary translates

**Proposed proof for review · 27 December 2026.** The geometric reduction in §§1–5 is independent of the recent candidate distance theorems. Section 6 gives conditional applications. Write $U=P-P$, $L=\log(2n)$, $S(P)=\sum_{x\in P}D_x(P)$ for positive distances and
$$
 \Phi(m)=\inf_{2\le |Q|\le m}\frac{S(Q)}{|Q|(|Q|-1)}
$$
over planar sets. Identify the plane with $\mathbb C$. All implied constants in the reduction are absolute.

## 1. A reduction to the scale of the number of translates

Let $P$ have $n$ points. Suppose
$$
 |3U|\le n^{1.001}, \qquad
 P\subseteq\bigcup_{j=1}^m(s_j+B),\qquad 1\le m\le n^{0.001}.                 \tag{1}
$$
Here $3U=U+U+U$. Both $B\subseteq\mathbb C$ and the translations are arbitrary. Start with $\mathcal R_0=B\cup\{0,1,i\}$, with $i$ the imaginary unit. At each step keep the old set and include all conjugates, sums, differences, products and quotients with nonzero denominator formed from old entries. Write $\mathcal R_j$ for the resulting sets. For sufficiently large $n$ at least one of the following holds.

* Some translate of $\mathcal R_{300}$ contains at least $n/2$ points of $P$.
* We have
$$
                         S(P)\gg n^2\Phi(m+1).                               \tag{2}
$$

Only boundedly many arithmetic operations on **base elements** occur in the first conclusion. The number 300 is convenient slack. For example, if $B=F+iF$ with $F$ a real subfield, the first conclusion says that one coset contains at least half the points.

We first show that a real linear equation on equal-length displacements has few solutions in $U$ unless it comes from an isometry or restricts one displacement to a line. A separate cancellation argument controls the new pairs created by filling in neighborhoods.

## 2. A reciprocal estimate and the line case

If $A,B'$ are finite real sets with $|A+A|,|B'+B'|\le H$, then for $c\ne0$
$$
                  |\{(a,b)\in A\times B':ab=c\}|\ll H^{4/5}.                \tag{3}
$$
Indeed restrict to the $k$ solutions, retaining just their two projections. Translate their hyperbola by the $k^2$ pairs of projection elements. This gives at least $k^3$ incidences on at most $H^2$ points. Distinct translates meet in at most two points by subtraction of the equations and irreducibility. Two distinct points lie on at most two translates by the dual calculation. The incidence bound is $O((H^2 k^2)^{2/3}+H^2+k^2)$, giving (3).

For completeness, join consecutive points along each branch. At most two edges have the same endpoints, so a simple drawing retains at least half the number of incidences minus the number of curves. It has $O(k^4)$ crossings by pairwise intersection, separating tangencies and multiple crossings locally if needed. For a simple graph with $v$ vertices and $e\ge6v$ edges the crossing bound $\gg e^3/v^2$ follows by taking a minimum-crossing drawing with no crossings of adjacent edges (uncross their initial arcs), retaining vertices independently with probability $6v/e$, and using edges at most three times vertices plus crossings on the sample by planar deletion. Taking expectations gives the assertion.

If some line contains at least $n^{0.91}$ elements of $U$, then $P$ is on at most $n^{0.091}$ parallel lines. Indeed translate that portion of $U$ by one point of $P$ on each parallel line. These translates are disjoint and $|P+U|\le |2U|$ by subtraction of a fixed point. In this case we have $S(P)\gg n^2$.

To verify it, take the lines horizontal and count ordered triples $(x,y,z)$ with $|x-y|=|x-z|$. For any three line choices and horizontal coordinates $a,b,d$ respectively the equation becomes
$$
                   (b-d)(b+d-2a)=c,
$$
where $c$ is the difference of the squared vertical separations. The two factors belong to the horizontal projections of $U$ and $2U$. We have $|4U|\le (|2U|/|U|)^4 |U|\le n^{1.004}$. Indeed choose a nonempty $V\subseteq U$ minimizing $|V+U|/|V|$. Adding translates one at a time gives $|V+U+C|\le (|V+U|/|V|)|V+C|$ for every finite $C$ as in [the sparse structure note §5](../../pin-fibers/sparse-structure.md). Iterate and use $|4U|\le |V+4U|$.

For $c\ne0$, (3) gives $O(n^{1.004(4/5)})$ factor pairs. For fixed factors each choice of the pin determines both targets. Summing first over pins and then both target lines costs $O(n^{1+0.182+1.004(4/5)})=o(n^2)$. For $c=0$, given the pin and the first target, there are at most two choices for the other target line and two horizontal choices. The total is $O(n^2)$, so Cauchy–Schwarz on the positive-distance multiplicities proves the claim. Henceforth assume every line contains fewer than $n^{0.91}$ elements of $U$.

The proof of (3) applies to $z^2-w^2=c\ne0$ too. Each projection of $k$ solutions has size between $k/2$ and $k$, so the incidence lower bound is $k^3/4$. The same intersection calculation applies. In both proofs $k^{3}\ll H^{4/3}k^{4/3}+H^2+k^2$ yields exponent $4/5$.

## 3. An affine section of the equal-length cone

Let $A,C$ be nonzero real two-vectors. Consider
$$
 {\cal S}=\{(v,w)\in U^2:|v|=|w|,\quad A\cdot v+C\cdot w=c\}.
$$
Except when $|A|=|C|$ and $c=0$, we claim
$$
                            |{\cal S}|\ll n^{0.99}.                           \tag{4}
$$

Use separate orthonormal coordinates on the two copies of the plane. Write $v=(X,Z)$ and $w=(aX+b,W)$ with $a\ne0$. The equation becomes
$$
 Z^2-W^2=f(X),\qquad f(X)=(aX+b)^2-X^2.
$$
The exception is precisely $f=0$ identically, in which case the pairs are in the union of two graphs of orthogonal linear maps. Otherwise $f$ is nonconstant. Put $D=n^{1.001}$ and let $h$ be the number of occupied $X$ values, assumed positive.

For each fixed $X$, each set of occurring $Z$ and $W$ has sumset size at most $D/h$. Translate the corresponding planar fiber sumset by one displacement for every occupied first coordinate. These disjoint translates fit in the rotated $3U$. The first coordinates on the second plane are distinct because $a\ne0$. Apply the conic version of (3) in each fiber, handling at most two roots of $f$ by the line bound and $W=\pm Z$. This gives
$$
                      |{\cal S}|\ll D^{4/5}h^{1/5}+n^{0.91}.
$$
This proves (4) when $h\le n^{0.94}$, with exponent $0.9888$.

For larger $h$ view $\mathcal S$ in $(X,Z,W)$ space. We have $|\mathcal S-\mathcal S|\le D^2/h$. Indeed choose the first-plane difference in at most $|2U|$ ways. This fixes the other first-coordinate difference, and each such fiber in the second-plane $2U$ has size at most $D/h$ by the same disjoint translation argument.

For a nonzero shift two translated copies of the quadric meet in a plane section or are disjoint. Subtract their equations. If the linear part vanishes, both transverse shifts vanish and $f$ must be linear, giving a nonzero constant difference. The quadric contains no plane since in coordinates $Z-W,Z+W$ its equation is $uv=f(X)$, irreducible for nonzero $f$. The section is therefore at most a conic. Its projection onto $(X,Z)$ either lies in at most two lines, is a point, or is an irreducible conic. Each image point has at most two preimages. Lines cost $O(n^{0.91})$ by hypothesis. On an irreducible conic with infinitely many real points at most $O(\sqrt D)$ elements of the rotated $U$ can lie. Indeed every nonzero difference occurs a bounded number of times by intersecting the conic with a translate, and the difference set lies in the rotated $2U$. No such conic is translation invariant since that would put a full line on it. An isolated real point costs only a constant.

Counting ordered pairs by difference gives $|\mathcal S|^2\ll |\mathcal S|+n^{0.91}D^2/h$, with exponent at most $0.986$ on $|\mathcal S|$ in this range. This proves (4).

## 4. What a comparison says about the translations

Every displacement has a representation $v=s+z$ where $s$ is one of at most $m^2$ translation differences and $z\in B-B$. Allow all representations coming from (1). For each ordered pair of translation differences $s,t$ consider the equal-length comparisons
$$
          v=s+z,\qquad w=t+z',\qquad |v|=|w|\ne0
$$
with $v,w\in U$. We may exclude a symmetric set of $O(m^4 n^{0.99})$ displacements so that for every remaining comparison with $v,w\notin\mathcal R_{150}$ we have
$$
                    w=u v\quad\text{or}\quad w=u\bar v,
                    \qquad u\in\mathcal R_{10},\quad |u|=1.                 \tag{5}
$$

Indeed form rows $(z_1,z_2,z'_1,z'_2,1)$ using real components. Each row paired with the column $(2s_1,2s_2,-2t_1,-2t_2,|s|^2-|t|^2)$ gives $|z'|^2-|z|^2$. If the rows span dimension five then $s,t\in\mathcal R_{100}$ by Cramer's rule. To check the depth, each real component is obtained by conjugation, addition or subtraction and division by $2$ or $2i$. The entries including the right-hand side belong to $\mathcal R_{10}$. Each determinant uses products of five entries and a balanced signed sum of 120 terms. Taking quotients and recombining components is well within 100. This puts $v,w$ inside $\mathcal R_{150}$.

Otherwise a nontrivial relation among the columns gives $A\cdot v+C\cdot w=c$ for these comparisons, unless the list is empty. If one coefficient vector is zero, exclude all displacements on the forced line on the other side. In the nonexceptional case of (4) exclude both displacements in every comparison. In the remaining case the comparisons lie on two isometry graphs. On either graph represented by at least two distinct pairs, subtract two equations. The multiplier equals the quotient of two differences of elements of $B-B$, with possible conjugation of the denominator, proving (5). For a singleton exclude both displacements. Include all negatives in the exclusions and sum over $s,t$.

## 5. Layers and completion

Make one further deletion. For each $s,t$ as above consider all pairs $v=s+z,w=t+z'$ outside $\mathcal R_{150}$ such that $w=u v$ for $u\in\mathcal R_{50}$. Here we allow **different lengths**. There is at most one such multiplier for these offsets. Indeed $t-us=uz-z'\in\mathcal R_{52}$. Two distinct multipliers would give $s$ by subtraction and division, putting $v$ in $\mathcal R_{60}$. If just one displacement pair occurs, delete its two displacements and their negatives. If more than one occurs, subtraction at that multiplier gives $u\in\mathcal R_5$. This costs at most $4m^4$ more deletions. Consequently between undeleted displacements outside $\mathcal R_{150}$ any ratio in $\mathcal R_{50}$ belongs to $\mathcal R_5$.

Suppose the first alternative of §1 fails. Use as seeds all edges with both orientations undeleted and outside $\mathcal R_{299}$. From every pin at least $n/2$ displacements were outside $\mathcal R_{300}$ before deletions, and their negatives are outside $\mathcal R_{299}$. Each displacement costs at most $n$ ordered pairs and $m^4 n^{0.99}\le n^{0.994}$. We have $\gg n^2$ ordered seeds.

Classify oriented seed displacements by $w/v\in\mathcal R_{10}$. This is an equivalence relation. Inversion and a product of two such ratios are in $\mathcal R_{11}$, hence in $\mathcal R_5$ by the preceding paragraph. Negatives belong to the same class. Use the classes as undirected layers in [weighted completion §1](weighted.md). From a given point in a layer there is at most one neighbor in each translate $s_j+B$. Indeed if $w=u v$ are two distinct displacements to that translate, $w-v\in B-B$, so $v=(w-v)/(u-1)$ has depth below 20, impossible. Thus each completed set has size at most $m+1$.

Any displacement $d$ in a completed set can be written $d=bv$ for a seed $v$ of its layer and $b\ne0$ of depth at most 12. For a new pair one can take $b=w/v-1$ where $v,w$ are the two arms. Consequently $d$ lies outside $\mathcal R_{150}$. If two completed displacements have a ratio in $\mathcal R_{20}$, their seed ratio is in $\mathcal R_{23}$ and hence in $\mathcal R_5$. They come from the same layer. In particular even a deleted displacement can be generated in at most one layer.

Now fix a pin and a positive radius. Choose any undeleted completed displacement $d_0$ there if one exists. By (5) all undeleted completed displacements are multiples of $d_0$ or $\bar d_0$ with multipliers in $\mathcal R_{10}$. Within each of these two lists all ratios have depth at most 11. Thus there are at most two layers at that pin and radius. The deleted displacements cost at most $O(n^{1.994})$ ordered incidences by uniqueness of layer.

By [the weighted lemma](weighted.md),
$$
                     4 S(P)+O(n^{1.994})\gg n^2\Phi(m+1).
$$
Even the trivial $\Phi(m+1)\ge1/m$ absorbs this error by (1). This proves (2). The use of both orientations in (5) only costs a factor two, with no need to merge a layer with its conjugate.

## 6. A quantitative application with unboundedly many arbitrary translations

Assume [the finite-degree result and its inputs](finite-degree.md), including the specified estimates from [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and the candidate pinned estimate of [Zou v1](https://www.proofforum.org/abs/PF:2026.000053) with exponent $C_{\rm p}$. Those inputs have not been certified here. Put $\kappa=1+\log(|P-P|/n)$.

Let $B$ be the set of integer combinations of $r_0$ arbitrary complex generators with all coefficient magnitudes $\le n^{C_0}$, for fixed $r_0,C_0$. Suppose $P$ is covered by $m\le \exp(L^\eta)$ translates of $B$, with $\eta=1/(4+4C_{\rm p})$. Then for an absolute exponent $C$ we propose
$$
                      S(P)\gg_{r_0,C_0}\frac{n^2}{\sqrt L\,\kappa^C}.       \tag{6}
$$
In particular the constant need not depend on the translations or their number. There is no density requirement in the coefficient box. At any fixed power of $\log n$ translates the second alternative in §1 alone gives a bound stronger than the sharp scale if $|3U|\le n^{1.001}$. To see an example with no arithmetic conclusion needed, take $m$ equal-sized translated copies of a square integer grid, the translation differences all outside $\mathbb Q(i)$ for distinct copies, and $3\le m\le\exp(L^\eta)$. The ratio $|3U|/n$ is $O(m^5)$ by expanding the sums. No coset of $\mathbb Q(i)$ has half the points. Thus (2) and just Zou give $S(P)\gg n^2/(\log(2m))^{C_{\rm p}}$.

For (6), if $\kappa>L^\chi$ use Zou directly with $C\ge C_{\rm p}/\chi$, taking $\chi$ as in [finite degree §2](finite-degree.md). Otherwise Plünnecke–Ruzsa gives $|3U|\le n\exp(O(\kappa))$, sufficient for (1). The alternative (2) suffices by the choice of $\eta$. In the remaining case translate the large subset into $\mathcal R_{300}$. Each point is now a pair of real rational functions of the $2r_0$ generator coordinates with degrees bounded absolutely and integer coefficients of polynomial size. This follows by induction on depth using the real formula for complex division. The denominators in the chosen representations do not vanish.

Use the [fixed-dimension sign sampling lemma](../../pinned-604-additive-sets/specialization.md) on the generator coordinates, retaining nonzero denominators, distance comparisons and coincidences between differences. Clear by squares of all denominators involved in **each test separately**. Thus the input degrees stay bounded. The sampled points belong to one bounded-degree field, have polynomially bounded conjugates and each can be cleared to an algebraic integer by an individual positive integer of polynomial size. Indeed after substituting the sample generators, clear their common denominator to the fixed degree in each expression. The norm of the resulting integral denominator is a nonzero integer of polynomial size, controls its inverse at every embedding and clears the quotient. The log doubling of the sampled subset is at most $\kappa+\log 2$.

We give the required individual-denominator extension of [finite degree](finite-degree.md). Work in its part 1 allowing these individual integers. Here and below polynomial sizes refer to the current size after any fixed-fraction restrictions. Field descent in its §2 preserves the condition. Each step uses sums, quotients and products of boundedly many elements of polynomial height in bounded degree, including $\beta_1\in2(P-P)$. One may normalize by $\beta_1$ directly. In a smaller field an integer clearing a point in the larger field still clears it there. For the field discriminant one can use the individually cleared points as generators. Thus the same log discriminant bound holds.

At the current step use the progression and offset set $A$ of that proof. **Only now** take a common multiple $M$ by multiplying the clearing integers for $A$ and for the progression generators. Each generator individually has polynomial height since it belongs to $2(P-P)$. This gives
$$
              \log M\le \exp(O(L^\rho))\,O(L)
                      \le \exp(L^{2\rho})
$$
for $\rho$ of that proof. Scale the whole set, progression and offsets by $M$. The scale is positive, so all comparisons and generation tests are unchanged. Enlarge $S_0$ by the primes of $M$ and take the integral log height allowance $H_*=\exp(2L^{2\rho})$.

The scale changes needed in §§3–5 there are as follows.

* The size of $S_0$ is $\le H_*^3$. The list and order exclusions in Price §25.1 and the aggregate estimates of §24 remain valid. The cost $\log(2+dH_*)=O(L^{2\rho})$ even multiplied by $O_d((\log L)^5)$ is $o(P_*^{0.005})$ at the smaller scale $P_*\ge L^{0.02 a\sigma}$ there. The repeated-hit count for a fixed tuple may now have $O_{d}(H_*)$ candidates, absorbed by $\exp(-P_*^{0.1})$.
* Off $S_0$ the sum of log norms of positive orders on an **actual** displacement is still $O_{d_0,C_0,r_0}(L)$. Before scaling it could be cleared by the product of its two endpoint denominators, with polynomially bounded norm after clearing. Scaling by $M$ adds nothing off $S_0$. This gives exactly the bound needed for selecting the smallest hit primes in (4) there, and the nonzero hit count used when bounding Bonferroni polynomials. These bounds would not follow from $H_*$ alone.
* The unit-bin and fixed-ideal log counts with the increased allowance are $O_d(1+L^{2\rho})$. The log discriminant stays $O_{d_0,C_0,r_0}(L)$ since the field is unchanged. The displacement deletions, lifting, and iteration after reaching the box use their original bounds. All order and ratio arguments use a single scaling on this step, so comparisons of different displacements require no extra denominator labels.

This proves the extension with the original absolute exponent after enlarging constants. Applying it to the sampled subset proves (6). The dependence on the fixed number of underlying generators has not been eliminated by this argument.
