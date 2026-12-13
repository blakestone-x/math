# Sharp near-equal pressure multiplicity with isolated interior faces, for every size

Here is an extremal statement about **one labelled oriented plane topology at a time**. It is not a count summed over topologies.

## Theorem

Let $N\ge3$ be fixed. Use the planar equilibrium conventions of [the isolated-star theorem](../isolated-interior-stars-pressure-count-1817/theorem.md): $N$ actual bounded complementary faces, all separately labelled; exterior pressure zero; unit tensions, circular or straight edges, trivalent angles $120^\circ$ and curvature equal to left pressure minus right pressure. An interior face means one with no exterior contact. Assume that **no two interior faces share an interface**. Strict stability means positive second variation at fixed individual areas modulo infinitesimal rigid motions. Count equilibria up to translations and rotations.

Write
$$
 r=\lfloor(N-2)/5\rfloor .
$$
For pairwise distinct positive bounded-face pressures sufficiently close in ratio to one (depending on $N$), the number of strictly stable equilibria with those pressures in any one fixed labelled oriented topology of this class is at most **$5^r$**. For each $N$ some such topology attains this bound on open pressure sets arbitrarily near the all-ones vector.

Thus the **maximum** over the permitted topologies and sufficiently near-equal pairwise distinct pressure vectors is exactly $5^r$. Not every topology attains it. No conclusion is drawn for adjacent interior faces or for a group of labels having more than $N$ connected faces. These are equilibria, not necessarily global perimeter minimizers; the different realizations need not have the same area vector.

## Upper bound

By the [dual structure lemma](../isolated-interior-stars-pressure-count-1817/structure.md) the bounded dual of any such strictly stable cluster, after deleting the $s$ isolated interior vertices, is a dissection of an $(N-s)$-gon into $s$ hexagons and $k$ triangles. Triangulating these cells gives $4s+k=N-s-2$, hence $s\le r$. The [isolated-star count](https://github.com/blakestone-x/math/tree/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817) bounds the multiplicity by $5^s$ since every local star is nonconstant.

## Attainment, with the cases separated

* For $3\le N\le6$ the bound is one. [Small convex patches](small.md) realize it at near-equal pressures.
* For $7\le N\le10$ use the [seven-face family](https://github.com/blakestone-x/math/tree/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798) and [one to three nonconsecutive additions](https://github.com/blakestone-x/math/tree/c742211a32a25ce0cdd6aeb0c2f34291d943f0cb/Square-Partitions/decorated-planar-flower-pressure-examples-1820).
* At $N=11$ one center needs four additions. Two pairs of additions are adjacent in the ring. [The separate eleven-face argument](eleven.md) opens both collapsed contacts and verifies strict stability.
* For $N=5r+2+t$, $r\ge2$, $0\le t\le4$, start from the [chain of $r$ fans](../flower-chain-product-pressure-multiplicity-1831/theorem.md). For $t=0$ this is the desired example. For $t=1,\ldots,4$ use [independent terminal additions](ends.md), at most two at each end. These are disjoint from all shared contacts. The [two-fan construction](https://github.com/blakestone-x/math/tree/1a1519fdc1ea9b7b0e8b372c949065f6681d8f68/Square-Partitions/twin-flower-twenty-five-equilibria-1829) fixes the orientation and opening conventions at a join.

The [stability certificate](certificate.md) supplies the additional quadratic form checks for the small, eleven-face and terminal cases. The modules used in longer chains are handled by telescoping boundary terms, not by sampling chain lengths.

**Prior art and scope.** The geometry of adding triangles is classical; see [Mancini and Oguey](https://arxiv.org/abs/cond-mat/0303509) and their [decorated-vertex analysis](https://arxiv.org/abs/cond-mat/0610541). See also [Morgan’s pressure-coordinate question](https://arxiv.org/pdf/1605.07423#page=3) and [Fortes et al.](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf) on flower and chain stability. The claim here concerns the specified extremal multiplicity at positive second variation. Literature checked 2026-12-13 UTC; no assertion of priority, formal verification or external peer review.
