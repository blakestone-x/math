# Localizing the rank calculation on a cluster of target sites

**28 December 2026 · Proposed improvement for independent review**

[Plane guide](README.md) · [Pin rank](pin-rank.md) · [Sampled axes](sampled-axes.md) · [Checks](check_cluster_rank.py) · [Output](cluster-rank-results.txt)

## 1. A power saving for arbitrary planar sets

Let $P$ be any set of $n\ge3$ points in the real plane. Write $D_x$ for the number of positive distances from $x$ into $P$, and $\rho=n^{-2}\sum_xD_x$. Use the nullity $r_1(B)$ of [Pin rank](pin-rank.md) (PR), the dimension of the space of fields $v:B\to\mathbb R^2$ satisfying
$$
       (x-y)\cdot(v_x-v_y)=(x-z)\cdot(v_x-v_z)
          \qquad (x,y,z\in B,\quad |x-y|=|x-z|>0).
$$

**Claim.** There are absolute constants $c_0,c_1>0$ such that for $\rho\le c_0$,
$$
       B=\{x\in P:D_x\le c_1n\},\qquad
       \boxed{\displaystyle r_1(B)\ll n^{1/4}\log^5(2n).}                  \tag{1}
$$
The same bound holds for the transcendence degree over $\mathbb Q$ of the real coordinates of $B$, by the derivation argument of PR §1.

In particular, if the maximum pin count is $o(n)$ then (1) holds on **all** of $P$. If the pin sum is $o(n^2)$ it holds on a set of size $(1-o(1))n$. This gives a power improvement on the $n^{1/3}$ scale of [Sampled axes](sampled-axes.md) at fixed small $\rho$, including a power improvement in the range $\rho\asymp1/\sqrt{\log n}$ of the strong [Erdős 604](https://www.erdosproblems.com/604) question. One can still use the better of these results and PR for smaller $\rho$.

The main step uses **high even moments** of the scaled Gram matrix in PR. A large nullity forces a graph of repeatedly compared targets to have many edges inside a small set. We can then sample the witnesses for a reflection just inside that set. A direct count of distinct newly recovered sites removes the need to control the variance of the number of activated edges at any given site.

## 2. Comparisons and a target for recovery

Use
$$
              L=\log(2n),\qquad T=\lfloor c\sqrt n/L^6\rfloor
$$
for a small fixed $c>0$ specified by the estimates below. It suffices to work at sufficiently large $n$. Fix a sufficiently large **constant** integer $k$. Take $c_1$ small for the last step of this section, and $c_0$ sufficiently small in terms of both constants. Thus $|B|\ge0.99n$.

As in [Seed sites §2](seed-pins.md) and PR §3, there is $A\subseteq B$ of size at least $0.95|B|$ such that for each $y\in A$ at least $0.9|B|$ pins in $A$ see $y$ on a positive circle containing at least $2k+1$ targets in $A$. Indeed the deletion proof in Seed sites works with $2k+1$ in place of its threshold if $(2k+1)\rho n^2\le10^{-4}|B|^2$. At every such pin and circle take from each target its first $k$ successors and first $k$ predecessors. This gives ordered triples $(x,y,z)$, symmetric in the targets, with at most $2k$ choices for $z$ per arm $(x,y)$. The total is at least $0.83\cdot 2kn^2$. Put
$$
             d_{yz}=\#\{x:(x,y,z)\text{ is chosen}\},
             \qquad \sum_z d_{yz}\le 2kn .
$$

An input is a site required to have zero velocity. To bound $r_1(B)$ it suffices to force zero on $T$ sites of $A$ using $O(n^{1/4}L^5)$ inputs from $B$. Indeed, use the last growth argument of PR §6 with initial size $t_0\ge T$ and batches
$$
                  s_i=\lceil C\sqrt{n/T}\,2^{-i}\rceil .
$$
For clarity, [Seed sites §§2–3](seed-pins.md) supplies either a fixed positive fraction $\gamma n$ of known sites or a next size $t_{i+1}\gg n(s_it_i/n)^2$, at cost at most $2s_i$ inputs. The constant allows for using $|B|$ in that argument. Two distinct bisectors with known endpoints through one pin force its velocity to vanish. Taking $C$ large gives $t_{i+1}/T\ge8\cdot4^{-i}(t_i/T)^2$ at continuing steps, hence only $O(\log\log(3n))$ steps. The cost is $O(n^{1/4}L^3)$. For $c_1<\gamma/4$ each remaining pin of $B$ sees at least three known sites on a positive circle, so its velocity vanishes too. Therefore restriction to the input sites is injective on the velocity space. Each input costs at most two dimensions.

We shall use the following rule. Color a pair of distinct targets by its perpendicular bisector. Each color is a matching. If the axis has at least two pins of $B$, one pair of that color with both velocities zero allows us to propagate zero along **every** pair of that color. Indeed all pin velocities on the axis are then parallel to the axis. For a target pair $y,z$ of that color with $v_y=0$, the linearized equalities imply $(x-z)\cdot v_z=0$ for each pin $x$ on the axis. Two such vectors are independent since $z$ lies off the line.

## 3. Sampling inside a set with many edges

Consider a graph on $N$ vertices of $A$ with edges $yz$ satisfying $d_{yz}\ge H$, where $2\le H\le\sqrt n$. It need not contain all such edges. Suppose it has at least
$$
                              \eta N n/H                                  \tag{2}
$$
unordered edges. Here $\eta>0$ can tend to zero. The number of colors is at most $C_* n^2/H^3$ for an absolute $C_*\ge1$, by the real Szemerédi–Trotter theorem as in [Consecutive chords §2](arcs.md).

Use the real thresholds
$$
                    d=\frac{\eta n}{4H},\qquad
                    w=\frac{\eta N H^2}{8 C_* n}.
$$
Iteratively delete vertices of remaining degree less than $d$ and colors with fewer than $2w$ remaining edges. These deletions cost at most $Nd+2w C_* n^2/H^3$ edges altogether, since each vertex or color is removed at most once. A nonempty graph remains. Suppose $d\ge 2T$ and $w\ge 2$. For each surviving edge $e$ fix $W=\lfloor w\rfloor$ other edges of its color as possible witnesses.

Choose a sufficiently large absolute $K$ and set
$$
             s=\left\lceil\frac K\eta\sqrt{N/H}\right\rceil,\qquad
             p=s/N .
$$
When
$$
                         T(2p+Wp^2)\le 1/2,                                \tag{3}
$$
we can reach $T$ known sites at cost $O(1+sL)$ inputs. In particular $2\le s\le N$ in the applications. To see the lower bound, (2) gives $N\ge 2\eta n/H$ and the row sums of $d_{yz}$ give $\eta\le k$. Increase $K$ if necessary.

Start with one vertex of the pruned graph as input. Suppose $t<T$ of its vertices are already known. Sample a uniform $s$-subset of the original $N$ vertices as new inputs. For each known $y$, unknown neighbor $z$ in the pruned graph and witness edge $f$ of $yz$, count a success when both ends of $f$ are sampled and **no other choice** at this same $z$ has its witness sampled. We include the other choices at the same $y$ among the competitors.

The witness is sampled with probability $s(s-1)/(N(N-1))\ge p^2/2$. Given this event, for each of the at most $t$ possible known neighbors of $z$, at most two competing witnesses meet $f$ and none meet it in both vertices. Indeed the lists are matchings, and different neighbors at $z$ give different colors. Each competitor meeting $f$ costs at most $p$ conditionally, and one disjoint from $f$ costs at most $p^2$, by sampling without replacement. Thus (3) gives success probability at least $p^2/4$. Each success forces zero velocity on $z$, and successes count **distinct** new $z$.

Consequently the expected number of newly known vertices is at least
$$
            t(d-t)W p^2/4\ \ge\ t d w p^2/16\ \ge\ t
$$
for sufficiently large $K$ by the formulas above. We can double until reaching $T$, proving the assertion. Concentration of all the successes at just one old vertex would be harmless.

## 4. From a large nullity to an even moment

First suppose at least $0.80\cdot 2kn^2$ chosen triples have $d_{yz}\le T$. Use these triples to form the scaled matrix of PR §§2–3. We recall the details needed here.

* Repeatedly delete sites occurring as first target in fewer than $0.01\cdot 2kn$ remaining triples, and remove all triples using them in any role. Each deletion costs at most $1.02\cdot 2kn$ triples by symmetry and the pin bound. At $\lfloor n/2\rfloor$ deletions the lower bound on remaining triples would exceed $2k$ times the square of the remaining site count. Thus the surviving set $A'\subset A$ has size at least $0.4n$.
* Assign each ordered linearized row to its first target. Its coefficient there is $y-x$. Each direction accounts for $O(\rho kn)$ such rows, since a pin with at most $\rho n$ distances shows that any line has at most $2\rho n+1$ points. Thus we can keep $m\gg kn$ disjoint pairs of rows assigned at each site with independent coefficients there. No row is assigned twice.
* The block scaling in PR §2 gives a matrix of the same rank whose Gram matrix $G$ has diagonal blocks $I_2$, while each row of the scaled matrix has squared norm at most $2/m$. This uses only the independent assigned pairs. Let $r=\dim\ker G$. Then $r_1(B)\le r$, since any pin of $B$ outside $A'$ sees at least three sites of $A'$ at one positive distance and its velocity is determined by their velocities. We use this injectivity before scaling.

Write $F=I-G$. Decompose the off-diagonal blocks by the roles of the two columns' sites in each row contribution. Let $F_0$ take the pin–target terms. For dyadic $1\le H\le T$ let $F_H$ take the target–target terms with $H\le d_{yz}<2H$. All the matrices are symmetric. A pin–target pair occurs in at most $8k$ rows and a target–target pair at most $2d_{yz}$ times. Hence $\|F_0\|_F=O(1)$ in Frobenius norm, and
$$
                \|(F_H)_{yz}\|_{\rm op}\ll H/(kn).
$$
Each estimate follows from the row norm bound on a single outer product.

Assume $r>n^{1/4}L^5$, as otherwise (1) holds. For the orthogonal projection $\Pi$ onto $\ker G$, $\operatorname{tr}(\Pi F)=r$ and $|\operatorname{tr}(\Pi F_0)|\ll\sqrt r$. Thus for some $H$,
$$
                       \operatorname{tr}(\Pi F_H)\gg r/L .
$$
On $A'$ form a symmetric nonnegative matrix $P_H$, writing $P_*$ for it below, by giving the entry $H/(2kn)$ to each ordered edge of the graph in this dyadic range, and zero elsewhere. Its row and column sums are at most one. The operator norm of each block of $F_H$ is at most a fixed multiple of the corresponding entry of $P_*$. There is an absolute $b=C_2 L$ large enough that **for every integer $j\ge1$**
$$
                            \operatorname{tr} P_*^{2j}\ge r/b^{2j}.        \tag{4}
$$
Indeed convexity in an eigenbasis of $F_H$, using the diagonal entries of $\Pi$ as weights of sum $r$, gives
$$
 r\left(\operatorname{tr}(\Pi F_H)/r\right)^{2j}
           \le\operatorname{tr}(\Pi F_H^{2j})\le\operatorname{tr}(F_H^{2j}).
$$
In the trace expansion every block product has absolute trace at most twice the product of its operator norms. Comparing termwise gives (4), with $C_2$ independent of $j$. In particular $H\ge r/b^2$ since $\operatorname{tr}P_*^2\le H$ by the entry and row bounds.

## 5. Localizing the edges

We claim that the graph of $P_*$ contains a set of $N$ vertices with
$$
         N\ll b^{10} n H/r^2,\qquad
         \#\{\text{internal edges}\}\gg b^{-4}Nn/H .                       \tag{5}
$$
Here the ability to choose the moment **after** the dyadic range matters.

Put
$$
              j=\max\left(2,1+\left\lceil
                        \frac{\log(H b^2/r)}{2\log b}\right\rceil\right).
$$
Thus $b^{2(j-1)}\ge H b^2/r$ and $b^{2j}\le b^6 H/r$ since $H b^2/r\ge1$. By (4) some coordinate vector $e_v$ has
$$
             \|P_*^j e_v\|_2^2\ge r/(n b^{2j}),
              \qquad \|P_*e_v\|_2^2\le H/n .
$$
All these vectors have $\ell^1$ norm at most one, and their $\ell^2$ norms are nonincreasing by the row and column sum bounds. For some $1\le i<j$,
$$
       \frac{\|P_*^{i+1}e_v\|_2}{\|P_*^i e_v\|_2}\ge b^{-2}.
$$
Indeed their successive ratios have product at least $\sqrt{r/H}\,b^{-j}\ge b^{-2(j-1)}$. Let $f,g$ be these two consecutive vectors in forward order, separately normalized in $\ell^2$. They have $\ell^1$ norms at most
$$
                        A_0=\sqrt{n/r}\,b^j ,
$$
and $\langle f,P_* g\rangle\ge b^{-2}$ by symmetry.

Set $a=f+g$, so $\|a\|_2\le2$ and $\langle a,P_*a\rangle\ge2 b^{-2}$ by nonnegativity. Replace entries below $1/(200 A_0 b^4)$ by zero, giving $a'$. The squared $\ell^2$ loss is at most $1/(100 b^4)$ by the $\ell^1$ bound, so $\langle a',P_*a'\rangle\ge b^{-2}$. The support size is at most $400 A_0^2 b^4\le400 b^{10} nH/r^2$.

Finally Cauchy–Schwarz gives
$$
 \begin{aligned}
   b^{-4}
   &\le \langle a',P_*a'\rangle^2\\
   &\le\left(\sum_{u,v} (P_*)_{uv}\min((a'_u)^2,(a'_v)^2)\right)
        \left(\sum_{u,v} (P_*)_{uv}\max((a'_u)^2,(a'_v)^2)\right).
 \end{aligned}
$$
The second factor is at most $2\|a'\|_2^2\le8$. The first factor is the integral over $t>0$ of the internal ordered weight of $U_t=\{u:(a'_u)^2\ge t\}$. Since $\int_0^\infty |U_t|\,dt\le4$, some nonempty $U_t$ has ordered weight at least $b^{-4}|U_t|/32$. This gives (5) upon dividing by $H/(2kn)$ and then by two.

## 6. Cost of the samples

Use §3 on the graph from (5) with $\eta=c_2 L^{-4}$ for a sufficiently small absolute $c_2>0$. In particular $NH\ge 2\eta n$ by (2). Since $r/b^2\le H\le T$ and $r>n^{1/4}L^5$, we have
$$
       d\gg\sqrt n L^2,\qquad w\gg \eta^2 H\gg n^{1/4}L^{-5}.
$$
For large $n$ the degree and witness thresholds therefore suffice. With the constants fixed in the order of the proof,
$$
    p\ll \frac{1}{\eta\sqrt{NH}}\ll L^6/\sqrt n,\qquad
    Wp^2\ll\frac{H}{\eta n}\ll L^4/\sqrt n .
$$
Here and below the ceiling changes these bounds by at most a constant factor. Taking $c$ in $T$ sufficiently small gives (3). In particular the constants in (4)–(5) and $c_2$ were independent of this choice. We obtain $T$ known sites at total cost
$$
           O(1+sL)\ll L^5\sqrt{N/H}
                         \ll L^{10}\sqrt n/r \ll n^{1/4} L^5 .              \tag{6}
$$
The first inequality also uses $N/H\ge 2\eta n/H^2\gg L^8$.

It remains to handle the case where fewer than $0.80\cdot 2kn^2$ triples in §2 have $d_{yz}\le T$. Then $\gg kn^2$ have $d_{yz}>T$. Those with $d_{yz}>\sqrt n$ cost $O(n^2)$ in total. Indeed the sum of the numbers of pins on all lines with more than $\sqrt n$ pins of $B$ is $O(n)$ by Szemerédi–Trotter, and any color accounts for at most $n$ ordered target pairs. Our constant $k$ was taken sufficiently large for this loss. Thus for some dyadic $T/2<H\le\sqrt n$ the graph on $A$ of pairs with $H\le d_{yz}<2H$ has $\gg n^2/(LH)$ edges.

Use §3 again with $N=|A|\asymp n$ and $\eta=c_3/L$ for small absolute $c_3$. Here $d\gg\sqrt n/L$ and $w\gg T^2/L$. Also $p\ll L/\sqrt{nH}$ and $Wp^2\ll LH/n$, so (3) holds at large $n$. The total cost is
$$
                     O(1+sL)\ll L^2\sqrt{n/T}\ll n^{1/4}L^5 .
$$
In both branches §2 now finishes the proof of (1).

## 7. Scope and checks

The proof bounds a space of first-order motions. It leaves open sets with small nullity, including configurations having only the infinitesimal similarities. In particular the power saving does not resolve the unrestricted distance bound. At the scale $H\asymp n^{1/4}$, even the set size $N\asymp n/H$ and edge count $Nn/H$ give only $\asymp H$ witnesses per color from the rich-line bound. The sample size in §3 is then already of order $n^{1/4}$ before losses. Improving on this would benefit from a better bound on how many such lines can reflect pairs inside one small set.

Run [the exact checks](check_cluster_rank.py) and compare with [the saved output](cluster-rank-results.txt). They test the even moments and localization on finite graphs, and the witness count under sampling without replacement, including overlapping lists. The checks do not establish the asymptotic inequalities or the input scaling and incidence arguments.
