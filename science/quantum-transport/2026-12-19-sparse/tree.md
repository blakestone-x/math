# Sharp total edge count for rational selectors

Use [the rational reciprocal model](selector.md) with one mode at each lead, at most $N$ one-mode probes, exact matched heat or its positive cap, and at most $E$ unordered internal links. A link means a probe-to-probe scattering entry which is not identically zero. There is no imposed maximum degree.

**Proposed theorem.** As $N,E\to\infty$ at arbitrary relative rates, the infimum loss satisfies
$$
 \boxed{\displaystyle
 \Delta^{\rm rat}_{N,E}\asymp
        \max\left\{N^{-2},\left(\frac{\log E}{E}\right)^2\right\}.}       \tag{1}
$$
Thus order $N\log N$ links are necessary and sufficient to attain order $N^{-2}$ loss with rational scattering. The [ideal ring](../2026-12-19-ring/ring.md) needs only order $N$ links. The rational construction below uses two binary trees. Every vertex, including the additional ports of the selectors, participates in the exact probe balances.

## 1. Disjoint sets of words

At one common real energy every structurally nonzero entry is nonzero. Let $K$ count all probes contacting the leads. Choose a lead contacted by $K'\ge K/2$ such probes. Multiply each of those probe columns by a separate phase making its entry in the chosen lead row positive real. Delete that row. For every pair of these columns, some remaining row has entries $z,w$ with $\operatorname{Re}(\bar z w)<0$, by column orthogonality.

Give each nonzero coordinate a symbol in a four-letter alphabet by splitting the argument into half-open quadrants. Give a zero coordinate a wildcard allowing every letter. Each column represents a set of words in the remaining row positions. Two such sets are disjoint because a row with $\operatorname{Re}(\bar z w)<0$ forces distinct symbols. A column with $d_i$ nonzero coordinates remaining accounts for fraction $4^{-d_i}$ of all words. Thus
$$
 \sum_i 4^{-d_i}\le1,\qquad
 K'\log_4 K'\le\sum_i d_i\le2K'+2E .
$$
Here the middle inequality follows by convexity, and the last counts the other lead, the diagonal and the internal entries. This proves $K=O(1+E/\log(2+E))$. Applying the [one-mode contact obstruction](../2026-12-19-ring/ring.md) gives the lower bound of (1).

## 2. A single split without sibling coupling

The construction works with real orthogonal projections $P$ at real energy. The underlying scattering matrix will be $I-2P$ before unitary congruences. Write $t^2$ for the diagonal entry at a port to be replaced, with $0\le t\le1/\sqrt2$. We require $t$ itself to be rational in energy, with no real poles and finite limit at infinity.

Replace the port by two children and three auxiliary coordinates. For a real rational control $q\in[0,1]$ put
$$
 a=\frac{1-q^2}{1+q^2},\qquad b=\frac{2q}{1+q^2}.
$$
Define the two five-vectors
$$
 u=(a^2,b^2,\sqrt2 ab,0,0)^\top,\qquad
 d=(tab,-tab,-t(a^2-b^2)/\sqrt2,f,g)^\top ,
$$
where $f,g$ are real rational functions satisfying
$$
                       f^2+g^2=1-t^2/2.
$$
Such functions exist with no real poles and finite limits. The right side is positive on the extended real line. In reduced real polynomial form, the numerator and denominator have conjugate pairs of nonreal roots and the same degree. Select half the roots of each, one per conjugate pair with multiplicities, with a positive constant factor making the squared modulus of the resulting complex rational function equal to the right side. Use its real and imaginary parts on the real axis.

The vectors $u,d$ are orthonormal since $a^2+b^2=1$. Let $V$ be the isometry sending the old port to $u$ and preserving all other coordinates. Extend $d$ by zeros off the five new positions. Then
$$
                         P'=VPV^\top+dd^\top
$$
is a projection. Its new block is $t^2uu^\top+dd^\top$. In particular the off-diagonal between children vanishes **identically**, since $t^2a^2b^2-(tab)^2=0$. Their new diagonal entries are $(ta)^2,(tb)^2$, so the split can be iterated.

When $q$ is binary, the old port passes to one child, the other has projection zero, and on the three auxiliary coordinates we have a rank-one projection. We make its reflecting phases independent of any spectral factor choices. Write $w=(d_3,d_4,d_5)^\top$ and $e=(1,0,0)^\top$. Use the orthogonal congruence on those three coordinates given by
$$
                    O=I-2\frac{(w-e)(w-e)^\top}{\|w-e\|^2}.
$$
It is rational, with denominator at least $1/4$ since $|d_3|\le1/2$. For binary settings $\|w\|=1$ and $Ow=e$. Thus the auxiliary projection is $ee^\top$. A later congruence of the scattering matrix by $\operatorname{diag}(i,1,1)$ will make all three auxiliary scattering amplitudes equal to one.

The correction remains uniform for nonbinary approximations. In fact
$$
        Ow-e=\frac{1-\|w\|^2}{\|w-e\|^2}(w-e),\qquad
        1-\|w\|^2=2t^2a^2b^2 .
$$
The auxiliary part of $u$ has norm $\sqrt2 ab$. Hence the corrected split differs from its binary target by at most a constant times the error of $q$ from that target, uniformly in $t$ and the factor choice. This follows by comparing the embedded old port and the new vector $d$ separately. Errors of the incoming projection itself are preserved in norm by the isometry. In particular one does not need continuity of a spectral factor with respect to any parameters.

## 3. Two trees with all probes selectable

Take a complete binary tree with $L=2^h$ leaves on each side, one for each lead. Start each tree with its lead and a single selectable port. On these two coordinates take the projection onto the unit vector
$$
 \left(\frac{1-y^2}{1+y^2},\frac{2y}{1+y^2}\right)^\top,
 \qquad y=(\sqrt2-1)q_0 .
$$
The second coordinate is $t$ for the initial split. When $q_0=0$ the scattering amplitudes are $-1$ at the lead and 1 at the port. When $q_0=1$ the lead and port exchange fully with amplitude $-1$.

Iterate Section 2 down both trees, keeping the three auxiliary coordinates of each internal node. Form $I-2P$ for the two projections in direct sum and perform the phase congruences on the auxiliary coordinates. Each tree now has
$$
                             m=L+3(L-1)=4L-3
$$
probe ports. In a binary setting all probes reflect with amplitude one except a selected leaf on each side when the leads contact probes. Each tree can choose any leaf by its binary controls. With the trees switched off, a congruence on the lead coordinates alone by $W$ of [the grid selector](selector.md), Section 2, gives the direct swap instead of two reflections.

Assign the $L-1$ auxiliary triples on each side injectively to leaves on that side. Make each triple and its assigned leaf a group of four. At binary settings a permutation in this group can now expose any of its four ports as the one selected by the lead. More precisely, use a congruence by up to three successive transpositions of the assigned leaf with one of its auxiliary ports. On a given band only the required transposition is on. Rationally interpolate each transposition by the square of
$$
             I+\left(\frac{1+iq}{1-iq}-1\right)\frac{I-J}{2}
$$
on that pair, with $J$ the swap matrix. This factor is unitary on the real axis and its square is $I$ or $J$ for $q=0$ or 1 respectively. One leaf is unassigned and directly selectable. The two lead choices may be independent.

Finally add the two layers of internal cycle operations by congruence as in Section 3 of the grid selector. These operations are used on bands with all probes reflecting with amplitude one. They are the identity on the external bands. As a result the same binary schedules are available as for that selector, now on $2m$ probes. In particular every probe can have a private external contact band, including the auxiliary ports.

## 4. Counting structural zeros

Before the permutations and cycle operations, there are no internal entries between two subtrees descending from different children of a node. Indeed their immediate cross entry vanishes at the split. Every subsequent split replaces an off-block zero by an entire zero vector, and the auxiliary congruences are local to a single node. Within one tree, two nonzero-related probe positions thus either lie at the same node or at a node and one of its ancestors. A node contains at most three probe coordinates. There are only $O(L(1+h))$ possible internal entries including the diagonals.

The group permutations each have support confined to blocks of size at most four, even between binary settings. The product of the two cycle layers has at most four possible positions per row and per column. Consequently an initial internal matrix unit affects at most $16^2$ possible internal entries after both congruences. The lead-only factor creates none. Hence the complete rational construction has $O(L\log L)$ possible internal edges, with the bound applying to the union over all energies and control values.

## 5. Rational approximation and exact balances

Use the ideal schedule and local parameter ball of [the grid selector proof](selector.md), Section 5, with $m$ paired pieces in place of the square grid count. The external mesh size parameter is a sufficiently small constant times $m$. Split into exactly $m$ paired pieces of nonzero current on either lead, one per probe on each side. Continue the four shifts and the internal cycle windows at a small fixed positive slope scale. The ideal loss is $O(m^{-2})$. At fixed $m$ the external bands stay fixed on the whole ball. The two-moment residuals at all but one probe, together with the four external targets, have the same invertible derivative at the ideal solution. This uses the spanning path and the invertible external and edge controls as in that proof.

Replace the binary controls by rational Fejér means on the circle as in Section 4 there. The root, split and permutation controls depend only on the fixed external schedule and can be held fixed over the parameter ball at each approximation order. Thus the choices of $f,g$ in Section 2 are fixed too. For each fixed tree size the bounds after the auxiliary correction in Section 2 give convergence to the binary matrix in local $L^1$, by summing over the finitely many splits. All other factors are bounded unitary congruences with Lipschitz control dependence. The internal controls vary continuously with their endpoints, with the same uniform integrated error estimate as in the grid proof. The probabilities therefore converge uniformly on the ball in local $L^1$ and depend continuously in integrated moments on the parameters.

All entries are rational with no real poles and finite limits at infinity. Cancel the upper-half-plane poles by a common scalar product of Blaschke factors as in the grid proof. This preserves symmetry, the real probabilities and all structural zeros. The resulting matrix is analytic and contractive in the upper half-plane. The same uniform exponential tails at fixed positive probe slopes give uniform convergence of the moments and power. Brouwer's argument from the grid proof now restores exact heat and all balances, with at most $m^{-2}$ extra power error by taking a sufficiently small ball and sufficiently high order. The final omitted probe balances by conservation.

Taking $L$ to be a power of two of order $\min(N,E/\log E)$ with a sufficiently small fixed factor meets both budgets. This proves (1). The construction does not bound maximum degree independently of $N$, nor does it give a useful pole count.
