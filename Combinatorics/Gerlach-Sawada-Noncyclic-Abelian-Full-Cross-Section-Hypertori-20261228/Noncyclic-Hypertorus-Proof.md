# Literal shorthand universal permutation hypertori for noncyclic abelian full cross-sections

Two independent mathematical/source audits passed. Mandatory scope: only the noncyclic literal all-distinct full-cross-section extension is distinct; [He’s exact cyclic theorem](https://worldresearchstate.com/research/papers/WRS-P000393/v/2/) is earlier prior. Historical priority and external review remain provisional.

## 1. Source and scope

Tim Gerlach, Elizabeth Hartung, Pia Herkenrath, Joe Sawada, Aaron Williams, *Shorthand Universal Tori for Permutations: Existence, Symmetry, and Generation of Twori*, arXiv:2609.27583v1, https://arxiv.org/html/2609.27583v1 ; ISAAC2026 DOI10.4230/LIPIcs.ISAAC.2026.30, https://drops.dagstuhl.de/storage/00lipics/lipics-vol399-isaac2026/LIPIcs.ISAAC.2026.30/LIPIcs.ISAAC.2026.30.pdf . Source definition lines52–55: shorthand universal torus of permutations of n symbols has grid R×C with R C=n!, and rectangular windows r×c, r c=n−1, whose entries in row-major order are every ordered (n−1)-tuple of distinct symbols once. Source Theorem1 lines65–67 constructs all twori (R=r=2, n=2m+1) with strong matching-block symmetry and generation properties. Their §9 lines526–527 explicitly asks existence for general shapes and suggests dimensions beyond two. Our construction extends existence to ALL full-height two-dimensional shapes R=r and ALL-dimensional full-cross-section shapes. It does not settle arbitrary R>r and C>c shapes, their matching-block symmetry in larger dimensions, efficient constant-time generation, or general position decoder. The earlier r=1 shorthand universal cycles and r=2 twori are credited, not new cases.

Classical Euler tour construction of universal cycles (Chung–Diaconis–Graham, Discrete Mathematics110 (1992)43–59), voltage/derived graph covering constructions (Gross–Tucker, *Topological Graph Theory*, Wiley 1987), and the source's overlap transition graph for ordered matchings (Theorem4) are essential standard priors. No claim of new general voltage graph theory. Direct repository query exact arXiv source ID returned zero. Conventional exact searches for shorthand universal torus Euler quotient row rotation and all heights returned only source, its author PDF and adjacent universal-cycle literature; direct specialty gate requested. No first-priority guarantee.

## 2. Exact theorem

Let A be ANY finite abelian group with order R≥1 and let m≥1. Put n=R m+1 and C=n!/R (integer). There exists an A×Z_C array of elements of [n] such that for every starting cell (a,j), the ordered window

{ entries at (a+x,j+t) : x∈A, 0≤t<m },

read in any fixed order of relative positions (x,t), consists of distinct symbols, and all n! ordered (n−1)-tuples of distinct symbols occur exactly once as (a,j) ranges over the array.

In particular for every r,m≥1, n=rm+1, a shorthand universal torus of dimensions (R,C;r,c)=(r,n!/r;r,m) exists: all full-height cases of source question; transposition gives all full-width cases too. More generally take A=Z_{r1}×…×Z_{rd}, R=∏ r_i. Then (d+1)-dimensional torus of shape (r1,…,rd,C) and windows (r1,…,rd,m) exists. Any permutation of dimensions is allowed. This is the complete affirmative result for the shape family where every dimension except one is used at its full span by the window, and n equals window volume plus one. No assertion on partially spanned shapes in two or more dimensions.

For m=1 take one column representative of each A-translation orbit of ordered injections A→[n]. Each orbit size R by distinct symbols, number n!/R; list representatives arbitrarily in cyclic order. Every window consists of just one column, and its R vertical offsets realize exactly its orbit. This gives the theorem including R=1,n=2. Thus suppose m≥2.

## 3. Classical overlap digraph: balance and strong connectivity

A column is a function u:A→[n] with distinct values. Write ordered lists of columns, requiring all symbols across a list distinct. Define directed multigraph D as follows:
* vertices: lists (B1,…,B_{m−1}) of m−1 columns with no symbol repetitions;
* edges: lists (B1,…,B_m) of m columns with no symbol repetitions; directed from prefix (B1,…,B_{m−1}) to suffix (B2,…,B_m).

There are n=Rm+1 symbols, so each vertex has exactly R+1 unused symbols, and appending or prepending a column consists of selecting R of them and ordering them on A. Thus every vertex has indegree and outdegree (R+1)! (with directed edge multiplicities). Each edge is an ordered injection of Rm=n−1 entries, thus there are n! edges.

Strong connectivity follows by an explicit elementary substitution argument, adapted from the source ordered-matching substitution idea. Fix any vertex L=(B1,…,B_{m−1}), a chosen coordinate of B_i, and any symbol s currently unused in L. Let B_m be an ordered column containing the other R unused symbols (exclude s), choose any order. Append B_m, shifting to (B2,…,B_m), leaving unused B1 and spare s. Append B1 unchanged unless i=1, in which case append B1' with just its chosen coordinate replaced by s, and the former coordinate becomes spare. Continue cyclically, appending the freed B2, B3, …, B_{m−1} in order, at the target B_i making the one substitution (if not already made), and otherwise append unchanged columns. Throughout, the complement at each step consists exactly of the next freed R-symbol column and the current spare, so all transitions valid. After m steps the vertex is (B1,…,B_i',…,B_{m−1}) in its original order with only that one entry changed. Therefore a single replacement by any unused symbol is reachable.

Any desired ordered list vertex can be reached by finitely many such substitutions: first replace unwanted symbols absent from target with missing target symbols until the set of entries is correct; then permute entries into the target positions using swaps of two present entries, and each swap is realizable by three unused-symbol substitutions using one temporarily unused spare (replace x by s, y by x, s by y). There is always at least one unused symbol. Thus D strongly connected. This proof handles R=1 and m=2 as well.

## 4. Quotient digraph and voltage cancellation

Let A act on every column by translation simultaneously: for a∈A, define T_a(B)(x)=B(x+a). On every nonempty list of columns this action is free: if T_a(B)=B, injectivity of any column gives a=0. Since m≥2 it is free on vertices and edges. It is a directed graph automorphism, respecting prefix and suffix. Let Q be the quotient directed multigraph with vertex and edge sets these orbits, retaining distinct parallel edge orbits as distinct edges. For any representative of a vertex orbit, each incident outgoing edge orbit has exactly one lift at that representative (free action on initial vertex), so its outdegree equals original (R+1)!; analogously indegree. Q is strongly connected by projection of D paths, and balanced. Thus there exists an Euler directed circuit in Q using every edge orbit exactly once. Its length is n!/R=C.

We now show that **every Euler circuit of Q has a lift to a closed walk of D**, rather than merely a walk whose end state is a translated start. Choose for each vertex orbit the unique canonical representative with the smallest symbol of its first column at coordinate 0∈A. Choose edge representatives by the same rule on their first column; consequently the prefix of a canonical edge is exactly the canonical representative of its initial vertex. For a canonical edge E=(B1,…,B_m), let a(E)∈A be the coordinate at which the smallest symbol of its second column B2 occurs. Its suffix S=(B2,…,B_m) canonicalizes to T_{a(E)} S. Thus the edge is a lift from canonical start to T_{−a(E)} applied to the canonical end.

Start at any canonical vertex of Q's Euler circuit, with translation index g=0. If current lift state is T_g of canonical initial vertex and next canonical edge is E, append the translated edge T_g E; its suffix is T_{g−a(E)} of canonical next vertex. The index updates g←g−a(E) in the abelian group A. Hence after the circuit total index change is minus the sum of a(E) over ALL canonical edge representatives, independently of Euler ordering.

For each a∈A, exactly D_0=n!/R² canonical edge representatives have a(E)=a. Indeed the total number is n!/R, and arbitrary reordering of the second column alone gives bijections among the classes by moving its minimum to any designated coordinate, while leaving first column canonical and all other entries untouched. Thus the total voltage is D_0 Σ_{a∈A} a. For R≥2,m≥2, n≥2R+1, and the factorial contains the distinct factors R and 2R, giving divisibility by 2R² and D_0 even. In any finite abelian group, the sum of all elements is annihilated by two: inversion permutes the group, so the sum equals its negative (equivalently pair inverse elements). Therefore total voltage=0. For R=1 A trivial and the conclusion immediate. The lifted walk closes at its initial vertex, as required.

In cyclic two-dimensional case this voltage sum simply says equal counts D_0 for row index 0,…,r−1, and D_0 r(r−1)/2 divisible by r. No hidden assumption that the lifted tour is Euler on D: it deliberately uses exactly ONE edge per A-orbit, not all edges. Q parallel edges must remain individually represented. No graph covering theorem is needed beyond these explicit lifts.

## 5. Read the toroidal array

Let E_0,…,E_{C−1} be the lifted closed walk of D, with indices modulo C. Adjacent edge lists overlap in m−1 columns by construction, including last-to-first closure. Define column c_j as the first column of E_j. By repeated overlap, the complete list of E_j is exactly (c_j,c_{j+1},…,c_{j+m−1}), cyclically. Use c_j as the array's column at horizontal position j.

At horizontal start j and cross-section offset a, the window is T_a E_j. Since each edge of D contains n−1 distinct symbols, each window has the required distinctness. The lift chose exactly one representative of each quotient edge orbit. Its vertical translates T_a E_j, a∈A, are exactly all R distinct members of that orbit, by freeness. Orbit classes over j are disjoint and exhaustive. Consequently all windows over (a,j) occur exactly once and cover all n! ordered injections. The list-of-columns reading is column-major, but row-major and any other fixed relative-coordinate order are bijections of the positions, so the universal permutation set is unchanged. This exactly establishes source definition.

Explicit construction can enumerate all ordered injections, keep canonical edge reps, build their adjacency, apply Hierholzer Euler traversal, and track translations to write columns. For cyclic r and general rectangular indexing, every step finite and polynomial in output size n! times polynomial in n, with no claim of source's stronger constant-amortized generation or repeated matching-block structure.

## 6. Finite independent exact replay

An independently implemented JS arithmetic checker enumerated all canonical edge reps, constructed Q, took Hierholzer circuit, verified zero total voltage and closed lift, and verified all vertical-offset windows have n−1 distinct entries and are pairwise distinct, with exact cardinality n!. Cases:

r=2,m=2,n=5: 60 quotient edges, 10 quotient vertices, 120 windows.
r=2,m=3,n=7: 2520 quotient edges, 420 quotient vertices, 5040 windows.
r=3,m=2,n=7: 1680 quotient edges, 70 quotient vertices, 5040 windows.
r=4,m=2,n=9: 90720 quotient edges, 756 quotient vertices, 362880 windows.

All voltage zero, all exact checks PASS. These are supplementary checks only, not used in proof. Checker saved separately. In particular the r=3,4 cases are genuine new full-height dimensions outside source twori.

## 7. Scope

This is a complete affirmative existence theorem for every full-cross-section shape, not complete classification of all source shapes, which include R>r and C>c and known counterexamples. The earlier 1D cycles and 2D twori remain prior; the new candidate is the arbitrary full-height and higher-dimensional shape extension through abelian Euler voltage. No external submission, communication, public edit, or claim of peer review.


[Mandatory prior editorial](Prior-Scope.md) · [Energy audit](Audit-Energy.md) · [Geometry audit](Audit-Geometry.md) · [Klein-group checker](check-klein.js).
