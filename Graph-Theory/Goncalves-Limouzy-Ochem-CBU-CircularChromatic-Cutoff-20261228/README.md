# Exact circular chromatic cutoff for contact graphs of boxes with unidirectional contacts (Gonçalves–Limouzy–Ochem Problem 36)

Independently internally audited complete source-problem resolution, December 28, 2026.

## Source, definitions, and prior

Daniel Gonçalves, Vincent Limouzy and Pascal Ochem, *Contact graphs of boxes with unidirectional contacts*, DMTCS 25:3 (2024), DOI 10.46298/dmtcs.10805; arXiv:2301.03865v4, https://arxiv.org/abs/2301.03865 (latest revision 3 May 2024); direct https://arxiv.org/html/2301.03865v4, §7 Theorem 35, Problem 36, Theorem 37. Published PDF https://dmtcs.episciences.org/articles/12946/download, p14.

CBU is the union over all finite dimensions of classes of intersection graphs of interior-disjoint axis-parallel boxes whose pairwise nonempty intersections occur on a (d−1)-dimensional box perpendicular to the same direction. Source §2, Claims 1–2, establishes the homogeneous arc labeling, and the necessary orientations of all 4- and 5-cycles. Arbitrary subgraphs, not just induced subgraphs, preserve homogeneous arc labeling by restriction; by the source Theorem 24 equivalence this also preserves membership in CBU. The source Theorem 37 says that if G admits a graph homomorphism to H∈CBU, then G∈CBU. Its Theorem 35 already establishes that every graph with circular chromatic number at most 5/2 belongs to CBU, by homomorphism to the 5-cycle. It reports K_{8/3}∉CBU and asks in Problem 36 for the largest c such that all graphs with χ_c≤c (or χ_c<c) are CBU.

The lower guarantee 5/2, source orientation lemma, and homomorphism closure are all credited prior results. The new claim is that arbitrarily small improvements over 5/2 fail, by an explicit infinite sequence of non-CBU circular complete graphs and a sharp circulant classification. Current repository exact source identifier search 2301.03865 returned zero. Direct conventional searches for the author/title, Problem 36, and CBU circular-chromatic threshold yielded the source and related literature but no answer. Indexed research archive/AI registry searches (Diderot, WRS, AI proof watch, Hexagon, Left to Solve) did not reveal this result; the direct LTS guessed source-ID URL was inaccessible and not treated as proof of absence. The related recent Hexagon preprint about horizontal rectangle contacts and piercing cites these authors but has a different question. Priority remains provisional.

## Theorem

For finite simple graphs, each of the following sets of real numbers is exactly the interval (−∞,5/2]:

{c: every G with χ_c(G)≤c belongs to CBU},
{c: every G with χ_c(G)<c belongs to CBU}.

In particular the largest constant in either formulation of Problem 36 is exactly 5/2, attained in both formulations. Moreover for every pair of positive integers p,q with p≥2q, the circular complete graph K_{p/q} belongs to CBU if and only if p/q≤5/2.

Here K_{p/q} has vertices Z/pZ and two distinct vertices adjacent exactly when their clockwise integer distance belongs to [q,p−q]. The circular chromatic number χ_c(G) is the infimum of such ratios p/q admitting a homomorphism G→K_{p/q} (standard definition, with the usual harmless convention for edgeless graphs).

Explicit witnesses to sharpness: for every integer r≥1,

p=5r+3,     q=2r+1,

K_{p/q}∉CBU and χ_c(K_{p/q})≤p/q = 5/2+1/(4r+2). Thus for every real c>5/2, one of these witnesses satisfies χ_c<c, showing failure even in the strict formulation.

The essential entirely finite combinatorial theorem is:

**Circulant theorem.** For every integer n≥5 define J_n on Z/nZ with edges between vertices at difference ±1 or ±4. Then J_n∈CBU if and only if 5 divides n.

This alone yields the claimed sharp cutoff.

## 1. The local orientation rules, from the geometric definition

Suppose G∈CBU. Project each representing box onto the contact axis, obtaining positive-length intervals [a_v,b_v]. Whenever uv is an edge, exactly one of b_u=a_v or b_v=a_u holds (strict positivity excludes both). Orient u→v in the first case, and label its arc by b_u=a_v. At each vertex all incoming arcs have its left label, all outgoing arcs its right label, and left<right.

In particular, as source Claim 2 states, on every simple 4-cycle the number of edges directed forward in either cyclic traversal is exactly two. On every simple 5-cycle it is either two or three, with the two minority-oriented edges consecutive in cyclic order. These rules do not require the cycles to be induced. For clarity, both follow directly from the labels: along a cyclic traversal, write sign + for a forward arc and − for a backward arc. If consecutive signs differ, their labels coincide (both arcs enter or both leave the shared vertex). A consecutive ++ pair strictly increases the labels; a consecutive −− pair strictly decreases them. Therefore a cyclic sign list cannot have a ++ pair without a −− pair or vice versa. A 4-cycle must consequently either alternate or have two plus and two minus. For a 5-cycle it must have two of one and three of the other; if the minority two are nonconsecutive, there is an adjacent majority pair but no adjacent minority pair, contradiction. This derives exactly the necessary rules separately credited to the source.

## 2. A finite local-to-global periodicity obstruction

Assume n≥6 and J_n∈CBU. Use the preceding orientation of its edges. With indices modulo n, define signs

s_i=+1 if i→i+1 and −1 otherwise,
t_i=+1 if i→i+4 and −1 otherwise.

For every i, the cycle (i,i+1,i+5,i+4,i) is simple: its four distinct residues are 0,1,5,4 shifted by i, distinct when n≥6; all required edges have differences ±1 or ±4. Its traversal signs are s_i,t_{i+1},−s_{i+4},−t_i. The 4-cycle rule implies exactly two positives and two negatives, hence

s_i+t_{i+1}−s_{i+4}−t_i=0.

Equivalently the quantity

c_i=s_i+s_{i+1}+s_{i+2}+s_{i+3}−t_i

is independent of i, since c_{i+1}−c_i=s_{i+4}−s_i−(t_{i+1}−t_i)=0.

For every i the cycle (i,i+1,i+2,i+3,i+4,i) is likewise a simple 5-cycle, with traversal signs (s_i,s_{i+1},s_{i+2},s_{i+3},−t_i). Its 5-cycle rule forces c_i∈{−1,1}, as well as cyclic adjacency of its minority pair. Thus the common c_i is ±1. Reversing all arcs preserves the homogeneous orientation (negate the labels and swap the interval endpoints correspondingly), so without loss of generality the common c_i=1. Equivalently every displayed 5-cycle has three plus and two minus, with its two minus signs consecutive in the cyclic sign list.

Consequently the four-letter path word (s_i,s_{i+1},s_{i+2},s_{i+3}) is subject to just two alternatives:
* t_i=−1, so the closing sign is plus: this four-letter word contains exactly two minus signs, adjacent within the word.
* t_i=+1, so the closing sign is minus: this four-letter word contains exactly one minus sign, necessarily at its first or last position to be adjacent to the closing minus in cyclic order.

In particular the cyclic sequence of s signs contains a minus, because an all-plus window is forbidden. Each minus has a neighboring minus: if s_j=− and both s_{j−1},s_{j+1}=+, consider the four-word starting at j−1. If it has only one minus, that minus is interior, forbidden. If it has two, they must be adjacent, which is impossible because both neighbors of s_j are plus. Thus there is no isolated minus. There is no run of three minus signs, since every such run lies in a four-word containing at least three minus signs. Every maximal minus run therefore has length exactly two.

Now consider the plus run between two consecutive minus pairs around the cyclic sequence. It has length at least one (else the minus runs coalesce); if its length is one, the four-word consisting of the last minus of one pair, the plus, and the two minuses of the next has three minuses, forbidden. If its length is two, the word consisting of the last minus, the two pluses and the first minus of the next pair has two nonadjacent minuses, forbidden. If its length is at least four, a four-word of pluses is forbidden. Thus every maximal plus run has length exactly three.

We have proved that the entire cyclic sequence (s_i) is a cyclic rotation of repeated copies of (−,−,+,+,+). In particular n must be divisible by five. The argument covers n=6,7,8 too: both cycles used are simple, and even when n=8 and a ±4 chord is its own reverse, the definitions merely impose additional consistency t_{i+4}=−t_i; the necessary cycle constraints above remain valid. No distinctness of all oriented chord variables was assumed.

Conversely, if 5 divides n then reduction i mod 5 is a homomorphism J_n→C_5, because both ±1 and ±4 map to steps ±1 modulo 5. The source Theorems 35 and 37 give C_5∈CBU and homomorphism closure, thus J_n∈CBU. At n=5 J_5=C_5 directly (the two nominal edge differences coincide), so the theorem holds also there. This proves the claimed equivalence for every n≥5.

## 3. The sharp family of circular complete graph obstructions

Let r≥1, p=5r+3, q=2r+1; then p≥8, q≥3, p≥2q, gcd(p,q)=1 because 5q=2p−1. Since q+1≤p−q (equivalently r≥0), both ±q and ±(q+1) are edge differences in K_{p/q}. Relabel its vertices by the bijection

Z/pZ → Z/pZ,    i ↦ qi mod p.

A difference of +1 maps to +q, an allowed difference. A difference +4 maps to +4q≡−(q+1) mod p by 5q=2p−1, another allowed difference. The opposite signs similarly map to allowed differences. Therefore the map realizes J_p as a spanning subgraph of K_{p/q} (not necessarily induced). Since p≡3 mod 5, the circulant theorem forbids J_p∈CBU. If K_{p/q} were CBU, its homogeneous orientation would restrict to J_p, giving the impossible necessary cycle constraints. Hence K_{p/q}∉CBU.

By the definition of circular complete graphs, K_{p/q} has a (p,q)-coloring, namely the identity labeling, so χ_c(K_{p/q})≤p/q. The exact value is not required. Algebra gives p/q=5/2+1/(4r+2)→5/2 from above. For any real c>5/2 choose r large with p/q<c. The resulting finite non-CBU witness has χ_c<c and therefore refutes both universal guarantees at c. The prior Theorem 35 includes c=5/2 and all smaller values, proving both exact maximal constants.

## 4. Classification of all circular complete graphs

For p≥2q and p/q≤5/2 the source Theorem 35 gives K_{p/q}∈CBU. For the opposite direction take any p,q with p/q>5/2. Choose a witness A/B=(5r+3)/(2r+1)≤p/q. There is an elementary graph homomorphism K_{A/B}→K_{p/q}:
for 0≤i<A, set f(i)=floor(pi/A) modulo p. Extend f to integers by f(i+A)=f(i)+p. If an oriented edge of the first circular graph has lifted difference d∈[B,A−B], then
floor(pd/A)≤f(i+d)−f(i)≤ceil(pd/A).
Because pB/A≥q, the lower bound is at least q and the upper bound at most p−q. These images are distinct and adjacent in the second graph. This proves the homomorphism, including possible coincidences of nonadjacent vertices and arbitrary wraparound of the lift. The source Theorem 37 implies that K_{p/q}∈CBU would force K_{A/B}∈CBU, a contradiction. Therefore every circular complete graph above the exact threshold is excluded.

No claims about the fixed-dimension CBU recognition complexity, the separate Problems 7 or 41, or actual circular chromatic bounds for all CBU graphs are made. CBU contains graphs of arbitrarily high ordinary chromatic number; the statement here classifies the *universal sufficient condition* based solely on a graph's circular chromatic number. The two distinct quantifiers from Problem 36 are both answered by the same sharp closed threshold.
