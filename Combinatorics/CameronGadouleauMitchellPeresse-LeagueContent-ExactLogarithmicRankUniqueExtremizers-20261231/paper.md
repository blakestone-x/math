# Exact maximum league content at logarithmically small rank

Blake Stone — 31 December 2026

## Abstract

Cameron, Gadouleau, Mitchell and Peresse (2015/2017) ask for the maximum content of a league: a family of k-element subsets and a family of partitions into k nonempty parts, with no subset transversal to any of the partitions. Their common-pair construction is eventually exactly optimal for every fixed k≥3. More strongly, for every fixed ε>0 the same exact formula and uniqueness of extremizers hold uniformly for 3≤k≤(1/4−ε)log n, for all sufficiently large n. The proof uses a bounded-depth matching cover of the hypergraph of subsets, independent-petal rainbow tests, an auxiliary graph of forced monochromatic pairs, and a discrete final comparison that excludes even one extra or missing subset. This gives a whole logarithmic-rank regime of the source's open problem, not its unrestricted evaluation.

## 1. Statement and source

Let [n]={1,...,n}, 1≤k≤n. A league (P,S) consists of a family P of partitions of [n] into exactly k nonempty blocks and a family S of k-subsets of [n], such that no Y∈S is a transversal (one point from every block) of any p∈P. Let F(n,k) denote the largest possible product |P||S|. Let S_2(n,k) denote a Stirling number of the second kind; we use a subscript to distinguish it from the subset family S. All logarithms in the theorem are natural.

**Theorem.** For every fixed ε∈(0,1/4) there is n_0(ε) such that for all integers n≥n_0(ε) and 3≤k≤(1/4−ε)log n,
```
F(n,k) = binom(n−2,k−2) S_2(n−1,k).
```
Up to a relabeling, the only extremal league has S equal to all k-subsets containing {1,2} and P equal to all k-partitions in which 1 and 2 lie in the same block.

In particular the formula holds for every fixed k≥3 at all sufficiently large n, and eventually along every integer sequence k=o(log n), k≥3. In this regime the sharp asymptotic is also
```
F(n,k) ~ binom(n−2,k−2) k^(n−1)/k!
```
uniformly. The proof gives exact equality, not solely an asymptotic ratio. It leaves k near a positive fraction of n, unrestricted k, and the separate interval-partition function F*(n,k) open.

The primary source is P. J. Cameron, M. Gadouleau, J. D. Mitchell and Y. Peresse, *Chains of subsemigroups*, Israel Journal of Mathematics 220 (2017), 479–508, DOI:10.1007/s11856-017-1523-x, arXiv:1501.06394v1 (26 January 2015), https://arxiv.org/abs/1501.06394. In §4.2 equations (3)–(4) it gives two lower constructions, including exactly the common-pair construction in our theorem; Proposition 4.4 evaluates k=1,2,n−1,n; Table 1 contains small n exact values. Section 10 Problem 2 asks to evaluate F and its interval variant. The source's common-pair lower construction is fully credited. The author/coauthor survey *Permutation groups and transformation semigroups* (2017, https://cameroncounts.wordpress.com/wp-content/uploads/2017/03/pgts.pdf , §5.2 p.49) also repeats the open question and both lower constructions. Our contribution is the matching upper bound with eventual exact uniqueness uniformly through the stated growing-rank range. For k=2 the source's already-known triangle structure is different.

## 2. Colorings, probability parameters and elementary links

View S as the edge set of a simple k-uniform hypergraph. Color each of the n points independently and uniformly from [k]; the random coloring need not be surjective. A k-edge is rainbow if its colors are all distinct. Write E for the event that no edge of S is rainbow. Every partition in P has exactly k! distinct surjective labeled colorings, each satisfying E, so
```
|P| ≤ (k^n/k!) Pr(E).                                      (1)
```
Moreover the number of surjective labeled colorings satisfying E divided by k! is the maximum possible |P| for this fixed edge family. The upper bound (1) is intentionally permitted to count non-surjective colorings. We explicitly account for their effect at the end, to obtain an exact integer maximum.

Fix ε and c=1/4−ε. All estimates below are uniform for 3≤k≤c log n. Define
```
p0 = k!/k^k,                 L=ceil(10 k log(n)/p0),
B = binom(n−2,k−2),         η=n^(−10k+2).
```
Here p0 is the probability that one random k-edge is rainbow. Since
```
log(k!) ≥ integral_1^k log(x) dx = k log k − k +1,
```
we have p0≥e^(−k), and L≤11 k log(n)e^k for sufficiently large n. Thus L is bounded by a polynomial in log n times n^c. By construction exp(−p0 L)≤n^(−10k).

A matching of hyperedges means pairwise disjoint edges. For a set U of vertices contained in some edge, its link is the family of sets Y\U as Y ranges over edges Y∈S containing U. A matching in this link gives edges with common core U and disjoint petals. We use links of a vertex and a pair only.

If the hypergraph itself has a matching of L edges, the independent rainbow tests imply Pr(E)≤(1−p0)^L≤n^(−10k). The same estimate holds if some vertex link has a matching of L petals. Indeed, conditioning on that vertex's fixed color, the L petals use disjoint random variables, and each completes a rainbow with probability (k−1)!/k^(k−1)=p0. In either case,
```
|P||S| ≤ (k^n/k!) binom(n,k)n^(−10k)=o((k^n/k!) B/k).       (2)
```
For the last assertion use binom(n,k)/B=n(n−1)/(k(k−1)); its ratio to the stated main quantity is at most kn² n^(−10k), tending uniformly to zero. These hypergraphs are strictly suboptimal compared with the source's common-pair league, whose content is B S_2(n−1,k). Indeed the elementary union bound for missing colors gives
```
S_2(n−1,k) ≥ (k^(n−1)/k!) [1−k e^(−(n−1)/k)],              (3)
```
so its ratio to (k^n/k!)B/k tends uniformly to one.

Henceforth the original hypergraph and every vertex link have matching number less than L.

## 3. A bounded-depth cover and forced pairs

For every finite hypergraph, the union of a maximal matching is a vertex cover (intersects every edge), otherwise another disjoint edge could be added. Choose a maximal matching of the original hypergraph and let its union be V_0; then |V_0|≤k(L−1). For each v∈V_0, choose a maximal matching in its (k−1)-uniform link, and let W_v be the union of its members. Thus |W_v|≤(k−1)(L−1) and W_v meets every link edge at v. Every original k-edge contains v∈V_0 and a distinct w∈W_v. Consequently a collection Q of at most k(k−1)L² pairs covers all edges, in the sense that each edge contains at least one pair from Q. These covers depend only on the hypergraph, not the colors.

Call a pair {u,v} heavy if its (k−2)-uniform link has a matching of at least L petals, and let G be the simple graph of all heavy pairs, including heavy pairs outside Q. Put e=e(G) and r=n−c(G), with c(G) its number of connected components including isolated vertices. This r is the graphic rank, the sum of |C|−1 over components C.

For a fixed heavy pair, conditioning on two distinct colors at its endpoints, the disjoint petals complete independent rainbows of probability
```
p2=(k−2)!/k^(k−2) ≥ p0.
```
(The ratio is k/(k−1).) Thus Pr(E and the given heavy pair is bichromatic)≤exp(−p0L)≤n^(−10k). This is valid even though the tests for different pairs may be dependent. Let A be the event all heavy pairs are monochromatic. By a union bound over fewer than n² pairs,
```
Pr(E \ A) ≤ η.                                            (4)
```
The event A is exactly that the coloring is constant on each component of G; its probability is k^(−r). Conditional on A, the common colors of the components are independent uniform choices in [k], because every component-level coloring has the same number (one) of vertex-color assignments and these assignments were initially equally probable. Therefore
```
Pr(E) ≤ k^(−r)+η.                                         (5)
```

Bound next the number of residual hyperedges containing no heavy pair. Such an edge contains a pair in Q, which must be nonheavy. For a nonheavy pair, a maximal matching of its link contains fewer than L petals; its vertices form a cover of size at most (k−2)(L−1). Each original edge containing this pair therefore contains one additional point in its link cover. Thus at most (k−2)L binom(n−3,k−3) edges contain a particular nonheavy pair, including the case k=3. The number of residual edges is bounded by
```
R = k³ L³ binom(n−3,k−3).
```
Every other edge contains a heavy pair, each of which is contained in exactly B possible k-sets. By the union bound for these sets,
```
|S| ≤ e B + R.                                            (6)
```
There is no assumption that occurrences of distinct heavy pairs are disjoint.

The essential uniform estimate is
```
(k/p0)(R/B) = (k/p0) k³ L³ (k−2)/(n−2)
            ≤ poly(log n) n^(4c−1) → 0.                   (7)
```
Here we used p0≥e^(−k), L≤11k log(n)e^k, and c<1/4. In particular R=o(p0 B/k), uniformly. Also
```
(k/p0) η binom(n,k)/B ≤ (k/p0)n² n^(−10k+2) → 0.          (8)
```
The missing-color error from (3) is much smaller than p0: uniformly in this range, k e^(−(n−1)/k)=o(p0). These explicit estimates are what permit the later exact extremal argument, even where the rainbow probability p0 itself tends to zero.

## 4. The graphic rank inequality and elimination of nonoptimal graphs

Write component sizes of G as a_1,...,a_j≥1 and d_i=a_i−1. Then r=Σ d_i≥0 and
```
e ≤ Σ binom(d_i+1,2) ≤ binom(r+1,2).
```
The second inequality follows by expanding (Σ d_i)^2 and keeping the nonnegative cross terms. Equality for r>0 requires a complete graph on one nontrivial component with r+1 vertices and isolated points elsewhere, because two positive d_i would give a strict cross term.

For integers r≥1 and k≥3,
```
e k^(−r) ≤ binom(r+1,2) k^(−r) ≤ 1/k.                     (9)
```
For the second inequality, the ratio of consecutive terms in r is (r+2)/(r k). At r=1 the ratio is 3/k≤1, with equality only at k=3; subsequent ratios are strictly smaller than one. More precisely, unless G consists of exactly one edge (r=1), or k=3 and G consists of a single triangle and isolated vertices (r=2,e=3), we have the uniform gap
```
e k^(−r) ≤ 3/(4k).                                        (10)
```
Indeed r=0 gives e=0, r=1 necessarily has e=1; for r=2 and k≥4 the ratio to 1/k is ≤3/k≤3/4; for r=2,k=3 but noncomplete e≤2 the ratio is ≤2/3. For r≥3 the ratio is at most 6/k²≤2/3 by the decreasing terms. This checks every possible exception in (10).

Combining (1), (5) and (6), and bounding the η term by |S|≤binom(n,k), gives
```
(k!/k^n)|S||P| ≤ e B k^(−r) + R k^(−r) + η binom(n,k).
```
For a graph in (10), this is at most (3/4+o(1))B/k by (7)–(8), strictly smaller than the common-pair lower construction (3) for all sufficiently large n uniformly. Thus every extremal league must have heavy graph G equal to a single edge or, when k=3, a single triangle, with all other vertices isolated.

## 5. Exactness: no extra subset, no missing subset

In either surviving graph, every nontrivial component is complete, e k^(−r)=1/k, and either (e,r)=(1,1) or (k,e,r)=(3,3,2). Let S_full be the family of all k-sets containing at least one edge of G. Suppose first that some Y∈S does not belong to S_full. Then Y contains at most one point of each component of G: it cannot include two distinct vertices of a complete nontrivial component without containing a heavy edge. Conditional on A, the colors at its k vertices are therefore independent uniform in [k]. Its chance of being rainbow is p0, and E forbids this. In place of (5) we get the stronger estimate
```
Pr(E) ≤ (1−p0) k^(−r)+η.
```
Consequently
```
(k!/k^n)|S||P| ≤ (1−p0) B/k + R + η binom(n,k)
              = [1−p0+o(p0)] B/k .
```
By (3) and the missing-color bound following (8), this is strictly smaller than the common-pair lower construction uniformly for large n. Thus an extremal S is contained in S_full, not merely within a small symmetric difference.

Next compute the exact league value for S_full. A surjective k-coloring with all G-edges monochromatic has no rainbow k-set from S_full. Conversely, in a surjective coloring, if any G-edge had distinct colors, then one could choose a representative of each of the k−2 other colors, all distinct from the endpoints and each other; the resulting rainbow edge belongs to S_full. Hence the partitions compatible with S_full are precisely those that identify all vertices in each component of G. Collapsing each component to one point produces n−r points, so exactly S_2(n−r,k) such unordered partitions exist. In particular the complete-family content equals |S_full| S_2(n−r,k). This exact surjective argument applies equally to the triangle.

We show even one missing subset is incompatible with optimality. Let h=|S_full|, so h≤binom(n,k)≤n^k. If S is a proper subset of S_full, from (1), (5) and |S|≤h−1,
```
(k!/k^n)|S||P| ≤ (h−1)(k^(−r)+η).
```
On the other hand by the missing-color union bound on n−r collapsed points, the complete-family league's normalized content is at least
```
h k^(−r) [1−k e^(−(n−r)/k)] .
```
The second is strictly greater than the first if
```
(h−1)k^r η + h k e^(−(n−r)/k) < 1.                       (11)
```
This holds uniformly for large n: r≤2, η=n^(−10k+2), h≤n^k, so the first term tends to zero. The logarithm of an upper bound on the second is k log n+log k−(n−2)/k, which tends to minus infinity uniformly for 3≤k≤c log n. Thus replacing a proper S subset by S_full with all its compatible partitions strictly improves the product. This is a genuine one-edge comparison, not an error bound of order o(h). Since F is positive for large n, a maximizer must also use all compatible partitions for its fixed S, as adding a missing compatible partition strictly increases content.

It remains to choose between the two complete families. With a single heavy edge S_full has size B, r=1, and product B S_2(n−1,k), as desired. For the exceptional graph k=3 with a triangle, S_full has size 3(n−3)+1=3n−8 (two triangle vertices and one outside point, or the triangle itself), and r=2. Its product is (3n−8) S_2(n−2,3). The exact formula
```
S_2(m,3)=(3^m−3·2^m+3)/6
```
follows by inclusion–exclusion. Hence for n→∞
```
(n−2)S_2(n−1,3) − (3n−8)S_2(n−2,3)
 = (2/3)·3^(n−1)/6 + O(n 2^n) > 0
```
for all sufficiently large n. This excludes the triangle and proves the exact unique extremal structure, up to relabeling. The threshold for k=3 can be absorbed into n_0(ε). Together with the previous uniform exclusions, this proves the theorem.

## 6. Context, precise scope and priority

The proof uses only labeled IID colorings as an upper-counting device, elementary maximal matching covers, and graph rank. The common-pair lower construction is from the primary source; it is not attributed here as new. The exact comparison (11), which depends on choosing the petal threshold of order k log n/p0 rather than merely log n/p0, is essential for the eventual exact result. The rank restriction c<1/4 comes from the uniform elementary cover remainder in (7); no claim is made that this is a true transition or that the same formula holds beyond the proven range. Indeed the source's table includes small n,k where another construction is better, and its separate exact near-full-rank cases differ.

Primary source and published author manuscript (https://research-repository.st-andrews.ac.uk/handle/10023/13313) directly checked, including lower (4), Proposition 4.4 and §10 Problem 2. The 2017 survey again explicitly asks the same maximum-content question. Standard matching-cover and sunflower-petal arguments used above are classical elementary tools; no generic sunflower theorem is claimed. The present result is the eventual exact complete extremizer classification for ordinary leagues in the stated uniform rank range. Separate interval-partition leagues and source Questions 1,3,4 remain outside this theorem.

Priority screening through 31 December 2026: own repository exact 1501.06394 query zero; raw WRS (14,045) and AIRR (5,021) entries screened exact source ID/title and league+partition+transversal terms, zero. Targeted current/historical primary and AI-domain searches for league content, rank, Cameron and transversal partitions surfaced original source, the 2017 survey and author blog, not an exact eventual formula. Independent broader gate requested; no first lower family or complete unrestricted solution claimed.
