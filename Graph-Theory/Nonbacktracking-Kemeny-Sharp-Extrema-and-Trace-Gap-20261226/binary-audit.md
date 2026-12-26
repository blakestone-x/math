# A slightly stronger lower construction for the gap

The square-root coefficient in the constructive bound can be improved to $\sqrt{8/3}+o(1)$. Choose $t=\lfloor\sqrt{3n/2}\rfloor$ and take a rooted binary tree with $t$ leaves and height $O(\log t)$ by splitting leaf counts as evenly as possible. It has $t-1$ branch vertices counting its degree-two root. Replace the leaves by separate triangles attached by one bridge to the leaf's former parent and subdivide these $t$ bridges by a total of $M=n-4t+1$ internal path vertices as equally as possible. Here $N=2(n+t-1)$.

The degree-two path calculation in the manuscript applies unchanged, giving total gap contribution at least $M/2-n/t-O(1)$, since $\sum \ell^2=M^2/t+O(t)$ and all bridge-side masses are unchanged by rearranging the remaining graph. Each triangle attachment contributes $\tfrac23(1-9/N)^2$ as before.

At any of the $t-2$ nonroot branch vertices $v$ all three incident edges are bridges. Thus the target contribution equals the squared norm of the centered inflow, and in particular is at least
$$ (1-m_v)^2-(1-\pi_v)^2/3\ge2/3-2m_v,$$
where $m_v$ is the stationary mass of the entire descendant subtree including $v$, attached paths and triangles. Indeed the bridge from the parent supplies $1-m_v$. Each graph vertex lies below only $O(\log t)$ branch vertices, so $\sum_v m_v=O(\log t)$ by double counting. Dropping all other nonnegative contributions gives
$$n/2-\mathcal G\le (4t-1)/2-2t/3-2(t-2)/3+n/t+O(\log t)
=\sqrt{8n/3}+O(\log n).$$
This proves a better coefficient than the single-hub construction. It does not determine the optimal coefficient.
