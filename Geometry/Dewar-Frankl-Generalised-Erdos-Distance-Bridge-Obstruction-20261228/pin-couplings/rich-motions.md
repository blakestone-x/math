# Many rich isometries force a large set with small doubling

**Research draft for review · 27 December 2026.** Sections 1–3 use only the classical Guth–Katz estimates and elementary arguments. The graph and pin applications in §§4–7 are conditional on the linked repository proofs, including their specified inputs from [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). Those proofs have not been independently certified here.

## 1. Statement

Write $n=|P|$, $P\subset\mathbb R^2$, $L=\log(2n)$ and $\rho(g)=|P\cap gP|$. Fix $a,b\ge0$ and constants $c_1,c_2>0$. Suppose at least $c_1 n/L^a$ distinct plane isometries of either orientation satisfy $\rho(g)\ge c_2 n/L^b$. For sufficiently large $n$ one of the following holds, with $C$ depending only on the fixed data.

* At least $c_2 n/(4L^b)$ points lie on at most $L^C$ concentric circles, with some circle containing at least $n/L^C$ points of $P$.
* At least $n/L^C$ of the original isometries have the **same linear part**, and there is a subset $X\subset P$ with
$$
             |X|\gg c_2 n/L^b,\qquad |X-X|\le L^C |X|.           \tag{1}
$$

The important feature here is the exponent $b$ in the first estimate of (1), even for large $a$. In particular this exponent does not absorb the losses in passing to common linear parts. The power of $L$ in the second estimate can be large. The proof works with reflections and glide reflections among the initial maps.

If $a=b=0$, all the losses can be taken constant. Thus one circle contains a fixed positive fraction or there is a fixed positive fraction with bounded doubling.

For context, [Mansfield and Passant, Theorem 1.6](https://arxiv.org/pdf/2206.09740) already give an energy or circle conclusion at fixed density for direct motions. The repository's [triangle inverse §§1–2](../pin-scales/triangle-inverse.md) treats the group structure using noncommutative Balog–Szemerédi–Gowers and complex point-line incidences. Here a path count and two applications of the same real motion estimate suffice. The size of $X$ comes directly from the original match threshold, separately from the number of motions.

For the three-arm star we obtain two consequences.

1. If the radial second moment is $O(n^2 L^{3-\epsilon})$, a counterexample to the proposed sharp bound must admit a decomposition, up to $o(n)$ points, into disjoint sets satisfying (1) with $b=3/2$. These sets can be required to have very few radii at *every* pin, measured in the original ambient units. See §4 for the precise restriction and a tradeoff in $b$.
2. On sets covered by a controlled number of translates of a fixed-rank progression, the proposed sharp star bound follows from a radial moment of $O(n^2 L^{11/6-\epsilon})$. No bound on the doubling of the full set is needed. The radial bound alone in [the previous argument](../hinge-transfer/star/radial.md) used $3/2-\epsilon$ in place of $11/6-\epsilon$. See §5 for the number of translates. Section 6 gives a criterion for all fixed graphs. Section 7 extends the radial result to all graphs with three bridges.

## 2. Paths and products

We record two elementary arguments to keep track of set sizes.

**Four-edge paths.** Let a bipartite graph on $M$ left vertices and $N$ right vertices have density $0<\delta\le1$. There is a set of at least $\delta M/4$ left vertices such that each ordered pair from this set is joined by $\gg\delta^7 M N^2$ walks of length four. Repeated vertices are allowed.

Indeed call a pair bad if it has fewer than $\delta^3 N/256$ common neighbors. For a random right neighborhood $V$ the expected size is $\delta M$ and the expected count $Z$ of ordered bad pairs in $V$ is at most $\delta^3 M^2/256$. Choose $V$ with
$$
 |V| - 32 Z/(\delta M)\ge \delta M/2.
$$
Then $Z\le |V|^2/16$. Discard vertices with more than $|V|/4$ bad partners in $V$. At least $|V|/2$ vertices remain, and for any two of them at least $|V|/2$ possible middle vertices in the original $V$ are good for both. Choose each of the two right vertices independently.

**Products.** Write $G$ for a set of $m$ original isometries of one orientation, choosing $m\asymp n/L^a$ by pigeonholing and truncation. Put $\alpha=c_2 L^{-b}\le1$. By counting common points in $P\cap gP$ and $P\cap hP$,
$$
 \sum_{g,h\in G}\rho(g^{-1}h)\ge
 \sum_{x\in P}\left(\sum_{g\in G}{\bf1}_{x\in gP}\right)^2
 \ge \alpha^2 n m^2.
$$
Join $g$ on the left to $h$ on the right whenever $\rho(g^{-1}h)\ge\alpha^2 n/2$. The graph has density $\delta\ge\alpha^2/2$. The edge labels $g^{-1}h$ are direct isometries, so their set $Z$ has size $O(n\alpha^{-4})$ by [Guth–Katz, Proposition 2.5](https://arxiv.org/pdf/1011.4105). The threshold is above two for large $n$.

Apply the path argument to obtain $H\subset G$, $h_0=|H|\ge\delta m/4$. Along a walk from $g$ to $g'$ the successive labels satisfy
$$
                   z_1 z_2^{-1}z_3 z_4^{-1}=g^{-1}g'.
$$
Given $g$ the labels determine the walk. Choosing one witness pair per product in $H^{-1}H$ gives
$$
             |H^{-1}H|\ll |Z|^4/(\delta^7m^3)
$$
and therefore $K=|H^{-1}H|/h_0$ is at most a fixed power of $L$.

Let $r(u)$ count representations $u=xy^{-1}$ with $x,y\in H$, and put
$$
                   A=\{u:r(u)\ge h_0/(2K)\}.
$$
These maps are direct, $A=A^{-1}$ and the identity belongs to $A$. The sum $\sum r^2$ is also the energy for $x^{-1}y$, by rearranging the equality of products. It is at least $h_0^3/K$. The part outside $A$ costs at most $h_0^3/(2K)$. Since $r\le h_0$, we have $|A|\ge h_0/(2K)$ and $\sum_{u\in A} r(u)\ge h_0^2/(2K)$. Some $y_0\in H$ therefore satisfies
$$
                        |A y_0\cap H|\ge h_0/(2K).               \tag{2}
$$

For each fixed $j\ge1$,
$$
                      |A^j|\le 2^j K^{2j-1}h_0.                  \tag{3}
$$
For each product choose one factorization $u_1\cdots u_j$. Represent $u_i=x_i y_i^{-1}$ independently. The list
$$
               (x_1,y_1^{-1}x_2,\ldots,y_{j-1}^{-1}x_j,y_j)
$$
determines the product and, given the chosen factorization, all the pairs. The number of possible lists is at most $h_0^2(Kh_0)^{j-1}$ and each product gives at least $(h_0/(2K))^j$ lists.

## 3. Counting linear parts by rich motions on the translation vectors

Write $\pi$ for the homomorphism taking a direct isometry to its rotation matrix. Set $s=|\pi(A)|$. If all elements of $A$ are translations then $s=1$. If $A$ is abelian and contains a nontranslation, all its members fix the unique center $o$ of that rotation. By (2) at least $h'=|A y_0\cap H|\ge h_0/(2K)$ original maps are of the form $u y_0$. At least $\alpha n/2$ source points have $\ge\alpha h'/2$ images in $P$, counting maps, by summing match counts. Omit the possible source $y_0^{-1}o$, leaving at least $\alpha n/4$ points. For each such $x$ the images are distinct on the circle with center $o$ and radius $|y_0x-o|$. At most $2n/(\alpha h')$ such radii occur, by disjointness of those circles. The sources lie on the corresponding concentric circles about $y_0^{-1}o$.

Now assume that two members of $A$ do not commute. Their commutator is translation by a nonzero vector $t$, since rotations of the plane commute. It belongs to $A^4$. Identify translations with vectors and put
$$
                      T=A^6\cap\mathbb R^2,\qquad m_T=|T|.
$$
Conjugating by members of $A$ gives $\pi(A)t\subset T$, so $s\le m_T$. Also $|A|\le s m_T$, by taking quotients within each fiber of $\pi$. For every $U\in\pi(A)$ we have
$$
 T+UT\subset A^{14}\cap\mathbb R^2,\qquad
 |T+UT|\le |A^{15}|/s\le Bm_T,\qquad B=|A^{15}|/|A|.
$$
For the middle inequality take right translates by one member of $A$ per rotation. Their linear parts separate them. By (3), $B$ is at most a fixed power of $L$.

We claim $s\ll B$ with no logarithmic factor. For $m_T<4B$ this follows from $s\le m_T$. Otherwise set $k=\lceil m_T/(2B)\rceil\ge2$. For each $U\in\pi(A)$ at least $m_T^2/2$ pairs $(x,y)\in T^2$ give sums $z=x+Uy$ with multiplicity at least $k$, since the lower multiplicities account for at most $(k-1) Bm_T$ pairs. Each such $(U,z)$ defines a distinct direct motion $y\mapsto z-Uy$ with exactly that multiplicity of matches on $T$. Here $-U$ is still a rotation of the plane. Applying [Guth–Katz, Proposition 2.5](https://arxiv.org/pdf/1011.4105) on $T$ and summing dyadically gives
$$
 \frac{s m_T^2}{2}\ll
 \sum_{j\ge0:\,2^j k\le m_T}
           (2^j k)\frac{m_T^3}{(2^j k)^2}
       \ll \frac{m_T^3}{k}\ll Bm_T^2 .
$$
This proves the claim. In the translation-only case the bound holds as well. Thus outside the circle case, (2) gives $N\ge h_0/(2Ks)\ge n/L^{O(1)}$ original maps with one common orthogonal linear part $V$, possibly reversing orientation.

Write these maps as $x\mapsto Vx+z$ and join $x\in P$ to $z$ if the image is in $P$. The graph has density at least $\alpha$. Use the path argument again. It gives $|X|\ge\alpha n/4$, and along a walk from $x$ to $x'$ the four image points satisfy
$$
                         p_1-p_2+p_3-p_4=V(x-x').
$$
The images and $x$ recover the walk. Taking one witness pair per difference yields
$$
               |X-X|\ll n^4/(\alpha^7 n N^2)\le L^{O(1)} |X|.
$$
This proves (1).

For the dependence on parameters, put $D=\max(2,n/m,1/\alpha)$. The proof only requires $\alpha^2 n/2\ge 2$ and $\alpha n\ge 4$. We have $h_0\gg n/D^3$, $K\ll D^{36}$ by §2 and $B\ll K^{30}$ by (3) and $|A|\ge h_0/(2K)$. Thus the number of concentric circles or the ratio $|X-X|/|X|$ is at most $D^{O(1)}$. The common linear part occurs on $\gg n/D^{O(1)}$ original maps in the second case. In particular when $a=b=0$ none of these estimates loses any power of $L$.

## 4. What a small three-arm star would imply

Now use the conditional results in [orientation](../hinge-transfer/star/orientation.md), [algebraic carriers §7](../hinge-transfer/star/algebraic-carriers.md) and [all bridge trees](../hinge-transfer/star/all-trees.md). Write $N_\star(P)$ for the number of ordered length triples on labeled injective three-arm stars and $D_x(P)$ for the positive radius count at $x$. Work along a sequence $n\to\infty$ satisfying
$$
                        N_\star(P)=o(n^3/L^{3/2}).                \tag{4}
$$
Fix $0<b\le3/2$ and $\epsilon>0$. Suppose that on a fixed positive fraction $S$ of $P$ the outgoing counts $a_r(x)$ of arms of positive radius $r$ satisfy
$$
                  \sum_{x\in S,r}a_r(x)^2\ll n^2 L^{3/2+b-\epsilon}.      \tag{5}
$$
We allow a symmetric deletion of $O(n^2/L^\gamma)$ ordered arms within $S$ for fixed $\gamma>0$, counting only the remaining arms. For any fixed $1/2<r_0<5/6$ one can cover all but $o(n)$ points of $S$ by disjoint subsets $X$ satisfying
$$
 |X|\ge n/(16L^b),\qquad |X-X|\le L^C|X|,\qquad
                 D_x(P)\le n/L^{r_0}\quad (x\in X).                 \tag{6}
$$
Here $C$ is fixed independently of the number of subsets.

To prove this, the pin projection in [all bridge trees §4](../hinge-transfer/star/all-trees.md) first allows the loss of $o(n)$ points to impose the last condition globally on those retained. Remove $O(n/\sqrt L)$ points to ensure that every degree-two curve contains $O(n^{7/9})$ points, using [algebraic carriers §7](../hinge-transfer/star/algebraic-carriers.md) and $\max_x D_x(P)\ll n/\sqrt L$ from (4). By Markov discard another $O(n/L^{\epsilon/2})$ points so each remaining squared radial sum is $O(n L^{3/2+b-\epsilon/2})$.

Consider any fixed positive fraction of the remaining points. If at most $n/L^{12}$ nonidentity isometries match at least $n/(2L^b)$ of them, apply [orientation (2)](../hinge-transfer/star/orientation.md) on that fraction with $B=n/(2L^b)$ and these exceptional maps. Use the current size in the orientation estimate, comparable to $n$. The conic bound is sufficient. Take the symmetric family of retained lengths of multiplicity at most $n L^\xi$ there with $0<\xi<\min(\epsilon/20,1/100)$. Its normalized energy is $O(L^\xi)$, and its radial parameter is $R\ll L^{3/2+b-\epsilon/2}$. The four denominator contributions in that estimate are bounded respectively by constant multiples of
$$
 L^{4/3+5\xi/3},\quad L^{3/2-\epsilon/2+\xi},\quad
 L^{3/4+b/2-\epsilon/4+3\xi/2},\quad
 n^{-1/2}L^{6+\xi/2}+ L^{(5(3/2+b-\epsilon/2)-12+\xi)/2}.
$$
Each has a power saving below $L^{3/2}$. Hence (4) forces the family to have size $O(n^2/L^c)$ for some $c>0$. All other retained lengths number $O(n/L^\xi)$. Restoring the discarded arms gives the short-list hypothesis of [all bridge trees](../hinge-transfer/star/all-trees.md) on that fraction, contradicting (4).

Thus many isometries exist on every such fraction. Section 1 supplies (6), since a circle of size $n/L^C$ is impossible. To see uniformity in the covering claim, take a maximal disjoint collection with (6) and a sufficiently large fixed $C$. If a positive fraction were left along a subsequence, apply §§1–3 to that remainder. In those estimates the number of available maps exceeds $n/L^{12}$ and the match threshold is $n/(2L^b)$ in the original units. The proof gives $|X|\ge n/(8L^b)$ by using this absolute threshold in the final path argument. All the upper bounds for product sets and rotation counts in §§2–3 work with $n$ as an upper bound on the ambient size and $1/(2L^b)$ as a lower bound on the match density. The actual match threshold still enters the size estimate on $X$. This contradicts maximality.

## 5. Application to sets in translates of a progression

Suppose some fixed positive fraction $S$ lies in at most $\exp(L^{\eta'})$ arbitrary translates of a progression with a fixed number of complex generators and integer coefficients of magnitude at most $n^{C_0}$, with $C_0$ fixed. The generators can vary with $n$. Use any fixed
$$
               0<\eta'<1/(4+4C_{\rm p}),
$$
where $C_{\rm p}$ is the polylogarithmic pin exponent used in [arbitrary translates §6](../hinge-transfer/star/translated.md). Assume its inputs as well. If (5) on $S$ holds with exponent $11/6-\epsilon$ in place of $3/2+b-\epsilon$, then
$$
                        N_\star(P)\gg n^3/L^{3/2}.
$$

Otherwise (4) holds on a subsequence. Choose $0<b<1/3$ so close to $1/3$ that (5) holds with a strictly positive saving, then take $1/2+b<r_0<5/6$. A single set from (6) suffices. With $m=|X|$ we have $\log(2m)\sim L$. The coefficient bound is at most $m^{2C_0}$ and the strict margin in $\eta'$ allows the translate theorem to be applied at size $m$. It gives, for fixed $C'$,
$$
  \sum_{x\in X}D_x(X)\gg \frac{m^2}{\sqrt L\,(1+\log L)^{C'}}
                     \quad\text{while}\quad
  \sum_{x\in X}D_x(X)\le m n/L^{r_0}.
$$
These are incompatible by $m\gg n/L^b$. This proves the claim. The same argument works if $S$ instead satisfies the algebraic integer hypothesis of [finite degree §1](../hinge-transfer/star/finite-degree.md), using that result directly.

An unrestricted version of the estimate for $X$ in the preceding display, even with denominator $L^{1/2+o(1)}$ for sets of polylogarithmic doubling, would remove the arithmetic hypothesis in this application. No such estimate is proved here.

## 6. Sufficient hypotheses for all fixed graphs

**Constant match density and linearly many motions.** When $a=b=0$ it suffices to assume the motion hypothesis on $P$ alone, with no arithmetic or radial assumption. In this case §§1–3 recover the fixed-density structure discussed in [triangle inverse §2](../pin-scales/triangle-inverse.md). Under the [bounded-doubling pin argument](../pinned-604-additive-sets/bounded-doubling.md) this gives
$$
                \sum_{x\in P} D_x(P)\gg n^2/\sqrt L.
$$
Indeed the circle case gives a linear count at each pin on the circle, by circle intersection. In the other case $|X+X|\le |X-X|^2/|X|$ by Plünnecke–Ruzsa, so bounded doubling applies. The estimate persists inside every fixed positive fraction of the resulting subset. Thus [graph assembly](../pin-scales/graphs.md) gives $|\mathcal D_G(P)|\gg_G n^{v-1}/L^{k/2}$ for every fixed connected simple graph with $v$ vertices and $k$ bridges, using the extra rooted input there for graphs with cycles.

**A hereditary condition at lower densities.** For the same two ambient arithmetic hypotheses as in §5 there is also a direct criterion without a radial assumption. Fix $a\ge0$, $k\ge3$ and
$$
                        0\le b<1/(3(k-2)).
$$
Suppose that **in every fixed positive fraction** of $S$ there are $\gg n/L^a$ distinct isometries each matching $\gg n/L^b$ points of that fraction. Constants may depend on its relative size. Then the proposed sharp bound for any fixed connected simple graph $G$ with $v$ vertices and $k$ bridges is
$$
                       |\mathcal D_G(P)|\gg_G n^{v-1}/L^{k/2}
$$
with dependence also on the hypothesis constants. A matching upper bound forces bounded additive doubling on a positive fraction, subject to the same graph inputs as [all bridge trees §4](../hinge-transfer/star/all-trees.md).

Indeed work on any fixed positive fraction $F$ of $S$. Choose $1/2+b<r_0<1/2+1/(3(k-2))$. If only $o(n)$ pins there see $n/L^{r_0}$ radii into $F$ along a subsequence, remove those pins. The remaining maximum allows the same curve deletion as in §4, now costing $O(n/L^{r_0})$. Apply the motion hypothesis **on the remaining set**. Section 1 and the contradiction in §5 then apply. Thus a fixed positive proportion in $F$ have the required pin counts. This is exactly the hereditary pin input in [all bridge trees §4](../hinge-transfer/star/all-trees.md), applied to $S$. For $b=0$ the same hypothesis works for every fixed $k$, with $k\le2$ already covered by the earlier graph results.

**Constant match density with fewer motions.** Under either arithmetic assumption of §5 and $b=0$, the preceding graph conclusion for any fixed $k\ge3$ needs the motion hypothesis only on $S$ itself. In the circle case a positive fraction lies on at most $L^{O(1)}$ circles by §3, so [algebraic carriers §7](../hinge-transfer/star/algebraic-carriers.md) gives a linear maximum pin count on every fixed positive fraction of that subset. Applying the same result to the set of low pins shows a positive proportion has a linear count. In the other case $X$ in (1) is a positive fraction, with the same polylogarithmic doubling bound up to fixed factors in every further positive fraction. Thus the pin lower estimate of §5 holds on every such fraction. Apply it to a hypothetical half of low pins to see that at least half the pins exceed $n/L^{r_0}$ for any fixed $r_0>1/2$ and all sufficiently large $n$. This supplies the same hereditary input on $X$.

Condition (5) by itself and the unrestricted strong pinned problem remain separate issues. In particular (6) is a structural restriction on a hypothetical counterexample, without a contradiction in general.


## 7. Three bridges with arbitrary attachments

For **every fixed connected simple graph with three bridges**, we obtain the proposed sharp lower bound $|\mathcal D_G(P)|\gg n^{v-1}/L^{3/2}$ under either of the following conditions on a fixed positive fraction. Allow the symmetric deletion of §4 in both cases.

* The radial sum in (5) is $O(n^2 L^{3/2-\epsilon})$, with no arithmetic restriction on the points.
* The radial sum is $O(n^2 L^{11/6-\epsilon})$ under either arithmetic hypothesis of §5.

There is no restriction on where the three bridges meet their components. The path case already follows from [all bridge trees](../hinge-transfer/star/all-trees.md) by taking the graph itself as auxiliary path in a hypothetical counterexample. We give the additional argument when the bridge tree is a star. It uses the [dense rooted drawing input](../beyond-bridgeless/dense.pdf) in addition to the assumptions above.

Suppose along a sequence that the full count is $o(n^{v-1}/L^{3/2})$. Write $C$ for the entire central bridgeless component, of order $w$, and $J$ for $C$ with one leaf at each of the three specified attachments, allowing repeated attachments. By the good-root argument of [box localization §3](../hinge-transfer/star/box-local.md) on $S$, choose $V\subset S$ of size at least $0.9|S|$ good for all the outer components. Each leaf of a drawing of $J$ in $V$ can serve as the root of its outer component of size $h$, with $\gg n^{h-1}$ choices of its record even avoiding the bounded number of occupied positions. Fix one witness per partial record. Hence
$$
                 |\mathcal D_J(V)|=o(n^{w+2}/L^{3/2}).                 \tag{7}
$$

For the second condition fix $b,r_0$ as in §5. For the first set $b=0$ and choose any $1/2<r_0<5/6$. Only $o(n)$ pins in $V$ can see at least $n/L^{r_0}$ radii **into $V$**. Otherwise let $Y$ be the set of such pins. Draw $C$ with just the first two leaves on $Y$. Each record extends by $\gg n/L^{r_0}$ choices of the last arm into $V$. By (7), this graph with two bridges in series has $O(n^{w+1}/L^{3/2-r_0})$ records on $Y$. Since $3/2-r_0>2/3$, the auxiliary path input of [all bridge trees](../hinge-transfer/star/all-trees.md) gives a contradiction for the original graph. After discarding those pins, the same curve and radial deletions as in §4 are available on the remaining points. Denote this last set by $W$.

We explain why (7) gives the same power saving in the low multiplicity arm family as in §4. For the second condition first suppose the exceptional motion count is small, as specified in §4. Apply the orientation argument on $W$, whose size $N$ is comparable with $n$. Write $\lambda$ for the density of that symmetric family in $W^2$. We can assume $\lambda\ge L^{-1}$, as otherwise the required saving already holds. Use the minimizing arm weights $w_{xy}\in[0,2]$ of [orientation §2](../hinge-transfer/star/orientation.md). Their total is $\lambda N^2$. Let
$$
 d_r(x)=\sum_{y:\,|x-y|=r}w_{xy},\qquad
 D(x,x')=N^{-1}\sum_r d_r(x)d_r(x'),\qquad
 M=N^{-2}\sum_{x,x'\in W}D(x,x')^3.
$$
The geometric estimate in §§2–4 there bounds $M$ itself by a constant times the denominator of orientation (2), before converting it to a star count. Thus $M\ll L^{3/2-c}$ for some $c>0$ under the same hypotheses and exponent calculation as in §4.

There are $s\gg \lambda N$ vertices of $W$ with outgoing weight at least $\lambda N/2$, since each outgoing weight is at most $2N$. On these $s$ vertices choose $\gg s^w$ injective drawings of $C$ on which, at **each** attachment, the multiplicity for a given record and a given image of that attachment is $O_G(1)$. This follows by intersecting the dense families for at most three roots with small fixed loss, and holds trivially for $w=1$. Each drawing extends to weighted drawings of $J$ with total mass $\gg (\lambda N)^3$, since avoiding each occupied vertex costs at most two in a row. Sum the products of arm weights over drawings of each record before squaring.

For ordered pairs of selected core drawings with the same record, write $(x_i,x'_i)$ for the two images of attachment $i$. The weighted pairs of matching leaf choices cost at most
$$
            N^3\prod_{i=1}^3 D(x_i,x'_i)
                 \le \frac{N^3}{3}\sum_{i=1}^3 D(x_i,x'_i)^3.
$$
At a fixed $i$ and fixed $(x_i,x'_i)$ there are at most $O_G(s^{w-1})$ such core pairs. Choose the first drawing freely with this root and use the bounded rooted multiplicity for the second. Thus the sum of squared record masses is $O_G(s^{w-1}N^5 M)$. Cauchy–Schwarz gives
$$
            |\mathcal D_J(V)|\gg_G
            \frac{s^{w+1}\lambda^6 N}{M}
            \gg_G \frac{N^{w+2}\lambda^{w+7}}{M}.
$$
Inserting (7) forces $\lambda\ll L^{-c/(w+7)}$. This is enough for the short-list contradiction in §4, with the original graph as target.

Under the first condition [orientation (1)](../hinge-transfer/star/orientation.md) gives $M\ll L^{4/3+5\xi/3}+L^{3/2-\epsilon/2+\xi}$ directly after the Markov deletion, independently of all motion counts. This completes that case.

Under the second condition there must consequently be many rich isometries on $W$. Sections 1–3 give a subset $X$ as in (1). Since $D_x(X)\le D_x(V)<n/L^{r_0}$ there, §5 gives the final contradiction. In particular the use of a dense rooted family here allows restriction of the **whole** central component to the good outgoing rows. The loss is only a fixed power of the arm density.

[Finite checks](check_rich_motions.py) · [Results](rich-motions-results.txt)
