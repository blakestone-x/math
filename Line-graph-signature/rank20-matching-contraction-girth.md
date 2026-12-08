# Analytic high-girth cases of the rank-20 short-seed problem

**Theorem.** Suppose a connected bridgeless simple cubic seed of ordinary order $O\in\{20,22,24,26\}$ is decorated by subdividing $r=19-O/2$ distinct links once, producing $U$. If $U$ has girth at least seven, it has a nine-edge acyclic matching. For girth six, let $p$ be the maximum size of a collection of vertex-disjoint hexagons in $U$. The theorem still holds when $O=26$ and $p\le2$, when $O=24$ and $p\le1$, or when $O=22$ and $p\le1$ and either the seed is 3-edge-connected or $U$ has a perfect matching.

## Exposed vertices

Put $n=O+r$ and $m=3O/2+r$, so $2n-m=19$. Tutte–Berge gives matching deficiency $d=\max_S(o(U-S)-|S|)$. For nonempty $S$, every odd component of $U-S$ has at least two boundary edges by bridgelessness. An odd component with exactly two boundary edges contains an odd number of degree-two vertices by degree parity. At most $r$ such components exist. Counting edges towards $S$ gives $3o(U-S)-r\le3|S|$. The empty set also satisfies the resulting bound, by connectedness and since $r\ge3$. Therefore $d\le r/3$, with $d\equiv n\bmod2$.

For any set $X$ of marked seed links let $Y$ be its set of incident ordinary vertices. If $X$ is nonempty then $Y$ is proper because $2r<O$. When the seed has edge connectivity at least $\lambda\in\{2,3\}$, cubic degree counting gives $2|X|\le3|Y|-\lambda$. Hall's deficiency form yields a unit-to-endpoint matching leaving at most $\max(0,\lfloor(r-\lambda)/3\rfloor)$ units exposed. Augment to a maximum matching, preserving all vertices already covered.

## The quotient and its induced forest

If a maximum matching has $h=(n-d)/2$ edges and exposes $t$ ordinary vertices, its exposed vertices are independent. Delete them and contract the matching pairs. The quotient $Q$ has $h$ vertices and $m-h-2d-t$ edges, so
$$
 |V(Q)|-|E(Q)|/4=(19+h+t)/4.
$$
A quotient-induced forest lifts to an acyclic matching in $U$ by expanding each selected pair. Girth at least six makes $Q$ simple: parallel edges between two pairs would lift to a cycle of length at most four. Every triangle in $Q$ lifts to an alternating six-cycle in $U$, as the girth forces both links incident to each pair to meet opposite endpoints. In particular $Q$ is $K_4$-free: at a pair representing a vertex of a $K_4$, the three incident $K_4$ links would have to meet pairwise opposite endpoints of that same pair.

The quotient has maximum degree at most four. Delete current degree-four vertices until the residual induced graph $H$ is subcubic; each deletion preserves $|V|-|E|/4$. The [Alon–Mubayi–Thomas induced forest theorem, Theorem 1.5](https://web.math.princeton.edu/~nalon/PDFS/amt4.pdf) gives $a(H)\ge |V(H)|-|E(H)|/4-c/4$, where each of the $c$ exceptional components contains a triangle. One such triangle per component lifts to vertex-disjoint alternating six-cycles in $U$, giving $c\le p$. Thus $a(Q)\ge(19+h+t-p)/4$, and $h+t-p\ge14$ suffices by integrality. For a specific quotient, its exceptional component count can replace the upper bound $p$.

| Ordinary order | $(n,r)$ | Possible $d$ | Lower bound on $h+t$ |
|---:|:---:|:---:|:---|
| 20 | (29,9) | 1 or 3 | 14: if $h=13$, three exposed vertices include at least one ordinary vertex by the incidence matching. |
| 22 | (30,8) | 0 or 2 | 14 unconditionally; 15 if the seed is 3-edge-connected (at most one unit can remain exposed), or if the matching is perfect. |
| 24 | (31,7) | 1 | 15, since $h=15$. |
| 26 | (32,6) | 0 or 2 | 16: if $h=15$, at most one of the two exposed vertices is a unit. |

At girth at least seven, $p=0$. The same table proves each of the stated girth-six cases. This is an analytic reduction, not the unrestricted rank-20 theorem.
