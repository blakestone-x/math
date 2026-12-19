# Joint link and degree law for one-mode rational networks

Use the [rational reciprocal model](selector.md) with at most $N$ individually balanced one-mode probes, at most $E$ internal links and at most $k$ probe neighbors per probe. A nonzero scattering entry defines a link even if its transmission is arbitrarily small. Put
$$
                  K=\min\{N,k^2,\sqrt{Ek},E/\log(2+E)\}.
$$

**Proposed theorem.** As all three budgets tend to infinity at arbitrary relative rates, the infimum loss under either matched heat convention satisfies
$$
               \boxed{\displaystyle\Delta^{\rm rat}_{N,E,k}\asymp K^{-2}.}
$$
In particular, at the minimum degree order $k\asymp\sqrt N$, order $N^{3/2}$ internal links are necessary and sufficient for loss of order $N^{-2}$. The minimum link order $N\log N$ becomes sufficient when the degree reaches order $N/\log N$.

## 1. Counting nonorthogonal projections

At a common real energy where all nonzero entries are nonzero, let $p$ probe columns contact the leads. Normalize their two-component lead projections to unit length and let $G$ be the $p$ by $p$ Gram matrix of these normalized vectors. It has trace $p$ and rank at most two. Hence
$$
             \sum_{i,j}|G_{ij}|^2\ge p^2/2 .
$$
Each summand is at most one. An off-diagonal nonzero entry forces the two original columns to overlap in a probe row, since the columns are orthogonal. A probe row of degree $d_i$ contains at most $1+d_i$ probe entries, so
$$
       p^2/2-p\le\sum_i d_i(1+d_i)\le2E(1+k).
$$
Thus $p=O(1+\sqrt{Ek})$. The [distance packing](selector.md) and [word bound](tree.md) give $p=O(1+k^2)$ and $p=O(1+E/\log(2+E))$. Combining with $p\le N$ and the [one-mode contact obstruction](../2026-12-19-ring/ring.md) proves the lower bound.

## 2. A selector on groups of ports

Use positive integers $g,L$ with $g\le L$ and $L$ a power of two. The construction will use
$$
             O(gL)\ \text{probes},\qquad
             O(gL(1+g+\log L))\ \text{links},\qquad
             O(L)\ \text{maximum degree}.                              \tag{1}
$$
The main step is a projection with $g$ independently splittable ports. Put these on its left. On its right place one lead and one auxiliary port for each unordered pair $ij$ of group indices with $1\le i<j\le g$. Call the latter ports hubs.

For a real unit vector $a\in\mathbb R^g$, form a matrix $B$ with $g$ rows. Its lead column is $a$, and its hub column $ij$ is $a_j e_i-a_i e_j$. The hub columns alone contribute $I-aa^\top$ to $BB^\top$, as seen on the diagonal and off it separately. Thus $BB^\top=I$. Each hub column has at most two entries for every $a$.

Let $T,C$ be diagonal matrices with entries $t_i=\sin\theta_i$, $c_i=\cos\theta_i$, $0\le\theta_i\le\pi/4$. On the left and right ports take the projection
$$
 \begin{aligned}
 P&=\begin{pmatrix}T\\ B^\top C\end{pmatrix}
       \begin{pmatrix}T&C B\end{pmatrix}
      +\begin{pmatrix}0&0\\0&I-B^\top B\end{pmatrix} \\
  &=\begin{pmatrix}
     T^2&TCB\\ B^\top C T&I-B^\top T^2B
    \end{pmatrix}.
 \end{aligned}
$$
Indeed the columns in the first summand are orthonormal, and the second summand is the orthogonal projection onto the kernel of $B$ on the right. In particular no two left ports couple. A hub can couple only to its two left ports, the lead and hubs having an index in common.

At $T=0$ the scattering matrix $I-2P$ reflects on all ports, with phase $-1$ on the right and 1 on the left. To select left port $i$, set $a=e_i$, $\theta_i=\pi/4$ and all other angles to zero. Row $i$ of $B$ is then the lead coordinate vector. On port $i$ and the lead, $P$ is the projection with all entries $1/2$, giving a full exchange. The other ports reflect with the same phases as when off. A fixed congruence multiplying every right coordinate by $\mathrm i=\sqrt{-1}$ makes every reflection amplitude one in both settings.

All operations admit real rational controls before this phase correction. Generate $a$ by the coordinate rotations of [the grid proof](selector.md), Section 4. Independently use
$$
       y_i=(\sqrt2-1)q_i,\qquad
       t_i=\frac{2y_i}{1+y_i^2},\qquad c_i=\frac{1-y_i^2}{1+y_i^2}
$$
for $0\le q_i\le1$. Each $t_i$ is rational and in $[0,1/\sqrt2]$.

## 3. Expanding the groups

Expand each of the $g$ left ports into a binary tree of $L$ leaves by [the tree split](tree.md), Section 2. Its initial diagonal is $t_i^2$ as required. Perform the auxiliary phase corrections of the tree construction. There are $4L-3$ probe positions per tree and $\binom g2$ hubs on this side. The potential nonzero patterns obey the following counts before the final permutations.

* Within the trees there are $O(gL(1+\log L))$ possible links by the ancestor relation. Each tree probe has degree within the tree at most $4L-4$.
* Cross entries between distinct trees vanish identically because the corresponding left ports had zero cross entry. The splits never couple disjoint subtrees.
* Each hub touches at most two trees of size $4L-3$ and at most $2(g-2)$ other hubs when $g\ge2$. Conversely, each tree touches only its $g-1$ incident hubs. The number of possible links involving hubs is $O(g^2 L+g^3)$.

Hence the bounds (1) follow from $g\le L$. Each of the $gL$ leaves can be selected independently as the sole active port by choosing its group and the branch decisions. To make every probe selectable, assign each auxiliary triple to a distinct leaf of its tree as before, and assign each hub to a distinct leaf among all the trees. This is possible since $\binom g2\le gL$. The resulting disjoint groups have at most five positions each, with one designated leaf. Use the permutation congruences of the tree proof in each group to expose any of its positions.

Take two such systems, one per lead. Each has
$$
                     m=g(4L-3)+\binom g2\asymp gL
$$
separately selectable probes. To exchange the leads directly put both selectors in the off state and use the lead-only congruence of the grid proof. Add the two cycle layers on the $2m$ probe positions for internal swaps. All interpolations preserve (1). Indeed the group and cycle factors together use at most $5\cdot4$ possible positions per row and per column, independent of the settings. An internal entry before these congruences affects only a bounded number of final entries, and each new internal row draws from a bounded number of old ones. Counting all possible diagonal entries costs only $O(gL)$ extra in the link bound.

The [exact balance proof for the trees](tree.md), Section 5, now applies unchanged with this $m$. The new projection in Section 2 depends Lipschitz continuously on its controls for every fixed $g$, and uses only the fixed external schedule. The group choices and binary tree controls are therefore independent of the moving internal windows. The $m$ paired pieces again give every probe a separate contact, including all hubs. The four external and reduced internal controls restore the exact moments after rational approximation. Scalar pole cancellation preserves the contact probabilities and all internal zeros. This gives loss $O(m^{-2})$ at exact heat.

## 4. Choosing the sizes

Fix a sufficiently small constant $\delta>0$ and set $p=\lfloor\delta K\rfloor$. Choose $L$ as the smallest power of two at least $\min(p,\sqrt\delta\,k)$ and $g=\lceil p/L\rceil$. Since $p\le\delta k^2$, one has $L\ge\sqrt p$ and $g\le L$. Also $p\le gL\le 3p$, $L\le2\sqrt\delta\,k$ and $g\le1+p/(\sqrt\delta\,k)$. Thus (1) uses at most $O(\delta N)$ probes and $O(\sqrt\delta\,k)$ neighbors. Its total internal edge count is at most
$$
 O\left(p\log(2+p)+\frac{p^2}{\sqrt\delta\,k}\right)
                 =O((\delta+\delta^{3/2})E),
$$
by $K\le E/\log(2+E)$ and $K^2\le Ek$. The comparison constants here are independent of $\delta$. Choosing it small gives the three budgets and the claimed loss order.
