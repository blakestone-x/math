# The old-only three-leaf split chart of a five-deficit diameter pentagon is empty

**Theorem.** In a planar set with a subcubic diameter five-cycle having five distinct turn deficits, at most eight distances, and diameter cover at least four, choose any three leaves whose supported trunk sites are consecutive in diameter traversal. At least one of their six distances to their host's two unit trunk neighbors is novel, meaning it is not among the five nonunit trunk distances. In other words, the all-old split chart in the [five-deficit dimension reduction](../c5-five-deficit-dimension/README.md) is impossible. No point-count or diameter-multiplicity bound is used.

## 1. Exact affine reduction

Normalize the diameter to one and angleify lengths by `2 arcsin(length/2)`. Let U=π/3 be the unit-angle label and write `0<θ_1<...<θ_5<U` for the five deficits. They are the five distinct nonunit boundary angles. Their sum is `3U`. By the [three-leaf witness lemma](../c5-nonregular-shape-and-finite-support.md#2-a-three-leaf-witness-always-exists-with-consecutive-hosts), the two unchosen sites are adjacent in the diameter cycle. The leaf at each chosen site is on the open unit arc between its two trunk neighbors, splitting its deficit exactly into two strictly smaller angleified labels. Assume all six split addends are old.

Each target deficit is then the sum of an unordered pair (possibly equal) of smaller old deficits. The smallest deficit is not a target. The only two deficits not chosen as targets are therefore the smallest, called m, and another n. In sorted angular order, express each θ as a nonnegative integer form `p_i m+q_i n` by applying the three split relations in order. If `A=Σp_i` and `B=Σq_i`, the angular total gives
```
A m+B n=π.
```
Set `X=m/U` and eliminate n; every normalized deficit has the form `((B p_i−A q_i)X+3q_i)/B`.

We also need a strict adjacency inequality in ordinary convex boundary order. For two consecutive boundary sides V_iV_(i+1), V_(i+1)V_(i+2), use the unit-circle host of the latter side and compare distances from V_i along that small unit arc. The nearer endpoint is at its old boundary length from V_i; the farther endpoint is at the diameter. The radius of V_i about that host is strictly below one. The angleified distance strictly contracts angular spans, as in the [derivative proof](../c5-five-deficit-dimension/README.md#3-each-leaf-adds-only-finite-ambiguity-above-the-trunk). Thus the two neighboring boundary angle labels sum to strictly more than U. Equivalently consecutive normalized labels must have sum greater than one. This argument holds regardless of which sides have a supported host.

The ledger starts from exactly 288 choices of the unordered split pairs (including old-only recursive substitutions). Sorted positive angles strictly below U and total π leave 35 choices. Up to rotation and reflection there are twelve rim orders of the five distinct ranks. The two unchosen support sites must be adjacent in the diameter traversal, hence the corresponding two rim angles are at nonadjacent rim positions (the host-to-side correspondence is a fixed cyclic shift). This leaves 210 split-and-rim profiles before the strict adjacent sums. Those sums leave only eighteen. All feasibility checks are rational linear inequalities in X and their endpoints are kept as exact fractions; cells must have a nonempty open interval.

## 2. Exact complex closure for all eighteen profiles

For each remaining chart choose the increasing angular traversal of the star, which reads the listed rim angles by step two. A directed unit edge rotates by `−exp(−iθ)` across a deficit θ. Write
```
w=exp(−i m/B),   η=exp(−iπ/B).
```
Then `exp(−in)=η w^(−A)`, so the step across a deficit `p m+q n` is exactly `−η^q w^(Bp−Aq)`. Beginning the first directed unit edge in direction one, the five edge directions are the corresponding successive prefix monomials (the empty prefix and prefixes of lengths one through four). Their sum is a Laurent polynomial over the exact cyclotomic field `Q(η)`, and it must be zero. Since w and η have unit modulus, the conjugate reciprocal polynomial must also vanish at w.

The verifier computes these two polynomials after clearing only monomials; every one of the eighteen gcds is the constant one. Thus there is no physical core in any old-only profile. No root isolation or support sample is needed, and the argument excludes even the eight-point witness before trying to extend it.

**Replay:** run `python verify.py` using SymPy. It reconstructs the 288-to-18 affine ledger independently in Python fractions, then computes every gcd over its exact number field. The theorem excludes only rank zero; profiles where at least one leaf split uses a novel value remain.
