# The first strict coefficient for every finite cover

Use the [manuscript's notation](manuscript.md) and assume every edge
coupling is positive. Let $\pi:H\to G$ be any finite cover of a
connected finite loopless multigraph. Fix $x\in V(H)$ over $a$.
Given $a\in U\subseteq V(G)$ and a connected spanning edge set
$F\subseteq E(G[U])$, call $(U,F)$ *nontrivial at* $x$ if a walk using
only edges in $F$ lifts from $x$ to another point of the same fiber.
Equivalently, the connected component at $x$ of the cover restricted
to $(U,F)$ has at least two sheets. Define

$$
 R_x=\min_{\text{nontrivial at }x}|U|
     =\min_{\substack{y\ne y'\\\pi y=\pi y'}}
             (d_H(x,y)+d_H(y,y')) .
 \tag{8}
$$

Use infinite distances for disconnected pairs and empty minima.
No regularity of the cover or genericity of the couplings is needed.

**Theorem 4.** The rooted comparison of [W, Conjecture 12.11] holds
through degree $R_x$, with equality below it. When $R=R_x<\infty$,

$$
 q_R(H,x)-q_R(G,a)
 =\frac{2}{4^R}
   \sum_{\substack{(U,F)\ \text{nontrivial at }x\\ |U|=R}}
      \prod_{v\in U} e^{-2\sum_{e\ni v}J_e}
      \prod_{e\in F}(e^{4J_e}-1)>0.                         \tag{9}
$$

Here $U$ contains $a$, $F$ connects all of $U$, and the first
product uses all incident edges in the base, including edges
leaving $U$. In particular the first discrepancy is local to the
chosen lift. In a double cover (8) reduces to the minimum of cycle
length plus distance to a negative cycle, even when disjoint
negative cycles occur.

**Proof of (8).** Project shortest paths from $x$ to $y$ and
from $y$ to $y'$. The projected suffix is closed. Retracing the
first path in the base therefore gives a closed walk at $a$ whose
lift ends away from $x$, since path transport is a bijection.
The union has at most $d_H(x,y)+d_H(y,y')$ base vertices because
the second path ends at a repeated base vertex. This gives one
inequality. For the other, lift a spanning tree of $(U,F)$ from
$x$. Some edge does not join the prescribed lifts of its endpoints,
or these lifts would form a one-sheet component. This edge and
its tree path give a simple cycle $C$, possibly of length two.
Let $v$ be the nearest point of $C$ to $a$ in the tree, with lift
$y$ in the chosen tree. Traversing $C$ from $y$ arrives at a
different lift $y'$ over $v$, again by bijectivity on the remaining
tree path. The access path and the cycle together have at most
$|U|$ vertices, proving (8).

**Proof of (9).** For any of the graphs $X$ put
$b_v=e^{-2\sum_{e\ni v}J_e}$ and $c_e=e^{4J_e}-1$. The normalized
partition function after extracting the all-plus contribution is

$$
 A_X(\mathbf z)=\sum_{S\subseteq V(X)}
         \prod_{v\in S} b_v z_v
         \prod_{e\in E(X[S])}(1+c_e),\qquad z_v=e^{-2h_v}.
$$

The contribution of each edge crossing the cut of $S$ is
$e^{-2J_e}$ as required. The root magnetization is
$1-2z_i\partial_{z_i}\log A_X$. In particular a monomial of $\log A_X$
counts with its root multiplicity in the logarithmic derivative.

To compare degree $k$, group the rooted monomials by projected
support $U$, using the identity projection for $G$. Only connected
supports contribute because restriction to a support commutes with
the formal logarithm and $A_X$ factors over disconnected supports.
When $(U,E(G[U]))$ is trivial at $x$, the component containing $x$
is isomorphic to $G[U]$, and the vertex weights $b_v$ are preserved
by local bijectivity. Thus its contributions match in every degree.
This extends the forest argument in [W, Appendix B, Lemma B.8]
from unrooted sums below girth to the specific root.

For any remaining support in degree at most $R$, necessarily
$k=|U|=R$. Each projected mark occurs once, so all monomials are
squarefree and the root multiplicity is one. For a vertex set $T$
the coefficient on its squarefree monomial in $\log A_X$ is

$$
 \left(\prod_{v\in T} b_v\right)
 \sum_{\substack{F\subseteq E(X[T])\\(T,F)\ \text{connected}}}
       \prod_{e\in F} c_e.
$$

Indeed, expanding the edge product in $A_X$ gives all edge sets.
Exponentiating the connected sums recovers these coefficients
by the unique partition into connected components, working modulo
$z_v^2=0$ for every $v$. Over $U$ a lifted connected edge set on
such a squarefree support projects to a connected edge set $F$
without repeated edges, since the vertices project bijectively.
Conversely, transport along a spanning tree determines the lifts of
all vertices once $x$ is prescribed. All remaining edges match
precisely when $(U,F)$ is trivial at $x$. Thus the lifted sum loses
exactly the positive terms appearing in (9).

Finally put $z_v=z$ and use $w=4z/(1+z)^2$, so $z=w/4+O(w^2)$.
The magnetization difference has a factor 2 from the logarithmic
derivative and the missing terms have positive sign. Dividing by
$\tanh h=(1-z)/(1+z)$ preserves the leading term. This proves (9).

**Boundary of the argument.** The squarefree part on projected
supports is controlled in all sizes. At degree $R+1$ one must
also compare repeated projected marks. The logarithm then permits
negative terms and the positive formula for the first discrepancy
does not settle all orders. [Theorem 6](next.md) handles the first
repeated mark by a separate counting and averaging argument.

[W] Yusuke Watanabe, [A Covering Conjecture for the First Lee–Yang
Zero of the Ferromagnetic Ising Model](https://arxiv.org/abs/2612.02542v1)
(2026).
