# Counterexamples to equal-color multicolored tree assertion in Chen–Clemen–Noel
Dec22. Primary Hao Chen, Felix Christian Clemen, Jonathan A. Noel, *Maximizing Alternating Paths via Entropy*, arXiv:2505.03903v1, https://arxiv.org/html/2505.03903v1 §5 concluding paragraph. The current arXiv abstract submission history confirms v1 only (May 6 2025), https://arxiv.org/abs/2505.03903. Their final paragraph informally asserts that a tree with r colors, every nonleaf incident to exactly r edges one of each color, and equal numbers of edges per color, has maximum colored hom-density (1/r)^e; asks unequal count case as future work. The construction below is a strict counterexample even to the equal-count assertion, and yields exponential violation in an infinite family. It does NOT challenge their formal main theorem on red/blue alternating paths. Prior targeted searches for paper title+counterexample+multicolored tree found no matching correction; novelty provisional. Independent cold audit requested.

## Equal-color base tree T
Use colors C=0,1,2. Start with the ten-vertex tree core on 0,...,9 whose nine edges with colors are:
(0,1,2), (0,2,1), (2,3,2), (1,4,0), (3,5,0),
(5,6,2), (1,7,1), (0,8,0), (5,9,1).
Every core vertex sees distinct colors. Attach one separate new leaf adjacent to each core vertex for each color missing at that vertex, edge assigned its missing color. All core vertices now internal degree3 and see exactly one edge of each color. Added 12 leaves (30−18=12), total 22 vertices and 21 edges. Core has three edges of each color; each color missing at 10−6=4 vertices, so total seven per color. Thus all hypotheses of the primary equal-count assertion hold.

## Three-part host and strict density
Partition [0,1] into types 0,1,2 with respective masses (2/5,1/5,2/5). For x,y of types i,j, assign edge color i+j mod3. This is symmetric and exactly one color on each pair, including within a type. Realize finite complete graphs with part sizes round these masses and the same color rule on distinct vertices; graphon density is asymptotic normalized colored hom-density. No loops needed at finite n.

For any root type, the required color c on a tree edge forces neighbor type y=c−x mod3, giving one unique labeling since source is a tree. Choose root vertex 0 type1. The core labels in vertex order 0..9 are
(1,1,0,2,2,1,1,0,2,0).
The new leaves at each core vertex (color,forced type):
v2: (0,0);
v3: (1,2);
v4: (1,2),(2,0);
v6: (0,2),(1,0);
v7: (0,0),(2,2);
v8: (1,2),(2,0);
v9: (0,0),(2,2).
No leaves at 0,1,5. Core type counts (3,4,3), leaf type counts (6,0,6), total (9,4,9). This single root-type event contributes probability (2/5)^18 (1/5)^4=2^18/5^22 to colored density; other root types contribute nonnegative. Exact comparison
 2^18·3^21 = 2742118830047232 > 2384185791015625 = 5^22
proves t(T)>3^(-21) by factor at least 1.1501. Optimized masses (9/22,4/22,9/22) improve lower ratio to 1.1772 via 9^18·4^4·3^21>22^22, but fixed masses make infinite family transparent.

This is rigorous in the finite graph setting: for part sizes n_i/n→fixed masses, all injective assignments of this required type vector preserve colors, their count divided by n^22 tends to product masses^counts. Thus sufficiently large finite colored cliques already violate claimed upper bound. Noninjective hom counts only increase.

## Infinite equal-count family and exponential gap
Let k=3j+1 copies of base T, each carrying the above fixed type assignment. Join in a chain by the following operation: choose one leaf in left copy and one leaf in right copy of the same prescribed color c, remove these two leaves and their incident edges, and connect the two former core parents by a new edge of color c. This joins disjoint trees into a tree, preserving every internal vertex's degree3 and one-of-each-color property. Use colors 0,1,2 cyclically along k−1 links, so adjacent links at a copy require distinct colors and no reused leaf. Choose compatible labeled parent pairs:
- color0: parent type0 at both copies (available v2,v7,v9), removed leaves type0,0;
- color1: parent type2 at both copies (available v3,v4,v8), removed leaves type2,2;
- color2: left parent type2 (v4/v8), right parent type0 (v7/v9), removed leaves type0,2.
In each case parent sum modulo3 is edge color, so retained type assignment remains valid. Each three consecutive joins remove exactly three type0 and three type2 leaves, none type1. The new tree has n=22k−2(k−1)=20k+2 vertices and m=20k+1 edges, every color appearing 7k−j=(20k+1)/3 times. Type counts equal (9k−3j,4k,9k−3j)=(8k+1,4k,8k+1). Hence the same fixed host gives
 t(T_k) ≥ 2^(16k+2)/5^(20k+2).
The ratio to proposed bound 3^(-m) is
 (12/25)·(2^16 3^20 /5^20)^k.
Base ratio exceeds1 by exact comparison above, and growth factor 2^16 3^20/5^20>1 (indeed >2.39). Thus the equal-count assertion fails by exponential factors along an infinite family.

## Unequal-count smaller example
Six core vertices0,...,5 with edges/colors (0,1,2),(0,2,0),(2,3,2),(2,4,1),(0,5,1). Attach missing-color leaves as before: 8 leaves, n=14,m=13, color counts (5,4,4). Root0 type0 under same mod3 color rule gives counts (2,6,6). Host masses (1/7,3/7,3/7) gives one event 3^12/7^14. This strictly exceeds natural bound ∏(m_i/m)^m_i=(5/13)^5(4/13)^8 since
 3^12 13^13 = 160960249522493526573 > 138900085319475200000 =7^14 5^5 4^8.
Thus even the natural unequal-color extension fails, for a smaller tree. The primary explicitly raises unequal counts but does not state a bound there; characterize as disproving natural extrapolation, not a formally asserted unequal theorem.

## Scope, prior gate and reproduction
This directly corrects only the multicolored-tree statement in the concluding remarks, not alternating path results or other formal theorems. The host is a standard 3-color Latin sum construction; novelty lies in counterexample to claimed optimization and infinite family. Exact checker builds both trees, verifies all degree/color/type counts and integer inequality, and checks infinite chain instances for k=1,4,7,10. No external peer review. Primary current arXiv v1 and no matching correction found Dec22; journal versions may differ, so specify exact v1 conclusion. 
