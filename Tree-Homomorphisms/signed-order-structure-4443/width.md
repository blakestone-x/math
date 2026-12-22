# Signed tree-domination width asymptotic: almost all trees form an antichain

Let t_n be number of nonisomorphic n-vertex unrooted trees and r_n corresponding rooted count. Consider BCNS signed relation H⪰_sT over all bounded symmetric real kernels (arXiv:2305.16542v2 §8), restricted to n-vertex connected trees with n≥2. Let W_s(n) be its width. The signed relation is a partial order by [general signed order theorem](theorem.md) (connected graphs with at least one edge). That note's stronger theorem shows every nonpositive connected graph (one with negative density on some real kernel) has no strict outgoing signed relation.

**Theorem.** For even n, W_s(n)=t_n exactly. For odd n≥3,
\[
       t_n-r_{(n+1)/2}\le W_s(n)\le t_n.
\]
Consequently
\[
       W_s(n)=t_n(1-O(n\alpha^{-n/2})),\qquad \alpha=2.955765\ldots,
\]
where error means 0≤1−W_s(n)/t_n≤O(n α^{-n/2}). In particular width asymptotic equals the entire number of trees, almost all are in one antichain. This is the SIGNED order, not ordinary nonnegative graphon order (whose exponential growth width was a separate theorem).

Proof. Every nonpositive tree is minimal under signed order, hence all distinct nonpositive n-vertex trees pairwise incomparable. If n even, e=n−1 odd, constant kernel−1 gives negative density to every tree; all are nonpositive. Thus full antichain.

For odd n, primary Antolín Camarena–Csóka–Hubai–Lippner–Lovász, *Positive graphs*, arXiv:1205.6510 Corollary19, European J. Combin. 52 (2016), 290–301, characterizes positive trees as those with stable reflection involution. In a nonempty tree the fixed vertex set of a nontrivial automorphism with fixed vertices is connected by uniqueness of paths, and a stable involution has independent fixed set, hence exactly one fixed vertex. Without fixed vertices an involution swaps the endpoints of the central edge, forbidden by stability. Thus positive tree consists of pairs of identical rooted branches at that fixed center. Equivalently it is obtained by identifying the roots of two identical rooted trees on (n+1)/2 vertices. Conversely any such doubling gives pointwise square rooted density and hence positive. In fact rooted half type uniquely determined from doubled tree: center is unique, since maximal root-depth appears in both halves, realizing even diameter through root; divide each rooted branch multiplicity by two. Hence number of positive n-vertex trees exactly r_((n+1)/2) (upper bound suffices here). All others form antichain, yielding inequality.

Primary Otter, *The Number of Trees*, Annals of Mathematics 49 (1948), 583–599, doi:10.2307/1969046, scanned original https://users.math.msu.edu/users/magyarp/Math482/Otter-Trees.pdf, proves
t_n∼c α^n n^(−5/2), r_h∼c' α^h h^(−3/2)
with same α>1 and positive constants. Thus r_((n+1)/2)/t_n=O(n α^(−n/2)); squeeze proves asymptotic. No need absolute constants. Also any signed chain contains at most one nonpositive tree, so height≤1+r_((n+1)/2) for odd n and height1 for even n. No exact odd-order height claim.

This answers signed-order version of BCNS width question much more sharply than mere exponential order. It uses previously known positive-tree enumeration structure and Otter asymptotic, together with new nonpositive-minimality lemma. Independent internal cold audit passed the exact positive-tree bijection, primary Corollary 19 and Otter asymptotics. External priority remains provisional.
