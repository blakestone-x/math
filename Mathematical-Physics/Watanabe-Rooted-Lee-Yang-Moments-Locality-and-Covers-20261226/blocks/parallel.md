# Parallel edges and vanishing interactions

This extension uses the [single-contact argument](blocks.md), the
[original notation and Theorem 1](../manuscript.md) and the
[first discrepancy theorem](../onset.md). Throughout, a field on
a base vertex acts identically on its two lifts.

For each adjacent pair $u,v$ of a finite connected loopless base graph
let $J^+_{uv},J^-_{uv}$ be the total strengths of its parallel edges
whose lifts respectively preserve and exchange sheets. All original
couplings are strictly positive. Put
$$
 T_{uv}=J^+_{uv}+J^-_{uv},\qquad K_{uv}=J^+_{uv}-J^-_{uv}.
$$
The signed simple graph $B$ has the edges with $K_{uv}\ne0$ and signs
$\operatorname{sgn}K_{uv}$. It can be disconnected. Changing the labels
over a vertex switches every incident sign and preserves cycle signs.

**Theorem.** Assume that within each block of $B$, any two negative
cycles share a vertex. Then Watanabe's rooted moment and signed
cumulant comparisons hold for this double cover. If the cover is
connected, the cumulant inequalities are strict at every even order
including repeated marks as in Theorem 3 of the original note. For a
lift of $i$ the moment inequality is strict exactly at orders
$$
 k\ \ge\ \min_{C} (|V(C)|+d_G(i,C)),
$$
where $C$ ranges over the negative cycles of the **original**
signed multigraph, including two-cycles. The empty minimum is infinity.

In particular a base with unboundedly many disjoint negative cycles
in a single block is allowed. For example, on a complete graph of
even order, replace every edge in a perfect matching by one preserving
and one exchanging edge of equal positive strength. Keep all other
edges preserving. The matching gives disjoint negative two-cycles,
but $B$ has no negative cycle.

## Decreasing nonnegative differences

Write $p_v=(\sigma_{v,1}+\sigma_{v,2})/2$ and
$s_v=(\sigma_{v,1}-\sigma_{v,2})/2$. The partition function $Y(T,K)$
has exponent
$$
 2\sum_{uv}(T_{uv}p_up_v+K_{uv}s_us_v)+2\sum_v h_vp_v.
$$
With $T$ fixed, **every** $-T\le K'\le T$ entrywise gives an ordinary
ferromagnet on the doubled vertex set, with strengths
$(T_{uv}\pm K'_{uv})/2$. In particular $Y(T,T)=Z_G^2$.
First move from $T$ to $|K|$ along a straight segment in the
nonnegative orthant. For a variable entry $K'_e$, $e=uv$,
$$
 \partial_{K'_e}\log Y=2\langle s_u s_v\rangle
 =\sum_{U\supseteq\{u,v\}} c_e(U)
       \frac{Y_{-U}}{Y}.
 \tag{P1}
$$
Here $Y_{-U}$ removes both lifts of every vertex of $U$, and
$c_e(U)$ equals $2^{|U|+1}$ times the sum of
$\prod_f(2K'_f)^{n_f}/n_f!$ over currents on $U$ with odd vertices
$u,v$ and connected spanning support. Indeed, expand only the
$s$ interactions. Parity forces $u,v$ into the same component,
whose sites all have $p=0$. Summing its signs gives (P1) after
restoring the exponential on the complement. The constants are
nonnegative. In the interior of the segment they are positive for
each connected induced $U$ containing $u,v$, by a doubled spanning
tree and one $u$–$v$ path.

For imaginary fields near zero, $Y_{-U}/Y$ has nonnegative
coefficients by the edge monotonicity of signed cumulants
[CJN, Theorem 1] and deletion of isolated sites. Thus (P1)
integrated downwards gives the comparison of per-sheet negative
log partition functions in every positive degree. If some entry
decreases, $U=V(G)$ gives all positive even-total-degree coefficients
strictly. Indeed $-\log(Y(i\mathbf y)/Y(0))$ has strictly positive
quadratic coefficients in the pulled-back fields by positive
zero-field correlations in a connected graph. For this assertion
even the preserving edges alone form two connected copies in the
interior. Exponentiation gives strict positivity in all even orders.
The sheet involution converts one fiber-sum mark to one prescribed
lift after division by two.

At infinite field differentiate (P1) in $h_i$ first. For one chosen
lift $x$ over $i$ this gives
$$
 -\partial_{K'_e} g_x=\sum_U c_e(U)\frac{Y_{-U}}{Y}
                      (g_x-g_{-U,x}).
 \tag{P2}
$$
By Theorem 1 of the original note each term is coefficientwise
nonnegative in $w$. The ratio starts in degree $|U|$ and is strictly
positive from then on, since the logarithm after extracting the
leading monomial has a positive linear coefficient from deletion
of an incident positive edge. The parenthesized factor starts in
degree $d_G(i,U)$, including zero for $i\in U$, by the same theorem
on the first deleted edge of a shortest path. Distances to full
fibers are the projected distances since each base edge has a
positive lift from each endpoint. Thus decreasing $K'_e$ contributes
strictly from degree $2+d_G(i,\{u,v\})$, by taking $U=\{u,v\}$.
This is precisely the two-cycle contribution for a pair with
both kinds of edges.

## Switching the remaining signs

It remains to move from $|K|$ to $K$. We explain why the
[single-contact proof](blocks.md) applies using the blocks of $B$
even if edges with $K_{uv}=0$ connect different sides of a cut.
They still interact via $p$, so deleting those edges outright would
change the model.

Process the blocks of each connected component of $B$ from a root
block outwards. At any step let $A$ be the current block together
with its as yet unswitched descendants. Its only possible contact
with the other nonzero $K$ edges is one vertex $a$. In $A$ change
the signs on the current block from positive to their prescribed
values. Every negative cycle of $A$ lies in that block. Expand
only the $s$ interactions in $A$, retaining **all** $p$ interactions.
For fixed values of the exterior variables an admissible current
on $A$ must have even degrees away from $a$ by sign summation and
hence also at $a$. At a vertex outside the contact it suffices to
sum the two $s$ signs when $p=0$ and to note that positive powers
vanish otherwise. Therefore at most one connected current component
has negative sign.

Write $X$ for the doubled graph immediately before this sign change.
The positive difference between the old and new partition sums
at real fields is a sum over vertex sets $U$ of such components.
The weight $D(U)$ is the current weight of (4.1) in [W] using
$|K|$ on $A$. A vertex of $U$ has $p=0$, so even a $p$ edge
crossing the cut there has no effect. When $a$ is absent or
$a\notin U$, the term is $D(U)Z_{X-\pi^{-1}U}$. If $a\in U$,
delete both lifts of $U\setminus\{a\}$ and all remaining lifted
bonds from $a$ into $A$ in $X$, calling the resulting graph $D$.
The contribution is
$$
 D(U)Z_D\,\frac{1-\langle\sigma_{a,1}\sigma_{a,2}\rangle_D}{4}.
 \tag{P3}
$$
Indeed the two opposite assignments at $a$ are summed in $Z_D$
with their indicator, whereas the factor $D(U)$ already includes
a factor two for that sign. All remaining $s$ components in $A$
are positive, since another negative one would give disjoint
negative cycles. The exterior $s$ interactions are unchanged.
This derivation needs no restriction on the positions of the
edges with $K_{uv}=0$.

Thus we have exactly the deletion and opposite-spin terms of the
single-contact proof. For clarity, divide by $Z_X$ and let $Q$ be
the sum of all the resulting terms. At imaginary fields near zero
the factors $Z_D/Z_X$ and $1-\langle\sigma_{a,1}\sigma_{a,2}\rangle_D$
are coefficientwise nonnegative by [CJN], using the derivative with
respect to an added edge for the latter. Also $Q(0)<1$ by positivity
of the new zero-field partition sum. Expanding $-\log(1-Q)$ up to
a constant proves the cumulant comparison step. If there were no
decreasing entries in (P1), the ordinary block theorem already
gives strictness for a connected cover.

At infinite field $Q$ is coefficientwise nonnegative with zero
constant. For (P3) this follows for the correlation factor by
differentiating (1) of the original note with respect to a fictitious
edge $b$ between the two lifts of $a$ at strength zero. Put
$c=\langle\sigma_{a,1}\sigma_{a,2}\rangle_D$. Then $1-c$ has
positive linear coefficient, and
$\partial_{h_i} c/(2\tanh h)=\partial_{J_b}g_{D,x}\succeq0$
after uniform specialization. The contribution of (P3) to
$-\partial_{h_i} Q/(2\tanh h)$ is
$$
 \frac{D(U)}4\frac{Z_D}{Z_X}
 \big[(1-c)(g_{X,x}-g_{D,x})+\partial_{J_b}g_{D,x}\big].
$$
The term for $a\notin U$ simply uses the deletion difference in
(P2). Division of the sum by $1-Q$ gives the increase in $g_x$.

For a negative cycle $C$ of $B$ take $U=V(C)$ in its block step,
so $D(U)>0$. Put $d=d_G(i,U)$. Without a contact in $U$, strict
increase holds from order $|U|+d$ by (P2). With a contact,
$Z_D/Z_X$ starts at order $|U|-1$ and has positive coefficients
thereafter. If a shortest path to $U$ meets a deleted vertex or
uses a removed edge, the deletion difference starts no later than
degree $d$ by Theorem 1, including the case of a deleted root.
Otherwise the path survives up to $a$. In that case the fictitious
edge derivative has a positive coefficient in degree $d+1$ by (3)
of the original note, using a shortest path to one endpoint before
reaching the other. Either way there is strict increase from
order $|U|+d$ onward.

Finally a negative cycle of the original multigraph that uses a
pair with both signs is already covered by that pair's two-cycle.
The distance to the pair is at most the distance to the cycle plus
its length minus two. All other negative cycles survive in $B$.
There is equality below the stated minimum by [the first discrepancy
theorem](../onset.md) on the original cover. This proves the
claim. $\square$

[Exact checks](verify_parallel.py) use spin enumeration on examples
where the base remains connected after deleting any one vertex.
They include a vanishing $K$ edge joining different blocks of $B$.

## References

- [W] Yusuke Watanabe, [A Covering Conjecture for the First Lee–Yang
  Zero of the Ferromagnetic Ising Model](https://arxiv.org/abs/2612.02542v1),
  1 December 2026.
- [CJN] Federico Camia, Jianping Jiang and Charles M. Newman,
  [Erratum to *Monotonicity of Ursell functions in the Ising model*](https://arxiv.org/abs/2611.09151v1),
  6 November 2026, Theorem 1, Remark 1 and Lemma 1. We rely on
  the replacement proof.
