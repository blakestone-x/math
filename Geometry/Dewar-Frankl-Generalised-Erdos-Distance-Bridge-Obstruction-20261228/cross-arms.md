# Equal-length comparisons between pieces with large difference sets

**Research draft for review · 27 December 2026.** The main proposal is an incidence estimate in which one may ignore pairs in large pencils and planes without removing the lines involved. An application to three bridges uses the indicated graph and arithmetic drafts. It requires independent review, especially of the restricted intersection estimate.

## 1. Proposed consequences

Let $P$ consist of $n$ real planar points, $L=\log(2n)$. Use the radial hypothesis of [rich motions §4](pin-couplings/rich-motions.md) on some fixed positive fraction $S$. Thus $a_r(x)$ counts points at positive distance $r$ from $x$ in $S$, with an optional symmetric deletion of $O(n^2/L^\gamma)$ ordered pairs for fixed $\gamma>0$. Assume for some fixed $\epsilon>0$
$$
                \sum_{x\in S,r>0} a_r(x)^2\ll n^2 L^{3-\epsilon}.       \tag{1}
$$

For a fixed connected simple graph $G$ with three bridges and $v$ vertices, count labeled edge-length vectors of injective drawings. Subject to the inputs below, a sequence with
$$
                |\mathcal D_G(P)|=o(n^{v-1}/L^{3/2})                     \tag{2}
$$
must have a **fixed positive fraction** $A\subseteq S$ with $|A-A|\le L^C |A|$ for a fixed $C$. This strengthens a packing by much smaller pieces. Under either arithmetic hypothesis of [piecewise pins §6](block-pins.md) on $S$, the proposed lower bound is therefore $\gg n^{v-1}/L^{3/2}$.

The geometric argument in §§2–5 uses published incidence estimates. Section 6 uses [rich motions §§1–3](pin-couplings/rich-motions.md). The application in §7 assumes the reductions in [rich motions §§4–7](pin-couplings/rich-motions.md), [orientation](hinge-transfer/star/orientation.md), [all bridge trees](hinge-transfer/star/all-trees.md), the curve and dense rooted drawing results there and the [piecewise pin dichotomy](block-pins.md). These include specified inputs from [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and the proposed weak pin estimate of [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). The arithmetic conclusion additionally assumes the finite-degree or translated-set results cited in that note. These preprints and repository results are not certified here.

## 2. A restricted intersection estimate

Let $\mathcal S\subseteq\mathcal M$ be sets of distinct real projective lines in three-space, $1\le s=|\mathcal S|\le m=|\mathcal M|\le n^2$. Put
$$
       1\le B\le n,\qquad N=B+\sqrt m.
$$
Assume every regulus contains $O(N)$ lines. Count ordered pairs of distinct intersecting lines from $\mathcal S\times\mathcal M$, subject to both of the following restrictions.

* Their common point is incident to at most $B$ lines of $\mathcal M$.
* Their spanning plane contains at most $B$ lines of $\mathcal M$.

We claim the bound
$$
                 O\big(L(sm)^{3/4}+N\sqrt{sm}\big).                   \tag{3}
$$
Additional pair deletions only help. Changing chart keeps all pair intersections finite. For two nonnested subfamilies enlarge the larger to their union, requiring that every pair being estimated obey both restrictions in the union. The size of the larger increases by at most a factor two.

For either family $\mathcal F$ of size $b=s,m$, call a plane heavy for it when it contains $a_i>4N$ of its lines. The sum of the $a_i$ is at most $2b$. Indeed if there are $h$ planes and $I$ incidences with the lines, then $I^2\le b(I+h^2)$ since two planes share at most one line. Use $h\le I/(4N)$ and $b\le N^2$.

We need a low multiplicity observation. At each point, select at most $t_0$ incident lines from one fixed side, where $t_0$ is a large absolute constant. The selection may depend on the point. Count all allowed pairs using a selected line on that side. Write $a$ for the size of this side and $c$ for the other, so $\{a,c\}=\{s,m\}$ with multiplicities. For a selected line on a heavy plane of its family, the other line must be transverse, so the cost is $O(t_0 ca/N)$ over those planes. When the other line is on a heavy plane of its family, take the intersections of the transverse lines from the selected side with that plane. There are at most $a$ such points, with at most $t_0$ selected lines at each one. Summing the planar Szemerédi–Trotter estimate over the $O(c/N)$ planes costs at most a constant times
$$
     a^{2/3}c^{2/3}(c/N)^{1/3}+c+ac/N\ll m\sqrt s .
$$
For the last inequality use $N\ge\sqrt m$ in both orders.

The remaining pairs use lines lying in no heavy plane of their respective families. The union of the two remaining families has plane cap $8N$. Use the remaining subset of the original smaller family as a subset of this union. [Rudnev, Theorem 3](https://arxiv.org/pdf/1902.05791) and the nested incidence lemma in [the operator argument §2](beyond-bridgeless/operator.pdf) give $O(m\sqrt s+Ns)$ incidences with the union at these intersections, as in [orientation §4](hinge-transfer/star/orientation.md). Neither step needs a concurrence cap. Multiply by $t_0$ for the ordered count, regardless of which side had the selection. All these costs fit (3).

## 3. A rich point bound after subtracting one planar contribution

Let $r(p)$ count lines of $\mathcal F$ through $p$, let $u_i(p)$ count those contained in its heavy plane $i$, and set
$$
            f(p)=r(p)-\max_i u_i(p)
$$
with zero maximum for an empty list. For $t\ge t_0$ we claim
$$
      \#\{p:f(p)\ge t\}\ll b^{3/2}/t^2+Nb/t^3+b/t .                  \tag{4}
$$
On any $q$ points it is enough to show
$$
      \sum_p f(p)\ll q^{1/2}b^{3/4}+q^{2/3}(Nb)^{1/3}+q+b .          \tag{5}
$$
Indeed use $tq\le\sum f$ on the indicated points and take $t_0$ large.

For $q\le\sqrt b$ the planar incidence estimate after generic projection gives $O(b)$. Otherwise take a polynomial partition of the points with degree at most
$$
                  D\asymp\min(\sqrt b,q^{1/2}b^{-1/4})
$$
rounded up. By [Guth–Katz, Theorem 4.1](https://arxiv.org/pdf/1011.4105) there are $O(D^3)$ cells with $O(q/D^3)$ points each, and each line meets $O(D)$ cells. The planar incidence estimate in each cell after generic projection and Hölder on the line counts give a total of
$$
             O(q^{2/3}b^{2/3}D^{-2/3}+q+bD),
$$
which fits (5) both for $q\le b^{3/2}$ and above that threshold.

At points on the zero set, lines outside it cost at most $bD$. Factor over the complex numbers and discard repetitions. On the union of nonlinear factors use [Sharir–Solomon, Theorem 1.3(b)](https://arxiv.org/pdf/1609.09026), as in the nested incidence lemma. This complex surface has no plane component, so any plane contains at most its degree in lines. For the lines contained in this union and points on it the cost is
$$
          O(q^{1/2}b^{1/2}D^{1/2}+q^{2/3}D+D^3+q+b).
$$
It fits (5) since $D\ll\sqrt b$, $D^3\ll q$ and $q^{2/3}D\ll q^{1/2}b^{3/4}+q$. A nonreal plane factor contains at most one real line, by intersecting with its conjugate. Incidences with at most $D$ such lines cost $O(q+D^2)$ by charging the excess at each point to intersecting pairs.

For every point on at least one real plane factor, choose one such plane. Lines through the point transverse to its chosen plane cost $O(bD)$ over all choices. At a point assigned to a heavy plane the subtraction in $f$ covers all incidences in the chosen plane. For the other chosen planes let $q_i$ be their assigned point counts and $b_i$ their full line counts. We have $\sum q_i\le q$, $b_i\le4N$, $\sum b_i\le b+\binom D2\ll b$. The last follows since distinct planes share at most one line. Summing planar incidence bounds costs
$$
     O\left(q^{2/3}\left(\sum b_i^2\right)^{1/3}+q+b\right)
           \ll q^{2/3}(Nb)^{1/3}+q+b .
$$
This proves (5), allowing overlaps in the upper bounds on the different types of incidence.

## 4. Contributions within heavy planes

At each candidate intersection and for each side, choose a maximizing heavy plane in §3 if the maximum is positive. The lines on it form a planar part, with the remaining $f(p)$ lines a residual part. Put
$$
                        T=N/(sm)^{1/4}\ge1.
$$
If the planar count $u_i(p)$ is at most $T^2 a_i/N$, pairs using this part have a transverse line from the opposite side. For a fixed plane and opposite family of size $c$, this costs at most $cT^2 a_i/N$ over all points, since a transverse line meets the plane only once. The total over both sides is $O(T^2sm/N)=O(N\sqrt{sm})$.

For each side, pairs using a residual or planar part of size below $t_0$ cost $O(m\sqrt s+Ns)$ by the selection observation in §2, applied separately to the two parts. Thus it remains to estimate products of the following two counts from each side, on points with total multiplicity at most $B$.

* The residual count $f\ge t_0$.
* The chosen planar count $g=u_i\ge t_0$ with $u_i>T^2 a_i/N$.

Set each count to zero where it fails its conditions. Both are bounded by $N$. For dyadic $t\ge 2$ any point with $t\le g<2t$ has chosen plane satisfying $a_i<2tN/T^2$. By planar Szemerédi–Trotter on the lines in each of these planes and $\sum a_i\le 2b$,
$$
 \#\{p:t\le g(p)<2t\}
       \ll \sum_{i:\ a_i<2tN/T^2}(a_i^2/t^3+a_i/t)
       \ll bN/(T^2 t^2)+b/t .
$$
Consequently
$$
     \sum_{2\le t\le N,\ t\ {\rm dyadic}}
                  t\,\sqrt{\#\{p:t\le g(p)<2t\}}
               \ll \sqrt{bN}\,(1+L/T).                               \tag{6}
$$
The first part costs $O(\sqrt{bN}/T)$ per scale, while the second sums geometrically.

For the opposite family of size $c$, the sum of its retained parts has tail $O(cN/t^2)$ for $1\le t\le N$. For the residual count use (4), with threshold $t_0$ for smaller $t$. For the planar part sum the preceding dyadic bounds and use $T\ge1$. Hence on any set of $z$ points the opposite retained counts sum to $O(\sqrt{zcN})$, by decreasing rank. Equation (6) now bounds all products involving a planar part by
$$
             O\left(N\sqrt{sm}(1+L/T)\right)
               =O\left(N\sqrt{sm}+L(sm)^{3/4}\right).
$$

## 5. The remaining product

There are at most $O(Ns)$ points where both retained residual counts are positive by (4). For a family of size $b=s,m$ the decreasing count at rank $j$ is at most a constant times
$$
       b^{3/4}j^{-1/2}+(Nb/j)^{1/3}+\min(N,b/j).
$$
Use (4) and the point cap. Rearrange both sequences decreasingly for an upper bound. The first terms together cost $O(L(sm)^{3/4})$. The last two terms have squared sums $O(Nb)$ up to rank $O(Ns)$ since $s\le b$. A first term from size $b$ times either of the other terms from size $c$ costs, respectively,
$$
      O(b^{3/4}(Nc)^{1/3}(Ns)^{1/6}),\qquad
      O(b^{3/4}N^{1/2}c^{1/2}).
$$
Both are $O(N\sqrt{bc})$ since $s\le c$ and $b\le N^2$. This proves (3). In particular one needs no cap on the number of lines in planes or pencils omitted from the pair count.

## 6. Paying for pairs omitted in (3)

Suppose $W\subseteq P$ has size comparable with $n$ and is partitioned into at most $O(L^{3/2})$ pieces $X$ of size $\gg n/L^{3/2}$ and $|X-X|\le L^{C_0}|X|$. Suppose also that every nonzero polynomial of degree at most two vanishes on at most $O(n^{7/9})$ points of $W$. Fix
$$
                  B=n/L^{3/2},\qquad \eta=n/L^{50}.
$$
A motion means any isometry of either orientation. A match is a point $x\in W$ with $gx\in W$.

**Shared translations.** There is a fixed $C_1$ such that, outside at most $n/L^{12}$ motions, any two pieces $X,Y$ each contributing at least $\eta$ matches of that motion satisfy
$$
                        |X-Y|\le nL^{C_1}.                             \tag{7}
$$
To see this, fix pieces $X,Y,X',Y'$ and consider motions taking at least $n/L^{53}$ points of $X$ into $X'$ and at least that many of $Y$ into $Y'$. If there are at least $n/L^{20}$ such motions, [rich motions §§1–3](pin-couplings/rich-motions.md) gives at least $n/L^{O(1)}$ with a common linear part $V$, since the circle alternative contradicts the degree-two bound. Write these motions as $Vx+z$, with translations forming a set $Z$.

For any one such $z$, the difference inequality through $(VX+z)\cap X'$ gives
$$
              |VX-X'|\le \frac{|X-X|\,|X'-X'|}{n/L^{53}}.
$$
Thus $VX\cup X'$ has doubling at most a fixed power of $L$. Also $Z\subseteq X'-VX$. The sumset estimate of [piecewise pins §2](block-pins.md) gives $|Z-VX|\le |X'-2(VX)|\le nL^{O(1)}$, where $2(VX)$ denotes a sumset. Similarly $|Z-VY|\le nL^{O(1)}$. The difference inequality through $Z$ now proves (7) for a sufficiently large uniform $C_1$. For tuples failing (7) there are fewer than $n/L^{20}$ motions each. There are $O(L^6)$ tuples, and the threshold $\eta$ supplies suitable target pieces $X',Y'$ by averaging. This proves the claim.

**Arm restriction.** Use a symmetric family $U$ of nonzero ordered arms $xy$ only between pieces **failing** (7). Use the Elekes–Sharir lines indexed by $(x,x')\in W^2$ as in [orientation §4](hinge-transfer/star/orientation.md). Their intersections correspond to comparisons of equal lengths $|x-y|=|x'-y'|$ at distinct indices. Every meeting point of distinct lines gives a direct motion matching both first coordinates to their respective second coordinates. Their plane gives an indirect motion doing the same. This includes parallel lines by taking the projective intersection. The plane and concurrence counts are precisely the match counts of the corresponding motions. The regulus bound there is $O(n^{7/9})$ by the degree-two hypothesis. Thus all regulus assumptions in §2 hold for sufficiently large $n$.

Use the minimizing weights of [orientation §2](hinge-transfer/star/orientation.md) on $U$. To recall the normalization with $w=|W|$, let $d_r(x)$ be the weighted degrees, $m_r=\sum_x d_r(x)$, $a^U_r(x)$ the unweighted degrees, and put
$$
 D(x,x')=\frac1w\sum_r d_r(x)d_r(x'),\quad
 M=\mathbb E_{W^2}D^3,\quad q=w^{-3}\sum_r m_r^2,\quad
 R=\max_{x\in W}\frac1w\sum_r a^U_r(x)^2 .
$$
Write $A$ for the weighted comparison matrix divided by $w$ and $K=D^2$ entrywise. For $U$ nonempty the cited variational argument gives $M^2/q\le\langle K,AK\rangle$ with the uniform inner product. Both row and column sums of $A$ are at most $4R$ and $K\le16R^2$.

Remove indices on the graphs of the exceptional motions in the shared translations claim. There are at most $n^2/L^{12}$ such indices, so entries incident to them cost $O(R^5/L^{12})$ in the form. For any other motion with more than $B$ matches, an allowed pair of matching lines must have at least one first coordinate in a piece contributing fewer than $\eta$ matches. Indeed the arm between the first coordinates belongs to $U$. Thus the motion accounts for $O(nL^{3/2}\eta)$ ordered pairs. The number of such motions is $O(n^3/B^2)$ by [Guth–Katz, Proposition 2.5](https://arxiv.org/pdf/1011.4105), applying it also to $W$ united with a reflected copy for indirect motions. Hence all comparisons involving such a point or plane cost
$$
          O\left(n^{-3} R^4 (n^3/B^2)nL^{3/2}\eta\right)
                  \ll R^4 L^{-45}.                                    \tag{8}
$$
The identity can also be charged here or discarded separately at cost $O(R^4/n)$. The weighted comparison does not use coincident line indices, since each arm has positive length.

Every remaining comparison satisfies the restrictions of (3) even relative to the full index set. Apply (3) on the decreasing rank blocks of $D$ in [orientation §§3–4](hinge-transfer/star/orientation.md), with the normalization there. For clarity, a block of first rank $j$ dyadic has mass parameter $\alpha_j=j/w^2$ and weight $v_j=\sqrt{\alpha_j}D^*(j)^2$. For $j\le k$ the normalized contribution is
$$
       \ll v_jv_k\left[L(\alpha_j\alpha_k)^{1/4}
                          +B/w+\sqrt{\alpha_k}\right].
$$
The elementary sums (5) of that note give
$$
   \frac{M^2}{q}\ll L M^{5/4}q^{1/4}
             +M\left(RB/w+\sqrt{qR}\right)
             +R^5/L^{12}+R^4/L^{45}.                                  \tag{9}
$$
Including the identity cost separately gives the same bound for large $n$. This bound permits arbitrarily many motions with more than $B$ matches. It uses the exclusion of arms between pieces satisfying (7).

## 7. From the radial hypothesis to a single large set

Assume (1) and (2). The case of bridges in series contradicts the auxiliary path theorem of [all bridge trees](hinge-transfer/star/all-trees.md) directly. In the branching case we specify the reductions from [rich motions §§4 and 7](pin-couplings/rich-motions.md) being used.

* On a positive fraction $V\subseteq S$ of good roots, the graph consisting of the full central component of order $h$ with three leaves has $o(n^{h+2}/L^{3/2})$ records. For any fixed $1/2<r_0<5/6$ remove $o(n)$ pins seeing at least $n/L^{r_0}$ distances into $V$. This uses the two-bridge projection and the auxiliary path contradiction there. Take $r_0=3/4$.
* The curve deletion and Markov step there leave a positive fraction on which all degree-two zero sets have size $O(n^{7/9})$, and the remaining outgoing squared sums are $O(nL^{3-\epsilon/2})$ per point. Reduce $\epsilon$ to at most $1$ if needed.
* On every fixed positive fraction of that set, the small exceptional-motion alternative of those sections with $b=3/2$ gives a short list and a contradiction. For arbitrary attachments the reasoning of §7 there uses only the strict power saving in the orientation estimate up to this point. Its later use of one arithmetically controlled subset is unnecessary. Thus the disjoint packing of §4 there applies, with uniform constants. It yields a positive fraction partitioned as in §6. The plain star is the case $h=1$.

Let $W$ be this partitioned fraction or a union of its pieces of size at least half that fraction. Fix $C_1$ from §6 uniformly for all such unions. This is possible since the motion argument used the original $n$ in the number and match thresholds and all size ratios remain fixed. On $W$ remove the initial deleted arms and all arms between pieces satisfying (7). Among the rest retain in $U$ only lengths of multiplicity at most $nL^\xi$ there, with $0<\xi<\min(1/100,\epsilon/20)$. Then $q\ll L^\xi$ and $R\ll L^{3-\epsilon/2}$. For nonempty $U$, taking the largest term in (9) gives
$$
 M\ll L^{4/3+5\xi/3}
       +L^{3/2-\epsilon/2+\xi}
       +L^{3/2-\epsilon/4+3\xi/2}
       +L^{(3-5\epsilon/2+\xi)/2}
       +L^{(12-2\epsilon-45+\xi)/2}
       \ll L^{3/2-c}
$$
for a fixed $c>0$. Let $\lambda=|U|/w^2$. As in [rich motions §7](pin-couplings/rich-motions.md), if $\lambda\ge L^{-1}$ the central component with leaves has at least
$$
                 \gg w^{h+2}\lambda^{h+7}/M
$$
records on $V$. The estimate uses the dense rooted drawing argument on the outgoing rows of the minimizing weights. It allows an arbitrary symmetric subfamily of arms. Thus in all cases $\lambda\ll L^{-c'}$ for some fixed $c'>0$.

Fix $\delta=1/8$. Some piece $X$ has neighbors satisfying (7) in $W$ of total size at least $n/L^\delta$. Otherwise the removed neighboring arms cost at most $n^2/L^\delta$. The initial deletions and $U$ together also cost a power saving, while the other lengths on the remaining arms number at most $n/L^\xi$. This gives a short list on a fixed positive fraction, contradicting (2) by [all bridge trees](hinge-transfer/star/all-trees.md). The union of those neighbors has doubling at most a fixed power of $L$ by the difference inequality through $X$ and summing over the $O(L^3)$ ordered pairs of pieces. The size lower bound absorbs the extra $L^\delta$ in the doubling ratio.

Remove this entire union and repeat as long as at least half the partitioned fraction remains. Equivalently take a maximal disjoint collection of unions of original pieces, each of size at least $n/L^\delta$ and doubling at most the same fixed power of $L$. The preceding argument precludes a remainder of size at least half along any subsequence. We obtain a fixed positive fraction partitioned into $m\le L^\delta$ new pieces of polylogarithmic doubling.

Finally, [piecewise pins §§1–5](block-pins.md) either gives a fixed positive fraction with polylogarithmic doubling or gives a pin sum $\gg n^2/L^\delta$ on the union of the new pieces. The latter is impossible since every pin there sees fewer than $n/L^{3/4}$ radii into $V$. This proves the proposed structural conclusion. Under the arithmetic hypotheses the former alternative is impossible too by [piecewise pins §6](block-pins.md), applied to that single positive fraction. The radial assumption and, in the final contradiction, the arithmetic assumption remain genuine restrictions.

## 8. Finite checks

Run [check_cross_arms.py](check_cross_arms.py) with Python 3.10 or later and assertions enabled. The [recorded output](cross-arms-results.txt) checks exact motion incidences, the assignment of pairs to the parts in §§2–4, the transverse charges and several parameter inequalities. It uses a small cutoff of two to exercise the cases, including two heavy planes with a common point giving 288 surviving ordered comparisons. These examples do not certify the asymptotic estimates or the cited arguments.
