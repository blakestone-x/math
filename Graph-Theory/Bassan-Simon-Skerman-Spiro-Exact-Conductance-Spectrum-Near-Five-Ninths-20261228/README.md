# The exact conductance spectrum immediately above 5/9: all large nonstar graphs and unique extremizer

Internally audited theorem, 28 December 2026. Two independent cold audits and director reconstruction completed; current exact-source and prior checks completed, external priority provisional. A sharpened answer to the infinite sporadic part of Bassan–Simon–Skerman–Spiro Question 1.1, not a characterization of every small-graph sporadic value or a new proof of their existing stability theorem. Uses that theorem as central prior. Also not the already solved Q1.7 high-gap exclusion.

[Four-page manuscript (PDF)](Conductance.pdf) · [LaTeX source](Conductance.tex) · [47 Lean-checked finite core results](Lean/README.md)

## 1. Source, statements and scope

Michal Bassan, Dániel G. Simon, Fiona Skerman, Sam Spiro, *What are the Possible Values of the Conductance of a Graph?*, current arXiv:2612.13221v1 Dec8 2026, https://arxiv.org/html/2612.13221. Finite simple graphs without isolated vertices; their conductance h(G)=min_S e(S,V\S)/min(vol(S),vol(V\S)), nonempty proper S. vol is sum degrees. Their Question1.1 lines54–56 asks possible conductance values; Theorem1.4 gives every rational≤5/9 and discrete above, with accumulation to 5/9; Theorem1.5 lines113–115 proves that for each ε>0, sufficiently large graphs farther than εN edits from K_{3,N−3} are either stars or h≤5/9−δ. Their lines116–128 raise more precise sporadic values, including separate Q1.7 high gaps. Our new result upgrades qualitative edit stability to an exact finite-template classification and describes the entire infinite spectrum just above 5/9, up to finitely many exceptions away from cutoff.

**Theorem A.** There exists absolute N0 such that every N-vertex graph G without isolated vertices, h(G)>5/9 and N≥N0, is either a star or has the following structure, and conversely every listed nonstar structure with sufficiently large N has h>5/9.

There are three distinguished hub vertices H, with a=0,1,2,3 hub edges, g ordinary vertices adjacent to exactly all three hubs and no other vertices, and at most two exceptional vertices B. For a=2 the hub graph is a path, a=3 triangle. Let g modulo3 be s. The complete table, where the final column (A,r) gives h(G)=5/9+2A/[9(3g+M0−r)] and M0=number of edges within H∪B:

|Hub graph / exceptions|M0|allowed s : (A,r)|
|---|---:|---|
|a=0, none|0|1:(2,2), 2:(1,1)|
|a=1, none|1|2:(1,2)|
|a=2, none|2|0:(2,1), 1:(1,0), 2:(3,2)|
|a=3, none|3|0:(4,1), 1:(3,0), 2:(5,2)|
|a=2, one exception adjacent only to path center|3|0:(2,2),1:(1,1)|
|a=2, one exception adjacent to any two hubs|4|1:(1,2)|
|a=3, one exception adjacent to any one hub|4|1:(1,2)|
|a=3, one exception adjacent to any two hubs|5|0:(1,0),1:(3,2),2:(2,1)|
|a=3, two nonadjacent exceptions each adjacent to any two hubs|7|0:(1,2)|
|a=3, two adjacent exceptions with complementary hub neighborhoods|7|0:(1,2)|
|a=3, two adjacent exceptions each adjacent to all three hubs|10|2:(1,2)|

No other edges. Complementary neighborhoods in penultimate row allows one exception with zero hub neighbors (its sole edge to other exception), still no isolates. Distinct choices of masks can yield nonisomorphic graphs, all permitted; table does not purport unique hub labeling for every finite graph, but for large g hubs identifiable by their large degrees.

**Theorem B (exact near-cutoff value spectrum).** Apart from finitely many values, the nonstar conductance values strictly between 5/9 and1 are exactly the following five arithmetic denominator sequences, each for all sufficiently large integers k:

5/9 + 2A/[9(9k+b)],       (A,b)∈{(1,5),(2,1),(3,6),(4,2),(5,7)}.

Equivalently there exists ε0>0 such that within (5/9,5/9+ε0) the attainable rationals are precisely members of those sequences. No assertion all values above 5/9 at arbitrary distance are covered; finitely many small N graphs can supply others. The possible overlap between sequences is harmless.

**Theorem C (exact eventual extremum).** For every sufficiently large N, the unique maximal-conductance nonstar N-vertex graph, up to isomorphism, is the complete join K3∨I_{N−3}, not merely close to K_{3,N−3}. Its exact conductance is

5/9+8/[9(3N−7)] if N≡0 mod3,
5/9+6/[9(3N−6)] if N≡1 mod3,
5/9+10/[9(3N−8)] if N≡2 mod3.

In particular max h among nonstars tends to5/9 and the limsup/liminf of N(max h−5/9) are 10/27 and 2/9 respectively. Stars are excluded because h=1. Exact uniqueness and finite-order corrections substantially strengthen source stability.

Mandatory prior Theorem1.5 above is used unchanged. Source already constructs K_{3,N−3} family approaching5/9, and source h=1 characterization K3 or star (Lemma2.1), credited. Direct prior trureturing catalog https://the-omega-institute.github.io/trureturing-mdbook/Library/EdgeLabeling/bassan2026conductance.html gives both gap exclusions in Q1.7 ((2/3,5/7),(5/7,3/4)), Dec10 upper proof at https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/Conductance/UpperInterval.html, distinct; no first Q1.7 claim. Current targeted indexed exact ID, titles and terms near-cutoff template, discrete families, K3 join extremizer and WRS/trureturing registries returned source and those Q1.7 prior results, not matching exact near-cutoff classification. Live blakestone-x/math connector exact 2612.13221 zero at discovery. Direct complete registry coverage not guaranteed and priority provisional. No external contact.

## 2. Stabilization to three hubs and finitely many bad leaves

Let N sufficiently large and G nonstar with h>5/9. Apply source Theorem1.5 with ε=1/100. There is labeling with three hubs H such that G within εN edge edits of K_{3,N−3}; otherwise source would force h≤5/9−δ or star, contradiction. Let L=V\H. Write a=e(H)≤3, b=e(L), m=e(G), c=number missing H–L edges relative to complete bipartite. Then a+b+c≤εN. Ordinary/good vertices are L vertices adjacent to all three hubs and no other L vertices. Let B be all remaining L vertices, t=|B|≤c+2b≤2εN, g=N−3−t. Good vertices have degree3 and no edges to B. At this point B may be large O(εN); exact classification follows below. Let core F=G[H∪B] with M0=e(F)=a+e_F(H,B)+b. Degrees d_F(u) of hubs omit g good neighbors, and degrees of B are identical in whole graph and core. Thus m=3g+M0 and M0≤a+3t+b≤3+7εN.

For each hub u and subset Y⊂B, take S={u}∪Y∪X where X is any j ordinary vertices. Write

C=C_u(Y)=d_F(u)+vol_F(Y),
e0=e_F({u}∪Y),
j_−=floor((2g+M0−C)/3),
r=(2g+M0−C) mod3 ∈{0,1,2}.

Since C≤2+t+3t+2b≤2+10εN and g≥(1−2ε)N−3, for all sufficiently large N uniformly u,Y, the integer j_− is strictly between0 and g (and ceil feasible). Indeed lower numerator≥2g−C>0 with linear margin, upper≤2g+M0<3g with linear margin. For j_− the S volume and internal edges are

vol(S)=g+C+3j_−=m−r,
e(S)=e0+j_−.

For h>5/9, every such cut must have 1−2(e0+j_−)/(m−r)>5/9. Multiplying positive denominator and simplifying gives exact integral condition

 A_u(Y):=3C−9e0−M0+r ≥1.        (1)

In fact cut h=5/9+2 A_u(Y)/[9(m−r)]. This identity is valid independent of high conductance assumption. For now we only need necessity (1).

Take Y=B for each hub u. Let E=e_F(H,B). Sum d_F(u)=2a+E, vol_F(B)=E+2b, sum e_F({u}∪B)=E+3b, M0=a+E+b. Thus

Σ_u A_u(B)=3a−12b+Σ_u r_u ≤3a−12b+6.

Since all three A≥1, 12b≤3a+3≤12. Therefore b≤1. If b=1 then a=3, and equality forces for Y=B all three residues r_u=2 and A_u(B)=1. This rules out even two edges among leaves in every sufficiently large nonstar graph above cutoff, much stronger than edit stability.

## 3. Exact classification when b=1

Let xy be unique L–L edge; endpoints both bad automatically. Suppose another bad v∈B\{x,y} exists. It has no L edges and not all hubs adjacent (by badness); no isolated vertices means d_F(v)=1 or2. Choose hub u not adjacent v. Define W_u(Y)=3e_F({u}∪Y)−vol_F(Y), so A_u(Y)=3d_F(u)−3W_u(Y)−M0+r(Y). Removing v from full Y=B strictly increases W by d_F(v)≥1 (no edges to other B and not u), hence decreases A by at least3, since r(B)=2 maximal. This contradicts A_u(B)=1 and (1). Thus B={x,y} exactly.

The hubs form triangle (a=3). Let d_x,d_y be counts of their neighbors in H, E=d_x+d_y, k_u ∈{0,1,2} the number of x,y adjacent to u. Then d_F(u)=2+k_u, vol_F(B)=E+2, e0=k_u+1, M0=4+E. Therefore W_u(B)=3k_u+1−E. Since A=1 and r=2,

3(1+E−2k_u)=M0−1=3+E,

so 3k_u=E for each u. All k_u equal. k=0 means core edge xy isolated as a component, h=0 impossible. k=1 means x,y have complementary neighborhoods in H, E=3. k=2 means both adjacent to all hubs, E=6.

When k=1, d_F(u)=3, vol_F(B)=5, C=8, M0=7. Then r=(2g−1) mod3=2 iff g≡0. For each u exactly one of x,y is its neighbor, say x. W(B)=1, W(empty)=0, W({y})=−(d_y+1)<0, W({x})=2−d_x≤1 (d_x≥1). Only equality possible d_x=1, then vol_F(B)−vol_F({x})=5−2=3, giving same residue r=2. All other Y lower W by ≥1 and A changes by at least3−2=1 upward, so all A positive. Pair bad-only cut h=1−2/5=3/5>5/9; singletons h=1. Full Y yields min A=1,r2 and all other minimizers same residue. This provides table row.

When k=2, M0=10, d_F(u)=4, vol_F(B)=8, C=12. r=(2g−2) mod3=2 iff g≡2. W(B)=3*(2+1)−8=1; W(singleton)=3−4=−1; W(empty)=0. Other Y lower W, so all A positive, min1,r2. Bad-only pair h=1−2/8=3/4>5/9. This yields last row.

## 4. Exact classification when b=0

Each bad vertex has d(v)=1 or2 hub neighbors, no L edges. For each fixed u, W_u(Y)=Σ_{v∈Y} [3·1_{uv edge}−d(v)]. Hence unique maximizer Y_u includes exactly the bad vertices adjacent u: those gains 1 or2, nonneighbors negative. Choosing another Y lowers W by integer≥1, increases A by at least3−2=1, so positivity for all Y equivalent to positivity on Y_u; minimizer of A occurs there. For each bad vertex degree d, its total contribution to Σ_u W_u(Y_u) is d(3−d)=2. Summing A as before, now Σd_F(u)=2a+E, M0=a+E, yields Σ A_u(Y_u)=3a−6t+Σr≤3a−6t+6. Necessity ≥3 implies t≤floor((a+1)/2)≤2.

For t=0, d_F(u)=degree in H, C=d_F(u), e0=0, A=3d_F(u)−a+r and r=(2g+a−d_F(u)) mod3. Direct cases:
- a=0: degrees all0, A=r=2g mod3; g=1,2 residues give A2,1 and r2,1.
- a=1: degrees1,1,0. Isolated-in-H hub has A=−1+(2g+1 mod3), positive only g≡2 then A1,r2. Others A≥2.
- a=2: degrees2,1,1. Low hubs have A=1+(2g+1 mod3), positive every residue, min values 2,1,3 and residues1,0,2. High hub A≥4.
- a=3: degrees2 all. A=3+(2g+1 mod3), values4,3,5 and residues1,0,2.
Bad-only cuts absent. This proves first four rows.

For t=1, let d∈{1,2} its hub degree, D_u=3C−9e0−M0 (before residue). Hub degree in H denoted d_H(u). If u adjacent exception, then d_F(u)=d_H(u)+1, C=d_H(u)+1+d, e0=1; so D_u=3d_H(u)−a+2d−6. If not adjacent, C=d_H(u), e0=0, D_u=3d_H(u)−a−d. Necessity a≥1 from t bound.

- a=1 impossible: H isolated hub has d_H=0; adjacent case D=−7+2d≤−3; nonadjacent D=−1−d≤−2. Then A≤0 since r≤2.
- a=2, d=1: adjacency to low hub gives D=−3 impossible, must central hub, D=0 at all hubs (central adjacent, low nonadjacent). M0=3, C=4 for central and1 for low, so r=(2g+2) mod3 common. Allowed residues g0,1, min A2,1 and r2,1.
- a=2,d=2: D=3d_H−4 regardless adjacency. C differs by3 for adjacency at fixed d_H, so r independent of mask at given hub degree. Low hubs D=−1,r=(2g+3) mod3, requiring g≡1 then r2,A1. High hub D2.
- a=3,d=1: adjacent D=−1, C4, M0=4,r=2g mod3; g≡1, A1,r2. Other hubs D2.
- a=3,d=2: all D1, C differs by3, M0=5, r=2g mod3, allowed all residues, A1,3,2 and r0,2,1.
For every permitted case, other Y lower W, all A positive. Bad-only singleton h1. This proves single-exception rows.

For t=2, necessity a=3 from t bound. ΣA=9−12+Σr≥3 forces all r=2,A=1. Let d1,d2∈{1,2}. At u, D=3−(d1+d2)+Σ_{v bad adj u}(3d_v−6). To have D=−1 all u, necessarily d1=d2=2: if sum3, D=0 or−3; if sum2, D=1,−2 or−5. Conversely both degree2 ⇒D=−1 all, C=2+3 k_u for k_u bad neighbors, M0=7, r=(2g+5) mod3=(2g+2) mod3 requires g≡0. Then all A1,r2; any other Y lower W. Bad-only cuts independent so h1. This proves the remaining b=0 row.

## 5. Sufficiency and exact minimum over *all* cuts

The previous conditions were derived necessary only from one-hub balanced cuts. We now prove sufficient and exact h formula for listed bounded-size cores, and verify that no other types of cuts give smaller numbers. Since table core includes at most 5 vertices and M0≤10, arguments below hold uniformly for all sufficiently large g. Also they hold for any bounded template with g large.

Orient any cut by complement symmetry to have at most one hub on one side (0 or1, since three hubs).

Case 0 hubs: side consists of Y⊂B and j good vertices. Internal edges e_B(Y) fixed, volume vol_F(Y)+3j. Cross is volume−2e_B(Y). As j increases while volume≤m, conductance 1−2e_B(Y)/volume nondecreasing; once volume≥m, numerator increases by3 per added leaf and complement volume decreases by3, so ratio increasing. Thus minimum with Y nonempty is at j=0 (bounded core volume<m for large g). If Y empty, any nonempty j gives h=1 because no internal edges and vol≤3g≤m. From table b=0 all Y independent, h=1. For b1 pair cases, only Y={x,y} has edge, and minima exactly3/5 or3/4 as computed. Therefore zero-hub cuts have h≥3/5>5/9 uniformly (or h1).

Case 1 hub: side {u}∪Y∪j good, for fixed u,Y, volume g+C+3j, cross g+C+j−2e0. On volume≤m, as j increases ratio decreases for g large because derivative numerator−denominator calculation (g+C)−3(g+C−2e0)=−2g−2C+6e0<0 (bounded core). On volume≥m, numerator increases with j and smaller denominator decreases, so ratio increases. Thus minimum at floor j_− or ceil j_+, with both feasible. If r=0 identical; if r=1, ceil has larger numerator and smaller denominator (m−2 vs m−1), so floor better; if r=2, floor crossing c0 with denominator m−2, ceil crossing c0+1 with denominator m−1, and (c0+1)/(m−1)≥c0/(m−2) because c0≤m−2 (any cut has crossing ≤smaller volume). Hence exact optimum floor j_− in every case. One-hub minimum is min_{u,Y} 5/9+2 A_u(Y)/[9(m−r_u(Y))].

For b0, as previously, Y_u unique W maximizer and each other Y raises A by≥1; for bounded core and g large, smaller integer A always gives smaller A/(m−r): if A'>A≥1 and r,r'∈{0,1,2}, (A+1)/m>A/(m−2) for m>2(A+1). Since table minimum A≤5, m>12 already sufficient for this comparison. Among equal A, smallest r gives smaller ratio (largest denominator). All table g/residue computations above give the listed (A,r) for the minimizing hubs. For b1 equal W possible only as analyzed with same residue; all other Y strictly raise A. Thus all listed graphs satisfy one-hub h>5/9 and exact candidate formula. This one-hub minimum tends to5/9 and is strictly below zero-hub lower bound3/5 for all sufficiently large g (uniform finite table). Therefore it is actual graph conductance. This proves the converse and full formula in Theorem A.

## 6. Arithmetic value families and exact extremizer

For table row with g=3k+s, denominator m−r=9k+3s+M0−r. Substitute all listed residues. The pairs (A,(3s+M0−r) mod9) are exactly (1,5),(2,1),(3,6),(4,2),(5,7). All five realized for sufficiently large k with no exceptional vertices: for (1,5) use a=0,s=2; (2,1) a=0,s=1; (3,6) a=2,s=2; (4,2) a=3,s=0; (5,7) a=3,s=2. Other rows yield same pairs modulo9 and may shift integer k by bounded amount. Thus entire graph order≥N0 high nonstar set gives only these values; all sufficiently large indices in every family are attained. Remaining graphs on N<N0 yield finitely many rationals, as do finitely many initial indices in families. Choosing ε0 below the minimum positive distance to5/9 of all those finite exceptional values proves interval characterization. (No claim that one can explicitly compute all exceptions efficiently or that they do not exist.)

For extremizer at fixed N, g=N−3−t where t=|B|≤2, and m−r=3N−9−3t+M0−r=3N+O(1) uniformly. For large N, any difference in A of at least1 dominates all denominator offsets, so compare A maxima within N residue. N≡g+t mod3. Inspect table: with no exceptions and triangle (a=3), A=4,3,5 for residues N0,1,2. These maxima are strictly greater than every other row at its corresponding total-order residue. Indeed other t=0 rows yield at most A2,2,3 respectively; t=1 rows reach at most A2 in N0 (g2), A2 in N1(g0), A3 in N2(g1); t=2 rows only A1. Thus for each large N unique maximizing template is no-exception triangle joined to all good independent leaves, i.e. K3∨I_{N−3}. Any graph h≤5/9 loses to it, and stars excluded by statement. No issue of alternative labels. Substituting m=3N−6 and r1,0,2 yields Theorem C exactly. Limits immediate.

## 7. Independent finite sanity check and audit roadmap

As independent corroboration I enumerated finite preclassification templates with a∈[0,3], b∈[0,2], at most4 nonincident bad vertices with adjacency masks from six nonempty proper subsets of H, and at most4 incident vertices in one edge or two-edge path/matching. Evaluate all u,Y exact integer inequalities and bad-only cut tests, for g residues0,1,2. Found 59 (labeled hubs, labeled incident pair endpoints, multiset unincident masks) survivor templates across residues; grouped by (A, denominator mod9) counts 40,10,7,1,1 in respective order (1,5),(2,1),(3,6),(4,2),(5,7). All analytic rows match. The proof above is analytic and independent of computation; a small standalone checker can be provided if useful. Necessity of finite initial bound in this test was only preliminary loose estimate (using e rounding, all B then nonincident choice), not needed in proof. Exact final classification b≤1, total exceptions≤2 via integer sums is stronger.

Review critical points: source stability applies to h>5/9 not merely near from below, all cuts finite and min-volume exact; hub labeling c+2b bound; floor feasibility uniform even before constant bad bound; integer sum eliminates b=2; b1 removal of nonneighbor changes W while residue cannot rise from2; b0 exact maximizer and residue dominance; no other cut type minimizing; ceil vs floor subtle r=2 uses cut numerator≤volume; exact arithmetic grouping and unique asymptotic max. External priority provisional, no claim full small-N spectrum, no claim novelty on already resolved 1.7, no public edits.

**Reproduce independent supplemental all-cut check:** `python3 -I check_final_cores.py`. [Checker](check_final_cores.py) and [recorded run](checker-output.txt) verify 2,568 finite core/residue cases without the floor-minimizer shortcut. The arbitrary-large-graph reduction and all-residue theorem are proved analytically above; finite checks do not substitute for those proofs.
