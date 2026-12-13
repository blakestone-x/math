# The second or third distance is rare on a seven- or nine-cycle with attached leaves

**Theorem.** Let the whole diameter graph of $n$ distinct planar sites consist of an odd cycle of length $h\in\{7,9\}$, at least one pendant edge at a cycle vertex, any further pendant edges at cycle vertices, and arbitrary isolates. Scale the three largest distinct distances to $D>1>d$. With $\mu$ counting unordered pairs,
$$
                         \mu(1)>n\quad\Longrightarrow\quad \mu(d)\le n .
$$
Thus the diameter and one of the two following lengths are rare. Here $h$ counts **cycle vertices**, not all diameter endpoints and not the size of the convex hull. Neither a five-cycle nor a cycle without leaves is covered by this assertion.

The [common ledgers](ledgers.md) below transfer the local arguments of [2176](../large-odd-diameter-cycles-with-pendants-2176/theorem.md) to these two sizes, with different scale and angle tests. Then:

* [Strict levels](strict.md) gives separate seven- and nine-cycle exclusions.
* [The equal level](plateau.md) proves a debit for an occupied exterior angle, ruling out the remaining case at both sizes.

These files form a single proof. The [optional checks](checks.py) reproduce scalar guards and cyclic bookkeeping with Python 3. They are not used as a substitute for the proof.

### Consequence at nineteen points

If $n=19$, the diameter core is a seven-cycle, and the strict hull size is nine, one or two attached leaves give respectively eight or nine active vertices. In either case the implication above is unconditional on all other parameters: having at least twenty pairs at each of the second and third ranks is impossible. In particular this covers five, six or seven unit pairs on the hull and seven core spoke centers, without a lower bound on the minimum distance. To see the numerical check more explicitly, the ledger here will force $r=2$ at seven under both richness inequalities, hence $\mu(1)=20$ by (1) of the common ledgers. With no isolate-isolate units, if the number of hull unit pairs is respectively $5,6,7$, the number of unit pairs from a hull site to a nonvertex must be $15,14,13$ respectively. These are necessary counts, not claims of realizability; they do not prevent the subsequent contradiction. The checks file expands this projection over one and two leaves. This does not settle all nineteen-point sets.
