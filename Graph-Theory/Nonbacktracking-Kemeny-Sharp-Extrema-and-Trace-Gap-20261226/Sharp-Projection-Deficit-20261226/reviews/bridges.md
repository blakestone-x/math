# Almost all vertices lie on bridge corridors

Work along any sequence with $D_*=n/2-\mathcal G=O(\sqrt n)$ and use the notation of the trace-gap proof. A core link $e$ represents $\ell_e$ internal degree-two vertices, with $\ell_e=0$ on a direct link.

**Claim.** The total length $\sum_{e\text{ nonbridge}}\ell_e$ is $o(n)$.

The prior bounds give $h+k+X=O(\sqrt n)$ and $N=O(n)$. Applying the run estimate before the Cauchy–Schwarz step, to $s_e=(\ell_e-1)_+$, gives
$$\sum_e \ell_e^2=O(n^{3/2}).$$
The one-vertex core cannot persist on this sequence by the argument below, with no nonloop edges needed.

## Electrical currents as parent probabilities

Compress the degree distribution to a probability $\rho$ on the core $H$. For each subdivided link $e=uv$, distribute its interior mass $m_e=2\ell_e/N$ among the ends in proportions $\theta=w_v/(w_u+w_v)$ at $u$ and $1-\theta$ at $v$. The original core masses remain. Use both ends also on a loop.

Take a spanning tree of $H$ sampled with weights proportional to the product of the link conductances, rooted independently according to $\rho$. Write $A_u(e)$ for the probability that $e$ points from $u$ toward its parent and $A_v(e)$ for the opposite orientation. Both are zero on loops. Then $A_u+A_v=p_e^H=:p$ and $q=1-p$. By the transfer-current theorem, $A_u$ equals the current into $u$ on $e$ for injection $\rho-\delta_u$. Indeed, conditional on root $r$, the expected signed path from $r$ to $u$ is the unit electrical transfer. Its last edge enters $u$ and is the parent edge at $u$. The empty path for $r=u$ contributes zero. One can see the transfer identity directly: after removing any traversed edge from a tree, the residual two-forest separates the root from $u$. Multiplying expected signed edge usage by edge resistance cancels that edge's conductance. Each separating two-forest then contributes a weighted cut gradient, so the resulting voltage drops form a gradient.

Fix a subdivided link, written $u,x_1,\ldots,x_\ell,v$. For target $u$ on $G$, a signed current $F$ from $u$ toward $x_1$ reaches the last segment as $F+m_e$. The end-to-end drop is $(w_u+w_v)(F+\theta m_e)$. Thus the reduced current is $F+\theta m_e$, with exactly the divergence $\rho-\delta_u$ in the core. Hence the physical current entering $u$ along the first segment is $A_u+\theta m_e$.

For target $x_j$ let $a_j$ be the current entering $x_j$ from the left. The first segment has tree probability $1-(1-\theta)q$. The two-target sum formula and propagation along the shorts give
$$a_j=A_v+\theta(q-m_e)+2(j-1)/N,\qquad 1\le j\le \ell.$$
In particular for $j\ge2$ the short-edge contribution to $X$ satisfies
$$2a_j(1-a_j)\ge\min(a_j,1-a_j)
\ge\tfrac14(1-\max(A_u,A_v))-m_e,$$
because $1/4\le\theta\le3/4$. Summing and using $\sum_e \ell_e m_e=O(\sqrt n)$ gives
$$\sum_e \ell_e(1-\max(A_u,A_v))=O(\sqrt n).$$

## An orientation switch

Fix $K\ge1$. Mark the subdivided nonbridge links with $\max(A_u,A_v)\ge1-K/\sqrt n$, assigning each its preferred direction. For all sufficiently large $n$ this orientation is unique. Denote the marked set by $M$. Every marked link has $q\le K/\sqrt n$. Its alternative resistance in the core is at least
$$ (w_u+w_v)(\sqrt n/K-1)\ge (\sqrt n/K-1)/3.$$
Each link resistance is at most one. Consequently, no marked edge lies on a cycle of length less than $(\sqrt n/K-1)/3$, counting parallel pairs as cycles of length two.

We show $|M|=o(\sqrt n)$ for each fixed $K$. For any spanning tree $T$ of $H$, partition its vertices into $O_K(1)$ clusters of tree diameter at most $L=\lfloor\sqrt n/(20K)\rfloor$. To do so, divide the length-$2(h-1)$ depth-first tour into intervals of length $L$, assigning each vertex at its first visit. This uses $h=O(\sqrt n)$.

Two facts hold for **every** such tree.

1. At most $O_K(1)$ marked edges are absent. Two absent marked edges joining the same unordered cluster pair would yield a closed walk of length at most $2L+2$ through the first one exactly once, by joining corresponding ends in the tree. This contradicts the short-cycle exclusion.
2. For each non-tree link $f$, consider the tree path joining its ends. For any two non-tree links joining the same cluster pair, these paths contain exactly the same marked tree edges. Otherwise, deleting a marked edge from the symmetric difference separates the ends of exactly one of these links in the tree. Of the two tree paths joining corresponding ends, exactly one traverses the marked edge. Together with the two links they again give a forbidden short closed walk. Thus only $O_K(1)$ patterns of marked tree edges occur. These patterns cover all marked tree edges, since none is a bridge.

Now root $T$ and let $X_T$ count marked links missing or oriented against their preferred direction. Its expectation is at most $Kk/\sqrt n=O_K(1)$. Suppose along a subsequence $|M|\ge\delta\sqrt n$ for fixed $\delta>0$. For every tree, some non-tree link $f$ then has a tree path containing at least $c\sqrt n$ marked edges, for a constant $c>0$ depending on $K$, $\delta$ and the sequence bound. Fix one such link by a deterministic rule. Split this path at the least common ancestor of its endpoints. One descending branch has at least $c\sqrt n/2$ marked edges. For any marked edge $e$ among the first half of these in descending order, exchange $e$ for $f$ and keep the same root. The entire branch between the detached endpoint of $e$ and the endpoint of $f$ reverses orientation, including at least $c\sqrt n/4-O(1)$ distal marked edges.

Thus each tree with $X_T\le c\sqrt n/16$ admits $\Omega(\sqrt n)$ switches to trees with $X_{T'}\ge c\sqrt n/8$, for large $n$. For each output, the deleted marked edge $e$ has only $O_K(1)$ possibilities by fact 1. The added edge $f$ must be on the output tree path joining the ends of $e$, giving at most $h-1$ choices. The ratio of probabilities before and after a switch is at most three, since the root is unchanged and link conductances lie in $[1,3]$. Summing weighted switches now contradicts Markov's inequality: the initial good event has probability tending to one and the output bad event has probability tending to zero. This proves $|M|=o(\sqrt n)$.

Finally the marked length is at most $\sqrt{|M|\sum_e\ell_e^2}=o(n)$. The unmarked nonbridge length is at most $C n/K$ by the parent-probability bound, with $C$ independent of $K$. Take the limsup at fixed $K$, then let $K\to\infty$. This proves the claim.
