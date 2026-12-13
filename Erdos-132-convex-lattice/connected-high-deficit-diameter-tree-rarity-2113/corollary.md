# Connected high-deficit diameter trees at every induced matching number

Keep the [hypotheses and notation](theorem.md) on the three distinct lengths $D>1>d$ and on the active diameter graph being one tree. If $\delta\ge p$ and $N>n$, then
\[
                              \boxed{\mu(d)\le n}.
\]
In fact for $\rho\le3$, $N=n+1$ by [Theorem A](theorem.md) for a tree with at least two edges, or [Theorem B](single.md) for one edge. For $\rho\ge4$ the [independent result 2090](../high-deficit-induced-diameter-forests-2090/theorem.md) applies since the diameter graph is a forest with the required induced matching number, and gives $N+\mu(d)\le2n-\ell$ with $\ell\ge0$, hence $\mu(d)\le n-1$. No $\rho\ge4$ argument is used for the short profiles.

Consequently the diameter and at least one of the next two lengths are rare, meaning realized on at most $n$ unordered pairs: the diameter has $a-1<n$ pairs, and if $N\le n$ we may use the unit length instead. The weaker conclusion of **two unspecified rare lengths** for $n\ge5$ would already follow without Theorem B by substituting [1930](../unique-diameter-two-rare-distances-1930/theorem.md) on the single-edge branch. Theorem B is required here to identify the third length as a witness when $N>n$ on that branch.

There is no claim on disconnected active graphs, cycles, or $\delta<p$ in this corollary. The three-length assumption ensures that the third length considered is realized.
