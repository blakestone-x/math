# From a normalized core to information on every point

**Conditional corollaries using the parallel work on separated bridges.** In this note the input is a normalized core and an upper bound on graph records. The first part of the note applies to any connected graph with at least one bridge under those assumptions. The last part explains how they arise in the proposed three-bridge result.

## 1. Inputs

Let $G$ have $v$ vertices and $b\ge1$ bridges. Write $n=|P|$, $L=\log(2n)$, $R=n/\sqrt L$, and let $D_z(V)$ count positive distances from $z$ to $V$. Write $D(V,P)$ for the number of distinct positive distances from $V$ to $P$ and $D(P)=D(P,P)$. Assume

$$
 |\mathcal D_G(P)|\le C n^{v-1-b}R^b \tag{1}
$$

for the set of injective edge-length records. Assume also that $P$ contains a normalized core $U$ as in [the parallel inverse note](../../separated-bridges/inverse-upgrade.md), formula (1). Thus after one similarity, $U$ has size $\gg n$, consists of algebraic integers in a nonreal conjugation-stable field $K$ from a fixed finite list, and has every conjugate bounded by $A n^{1/[K:\mathbb Q]}$. Positive-density subsets are still cores, with changed constants.

Use the following additional inputs from the [work at 4eed64d](https://github.com/blakestone-x/math/commit/4eed64d3b1fea18f8d270a974abbbf633e66a72e).

* The [prescribed-root result](../../separated-bridges/core-root.md) gives $\gg n^{w-1}$ records of each bridgeless component of size $w$, at any prescribed root in the plane, the remaining vertices in any fixed positive-density subcore. Boundedly many other points may be forbidden.
* Use the pin estimates in §§2–3 of [the inverse note](../../separated-bridges/inverse-upgrade.md), including the localized arguments from [Goel v2](https://hexagonmath.org/pdf/2612.04101v2) where indicated. We state below which implications require each estimate.

All implied constants may depend on the fixed inputs. These are research drafts, and their underlying proofs remain to be independently verified.

## 2. A bound uniform in the pin

Choose nested positive-density subcores $U=U_0\supseteq\cdots\supseteq U_b$ so that every $x\in U_i$ has $\gg R$ radii into $U_{i-1}$. This is the fixed-density step in §7 of the prescribed-root result. Write $V=U_b$. Then

$$
                 D(P,V)\ll R,\qquad D_z(V)\ll R\quad(z\in P). \tag{2}
$$

Indeed choose an end component of the tree obtained by contracting the bridgeless components. Use its unique incident bridge as the first edge. For every distance between $P$ and $V$ fix one realization, putting the $P$ endpoint in that end component and the $V$ endpoint in the adjacent component. Draw each of those components rooted at its prescribed point with all free vertices in $V$. Every remaining bridge now leaving the placed components starts in $V$, including when it shares the prescribed $V$ endpoint. Proceed outwards. At each step choose a length from a point of $U_i$ into $U_{i-1}$, then use the resulting endpoint as root of a component with free vertices in $U_{i-1}$. At every stage avoid all occupied positions other than the required root. Removing boundedly many endpoints costs at most that many radii. For each successive local record fix one placement before continuing. Each first distance therefore produces $\gg n^{v-1-b}R^{b-1}$ distinct records on disjoint edge coordinates, proving (2).

This permits the use of §2 of the parallel inverse note on $V$ **without any prior hinge upper bound**. Indeed the bisector equations, the lower bound on equal-radius pairs on any half of $V$ and the contradiction from a single pin with $\gg R\sqrt{\log X}$ radii all use only $D_z(V)\ll R$ at every $z\in P$. Its projection and height estimates (4)–(5) now give the same consequences for $P$. All points lie in $K$, there are $O(\sqrt n)$ covering lines in each of two transverse directions, and for every fixed $\epsilon>0$ a subset of size at least $(1-\epsilon)n$ has doubling bounded in terms of the fixed data and $\epsilon$. This last localization uses the indicated Goel arguments.

## 3. Moving the first bridge and bounding all distances

Let $r$ be the minimum, over edges incident to a leaf in the forest of bridge edges, of the number of **other** bridges sharing an actual vertex with that edge. In particular $r=0$ if some bridge is isolated in the forest consisting only of bridge edges and their endpoints. Define

$$
 \alpha=\log 2-\tfrac12,\qquad
 g(L)=(\log L)^\alpha \exp(C_1\sqrt{\log\log L}).
$$

With $C_1$ sufficiently large,

$$
 D(P)\ll R\,g(L)^r . \tag{3}
$$

To prove this, use the second estimate of (6) in the parallel inverse note for the target $V$. It gives $D_z(V)\ge R/g(L)$ outside a set $E$ of $O(\sqrt{L/\log L})$ points, with constants adjusted for the core size. This estimate is stated there independently of the global hinge bound. Alternatively the coarse determinant bound needed there already follows from (2).

Take a leaf edge realizing $r$. For every length counted by $D(P\setminus E,P)$ fix a segment with its endpoint outside $E$ on the side with $r$ additional bridges. The other endpoint may be exceptional since no additional bridge uses it. Draw the two incident components with free vertices in $V$. Each of the $r$ other bridges directly incident to a prescribed point now has $\gg R/g(L)$ choices into $V$. All remaining steps have $\gg R$ choices using the nested cores as above. A prescribed point can have several such outgoing bridges. They are assigned successively with a bounded loss at each step. Thus

$$
 |\mathcal D_G(P)|\gg D(P\setminus E,P)\, n^{v-1-b}R^{b-1}g(L)^{-r}.
$$

This leaves at most $\binom{|E|}{2}=o(R)$ distances, proving (3). Restricting the minimum to leaf edges ensures we can handle segments with just one good endpoint.

For every fixed $\epsilon>0$ there is also a subset $S$ with $|S|\ge(1-\epsilon)n$ and $D(S,P)\ll_\epsilon R$. Indeed take $S$ to be the pins with $\gg_\epsilon R$ radii into $V$ using the first estimate of (6) in the inverse note and (2) above, or [the independent exterior-pin argument](../exterior.md). Use a leaf edge with its nonleaf end in $S$. This also works for a single isolated edge.

## 4. Consequences for three bridges in series

For the [three-bridge class in this directory](README.md), (1) conditionally produces a positive-density bounded-parameter box. The additional conversion to a normalized core is Goel's Lemma 4.8, as in the parallel inverse note. A real field is excluded by the line bound in the transfer.

* If either middle component has different attachment vertices, some bridge is isolated in the actual bridge forest. In this case $D(P)\ll R$ by (2) of the prescribed-root paper for two bridges or its formula (4) for a whole connected group. Equivalently the argument of §3 here with $r=0$ works with $E$ empty, without the sparse-pin sieve.
* If both pairs of attachments coincide, the three bridge edges themselves form a path. Then $r=1$ and (3) gives $D(P)\ll Rg(L)$. Moreover the total number of injective hinge records is $O(R^2 g(L))$. To see this, take a realization of each hinge record with at least one outer endpoint outside $E$, when possible. Orient it so the good endpoint can be extended by one more edge. At most two original ordered records map to any oriented record. Each oriented record extends in $\gg R/g(L)$ ways into $V$ with no repeated vertex. Extend the four rooted components at the four prescribed points by the prescribed-root result. Hence (1) bounds the number of such hinge records by $O(R^2g(L))$. The remaining hinges have both endpoints in $E$, contributing at most $n|E|^2=o(R^2)$.

The core assumption is essential in these deductions. The argument gives no uniform upper bound on distances for sets with an arbitrarily large ratio to the graph scale in (1), and no solution of the unrestricted pinned problem.

