# Counterexample to the claimed exact grid Carathéodory formula; scalable pivot-resistant witnesses

Internally audited counterexample and scalable theorem, 28 December 2026. Three independent cold mathematical reviews and independent direct source/priority screening passed. The actual finite counterexample is Lean-checked, with separate independent kernel replay; the scalable construction remains prose. This corrects an actual primary theorem and a small boundary in its companion; it does not solve exact grid exchange/Carathéodory classification.

Sources:
- Revathy S. Nair, Bijo S. Anand, Ullas Chandran S. V., Julliano R. Nascimento, *Carathéodory Number in Cycle Convexity*, arXiv:2604.20097v1, 22 Apr 2026, https://arxiv.org/html/2604.20097v1, Theorem 18, lines 464–471. Claims c_cc(P_m □ P_n)=m+n−1 for m≥n≥2. The exact source contradicts our finite certificate below. Their upper proof supposes maximum C-independent seed sets induce a path, which is false: our 8×8 seed set has multiple components, although its hull is connected. No restriction to connected seed sets occurs in source definition.
- Nair, Anand and Nascimento, *Computing the Exchange Number in Graphs with respect to Cycle Convexity*, arXiv:2604.20787v1, 22 Apr 2026, https://arxiv.org/html/2604.20787v1, Theorem 20 lines 459–467 claims e_cc(P_m □ P_n)≥m+n−1 for n,m≥2; false at P_2□P_2=C4 (e=2). Their §6 explicitly asks for upper bounds on Cartesian products. The present lower bounds preclude a putative m+n upper (which would have followed from the false companion C formula and general Sierksma e≤c+1), but **do not claim the exchange paper itself states the m+n upper**. Their lower bound for dimensions other than 2×2 is correct by a repaired construction below. Separate author's previous exact polynomial chordal theorem unaffected.

## 1. Main results

As usual hull(S) is the smallest set closed under adding the only absent vertex of a simple cycle. A nonempty T is C-independent if some q in hull(T) belongs to none of hull(T minus a), a∈T. A set T∪{p} with p∉T is E-independent with pivot p and anti-pivot q if q∈hull(T) but q∉hull((T minus a)∪{p}) for every a∈T. We call such T a pivot-resistant witness.

For every m,n≥8,
 c_cc(P_m □ P_n)≥m+n,    e_cc(P_m □ P_n)≥m+n+1.
In fact for m,n≥9 and k=floor((min(m,n)−1)/8),
 c_cc(P_m □ P_n)≥m+n+k−1,
 e_cc(P_m □ P_n)≥m+n+k.
On square P_{8k+1}² these become c≥17k+1 and e≥17k+2. This is an unbounded additive surplus above the paper's claimed exact Carathéodory value, not merely an 8×8 anomaly. It also contradicts any proposed m+n exchange upper. No new exact upper for unrestricted sizes is asserted.

For any m,n≥2 with max(m,n)≥3, the original exchange lower bound m+n−1 has a straightforward correct witness; the excluded 2×2 graph has e=2.

## 2. Exact rectangular closure rule for grids

Coordinates are zero-based row,column; a rectangle (a,b,c,d) denotes [a,b]×[c,d] of integer vertices. Two rectangles have Manhattan distance max(0,a−b',a'−b)+max(0,c−d',c'−d). Starting from singleton rectangles for all seeds, repeatedly merge any two rectangles of distance ≤1 into their bounding rectangle. Stop when all distances ≥2. The union of terminal rectangles is exactly the cycle hull, independent of merge order.

Here is a proof, not just a geometric shortcut. A filled rectangle containing an adjacent new vertex expands to the smallest bounding rectangle of the two via square completions: that vertex lies in a neighboring row or column; fill along the new row or column in both directions using three known vertices of each elementary square. Every connected nonempty vertex set C contains an ordering with each next vertex adjacent to a previous one (spanning tree BFS). Induction, applying the expansion rule, shows the entire bounding rectangle of C belongs to its cycle hull. Hence any pair of existing rectangles at distance ≤1 has connected union and its bounding rectangle can be generated. Each merge adds only actual hull vertices. Conversely, at termination rectangles are pairwise separated by distance≥2, so they are exactly the components of the induced union graph. A vertex outside a rectangle has at most one neighbor in it: either one coordinate lies strictly outside its corresponding interval, in which case only one step in that coordinate can enter the box, or both coordinates outside and no neighbor. A missing vertex belongs to a cycle whose other vertices are already present iff it has two distinct neighbors in the same connected component of the present graph (join them by a simple path). No vertex can therefore be added to the terminal union. It is convex and contains the original seeds, proving equality. The argument works in any enclosing grid; in particular every filled bounding rectangle is itself convex.

## 3. Certified 8×8 counterexample, exact finite table and mechanism

Let T, in the displayed order, be the 16 points
 (4,7),(7,4),(5,1),(4,0),(7,5),(5,2),(5,6),(4,6),
 (2,0),(6,7),(3,2),(2,3),(4,2),(1,5),(4,5),(0,3).
Let p=(2,5) and q=(0,0). Neither is a seed; they are distinct.

To generate full rectangle without p, start at (4,7) and add in order (4,6),(5,6),(6,7),(4,5),(7,5),(7,4), merging each adjacent vertex into current rectangle. The bounding rectangle after these seven seeds is [4,7]×[4,7]. Independently start (5,1) and add (5,2),(4,2),(4,0),(3,2),(2,0),(2,3); successive adjacency gives [2,5]×[0,3]. These two rectangles have distance1 (row intersections 4–5, columns 3 and4 adjacent), so fill [2,7]×[0,7]. The remaining (1,5) expands to rows1–7 and then (0,3) expands to rows0–7. Thus all 64 vertices are generated.

For each deletion a below, the table gives a closed superset of (T\{a})∪{p}. Every row is directly checked by (i) all retained seeds and p are contained; (ii) each listed rectangle pair has Manhattan distance≥2; (iii) q=(0,0) is in none. By §2 no missing q can be generated. Unlike a purported anti-pivot which is a retained seed, this q is absent from T.

| deleted a | rectangles (rowlo,rowhi,collo,colhi) |
|---|---|
| (4,7) | (7,7,4,5) (2,5,0,3) (4,5,5,6) (6,6,7,7) (1,2,5,5) (0,0,3,3) |
| (7,4) | (4,7,5,7) (2,5,0,3) (1,2,5,5) (0,0,3,3) |
| (5,1) | (4,7,4,7) (4,4,0,0) (3,5,2,2) (2,2,0,0) (2,2,3,3) (1,2,5,5) (0,0,3,3) |
| (4,0) | (4,7,4,7) (3,5,1,2) (2,2,0,0) (2,2,3,3) (1,2,5,5) (0,0,3,3) |
| (7,5) | (4,6,5,7) (7,7,4,4) (2,5,0,3) (1,2,5,5) (0,0,3,3) |
| (5,2) | (4,7,4,7) (5,5,1,1) (4,4,0,0) (2,2,0,0) (3,4,2,2) (2,2,3,3) (1,2,5,5) (0,0,3,3) |
| (5,6) | (4,4,5,7) (7,7,4,5) (2,5,0,3) (6,6,7,7) (1,2,5,5) (0,0,3,3) |
| (4,6) | (4,4,7,7) (7,7,4,5) (2,5,0,3) (5,5,6,6) (6,6,7,7) (1,2,5,5) (4,4,5,5) (0,0,3,3) |
| (2,0) | (4,7,4,7) (3,5,0,2) (2,2,3,3) (1,2,5,5) (0,0,3,3) |
| (6,7) | (4,5,5,7) (7,7,4,5) (2,5,0,3) (1,2,5,5) (0,0,3,3) |
| (3,2) | (4,7,4,7) (4,5,0,2) (2,2,0,0) (2,2,3,3) (1,2,5,5) (0,0,3,3) |
| (2,3) | (4,7,4,7) (2,5,0,2) (1,2,5,5) (0,0,3,3) |
| (4,2) | (4,7,4,7) (5,5,1,2) (4,4,0,0) (2,2,0,0) (3,3,2,2) (2,2,3,3) (1,2,5,5) (0,0,3,3) |
| (1,5) | (2,7,0,7) (0,0,3,3) |
| (4,5) | (4,6,6,7) (7,7,4,5) (2,5,0,3) (1,2,5,5) (0,0,3,3) |
| (0,3) | (1,7,0,7) |

This finite certificate shows T is a C-independent set of size16, because deleting any a even after adding p fails to generate q. The set T∪{p} is E-independent of size17. Therefore c_cc(P_8□P_8)≥16>15, literally contradicting Theorem18, and e_cc(P_8□P_8)≥17>16. The C-independent set does not induce a path; its components include disconnected seed groups. The source's Lemma17/upper-bound reasoning uses an unproved and here false claim of seed-set connectivity, not merely a numerical algebra issue.

The exact table is checkable without a search. A separate JavaScript checker (companion exact note) uses solely ordinary cycle-hull connected-neighbor iteration, independently of the rectangle closure argument and table. It verified full=64 and q absent after each of 16 deletions with p, and direct glued instances k=1,2,3,4 (dimensions 9,17,25,33). These are finite diagnostics; general formula is proof below.

## 4. Padding preserving a corner target and resistance

Suppose T spans a whole a×b rectangle, and has a corner anti q and a pivot p inside it (with resistance). Adjoin one external row along q's row side, put one new seed r directly outside q in that row, and choose new anti q' at the far other end of that new row. Assume b≥2 so q'≠r. The expanded rectangle is generated by T∪{r}: fill original rectangle and expand new row by square completions.

Deleting an old seed and adding p, q was absent in old rectangle by hypothesis. The new seed r is adjacent to only q in the old box, so stays isolated from its closure. The old closure is a union of rectangles with no adjacency to r; outside no generation can occur by §2. New anti q' absent. Deleting r leaves entire new row empty, since original rectangle convex, so q' absent also. Thus resistance retained, one seed added, target a corner. The same argument applies to adding a column at corner q, and to a chain of several newly adjoined rows or columns: seed line outward from q, final anti across the last added row/col. If a chain seed removed, the suffix separated from original by a whole missing row/column and remains a line, so no final anti. Alternatively add one row at a time at alternating corner depending on anti; since each step requires only current corner, dimensions may be padded arbitrarily.

In base 8×8, q=(0,0). Add top row at index −1 with seed (−1,0); new anti (−1,7). Add right column index8 with seed (−1,8); new anti (7,8). Shift all row coordinates by +1. Result is 9×9 base gadget U=T shifted + {(0,0),(0,8)}, size18, pivot p_0=(3,5), anti southeast corner q_0=(8,8), and includes northwest corner as a seed. More generally base 8×8 witness can be padded to any m,n≥8 by adding rows/columns at the active anti corner; this already yields first displayed lower family.

## 5. Exact diagonal composition lemma

Let A=[0,a−1]×[0,b−1] and B=[a−1,a+c−2]×[b−1,b+d−2] share only the opposite common corner r=(a−1,b−1). Write their union's bounding rectangle D. Suppose T_A spans A, has target r and pivot p in A with resistance. Suppose T_B spans B, contains northwest corner r as seed, and has a C-independent southeast-corner target q_B. Assume sizes≥2. Set
 T_new=T_A∪(T_B\{r}).
The seed sets are disjoint because their only common possible point is r, omitted, so |T_new|=|T_A|+|T_B|−1. Pivot p remains outside T_new (the common corner r is an anti, so p≠r). The new set spans D and is pivot-resistant at q_B with pivot p.

Full generation: T_A fills A including r; T_B then available and fills B; connected overlap implies bounding rectangle D fills.

Delete one old seed a∈T_A and add p. Local closure inside A lacks r by resistance. Local closure of T_B−r inside B also lacks r: otherwise the entire original T_B would be available and q_B would generate, contrary to C-independence. Both local closure families consist of boxes from §2. With r absent, the two quadrant boxes A and B intersect only at the missing point and no edges link present vertices across them. Consequently the union of both local closures is a closed collection of pairwise distance≥2 rectangles; nothing additionally generates in D, and q_B absent.

Delete one new seed b∈T_B−{r} and add p. The old seeds generate full A. In B use T_B−b, which includes r. Its local closure misses q_B. Let R be its unique rectangle containing corner r, and let other local closure rectangles C_i be pairwise separated from it. Merging A and R gives a single expanded box R'=bbox(A∪R); its intersection with B is exactly R, since both coordinates of A are no larger than the r coordinates and R starts exactly at r in both coordinates. For any vertex x∈B, its distance to R' equals its distance to R: lowering row/column lower endpoints from r to A's origin does not reduce distance for any x whose coordinates are ≥r. Thus all other C_i remain at distance≥2 from R'. The union R'∪(∪ C_i) is convex in D by §2 and excludes q_B (q_B∉R and outside other C_i). No additional cross-quadrant filling can rescue the failed witness. This proves the lemma in both deletion cases.

Now diagonally glue k translated copies of U from §4, sharing successive southeast/northwest corners, deleting the entry seed of each copy after the first. At each induction stage A is the full preceding aggregate bounding rectangle, so the lemma's quadrant condition applies exactly. Only the first copy's pivot is retained; other copies use their ordinary C-independence, implied by resistance. Final grid has 8k+1 rows and columns, T size18+17(k−1)=17k+1, full span, anti global southeast corner and same pivot. Therefore E≥17k+2. For any m,n≥9 use k=floor((min(m,n)−1)/8), pad (m−8k−1)+(n−8k−1) extra rows/columns using §4, one new seed per extension. Result C≥m+n+k−1, E≥m+n+k. No issue if one dimension already exactly 8k+1; append along whichever axis still needed. The excess over source c formula grows at least min(m,n)/8−O(1) in this family.

## 6. Repairing the companion exchange paper's lower-bound proof

For m≥2,n≥3, take T={row0, columns0..n−2} ∪ {col0, rows1..m−1}; pivot p=(0,n−1), anti q=(m−1,n−2). Then T spans [0,m−1]×[0,n−2]. If any top-row seed at column j>0 is removed, the left part bounding box is columns0..j−1, and right fragment is row0 columns j+1..n−1, mutually distance≥2; q not present. If top-left (0,0) removed, the remaining top row and left column have Manhattan distance2; q absent. If a left-column seed at row i>0 removed, upper component fills rows0..i−1 all columns (including pivot), lower fragment col0 rows i+1..m−1, separated by distance≥2; q absent since n−2≥1. Thus e≥|T|+1=m+n−1. Transpose if m≥3,n=2. For C4 all hulls of triples full, hull of sets of size≤2 identical to those sets. Every triple is exchange dependent by definition, all 4-set deletions full, any two-set exchange independent; e(C4)=2. This is only a boundary correction of original lower inequality; the 8×8 and scalable new lower family are the main contributions.

## 7. Prior and scope

Both exact primary arXiv abstracts list only v1 dated April 22, 2026, accessed today. Direct WRS research archive (13,646 papers) under source ID2604.20787 returned zero, alias "cycle convexity" 22 titles all unrelated to chordal/grid exchange (includes two-jump circulants and distance-critical separate work); direct Luminary "cycle convexity" one distinct Schubr distance-critical entry LO-2026-0268v2. A subsequent independent direct query for source ID 2604.20097 in WRS (13,837 papers), Diderot (330 papers) and Luminary (805 papers) also returned no matching result; the indexed AIProofWatch search returned no relevant match, though its direct catalogue was not checked. Current repo connector exact 2604.20097 zero; 2604.20787 zero before chordal companion. Broad web searches source titles plus grid theorem counterexample and registry site terms returned original sources and no matching correction; priority remains provisional, and Hexagon/AIProofWatch coverage is not exhaustive. Kumar–Sankarnarayanan triangle-convexity arXiv2609.34441 discusses chordal/block graphs and differs; square grid has no triangles so its triangle closure is trivial.

No claim of exact exchange asymptotic or exact Carathéodory formula for all grid sizes. The erroneous source theorem is conclusively contradicted by the exact explicit witness plus scalable unbounded additive gap; three independent cold reviews passed, and the finite witness passed independent kernel replay. Do not infer unrestricted product upper from source's false C theorem. All-chordal separate theorem remains valid and uses only local cycle-in-block facts, not grid paper's flawed connectivity statements.


## Verification

[Actual graph-cycle Lean verification](Lean/README.md) proves the finite 8×8 source counterexample including the real grid graph and cycle-based closure. [Independent graph checker](check.js) replays the base and glued gadgets without using the rectangle table; it was run successfully, with independent checks up to 49×49. Earlier explicit connected-neighbor closure appears in Araújo et al. (2018, p. 10); this is not claimed as new. The separate minimum-hull-size results do not give this maximum essential-seed counterexample. No external review or worldwide priority is asserted.
