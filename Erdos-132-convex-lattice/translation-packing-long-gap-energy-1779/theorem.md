# Translation packing and long-gap energy

Let $P=(p_1,\ldots,p_m)$ be an ordered list of $m\ge1$ distinct points of the plane. Suppose $n\ge m$ and the number of distances, **including zero**, is at most $n$. Write $R(i,j)$ for the rank of $|p_i-p_j|$ in increasing order of the distinct distances. Use an integer $1\le g\le m$. An ordered pair is long if its index gap is at least $g$, and short if its gap is positive and less than $g$.

Assume the following two properties.

1. If $i<j<k$ and $j-i,k-j\ge g$, then
   $$
   R(i,k)\ge\max(R(i,j),R(j,k)).
   $$
2. If long pairs $(i,k),(j,l)$ have $p_k-p_i=p_l-p_j$, then **at least one** of $|i-j|,|k-l|$ is less than $g$.

For $v\ne0$ write $r(v)$ for the number of ordered pairs with displacement $v$ (end minus start), and $r_s(v),r_\ell(v)$ for the short and long counts. Put
$$
E_s=\sum_{v\ne0} r_s(v)^2,\qquad E_\ell=\sum_{v\ne0}r_\ell(v)^2.
$$

**Theorem.** With absolute implied constants,
$$
E_s+E_\ell\ll m^2+m^{5/4}g^{11/8}n^{1/2}
\tag{1}
$$
and, uniformly in nonzero $v$,
$$
r(v)\ll (gn^2)^{1/3}+m^{-1/4}n^{5/6}g^{19/24}.
\tag{2}
$$

In particular when $m=n^{1+o(1)}$ and $g\le n^{a+o(1)}$, $0\le a<10/19$, we have
$$
\max_{v\ne0} r(v)\le n^{\max((a+2)/3,\,7/12+19a/24)+o(1)}=o(m).
$$
The upper power at $a=1/2$ is $47/48$. This is a displacement estimate, not by itself a rare-distance lower bound.

**Method.** The earlier [1751 displacement estimate](../all-nonzero-displacements-from-long-gaps-1751/theorem.md) used a uniform upper bound for long multiplicities. We assume the rectangle property (assumption 2), available from the same supporting-line proof, and count the energy instead. The new packing is in the plane of **translation vectors**, not the plane of sites. Its coordinates depend on a base site, a test and a cut in that base site's local rank range.

## 1. Long pairs and swapping sides

For each $v\ne0$ one has $r_\ell(v)\le4g$. Fix one long pair with that vector, if any. Every other such pair has start within fewer than $g$ places of its start or end within fewer than $g$ places of its end. Each start or end specifies the pair.

A contribution to $E_\ell$ from identical pairs costs at most $m^2$ in total. For two different long pairs as in assumption 2 we have
$$
p_j-p_i=p_l-p_k\ne0.
$$
At least one of these two new ordered pairs is short; the other need not be. The pair of new pairs determines the old one, so
$$
E_\ell\le m^2+2\sum_{v\ne0}r_s(v)r(v)
 \le m^2+2E_s+O(mg^2),
\tag{3}
$$
using $\sum r_s(v)\le2mg$ and $r_\ell(v)\le4g$.

We may assume $m\ge8g$. Otherwise (2) follows from $m\le2(gn^2)^{1/3}$, while the trivial $E_s+E_\ell\le m^3$ suffices for (1), since $g>m/8$ and $n\ge m$.

## 2. Packing the translations

For every base index $i$, let
$$
J_i=\{j:|j-i|<g\},
$$
including $i$ itself. Use tests $k$ with $|k-i|\ge2g$. A column $(i,k,h)$ is present for each integer rank cut
$$
\min_{j\in J_i} R(j,k)\ \le h<\ \max_{j\in J_i}R(j,k).
$$
The total number $C$ of columns is at most $6gmn$. Indeed for fixed $k$, split bases by side of $k$ and by residue modulo $3g$. Within one class read bases outward from $k$. All indices in one neighborhood are at least $g$ positions from $k$, and the next neighborhood is at least $g$ positions farther along the order than the far end of this one. By assumption 1, consecutive rank intervals can overlap at most at a common endpoint, so there are at most $n$ cuts in that class. This proves the bound, including truncated neighborhoods.

At each such column assign a bit to **every** translation $v$ under consideration, according as $p_i+v$ belongs to the disk about $p_k$ with radius strictly between the distances of ranks $h$ and $h+1$. In the translation plane this is a disk about $p_k-p_i$. For any finite translation family the intermediate radii can and will be chosen to avoid all its boundary ties.

Consequently for $0<\xi\le1$ any finite family splits into $O(\xi^{-2})$ classes of Hamming diameter at most $2\xi C$. The empty-column case uses one class. For completeness here is the elementary disk-packing argument of [1703, Lemma 4](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf), using the trace method of Haussler and Chazelle as presented by [Mustafa, pp. 1–3](https://lipn.univ-paris13.fr/~mustafa/Research/Papers/shallowpackinglemma.pdf).

* Choose a maximal subfamily of words at pairwise Hamming distance greater than $\xi C$ and assign each word to a representative within $\xi C$. Write $b$ for the number of representatives. On any $t\ge1$ coordinates, including repeated samples, there are at most $t(t-1)+2$ traces by counting regions of a circle arrangement. Indeed after the first circle each new noncoincident circle adds at most twice the previous number of circles to the region count. Hence no four bits realize all patterns.
* For a binary trace family of VC dimension at most $d$ the number of unordered pairs differing on exactly one bit is at most $d$ times its size. Split on the last coordinate. Pairs within the slices are bounded by the corresponding counts in the union and intersection of the projected slices together; pairs across the slices number the size of the intersection. The projected union has dimension at most $d$, and a nonempty intersection has dimension at most $d-1$. Induction on word length, with the dimension-zero and empty cases immediate, proves the count. With positive integer weights, give each pair the lesser of the two weights. Summing over integer thresholds bounds the weighted count by $d$ times the total weight.
* Sample $t=\lceil 12/\xi\rceil$ columns independently and uniformly, with replacement. Weight each trace by the number of representatives inducing it, for total weight $b$ and pair bound $3b$. At a sampled position, condition on all others. If a projected class of size $u$ splits into $a,u-a$, it contributes weight at least $a(u-a)/u$ at this position. Its expectation is at least $\xi(u-1)/2$ by counting separated unordered pairs. There are at most $t^2+2$ projected classes, and each trace pair at distance one contributes at its unique differing position. Thus $3b\ge(t\xi/2)(b-t^2-2)$, implying $b\ll\xi^{-2}$.

## 3. Two close words cannot have many common bases

Define
$$
X_v=\{i:p_i+v=p_j\ \text{for some }j\in J_i\},\qquad v\ne0.
$$
Thus $|X_v|=r_s(v)$. Suppose different vectors $v,w$ are in one class of §2 and put $t=|X_v\cap X_w|$. We claim
$$
t\ll gn\left(\frac1m+\sqrt{\frac{\xi}{m}}\right).
\tag{4}
$$
Assume $t>0$. For each common base $i$ use all tests $k$ with $|i-k|\ge2g$, of which there are at least $m/2$. At such a base both translates are actual sites in $J_i$, so their rank difference in absolute value at $k$ equals the number of disagreements on the corresponding columns. The total of these differences is at most $2\xi C\le12\xi gmn$. At least $tm/4$ incidences therefore have difference at most
$$
W=48\xi gn/t .
$$

For one such incidence write $y=p_i+v-p_k$. The two ranks specify $|y|^2$ and $|y+w-v|^2$. Since $w\ne v$, subtracting determines one linear projection of $y$; there are at most two possible vectors $y$. For either vector the ordered pair from $p_k$ to $p_i+v$ is long by the test rule, so has at most $4g$ realizations. Each realization fixes $k$ and $i$. There are at most $n(2W+1)$ ordered rank pairs in the window. Thus
$$
tm/4\le 8gn(2W+1).
$$
Substituting $W$ and solving the quadratic upper bound gives (4), also when $W<1$.

## 4. Short energy via a level estimate

Take $R\ge C_0\sqrt{gn}$ for a sufficiently large absolute constant $C_0$, and let the finite translation family consist of the $v\ne0$ with $R\le r_s(v)<2R$. In §2 use
$$
\xi=\min\big(1,\ c_0 R^4/(m g^2 n^2)\big)
$$
for a sufficiently small absolute $c_0>0$. Then (4) is at most $R^2/(2m)$, by choosing $C_0$ large for the first term and $c_0$ small for the second.

In one packing class of $b$ vectors let $I$ count the total memberships in their $X_v$. Cauchy–Schwarz on the $m$ bases gives
$$
I^2/m\le I+b^2R^2/(2m)\le I+I^2/(2m),
$$
since $bR\le I$. Hence $I\le2m$. The class costs at most $2R I$ in short energy. Summing over the classes proves
$$
\sum_{R\le r_s(v)<2R} r_s(v)^2
 \ll mR+m^3g^4 n^4/R^7.
\tag{5}
$$

Set $R_0=C_0 m^{1/4}g^{3/8}n^{1/2}$, which is at least $C_0\sqrt{gn}$ since $g\le m$. The short energy below $R_0$ is at most $2mgR_0$. Sum (5) at $R=2^jR_0$ for $j\ge0$, $R\le m$, omitting the sum if $R_0>m$. The two geometric sums give
$$
E_s\ll mgR_0+m^2+m^3 g^4 n^4/R_0^7
   \ll m^2+m^{5/4} g^{11/8} n^{1/2}.
$$
The extra $mg^2$ in (3) is at most the latter power term by $g\le m\le n$. This proves (1).

## 5. From the energy to one displacement

Fix $v\ne0$ and put $r=r_s(v)>0$; if $r=0$ the bound on long multiplicity suffices. Compare this vector with the zero vector in the rank words. At every base in $X_v$ both sites are in $J_i$, so the total width is at most $C\le6gmn$. At least $rm/4$ used incidences have width at most $24gn/r$. As in §3 their rank pairs determine at most two vectors $y=p_i-p_k$ each. Since $gn/r\ge1$, the number of possible $y$ is $O(gn^2/r)$. Every occurrence of $y$ uses a distinct long pair, and a given long pair fixes the incidence for this fixed translation. Thus by Cauchy–Schwarz
$$
r^2m^2\ll (gn^2/r) E_\ell .
$$
Taking the cube root after inserting (1) proves (2); the long contribution $O(g)$ is absorbed by $(gn^2)^{1/3}$.

## 6. Application to the ordered pool

In the ordered pool of [1703, §2, gap lemma](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf), let $g=2B+2$. For $x<x'$ in the order at a gap at least $g$ their horizontal coordinates increase strictly and the secant slope lies strictly between the two attached support slopes $a_x,a_{x'}\in[-1/10,1/10]$. This implies assumption 1 by the positive scalar product of successive long increments.

For assumption 2, identical pairs already have both connector gaps zero. For distinct pairs, reverse both equal vectors if needed to orient them with positive horizontal component. Name the two long segments $(x,y),(x',y')$ with $x<x'$; then $y<y'$ by translation. If both connector gaps were also long, writing $s$ for slope we would have
$$
s(x',y')=s(x,y)<a_y<s(y,y')=s(x,x')<a_{x'}<s(x',y'),
$$
impossible. This argument does not assume any particular order between $x'$ and $y$; it also covers equality of those sites. It requires the slope inequalities for the four long sides, not any claim that both connectors must be short. Thus (2) applies whenever $g\le m$; in the asymptotic range $B\le n^{a+o(1)}$, $a<10/19$, $m=n^{1+o(1)}$, this holds eventually.

**Checks and scope.** Run `python3 -B verify.py` with assertions enabled. The exact finite checks are diagnostics, not premises of the inequalities. No optimality, priority, formal verification or external review is claimed.
