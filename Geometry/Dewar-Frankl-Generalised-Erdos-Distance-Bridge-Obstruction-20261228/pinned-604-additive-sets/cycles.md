# Equal cycle records and a reduction to sets with small difference sets

28 December 2026 · Research draft for independent review

For a planar set $P$ of $n$ points put $L=\log(2n)$. A drawing is an injective assignment to the labeled vertices. A record lists all edge lengths in a fixed order. Write $F_G(P)$ for the number of records and $E_t(P)$ for the number of ordered pairs of drawings of the cycle $C_t$ with the same record. Both starting vertices are free.

## Results and dependencies

1. Suppose every zero set of a nonzero real polynomial of degree at most two contains at most $C n^{1-\beta}$ points of $P$, for fixed $0<\beta\le1$ and $C$. Let $k_g$ count the points of $P$ that the isometry $g$ maps into $P$. For each fixed $t\ge3$ we propose
   $$
    E_t(P)=\sum_{g:k_g\ge t}(k_g)_t+
                      O_{t,C,\beta}(n^{t+1-\eta}L^{t-1}),                 \tag{1}
   $$
   where $\eta=\min(\beta/2,1/5)$, $(k)_t=k(k-1)\cdots(k-t+1)$ and the sum includes both orientations. The noncongruent pairs have a power saving. Sections 1–2 use the [equal-distance operator theorem](../beyond-bridgeless/operator.tex) and classical motion bounds. We adapt the hyperplanes of [Dense families, §3](../beyond-bridgeless/dense.tex) to different starting points. No recent pinned or ordinary distance theorem is required.
2. Under the same curve cap, $F_{C_t}(P)\le K n^{t-1}$ with $1\le K\le L^A$ for fixed $A$ forces a subset of at least $0.9n$ points with difference set of size $O((2K)^{O_t(1)}n)$. This works even on a family of at least $0.999n^t$ cycle drawings. Section 3 uses the group argument of [Repeated triangles](../pin-scales/triangle-inverse.md).
3. Let $G$ be a fixed connected simple graph with $v$ vertices, **at least one cycle** and $k\ge1$ bridges. Without a curve hypothesis, suppose
   $$
                      F_G(P)\ll n^{v-1}L^{-k/2}.                     \tag{2}
   $$
   Subject to the inputs in §4, some $S\subseteq P$ satisfies
   $$
             |S|\gg n,\qquad |S-S|\le |S| L^{O_G(1)}.               \tag{3}
   $$
   This uses the proposed polylogarithmic pin bound of Zou, the dense rooted drawing argument and the bounded-degree curve result. It does not require the Price compression argument.
4. Assuming additionally the arithmetic inputs of §§5–6, the **sharp lower bound** $F_G(P)\gg n^{v-1}L^{-k/2}$ and the bounded-doubling inverse under (2) follow for all these graphs on the two arithmetic classes in §6. No radial moment, ordinary distance or initial doubling hypothesis is required in that corollary. For arbitrary planar sets the step from (3) to sufficiently many radii remains open here.

Section 5 also improves the sufficient hereditary pin and displacement list exponents for **every graph with at least five bridges**, trees included. All graph conclusions after §3 are conditional. The full strong pinned question [Erdős 604](https://www.erdosproblems.com/604) remains open in this work.

## 1. A bound on the exceptional comparisons of a cycle

Use the symmetric matrix on ordered pairs of points
$$
       A_{(a,b),(x,y)}=\mathbf1_{|a-x|=|b-y|>0},
       \qquad D=A\mathbf1.
$$
The operator input is $\|A\|\ll nL$. Thus $\sum D^2\ll n^4L^2$ and the total number of paired paths of length $i$ with matched lengths is at most $n^2\|A\|^i$. All walk estimates may include repetitions.

Set $\eta=\min(\beta/2,1/5)$. By a cyclic shift common to both drawings, arrange that the starting pair $(x_0,y_0)=(a,b)$ has **largest $D$ on the cycle**. This costs at most a factor $t$ in an upper bound. Write $d=D(a,b)$, $j=t-2$. We treat $t\ge4$ in the comparison argument. For $t=3$ equal records already imply congruence, including for collinear triples. A paired prefix from $(a,b)$ up to its position $u=(x_j,y_j)$ now obeys
$$
       (A^j)_{(a,b),u}\le\|A\|^{j-2}\sqrt{dD(u)}
                        \le \|A\|^{j-2}d,                            \tag{4}
$$
since the squared norm of each column of $A$ is its degree and only $D(u)\le d$ is needed. The matrix power can count unrestricted walks to such $u$.

Put
$$
 h=(x_j-a,y_j-b),\qquad z=(x_{j+1}-a,y_{j+1}-b).
$$
The form $Q(X,Y)=|X|^2-|Y|^2$ on $\mathbb R^4$ has polar form $B((X,Y),(U,V))=X\cdot U-Y\cdot V$. The two closing edges require
$$
 z\in\mathcal Z_{ab}=\{(x-a,y-b):x,y\in P,\ |x-a|=|y-b|>0\},
 \qquad Q(z-h)=0.
$$
Thus $|\mathcal Z_{ab}|=d$. Choose a local threshold
$$
                    T=T_{ab}=n^{-\eta}\max(n,d).
$$
We can allow $O(T)$ exceptional final choices per paired prefix. Over **all** starting pairs their total cost is at most a constant times
$$
 \sum_{a,b} T_{ab}(A^j\mathbf1)_{(a,b)}
 \le n^{-\eta}(n^2+\|D\|_2)\|A^j\mathbf1\|_2
 \ll_t n^{t+1-\eta}L^{t-1},                                          \tag{5}
$$
using $\|\mathbf1\|_2=n$. This allows the lists below to have size controlled independently of how large $d$ is.

### Unequal radii at the penultimate position

If $Q(h)\ne0$ then $w=h/Q(h)$ determines $h=w/Q(w)$, and all final choices lie in $H_w=\{z:B(z,w)=1/2\}$. We claim that for each $(a,b)$ the number of possible **pairs** $h$ with at least $T$ final choices is
$$
                            O((d/T)^4)=O(n^{4\eta}).                 \tag{6}
$$

Every affine two-plane $\Pi\subset H_w$ meets $\mathcal Z_{ab}$ in $O_C(n^{1-\beta})$ points. Consider the projection onto the first two coordinates.

* At rank two, $\Pi$ is the graph of an affine map. On that graph $Q$ becomes a polynomial in the first coordinates of degree at most two. It cannot vanish identically. Otherwise $B$ would vanish on pairs of points of $\Pi$ by taking their midpoints, and $Q$ would vanish on its linear span. The span has dimension three since $\Pi$ misses zero. Projection onto the first two coordinates is injective on a subspace where $Q$ vanishes, which is impossible in dimension three. Thus the curve cap applies after translation.
* At rank one there are $O_C(n^{1-\beta})$ admissible first coordinates on a line. Over each, the second coordinates lie on an affine line and a circle, giving at most two choices.
* At rank zero the first coordinate is fixed and the second lies on a circle, so the cap applies again.

Since $\eta<\beta$, this occupancy is less than $T/2$ for large $n$. If $H_w$ has at least $T$ choices, at least $cT^4$ ordered quadruples span it by successive selection outside the previous affine span. Each determines $w$ uniquely by nondegeneracy of $B$ and the fixed right side. This proves (6).

Each exceptional $h$ determines the actual pair of positions $u$ at $j$. Apply (4) to these endpoints, using at most $d$ final choices for each prefix. The cost is bounded by a constant times
$$
 n^{4\eta}\|A\|^{j-2}\sum_{a,b}D(a,b)^2
 \ll_t n^{t+4\eta}L^{t-2}
 \le n^{t+1-\eta}L^{t-2}.                                            \tag{7}
$$
All smaller intersections are paid for by (5).

### Equal radii at the penultimate position

If $Q(h)=0$, equality of the two Gram matrices for $h,z$ gives an orthogonal map from their first projections to their respective second projections. With $a\mapsto b$ this gives an isometry $g$ matching positions $0,j,j+1$. There are at most two choices given the correspondence at $j$ since $x_j\ne a$. Each element of $\mathcal Z_{ab}$ lies on exactly two orthogonal graphs. Consequently the list of maps matching at least $T$ elements of $\mathcal Z_{ab}$ has size $O(d/T)=O(n^\eta)$ and depends only on $a,b,P$. For the maps outside the list there are at most $2T$ final choices per prefix, covered by (5).

If a listed map does not match the whole drawing, there is an $i$ with $2\le i\le j$ for which it matches positions $i,\ldots,j+1$ but misses position $i-1$. Count all paired prefixes through $i-1$, then choose the listed map. The point $x_i$ lies on the perpendicular bisector of $x_{i-1}$ and $g^{-1}y_{i-1}$, two distinct points. The later first positions may be arbitrary and their partners are determined. For each $i$ the cost is at most
$$
       O_{t,C}(n^2(nL)^{i-1} n^\eta n^{1-\beta} n^{t-1-i})
       =O_{t,C}(n^{t+1-\beta+\eta}L^{i-1}).
$$
This fits the claimed error since $2\eta\le\beta$. Summing (5), (7) and these terms bounds all noncongruent comparisons.

## 2. The contribution of congruent drawings

Every congruent comparison contributes once to $\sum_g(k_g)_t$, except for collinear drawings which contribute twice. The number of collinear congruent comparisons is at most
$$
        O_{t,C}\left(n^3L\,(n^{1-\beta})^{t-2}\right).
$$
Choose a comparison of the first directed edges in $\mathbf1^\top A\mathbf1\ll n^3L$ ways, then one of two motions and all other first points on the determined line. This proves (1).

By [Guth–Katz, Proposition 2.5](https://arxiv.org/pdf/1011.4105) the number of motions with $k_g\ge u$ is $O(n^3/u^2)$ for $2\le u\le n$, using the union with a reflected copy for the reversing orientation. The contribution through richness $B$ is $O_t(n^3 B^{t-2})$ by geometric summation. In particular $E_t(P)\ll n^{t+1}$ under the curve hypothesis, without deleting any drawings. A dense family of drawings therefore has $\gg n^{t-1}$ records by Cauchy–Schwarz. If all nonidentity motions match at most $B$ points, the sharper bound is
$$
             E_t(P)\ll n^t+n^3 B^{t-2}+n^{t+1-\eta}L^{t-1}.
$$

The calculation concerns collision counts. It does not imply that almost all drawings have only congruent competitors. Even one noncongruent competitor per drawing could fit the error term.

## 3. An inverse for almost all cycle drawings

Suppose $\mathcal F$ contains at least $0.999n^t$ cycle drawings and uses at most $K n^{t-1}$ records as above. Take **any** family $U$ of at least $0.01 n^2$ directed nonloop edges. At least $0.008n^t$ drawings in $\mathcal F$ start in $U$ for large $n$. Their matching pairs number $\gg n^{t+1}/K$ by Cauchy–Schwarz. Removing the noncongruent comparisons of §1 leaves the same lower order since $K\le L^A$.

Let $u_g$ count edges of $U$ taken back to $U$ by $g$. The contribution of $g$ is at most $u_g k_g^{t-2}$. By §2, dropping motions with $k_g<c n/K$ costs at most $O_t(c^{t-2}n^{t+1}/K)$ for small fixed $c>0$. There are $O_t(n K^2)$ remaining motions. Those with $u_g<c' n^2/K^3$ cost at most $O_t(c'n^{t+1}/K)$. Choosing both constants sufficiently small leaves $\gg_t n/K$ motions having both lower bounds.

Use [the group lemma in Repeated triangles, §1](../pin-scales/triangle-inverse.md), with parameter a constant multiple of $2K$. It supplies $\gg n/(2K)^{O_t(1)}$ of **these motions** with one common linear part or in a coset of rotations about one point. In the latter case, sum their point matches, excluding the single possible source sent to the center. Some source then has $\gg n/(2K)^{O_t(1)}$ different images on one circle, contrary to the curve cap for large $n$. In the former case sum $u_g$ over this subfamily. Some fixed edge of $U$ has $\gg n/(2K)^{O_t(1)}$ distinct images in $U$ with the same displacement, since the linear part is fixed.

Take $U$ to be the edges whose displacement has fewer than this many representations on the whole set, using a uniform smaller constant. Then $|U|<0.01 n^2$. The remaining differences, including zero, form a list $V$ of size $\ll n(2K)^{O_t(1)}$. Discard every $x$ having more than $n/4$ differences $x-z$ missing from the list. At least $0.96n$ points survive in $S$. For any $x,y\in S$ at least $n/2$ choices of $z$ give distinct pairs $(x-z,y-z)\in V^2$. Each pair of vectors fixes $x-y$, so
$$
                 |S-S|\le 2|V|^2/n\ll n(2K)^{O_t(1)}.
$$
This proves the stated inverse. The use of a fixed exceptional fraction is intentional. No rate in the dense drawing theorem is needed for the next application.

## 4. A cyclic graph with bridges forces (3)

In this section we assume three further inputs.

* [Dense families, Theorem 1 and the open-path argument](../beyond-bridgeless/dense.tex), including its weak pinned input. In a fixed bridgeless component rooted at one vertex, one can retain all but an arbitrarily small fixed fraction of assignments with bounded multiplicity given the record and root position. Open paths have the corresponding statement with both endpoint positions given.
* [Algebraic carriers, §7](../hinge-transfer/star/algebraic-carriers.md). If $\Delta=\max_x D_x$ on a planar set, where $D_x$ denotes the number of positive radii at $x$, deleting $O(\Delta)$ vertices reduces every degree-two curve occupancy to $O(\Delta^{7/9})$.
* The polylogarithmic aggregate estimate used in [Weighted neighborhoods, §1](../hinge-transfer/star/weighted.md), attributed there to [Zou v1, Corollary 1.2](https://www.proofforum.org/abs/PF:2026.000053). On every planar set $Y$ of size $m\ge2$ assume $\sum_{x\in Y}D_x(Y)\gg m^2/\log(2m)^{C_{\rm p}}$ for a fixed exponent, which we enlarge to at least one.

Start on **any fixed positive fraction** of $P$, so the conclusion (3) can be obtained inside it. Relabel the size by $n$ throughout, with fixed factors absorbed. Under (2) one can first pass to a fixed positive fraction on which every pin has $O(n/\sqrt L)$ internal radii. Here is the argument of [Popular vectors, §3](../hinge-transfer/star/popular-vectors.md). Delete the bridges, leaving $k+1$ bridgeless components. On a common set of at least $0.9n$ good roots, any component of order $w$ rooted at any required vertex has $\gg_G n^{w-1}$ records with all other positions in any prescribed pool of size at least $n/4$, even avoiding boundedly many other points. Indeed intersect the dense families with sufficiently small fixed losses and discard roots losing too many assignments by averaging. The pool condition before losses gives at least $(n/4-O_G(1))^{w-1}$ assignments. Singletons have one empty record.

Beginning with those roots, take $k$ successive pools, keeping at each step the current pins seeing at least $Hn/\sqrt L$ radii into the current pool. If some step loses at least $n/(4k)$ points, the lost pins give the desired fraction. Otherwise every pool has size at least $n/2$. Place the first component in the smallest pool at a good root. Work outward along the component tree, using one larger pool per bridge, choosing a new radius at the attachment and then placing the next component with its other vertices in that larger pool. The new root belongs to the good roots. Bounded exclusions preserve at least half the radius choices for large $n$. Fix one placement per choice before extending. This gives $\gg_G H^k n^{v-1}L^{-k/2}$ records, contradicting (2) for sufficiently large fixed $H$.

Apply the curve deletion input on the resulting fraction. Only $o(n)$ points are lost. From now on every degree-two curve has occupancy $O(n^{7/9})$.

Choose any cycle $C_t$ in $G$, and let $B$ be its component after bridge deletion, of size $w$. We need many extensions of **almost every cycle drawing** in an inner pool. To arrange the other components, build nested pools $P_0\supseteq\cdots\supseteq P_{2k}$, beginning with the current set. Each has size $\gg_G n$. At step $i\ge1$ keep a positive fraction of pins $x\in P_{i-1}$ having
$$
                    D_x(P_{i-1})\gg_G n/L^{C_{\rm p}}.
$$
Indeed if half failed for a sufficiently small constant, applying the aggregate bound to the failing half contradicts monotonicity of the radius count. Require also the good rooted property for all components with other positions in $P_{i-1}$. The dense rooted input on $P_{i-1}$ permits arbitrarily small fixed losses. All choices of constants may depend on the previous fixed fractions.

Write $Y=P_{2k}$, $m=|Y|$. Begin the ear construction of [Dense families, §5](../beyond-bridgeless/dense.tex) with the entire cycle already placed. While vertices remain, a component of the unplaced part of $B$ has at least two edges to the placed part by bridgelessness. Join the new endpoints of two such edges by a simple path, allowing a single new vertex. This adds an open path between old vertices or a cycle at one old vertex. Stop after all vertices are used and retain all remaining edge labels as well. For each step impose the open-path or rooted cycle family on $Y$ with sufficiently small fixed losses. A union bound, including collisions of vertices, gives at least $(1-10^{-4})m^w$ retained drawings of $B$ with bounded multiplicity given the **entire starting cycle placement** and the full local record. Each extension step has boundedly many choices once the preceding vertices are given.

Hence at least $0.999m^t$ cycle drawings admit at least $m^{w-t}/2$ retained extensions, giving $\gg_G m^{w-t}$ records per such placement. This includes $B=C_t$. Choose one such placement for each of their cycle records. For each extension record choose one witness. Extend it by the remaining bridges, working outward. From a current attachment in $P_i$ use $\gg n/L^{C_{\rm p}}$ radii into $P_{i-1}$, select one fresh endpoint per radius, then root the new component of order $w'$ there with $\gg n^{w'-1}$ records into $P_{i-2}$. Each bridge consumes two levels and at most $v$ occupied positions must be avoided. Different choices at their first differing step are distinguished by the final labeled coordinates.

If the selected cycle drawings have $H_t$ records, this proves
$$
             H_t\, n^{v-t} L^{-kC_{\rm p}}
                    \ll_G F_G(P),\qquad
             H_t\ll_G m^{t-1} L^{k(C_{\rm p}-1/2)} .
$$
The second bound uses (2), with its fixed constant understood. Since $m\asymp n$, §3 on $Y$ with $\beta=2/9$ now proves (3).

## 5. Using one ordinary distance as the first bridge

Here and in §6 assume the [short-list theorem for all bridge trees](../hinge-transfer/star/all-trees.md) with its stated dependencies, including the modified intermediate arguments of [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and the Zou and dense drawing inputs. Its hypothesis is a list of $O(n/L^\gamma)$ lengths covering all but $O(n^2/L^\gamma)$ ordered pairs in a fixed positive fraction, for some fixed $\gamma>0$. Its conclusion is the sharp lower bound and, under (2), a bounded-parameter arithmetic box on a fixed positive fraction, hence bounded additive doubling there. We have not independently verified those inputs here.

For **any** fixed connected simple $G$ with $k\ge2$ bridges, the same conclusion follows if, on every fixed positive fraction of the starting set, a positive proportion of its pins see $\gg n/L^r$ radii into that fraction, with
$$
                  \tfrac12\le r<\frac{k}{2(k-1)}.                    \tag{8}
$$
Fixed constants can depend on the relative sizes. As before, any initial fixed positive fraction suffices as the starting set.

Assume (2), since otherwise the lower bound already holds. Use the nested pools in §4 with $r$ in place of $C_{\rm p}$, imposing the dense rooted property with losses smaller than the high pin proportion. Let $V=P_{2k-1}$ and $D(V)$ count all ordinary distances on it. On one chosen bridge place **one arbitrary witness per ordinary distance**, with both ends in $V$. Root both incident components at those positions, keeping all other vertices in $P_{2k-2}$ and avoiding collisions. From there, each of the remaining $k-1$ bridges consumes two levels, providing $\gg n/L^r$ lengths and a new rooted component. Thus
$$
       D(V)\, n^{v-1-k}(n/L^r)^{k-1}\ll_G F_G(P),
       \qquad D(V)\ll n/L^{k/2-(k-1)r}.
$$
The exponent is positive by (8), so the short-list theorem applies on $V$. For $k=1$ the same argument needs only good roots and yields $D(V)\ll n/\sqrt L$ directly. Taking the upper multiple in (2) to be one proves the lower bound.

For $k\ge5$ the threshold in (8) improves $1/2+1/(3(k-2))$ from [All bridge trees, §4](../hinge-transfer/star/all-trees.md) by $(k-4)/(6(k-1)(k-2))$. For example five bridges permit $r<5/8$ in place of $r<11/18$. The two thresholds agree at $k=4$, and the earlier three-bridge tests are stronger at $k=3$.

Two useful sufficient hypotheses at $k\ge5$ are as follows. Again either can be imposed on an initial fixed positive fraction.

* After deleting $O(n^2/L^\gamma)$ ordered pairs for fixed $\gamma>0$, assume the sum of squares of the remaining pin-radius multiplicities is $O(n^2 L^r)$ with (8). This persists on each fixed positive fraction with changed constants. There are $\gg n^2$ remaining pairs there, so Cauchy–Schwarz gives $\gg n^2/L^r$ pin-radius incidences. More precisely a positive proportion of pins have both $\gg n$ remaining targets and squared sum $O(nL^r)$ by averaging, hence the required pin counts by Cauchy–Schwarz at each pin.
* Suppose $O(nL^B)$ displacement vectors cover all but $O(n^2/L^\gamma)$ ordered pairs for fixed $\gamma>0$ and $B<k/(2(k-1))$. Choose $r$ as in (8) with $r>B$, and $0<a<r-B$. If in some fixed positive fraction at least half the pins see fewer than $n/L^r$ radii there, let $X$ be those pins. On $X^2$ discard the missing pairs, loops, and vectors occurring fewer than $n/L^{B+a}$ times. This last deletion costs $O(n^2/L^a)$ pairs. Each surviving length occurs at $n/L^{B+a}$ or more distinct pins by taking just one vector. Thus the lengths number at most $n/L^{r-B-a}$, giving the short-list hypothesis on $X$. Otherwise (8) applies. Formally one may argue on a putative counterexample sequence, passing to a subsequence in the first case if the exceptional fraction recurs at some fixed positive density. This improves [Larger displacement lists, §3](../hinge-transfer/star/reduction.md).

## 6. Consequence on arithmetic sets

Return to a graph with a cycle and $k\ge1$ bridges. Suppose a fixed positive fraction of the planar points satisfies either one of the following after a similarity, with fixed parameters.

* Its points lie in a common number field of degree at most $d_0$, their conjugates have modulus at most $n^{C_0}$, and each point has a positive integer multiplier at most $n^{C_0}$ making it integral. The multipliers may vary by point.
* It is covered by at most $\exp(L^\theta)$ arbitrary translates of the progression of integer combinations of $r_0$ complex generators with coefficients of absolute value at most $n^{C_0}$, where $\theta<1/(4+4C_{\rm p})$. The generators can vary with $n$.

In addition to the preceding inputs assume [Finite degree](../hinge-transfer/star/finite-degree.md) and [Arbitrary translates, §6](../hinge-transfer/star/translated.md), including the individual-denominator extension there for the first case and the specialization argument for the second. We obtain the proposed sharp lower bound $F_G(P)\gg n^{v-1}L^{-k/2}$, and the bounded-box inverse under (2).

Indeed under (2) apply §4 within the specified fraction. The subset $S$ in (3) and every fixed positive fraction $X$ of it have
$$
               1+\log(|X-X|/|X|)=O(\log L).
$$
The arithmetic hypotheses persist there, enlarging $C_0$ by a fixed amount and using the strict margin in $\theta$ to absorb the change in size. The stated arithmetic pin inputs therefore give
$$
        \sum_{x\in X}D_x(X)\gg n^2/(\sqrt L\, (1+\log L)^{C'})
$$
for some fixed finite $C'$. Applying this also on any hypothetical half of low pins in $X$ gives the hereditary pin hypothesis for any fixed $r>1/2$. Choose $r$ satisfying (8) and finish by §5, using its direct version when $k=1$. The same proof works for any hereditary class with a pin lower bound $n^2/L^{1/2+o(1)}$ on sets with difference ratio bounded by any fixed power of $L$.

**Open step.** Can one prove that last pin estimate for arbitrary planar points with polylogarithmic difference ratio? Even a fixed exponent strictly below $k/(2(k-1))$ in place of $1/2+o(1)$ would suffice for a given $k\ge2$. The cycle argument has no starting subgraph on a tree. It gives no reduction to polylogarithmic doubling for trees.

## Exact checks

Run [check_cycles.py](check_cycles.py) with Python 3.10 or later and assertions enabled. Compare with [cycles-results.txt](cycles-results.txt). The checks separate congruent, collinear and noncongruent cycle comparisons, compare the congruent counts with motion sums, and verify the hyperplane and bisector identities and exponent margins. The final two numeric columns split noncongruent collisions by unequal or equal penultimate radii after choosing the starting index of §1. They do not establish asymptotic estimates or certify the cited inputs.
