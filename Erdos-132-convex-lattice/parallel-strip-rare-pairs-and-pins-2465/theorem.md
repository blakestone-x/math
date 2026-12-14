# A positive density of globally rare pairs and pins in parallel strips

Let $S$ be $n$ distinct sites in the Euclidean plane, with minimum separation $\Delta$. A distance is **rare** if it occurs on at least one and at most $n$ unordered pairs of **the full set** $S$. All other realized positive lengths are rich.

**Theorem.** For every fixed positive integer $k$ and fixed $W\ge0$ there are constants $\delta,c>0$ and $n_0$, depending only on $k,W$, with the following property. Suppose $n\ge n_0$ and at least $(1-\delta)n$ sites of $S$ lie in the union of $k$ parallel strips of widths at most $W\Delta$. Then

1. at least $cn^2$ unordered pairs of sites have globally rare length;
2. at least $cn$ sites each see at least $cn$ **distinct** globally rare lengths.

Both conclusions can use pairs with both endpoints in the union. No bound on the number of distinct distances, strip offsets or gaps is assumed. This goes beyond a count of rare lengths such as [2463, Theorem A](https://github.com/blakestone-x/math/blob/54aacb8fcbb29ca7174cc76c97d71a12613bdd66/Erdos-132-convex-lattice/linear-rarity-in-parallel-strips-2463/theorem.md): a large collection of labels might otherwise carry very few pairs.

## 1. The restricted palette

For the first conclusion it suffices to rule out a sequence $n\to\infty$ with $o(n)$ sites outside the strips and $o(n^2)$ rare pairs in $S$. Indeed if no constants work for the conclusion restricted to pairs inside the union, use $\delta=c=1/j$, $n_0=j$ to construct such a sequence, counting at most $n^2/j$ further pairs touching the exterior. Rotate to horizontal strips and scale to $\Delta=1$.

Suppose such a sequence exists. Write $\Lambda$ for zero together with the **squares of globally rich lengths**. Then
$$
                         |\Lambda|\le1+\binom n2/(n+1)<n/2+1.
$$
Call an ordered pair good if its squared distance belongs to $\Lambda$, including the diagonal. Discard the exterior sites and the sites incident to more than $\eta n$ nongood pairs, where $\eta=o(1)$ decreases sufficiently slowly. For example take $\eta=n^{-1/2}+\sqrt{2b/n^2}$ for $b$ the number of unordered rare pairs. The remaining set $P$ has $n-o(n)$ points, and every site of $P$ has at most $\eta n$ nongood partners in $S$. We do **not** assume that the total number of labels on $P$ is $O(n)$.

## 2. A large line is impossible even with missing labels

Suppose some line contains at least $n^{4/5}$ sites of $P$. Rotate it to the horizontal axis and take a most populous parallel row of $P$, of size $m\ge n^{4/5}$, with horizontal coordinates $X$. Translate this row to height zero. Every perpendicular column has $O_{k,W}(1)$ sites of $P$. Indeed the line with $m$ points has at least $m/k$ in one original strip. Their span is at least $m/k-1$ by separation; if the angle to the strip direction is $\theta$, then $|\sin\theta|(m/k-1)\le W$. Thus $|\cos\theta|\ge1/2$ eventually and each column meets each strip in length at most $2W$.

Use only the **unequal-height comparison** [2428, §1, (3)](https://github.com/blakestone-x/math/blob/d982ec1aad079de1b9a2c81ebbd0de92be38a4bc/Erdos-132-convex-lattice/perpendicular-column-trimming-2428/theorem.md), not its total-distance conclusion. It bounds the ordered matches
$$
  (x-p_x)^2+p_y^2=(x'-q_x)^2+q_y^2,\quad p_y^2\ne q_y^2
$$
for $x,x'$ from a union of at most two row coordinate sets and $p,q$ in a union of at most two vertical translates of $P$ by $o(m^2 n)$, uniformly. Indeed those sets have sizes at most $2m,2n$ and the latter column multiplicity is $O_{k,W}(1)$. In that incidence estimate use $a=4/5$, $c=1$, $\delta=1/4$, $b=1/4$, so $\tau=\lfloor n^{1/4}\rfloor$ dominates the single-copy column cap and the bound is $O(m^2 n^{1-1/24})$. The hyperbola incidence calculation there uses only these size and column bounds, not a distance budget.

Fix $L=32$. Call rows of $P$ of size less than $m/L$ light and let $r$ be their total population. There are at least $m(r-\eta n)_+$ good ordered pairs from the anchor row to the light sites. Cauchy–Schwarz on their labels, bounding equal-absolute-height matches by first choosing a target, then one of fewer than $2m/L$ targets at the same absolute height, then one of $m$ anchors and at most two possible second anchors, gives
$$
            m^2(r-\eta n)_+^2/n \le 4m^2r/L+o(m^2n).
$$
Here $u_+=\max(u,0)$. Thus $r/n\le 4/L+o(1)$.

We detail the fixed-level version of [2428, §3](https://github.com/blakestone-x/math/blob/d982ec1aad079de1b9a2c81ebbd0de92be38a4bc/Erdos-132-convex-lattice/perpendicular-column-trimming-2428/theorem.md), since missing labels matter. Use the $O_L(1)$ thresholds
$$
      u_j=(m/L)(1+1/L)^j\le m,\qquad s_j=\lfloor u_j/L\rfloor
                  \ge m/(2L^2),\qquad j=0,1,\ldots
$$
for large $n$. At level $j$ take the lowest row of size at least $u_j$, of height $a_j$, and the distinct nonnegative gaps from that row to all rows of size at least $u_j$, including gap zero. Assign every gap to its highest producing level. If there are $\ell$ nonlight rows, keep the $\ell$ gaps with highest assigned levels. Their assigned thresholds sum to at least $(|P|-r)/(1+1/L)$: the highest threshold not exceeding the $i$-th largest nonlight row size produces at least $i$ distinct gaps, each ultimately assigned at least that threshold.

For retained gap $g$ assigned to $j$ use the row pair at $a_j,a_j+g$, with coordinate sets $U,V$. Write $M_g(d)$ for the number of ordered pairs in $U\times V$ with squared distance $d$, for now including all labels. In the increasing sum matrix for $U$ and $-V$, take $s_j$ disjoint increasing paths: in row $i$ from column 1 to $|V|-i+1$, then down that column to the last row, $1\le i\le s_j$. Their total length in entries is $s_j(|U|+|V|-s_j)$. Each signed difference occurs at most once per path, so each squared-distance label occurs at most $2s_j$ times there. With $z_g(d)=M_g(d)/(2s_j)$,
$$
              \sum_d\min(z_g(d),1)\ge (|U|+|V|-s_j)/2
                                     \ge (1-1/(2L))u_j.
$$
Restricting the sum to $\Lambda$ loses $o(n)$ **in total over all retained gaps**: at a fixed level all first sites are in one row of at most $m$ sites and the second rows are distinct. At most $m\eta n$ ordered pairs at this level are nongood, costing at most $m\eta n/(2s_j)\le L^2\eta n$, with a fixed number of levels.

For fixed levels $j,j'$ all matches of equal labels at two distinct retained gaps $g<g'$ assigned to them are counted injectively by the unequal-height estimate above. Use the union of the two first-row coordinate sets and the two copies of $P$ shifted down by $a_j,a_{j'}$. The nonnegative, distinct gaps recover both second rows at the fixed levels and have different squared heights. Dividing by $4s_js_{j'}$ and summing over the fixed number of level pairs gives $\sum_{d,g<g'} z_g(d)z_{g'}(d)=o(n)$. Since
$\min(u,1)+\min(v,1)-\min(u+v,1)\le uv$ for $u,v\ge0$, pooling the gaps yields
$$
 |\Lambda|\ge \frac{(1-1/(2L))(1-4/L)}{1+1/L}\,n-o(n)> n/2+1
$$
eventually. This contradiction excludes the line. In particular every line has fewer than $n^{4/5}$ sites of $P$ eventually.

## 3. Excluding a linear circle

Suppose a positive-radius circle centered at $o$ contains a positive fraction of $P$ along a subsequence. Choose the largest occupied circle about $o$ in $P$, of radius $a$ and site set $A$, $h=|A|\ge c_0 n$ for some $c_0>0$. Pass to a further subsequence with $h/n$ convergent. Group the sites of $P$ other than $o$ by radius about $o$.

We use only the budget-free [1799, §1, (3)](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md). For two fixed ordered positive target radii and arbitrary noncentral pins, ordered equal-distance comparisons whose unordered pairs of endpoint radii differ number $o(n^3)$ uniformly. Indeed in that estimate bound the maximal shell by $n$ and take $\varepsilon=1/16$, giving $O(n^{8/3}+n^{23/8}+n^2)$. No bound on all labels is used in that incidence estimate.

Fix $\xi>0$. Let $l$ count noncentral sites of $P$ in shells of size below $\xi n$. Compare good pairs from $A$ to those sites. For comparisons with matching radius pairs the two pins must be on the same shell; given two pins and the first site in $A$, the other site in $A$ has at most two choices by circle intersection about a noncentral pin. Thus
$$
    h^2(l-\eta n)_+^2/n\le 2h\,\xi n l+o(n^3).
$$
In particular $\limsup l/n\le2\xi/c_0$. This estimate is taken for each fixed $\xi$ before sending $\xi$ to zero.

For positive squared lengths $d$ let $u_d$ count unordered pairs in $A$ and $v_d$ all other unordered pairs of $S$ at that label. Then
$$
                            \sum_d u_d v_d=o(n^3).               \tag{1}
$$
Indeed $u_d\le h$ by degree at most two on a circle. Pairs touching $S\setminus P$, the center, or the light shells contribute at most $h\,n(o(n)+1+l)$ to the sum. For the remaining pairs counted by $v_d$, at least one radius differs from $a$. Apply the unmatched estimate with first target radius $a$ and second target radius one of the at most $1/\xi$ nonlight radii, orienting each pair once. The unordered radius pairs differ, so this part is $o_\xi(n^3)$. Taking a limsup and then letting $\xi\downarrow0$ proves (1).

All but $o(n^2)$ pairs in $A$ have labels in $\Lambda$. If $h/n$ had limit below one, for each such positive label $v_d>n-u_d\ge n-h\gg n$, contradicting (1) since $\binom h2\gg n^2$. Hence $h=n-o(n)$. In fact for any fixed $\gamma>0$, all but $o(n^2)$ pairs in $A$ have $u_d\ge(1-\gamma)n$: good labels below that threshold have $v_d>\gamma n$, so apply (1) again.

This is impossible for one circle confined to the strips. Its radius tends to infinity by separation and circumference. Its directions lie in at most $2k$ arcs of lengths $o(1)$: on each monotone semicircle the inverse of sine is uniformly continuous, and each strip restricts the sine to an interval of length at most $W/a$. There is a complementary gap of angular length bounded below by a positive constant depending only on $k$. Cut there, lifting the angles to a real interval of length at most $2\pi$ minus this gap. An arc containing at least $h/(2k)$ sites supplies at least $n^2/(8k^2)-o(n^2)$ pairs. For every such chord its smaller angular separation $\theta$ is positive and $o(1)$ uniformly. Its multiplicity $u_d$ equals the number of positive real differences $\theta$ in the lifted angles: the alternative difference $2\pi-\theta$ exceeds their span.

Take $\gamma=1/(100 k^2)$. If a positive shift $\theta$ occurs at least $(1-\gamma)n$ times, then at least $t-\gamma n$ of the largest $t=\lceil2\gamma n\rceil$ angles have their translate in the set, necessarily still among those $t$ angles. The total number of such positive shifts is at most $\binom t2/(t-\gamma n)\le(2\gamma+o(1))n$. They therefore account for at most $(2\gamma+o(1))n^2$ pairs, contradicting the arc bound and the near-saturation just proved. This excludes any circle of positive limiting fraction.

## 4. Recovering an additive cover using only good pairs

We adapt [2451, §§1–3, 6](https://github.com/blakestone-x/math/blob/b69332a12bd2c0216ce99b4413eb6f58f64f1dd8/Erdos-132-convex-lattice/compressed-frames-and-strip-rarity-2451/theorem.md) and [2450, §§1–4](https://github.com/blakestone-x/math/blob/926784c776c9f99998a0b685332ce69d1ca506e1/Erdos-132-convex-lattice/structured-core-global-rarity-2450/theorem.md). We spell out the changes because their complete distance lists cannot simply be replaced by $\Lambda$ without checking the missing edges.

Some strip contains a substrip of height less than $1/3$ holding $\gg n$ points of $P$, by dividing into $\lfloor3W\rfloor+1$ substrips. On that substrip $|\Delta x|>|\Delta y|$ between distinct sites by separation. A $45^\circ$ rotation thus gives a chain of $m\gg n$ points ordered increasingly in both coordinates. Put $q=\lfloor m/6\rfloor$, take the first $3q$ sites in disjoint consecutive triples and the last $3q$ sites as pins. At each such pin the squared distances to the first block strictly decrease. At most $\eta n$ triples have a nongood incidence with this pin. For the remaining triples the sum of their rank widths (first rank minus last, in **$\Lambda$**) is at most $|\Lambda|$ by telescoping. With $J=\lceil4n/q\rceil=O(1)$ at most $q/4$ widths exceed $J$. Thus at least $q/2$ triples are good and have width at most $J$ for each pin eventually. As in 2451 §6 this gives at least $q/3$ triples each with at least $3q/4$ such pins and at most $|\Lambda|(J+1)^2=O(n)$ distinct ordered records overall.

The structural theorem of 2451 has no distance budget. Sections 2–3 above rule out its line and circle cases. It follows that some $A\subset P$ with $m'=|A|\gg n$ has $|A+A|\ll m'$. The Green–Ruzsa application in 2450 puts $A$ in a fixed-rank planar progression of polynomial side lengths. By the Chang bound in 2450 §1 any circle meets $A$ in at most $U=n^{o(1)}$ sites, with the bound at least one.

For each $z\in P$, its palette of **good** squared distances to $A$ has at least $(m'-\eta n)/U\ge m'/(2U)$ labels. Put $R=\lceil2nU/m'\rceil$ and $s=n/(4R^2)$. A maximal family of reference palettes with pairwise intersections of size less than $s$ has fewer than $2R$ members: otherwise their union has size at least $2R(n/R)-\binom{2R}{2}s>n$. For each $z$ choose a reference $p$ sharing at least $s$ labels and select one anchor in $A$ per shared label, before sampling. Each selected anchor $x$ has $|x-z|^2=|y-p|^2$ for some $y\in A$.

Since $s=n^{1-o(1)}$ and each line in $P$ carries fewer than $n^{4/5}$ sites, a random ordered triple from $A$ with replacement is noncollinear and selected for $z$ with probability at least $(s/m')^3/4$. As in 2450 §2, $\lceil8(m'/s)^3\log(2n)\rceil$ independent samples have positive probability to hit every pin. For a fixed sampled triple and reference, the two subtracted distance equations in 2450 §3 recover $z$ by an invertible linear map from two differences of squared reference labels. They lie in one real progression of fixed rank and polynomial sides by the quadratic expansion there; restricting to good labels changes none of those inclusions. Consequently all of $P$ has a cover by $n^{o(1)}$ fixed-rank planar progressions of polynomial side lengths.

Write $V_G(A,B)=\{x-y:x\in A,\ y\in B,\ |x-y|^2\in\Lambda\}$ for any $A,B\subseteq P$. By the per-ordered-part-pair displacement bound of 2450 §4 and $|\Lambda|\le n$,
$$
                           |V_G(P,P)|\le n^{1+o(1)}.
$$
To pass to **all** differences, represent each $v\in P-P$ by one fixed $x_v-y_v$. There are at least $|P|-2\eta n$ sites $z\in P$ good to both. The map $(v,z)\mapsto(x_v-z,y_v-z)$ is injective, since the two outputs recover $v$ and then $z$. Hence
$$
           |P-P|(|P|-2\eta n)\le |V_G(P,P)|^2,\qquad
                         |P-P|\le n^{1+o(1)}.                    \tag{2}
$$

## 5. Bounded vector energy after removing negligible strips

By (2), the line bound of §2 and unit separation, the argument of [2463, §§2–3, (5)](https://github.com/blakestone-x/math/blob/54aacb8fcbb29ca7174cc76c97d71a12613bdd66/Erdos-132-convex-lattice/linear-rarity-in-parallel-strips-2463/theorem.md) applies to $P$. Each fixed signed sumset of $P$ contains at most $n^{o(1)}$ elements in any fixed-radius disk and at most $n^{4/5+o(1)}$ on any line. Assign sites of $P$ once to their strips, pass to a subsequence where all class proportions converge, and retain just the classes with positive limiting proportions. Their union $T$ has $|T|=n-o(n)$.

For each retained class $A$ the same-horizontal-sign collision estimate of 2463 §4 gives
$$
                |V_G(A,A)|\le 2|\Lambda|+o(n)=O(n).
$$
Indeed two different equal-length displacements from $A-A$ of nonnegative horizontal component differ by a vector of norm at most $\sqrt5 W$; each such nonzero difference forces the first vector onto one line. The disk and line bounds above give $o(n)$ collisions, regardless of which labels are counted. The common-neighbor injection of (2) **within $A$** now gives $|A-A|\le |V_G(A,A)|^2/(|A|-2\eta n)=O(n)$ since $|A|\gg n$.

For two retained classes $A,B$ put $V=A-B$ and $E_V=\#\{(u,v)\in V^2:|u|=|v|\}$. By [2463, §4, (7) and the two-class count](https://github.com/blakestone-x/math/blob/54aacb8fcbb29ca7174cc76c97d71a12613bdd66/Erdos-132-convex-lattice/linear-rarity-in-parallel-strips-2463/theorem.md), $|V-V|\ll|V|$ and $E_V\le |V|+|V-V|+o(n)\ll |V|$. These estimates use the two individual difference bounds, the disk and line bounds, and the fixed vertical **width** of $V$, not any distance budget or bound on its offset.

To conclude $|V|=O(n)$ without a full label count, let $V_G=V_G(A,B)$. Choose one representation $v=a_v-b_v$ of each $v\in V$. For every good pair $(a',b')\in A\times B$ the map
$$
       (v,a',b')\ \longmapsto\
                (a_v-a',\, b_v-b',\, a'-b')
$$
is injective: recover $v$ by subtracting the second component from the first and adding the third, then recover $a',b'$. There are at least $|A|(|B|-\eta n)$ good pairs. Therefore
$$
   |V|\, |A|(|B|-\eta n)\le |A-A|\,|B-B|\,|V_G|,
   \qquad |V|\ll |V_G| .
$$
Cauchy–Schwarz gives $|V_G|^2\le|\Lambda|E_V\ll n|V|$, so $|V|,E_V=O(n)$.

Taking the union over at most $k^2$ ordered class pairs gives
$$
              |T-T|=O(n),\qquad \mathcal E(T)=O(n),               \tag{3}
$$
where $\mathcal E(T)$ sums squares of the numbers of **distinct directed displacements** per positive length in $T-T$. The energy bound uses Cauchy–Schwarz over the classes, not an assumption that lengths from different classes are disjoint. The Plünnecke–Ruzsa bound of 2463 §2 also gives $|T+T|=O(n)$.

## 6. Removing sparse rare displacements, then using the retained ranks

Let $R$ be the set of oriented nonzero vectors in $T-T$ whose length is globally rare in $S$. By the initial assumption there are $o(n^2)$ ordered pairs $(x,y)\in T^2$ with $x-y\in R$. The number of distinct such vectors need not yet be small.

Use a tripartite graph on **disjoint copies** of $T,T+T,T+T$, with vertices denoted $t,u,w$ respectively. Join the respective parts when the indicated edge labels satisfy
$$
                   u-t\in T,\qquad w-t\in T,\qquad u-w\in R.
$$
The graph has $\Theta(n)$ vertices. Its triangles are in bijection with $t\in T$ and ordered solutions $x,y\in T$, $x-y\in R$ via $u=t+x,\ w=t+y$. Hence there are $o(n^3)$ triangles. By the Ruzsa–Szemerédi triangle removal lemma (see [Fox, *A new proof of the graph removal lemma*](https://arxiv.org/pdf/1006.1300#page=3), Theorem 1, with the triangle as the fixed graph), deleting $o(n^2)$ edges suffices to destroy them all.

In each edge type separately mark labels losing at least $|T|/3$ edges to the deletion. There are $o(n)$ marked labels in total, since each deleted edge has exactly one type and one label there. A solution with all three labels unmarked is impossible: as $t$ varies, it gives $|T|$ triangles sharing no edges, while the three labels together lost strictly fewer than $|T|$ edges. Delete from $T$ all sites marked as either first- or second-type labels, obtaining $T'$ with $|T'|=n-o(n)$. Every globally rare displacement represented on $T'$ must now be marked in the third type. Hence the number $K_*$ of globally rare **lengths represented in $T'$** is at most the number of marked displacement labels, namely $o(n)$.

Apply [2463, §1, (2)–(3)](https://github.com/blakestone-x/math/blob/54aacb8fcbb29ca7174cc76c97d71a12613bdd66/Erdos-132-convex-lattice/linear-rarity-in-parallel-strips-2463/theorem.md) to the decreasing list of positive distances of $T'$, not the full list of possibly numerous exterior labels. We still have $\mathcal E(T')\le\mathcal E(T)=O(n)$, so its list length $d$ satisfies $(|T'|-1)^2\le d\mathcal E(T')$ and is $\gg n$. Writing $b'=n-|T'|=o(n)$, the cited harmonic estimate gives
$$
                  K_*+2b'+1\ge (d+1)\exp(-\sqrt6\,\mathcal E(T')/n)
                               \gg n .
$$
Here the threshold remains $n$ pairs in $S$: among retained ranks, at most $2b'$ globally rich ones can have fewer than $n/2$ pairs in $T'$, since the total missing pair mass is at most $b'n$. This is the contradiction. It proves the first conclusion.

## 7. From pairs to many distinct lengths at many pins

Let $Z$ be the sites in the strip union, assigned once to strips as before. For $p\in Z$ let $m_p(r)$ count sites of $Z$ at positive distance $r$ from $p$. We have
$$
                         \sum_{p\in Z,r} m_p(r)^2=O_{k,W}(n^2).     \tag{4}
$$
Indeed split the target counts by strip and use Cauchy–Schwarz, losing a factor at most $k$. For two targets in the same strip with horizontal coordinate difference at least one in magnitude, their perpendicular bisector meets each strip in a segment of bounded length: the bisector direction has vertical unit component at least $1/\sqrt{1+W^2}$. Thus at most $O_{k,W}(1)$ pins are equidistant by separation. There are only $O_{k,W}(n)$ ordered same-strip target pairs with horizontal difference less than one, including equal targets, by packing in a fixed rectangle about each first target. Each costs at most $n$ pins. This proves (4) independently of the strip gaps.

By the first conclusion, summing $m_p(r)$ over globally rare $r$ and $p\in Z$ gives $\gg n^2$. Cauchy–Schwarz with (4) implies $\gg n^2$ distinct pin-length incidences in that sum. Each pin contributes at most $n$ incidences, so $\gg n$ pins contribute $\gg n$ each. Decreasing $c$ if necessary proves both assertions with the same constants.

**Scope.** The constants are existential, not numerical. The conclusion uses near-total coverage by a fixed number of parallel strips, not just one strip of arbitrary positive density. This does not settle unrestricted [Erdős problem 132](https://www.erdosproblems.com/132). No novelty claim is made. Sources checked 2026-12-13–14. Run `python3 verify.py` and compare with `replay.txt` for finite diagnostics, which do not replace the proof.
