# A second-order lower bound for every fixed token number on \(K_{2,m}\)

**Theorem.** For a fixed integer \(k\ge4\) and \(m\to\infty\),
\[
\gamma(F_k(K_{2,m}))
\ \ge\
T(m,k,k-1)+T(m,k-1,k-2)-O_k(m^{k-5/2}).
\]
Here \(F_k\) is the graph of \(k\)-subsets of the underlying graph, with adjacency given by moving one token to an unoccupied neighbor; \(T(m,s,r)\) is the least cardinality of an \(r\)-uniform family with a member inside every \(s\)-set. The known upper correction is \(T(m,k-1,k-2)+C(m,k-1,k-2)\), where the final term is a covering-design number. This proof does not remove that additional term for \(k\ge5\). At \(k=4\) [the sharper four-token theorem](../four-token-sharp-correction-4257/theorem.md) obtains the matching upper coefficient with \(O(m)\) error.

## A sampling and lifting inequality

Fix \(j\ge2\), and suppose \(\mathcal H\) is a family of \(j\)-sets on \(m\) points with at most \(u\) uncovered \((j+1)\)-sets. For \(j+1\le q\le m\) put
\[
A_{m,q,j}=\frac{\binom mj}{\binom qj} T(q,j+1,j).
\]
Choose a uniform \(q\)-subset and add one \(j\)-set to its induced family for every still uncovered \((j+1)\)-set. Averaging and dividing by the \(j\)-set survival probability gives
\[
|\mathcal H|+u\frac{q-j}{m-j}\ge A_{m,q,j}.
\tag{1}
\]
Conversely, assign each of the \(m\) points an independent uniform label among \(q\) labels and lift an optimal \(j\)-set cover on those labels. Select all \(j\)-sets with repeated labels and all \(j\)-sets whose distinct labels are in the cover. Any \((j+1)\)-set with repeated labels has a \(j\)-set with that repeated pair, since \(j\ge2\); otherwise it meets a lifted cover edge. The repeat probability is at most \(\binom j2/q\) by a union bound, and conditional on distinctness the unordered label set is uniform. The expected size therefore gives
\[
T(m,j+1,j)\le A_{m,q,j}+\binom mj\binom j2/q.
\tag{2}
\]

## Application to token domination

Take a minimum dominating set \(D\), with \(b=|D_0|\) type-zero configurations (no small-side token), \(p=|D_2|\) type-two, and \(H\) the family of underlying \((k-1)\)-sets of \(D_1\) on the large side. Write \(d=|D_1|-|H|\) for the number of underlying sets selected in both positions. Every \(k\)-set containing no member of \(H\) must itself belong to \(D_0\): it can otherwise only be dominated by a selected type-one member inside it. Thus \(|H|+b\ge T(m,k,k-1)\), and \(|D|-T(m,k,k-1)\ge p+d\).

By [Benítez-Bobadilla, Contreras-Mendoza, Gómez-Galicia and Trujillo-Negrete, Theorem 1.4](https://arxiv.org/html/2611.15124v1#S3.SS2), \(|D|=T(m,k,k-1)+O_k(m^{k-2})\). Apply (1)–(2) at \(j=k-1\), with \(q=\lfloor m/2\rfloor\) and \(u=b\). This gives \(T(m,k,k-1)\le |H|+\rho b+O_k(m^{k-2})\), with \(\rho=(q-k+1)/(m-k+1)\le1/2\). Subtract from the size bound to get \((1-\rho)b+p+d=O_k(m^{k-2})\) as an upper estimate, hence \(b,d=O_k(m^{k-2})\).

Let \(\mathcal P\) be the family of underlying \((k-2)\)-sets of \(D_2\), with \(|\mathcal P|=p\). A \((k-1)\)-set \(U\) containing no member of \(\mathcal P\) has no type-two dominator for either of its two type-one positions. These positions have no neighbors in their own layer. Consequently either \(U\) lies in a selected type-zero \(k\)-set or both its type-one positions are selected. There are at most \(kb+d=O_k(m^{k-2})\) such uncovered \(U\).

Put \(j=k-2\) and use (1)–(2) on \(\mathcal P\), with \(q=\lfloor\sqrt m\rfloor\) and \(u=kb+d\). The two additive losses are
\[
O_k(m^j q/m)+O_k(m^j/q)=O_k(m^{j-1/2}).
\]
It follows that \(p\ge T(m,k-1,k-2)-O_k(m^{k-5/2})\), and \(|D|\ge T(m,k,k-1)+p\) proves the theorem.

**Explicit option.** For \(m\ge2k-2\) let \(C=\binom m{k-2}\), \(r=k-2\), \(E=|D|-T(m,k,k-1)\), and \(s=E-p\ge d\). In the first-stage bound use \(q=\lceil m/2\rceil\); the collision overhead is at most \((k-2)C\) from the consecutive binomial ratio. Thus \(b\le2s+2(k-2)C\) and the uncovered count in the second stage is at most \((2k+1)s+2k(k-2)C\). Inserting \(p=E-s\) into (1)–(2) shows that for \(r+1\le q\le m\) with \((2k+1)(q-r)\le m-r\) one may take the error bound
\[
C\left[\binom r2/q+2k(k-2)(q-r)/(m-r)\right].
\]
Indeed the remaining coefficient of \(s\) in the lower bound on \(E\) is nonnegative. Such an integer \(q\) of order \(\sqrt m\) exists for all sufficiently large \(m\).

**Scope.** The theorem identifies a universal second-order lower correction. It neither evaluates the two Turán terms nor supplies matching upper bounds for \(k\ge5\). Original and related sources checked December 21, 2026, including [Suvagiya's stronger \(k=4\) upper bound](https://arxiv.org/abs/2612.00048) and [the complete-bipartite study of Chinman et al.](https://arxiv.org/abs/2610.28936). The argument is analytical and uses no removal lemma. Independently audited internally; not externally peer reviewed.
