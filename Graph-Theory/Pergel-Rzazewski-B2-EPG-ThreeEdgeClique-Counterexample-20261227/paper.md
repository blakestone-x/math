# A two-bend grid clique that needs four edge-cliques

Candidate answer to the explicit three-edge subquestion of Problem 2 in Martin Pergel and Paweł Rzążewski, *On edge intersection graphs of paths with 2 bends*, Discrete Applied Mathematics 226 (2017), 106–116, and arXiv:1711.05096v1 §5, printed p.21, lines 766–770 at https://arxiv.org/pdf/1711.05096 . The source defines an EPG representation by sharing grid edges, and asks about unions of edge-cliques; its special question is whether three always suffice for two-bend graphs. The answer is negative, in a fixed representation. Nothing here claims that the abstract complete graph K11 cannot be represented by paths sharing a single common edge in a different representation.

## Certificate

Use the integer grid {0,1,2,3,4,5}². Every listed path consists of the three axis-aligned grid segments joining its four consecutive points; these have positive length, alternate orientation and are simple. Labels are 1 through 11.

1. (2,4) – (2,1) – (1,1) – (1,4)
2. (5,3) – (4,3) – (4,1) – (0,1)
3. (4,3) – (4,2) – (1,2) – (1,1)
4. (4,0) – (4,2) – (1,2) – (1,0)
5. (5,3) – (2,3) – (2,2) – (0,2)
6. (1,2) – (4,2) – (4,1) – (0,1)
7. (5,3) – (1,3) – (1,1) – (3,1)
8. (1,4) – (1,3) – (4,3) – (4,1)
9. (4,5) – (4,1) – (2,1) – (2,4)
10. (4,4) – (4,2) – (1,2) – (1,4)
11. (5,3) – (2,3) – (2,2) – (4,2)

Write H(x,y) for the horizontal unit edge from (x,y) to (x+1,y), and V(x,y) for the corresponding vertical edge to (x,y+1). For each unit edge e, its incidence set I(e) consists of all path labels containing e. The 24 used edges have exactly the following incidence sets (unlisted edges meet no path).

H0,1: 2,6
H0,2: 5
H1,1: 1,2,6,7
H1,2: 3,4,5,6,10
H1,3: 7,8
H2,1: 2,6,7,9
H2,2: 3,4,6,10,11
H2,3: 5,7,8,11
H3,1: 2,6,9
H3,2: 3,4,6,10,11
H3,3: 5,7,8,11
H4,3: 2,5,7,11
V1,0: 4
V1,1: 1,3,4,7
V1,2: 1,7,10
V1,3: 1,8,10
V2,1: 1,9
V2,2: 1,5,9,11
V2,3: 1,9
V4,0: 4
V4,1: 2,4,6,8,9
V4,2: 2,3,8,9,10
V4,3: 9,10
V4,4: 9

Checking the pairs of labels in the table gives all 55 unordered pairs, so the eleven paths form a complete graph and hence a maximal clique. For compactness, discard every incidence set contained in a different one, keeping one of each duplicate. This leaves exactly the following twelve possibilities for an edge in a piercing set, without loss of possible coverage:

V2,2: 1,5,9,11
H1,1: 1,2,6,7
V1,1: 1,3,4,7
V1,2: 1,7,10
V1,3: 1,8,10
H4,3: 2,5,7,11
V4,1: 2,4,6,8,9
V4,2: 2,3,8,9,10
H2,1: 2,6,7,9
H1,2: 3,4,5,6,10
H2,2: 3,4,6,10,11
H2,3: 5,7,8,11

A putative three-edge cover can be replaced by these maximal incidence sets. One contains path 1. There are only five possibilities for that set. For each, the table below gives its number of missing labels and the largest number of missing labels any two of the twelve sets can cover.

| First edge | Missing | Max additional coverage by two |
|---|---:|---:|
| V(2,2) | 7 | 6 |
| H(1,1) | 7 | 6 |
| V(1,1) | 7 | 6 |
| V(1,2) | 8 | 7 |
| V(1,3) | 8 | 7 |

These integer maxima are obtained simply by taking the union of two rows of the 12-set list, deleting the first set's labels, and counting. Thus every triple misses a path. Directly, H(1,1), V(1,1), V(2,2), V(4,2) cover all 11 labels. The exact piercing number of this representation is four. The separate Python 3 checker reconstructs all unit edges from the coordinates, checks the 55 pairs and checks all C(24,3)=2024 triples, independently of the incidence table. The list is deletion-minimal under the greedy pruning that found it, but no minimum-cardinality witness theorem is claimed.

## General bound and scope

For a finite k-bend representation, put the midpoints of the grid edges on each horizontal or vertical supporting grid line in their usual linear order, with separate supporting lines separated by large gaps on a single real line. Replace each straight segment of each path by the closed interval from the first to the last unit-edge midpoint on the supporting line. This turns each path into a union of at most k+1 closed intervals; two represented paths intersect as real-line sets exactly when they share a grid edge. Every point piercing one of the intervals can be replaced by a unit-edge midpoint contained in all intervals it pierces: within a supporting line, all interval endpoints are encoded unit-edge midpoints, so take the largest such left endpoint. Points piercing no interval are irrelevant. Thus piercing numbers are preserved. For a clique the matching number is one, and Kaiser's classical homogeneous d-interval bound τ≤(d²−d+1)ν yields c(k)≤k²+k+1 (for k≥1). The bound is prior-derived, not a new interval theorem. In particular 4≤c(2)≤7; the exact universal value of c(2) and the general c(k) remain undetermined by this note.

Primary prior: T. Kaiser, *Transversals of d-intervals*, Discrete Comput. Geom. 18 (1997), 195–203, https://link.springer.com/content/pdf/10.1007/PL00009315.pdf ; the homogeneous bound is also explicitly stated in the introduction to the later paper https://link.springer.com/content/pdf/10.1007/s00454-001-0037-8.pdf . Bousquet–Heinrich arXiv:1706.06685 already give polynomial maximum clique with supplied B2 representation; no algorithmic novelty claim. Bornstein et al. (2023), DOI/source https://geodesic.mathdoc.fr/item/DMGT_2023_43_4_a19/ , solve Helly/strong-Helly numbers, not the piercing problem; their non-Helly families concern common intersections, not edge-clique union coverage. The 2025 multitrack-interval result https://www.combinatorics.org/ojs/index.php/eljc/article/view/v32i3p45 concerns piercing with one point on each fixed track and is distinct. In particular, a failure of three points under one-per-track restriction would not suffice here: this certificate excludes arbitrary triples.

Repo search on current default branch blakestone-x/math for 1711.05096, Pergel Rzazewski, edge-cliques, B2-EPG returned no results. Web prior searches of exact problem phrase, authors and piercing, cited recognition/clique papers, specialist registry indexed pages, and source ID did not reveal an earlier exact B2 counterexample. This is not exhaustive priority certification. The original paper's broad Problem 2 remains partially open; its explicit c(2)≤3 subquestion has a negative finite answer conditional on independent verification. No external publication or human confirmation is claimed.

## Replay

The exact coordinate enumeration and incidence calculations were independently reconstructed in JavaScript in the original search session: all 55 pairs passed, all triples hit at most ten lines, and an explicit four-edge cover was found. The Python checker is provided to facilitate a different-language replay.

