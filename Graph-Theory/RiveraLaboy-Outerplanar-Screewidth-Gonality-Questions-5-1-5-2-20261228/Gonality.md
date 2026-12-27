# Rivera Laboy Question 5.2: near-linear gonality of subcubic outerplanar cactus chains

Status independently internally audited; external priority provisional.  Answers a distinct original open question from the screewidth upper bound (Q5.1). Imported rank and tableau theorems are classical, not new.

## Primary source and scope

Doel Rivera Laboy, The scramble number of outerplanar graphs, arXiv:2609.03755v2 (15 September 2026), https://arxiv.org/pdf/2609.03755 physical p13 Question 5.2 asks about an O(sqrt(n)) gonality upper bound on outerplanar graphs; the source assumes simple connected graphs. The present counterexamples satisfy both assumptions and maximum degree three. Source Q5.1 concerns screewidth and has separately an affirmative proof.

Nathan Pflueger, Special divisors on marked chains of cycles, J. Combin. Theory Ser. A 150 (2017), DOI https://doi.org/10.1016/j.jcta.2017.03.001, arXiv https://arxiv.org/abs/1603.07364, author final direct https://npflueger.com/files/papers/markedChains.pdf dated January 17, 2017. Exact dependencies: Theorem 1.4 manuscript p3, rectangle identification p5, chain convention Fig2 and Definition1.9 p6, Definition2.1 p8. This prior completely classifies metric graph Brill–Noether loci using displacement tableaux. We use that theorem directly; no new classification claim.

Jan Hladký, Daniel Králʼ and Serguei Norine, Rank of divisors on tropical curves, JCTA 120(7) (2013), 1521–1538, DOI https://doi.org/10.1016/j.jcta.2013.05.002, https://arxiv.org/pdf/0709.4485, Theorem1.3 physical p4: a divisor on a loopless discrete graph has the same rank on its unit-edge metric realization. We use precisely that direction (discrete rank implies metric rank), not a converse existence assertion for arbitrary metric divisors.

Generic chain-of-cycles examples of arbitrarily large gonality at treewidth two are earlier and credited: Gijswijt–Smit–van der Wegen, Computing graph gonality is hard, arXiv:1504.06713, published Discrete Applied Mathematics 287 (2020), 134–149. In that primary paper, §5.1 Figure 7 (https://arxiv.org/pdf/1504.06713) uses 2k−3 cycles of length 2k with arcs k−1 and k+1 and gonality k, a quadratic vertex-count scale, with earlier Hendrey chain result credited there. Cools–Draisma–Payne–Robeva and Pflueger established the corresponding Brill–Noether theory. Our distinct step is a periodic sequence of very small integral torsions with aggregate arithmetic obstruction, which gives gonality far above the square root of vertex count. No claim first unbounded gonality at bounded treewidth.

Exact current repo connector queries 2609.03755 and outerplanar gonality at returned main snapshot f819a446f095380901b573b125902b804bf86be9 only found Graph-Theory/Connor-EtAl-Planar-Scramble-Question7-7-Sharp-Exponent-20261227/paper.md and its audit; query Pflueger torsion returned none. Current separate screewidth Q5.1 manuscript does not address gonality. Search for outerplanar gonality counterexamples, periodic torsion/lcm chains, and indexed AIRR/Hexagon surfaced the original open question (also Emergent Mind https://www.emergentmind.com/open-problems/gonality-outerplanar-graphs-square-root-bound), Pflueger's earlier metric theorem, and Jensen–Rivera Laboy's fan and strip exact gonalities, SIAM J Discrete Math 40(3) (2026), DOI10.1137/24M1691612. No exact periodic construction or Q5.2 resolution identified. Coverage incomplete, priority provisional.

## Theorem

There is an explicit sequence of finite connected simple outerplanar cactus graphs G_g on n_g vertices, with maximum degree three, satisfying
    gon(G_g) ≥ [floor(g/L) + 2]/2,
    n_g ≤ g P,
where P=ceil(4 log₂(g+2)) and L=P−2. In particular gon(G_g)=Ω(n_g/(log n_g)^2) as g→∞, disproving the O(sqrt n) bound in Question 5.2. Moreover each G_g has treewidth exactly two and scramble number and screewidth exactly two. This is a quantitative separation between gonality and these lower bounds even for subcubic simple outerplanar graphs. No sharp order of maximum outerplanar gonality is claimed.

## Graph and exact imported theorem

For g≥2, take g disjoint simple cycles C_i of lengths m_i=3+((i−1) mod L), so lengths repeat 3,4,...,P. In each cycle choose adjacent distinct vertices v_i,w_i and orient the cycle so that the arc from v_i to w_i has length one. Add a single bridge edge from w_i to v_{i+1} for 1≤i<g. No vertices are identified. Every port has two cycle-neighbors and at most one bridge-neighbor, hence maximum degree three. The graph is simple, connected and a cactus, and is outerplanar: draw disjoint polygons in order and their bridge edges along the outside, without crossings or any vertex in a bounded face interior. It has n_g=sum_i m_i vertices and n_g+g−1 edges, so its cycle rank exactly g. In particular 3g≤n_g≤Pg.

Equip every edge with unit length. Ignoring degree-two subdivision vertices gives the exact metric chain in Pflueger Figure2, with two distinct marked ports on each cycle and bridge from w_i to v_{i+1}. The two arcs of C_i are of length 1 and m_i−1. Definition1.9 torsion order is the least positive integer q for which q times the clockwise port arc length is an integral multiple of total cycle length, hence exactly m_i. These lengths are integral and no irrational/zero torsion convention enters.

Suppose gon(G_g)≤d for an integer 1≤d≤g+1. Increasing an effective rank-one divisor by arbitrary vertex chips preserves rank ≥1, so there is a degree d divisor with rank≥1. By HKN Theorem1.3 its metric rank is≥1. Pflueger's rectangle identification and Theorem1.4 imply the existence of an m-displacement tableau on Young diagram (g−d+1,g−d+1) with entries from 1,...,g. In explicit coordinates, its two rows have length a=g−d+1, each row and each column is strictly increasing, and if two boxes (x,y),(x',y') have equal entry i then
    x−y ≡ x'−y' mod m_i.
These are the literal conditions in Definition2.1, with 1-based coordinates. The torsion profile need only specify i=2,...,g; label 1 cannot repeat in a nonempty rectangle with strict rows/columns (two occurrences would require one in row 2 and hence a smaller entry above it). Similarly g cannot repeat. The end cycles therefore pose no convention issue. If a=0, d=g+1 and the claimed lower bound is already trivial. If actual gonality>g+1, lower bound trivial as well.

## Combinatorial arithmetic obstruction

Each label appears at most twice, once per row. Let E be number of labels appearing twice. The total number of boxes 2a is at most g+E (count one copy for each distinct label, plus one for each doubled label). Hence E≥2a−g=g−2d+2. In particular number of labels not doubled, including omitted labels, is ≤2d−2.

Consider consecutive labels i,i+1,...,i+L−1 all doubled. Write x_j for the column of label j in top row and z_j for its column in bottom row. Since columns are strictly increasing downwards, an equal label in both rows must satisfy x_j>z_j: otherwise bottom entry at x_j would be ≤j, while top entry there is j, contradiction. Because rows increase strictly and consecutive integers have no intervening labels, x_{j+1}=x_j+1 and z_{j+1}=z_j+1 for every pair of consecutive doubled labels. Thus the positive content difference q=(x_j−1)−(z_j−2)=x_j−z_j+1 is constant on the entire run, satisfies 2≤q≤a≤g, and must be divisible by every corresponding torsion m_j. (If a=1, doubled entries impossible, consistent.) Every length-L run of indices contains all integers 3,...,P once in its torsion profile, regardless of start index. It follows lcm(3,...,P) divides q.

For P≥4 this lcm equals lcm(1,...,P), since 4 supplies the factor 2. An elementary lower bound is lcm(1,...,P) ≥ binom(P,floor(P/2)) ≥ 2^P/(P+1). To verify divisibility used here, for any prime p, Legendre's formula for the central binomial coefficient gives p-adic valuation as sum over j≥1 of floor(P/p^j)−floor(floor(P/2)/p^j)−floor(ceil(P/2)/p^j). Each summand 0 or 1, and vanishes for p^j>P. Thus valuation≤floor(log_p P), exactly the valuation of lcm(1,...,P). The central term is largest among P+1 binomial coefficients, whose sum is 2^P. For P=ceil(4 log₂(g+2)), one has 2^P ≥ (g+2)^4 and P+1≤4 log₂(g+2)+2≤4(g+2)+2; for g≥2 the quotient exceeds g. Consequently no length-L run of doubled labels is possible.

Split [g] into floor(g/L) disjoint consecutive full blocks of length L plus a possible remainder. Each full block must contain a label not doubled. Therefore
    2d−2 ≥ floor(g/L),
and every rank-one divisor degree d satisfies the claimed lower bound d≥(floor(g/L)+2)/2. The proof uses only the necessary tableau condition and hence supplies a discrete gonality lower, not a metric-to-discrete existence assumption.

For large g, P,L=O(log g), so gon≥c g/log g. Since n_g≤Pg and n_g≥3g, one has g≥n_g/P, P=O(log n_g), giving gon≥c' n_g/(log n_g)^2. In particular gon/sqrt(n_g)→∞. Even without exact asymptotics of n_g this proves Q5.2 negative.

## Small screewidth and scramble

In each polygon take the long arc from v_i through its m_i−2 interior vertices to w_i, then take the bridge to v_{i+1}. This concatenation is a Hamiltonian path of G_g. Use that ordered path as the decomposition tree with one graph vertex in each singleton bag. Its graph edges consist exactly of consecutive path edges and the short edge v_iw_i on each cycle. Each decomposition-tree link has one consecutive path edge and at most one short edge crossing it, because the cycle intervals along the path are disjoint. Each node adhesion has at most its own cycle's short edge: consecutive path edges cannot straddle a removed singleton, and distinct cycle intervals do not overlap. Link width≤2, bag width≤1+1=2, so scw≤2.

For a connected graph containing a cycle, the singleton vertices of that cycle as a scramble have hitting number m_i≥3; every cut separating a pair of those singleton eggs crosses at least two cycle edges, so scramble order≥2. The classical inequality sn≤scw in Cenek et al arXiv:2209.01459 Theorem1.1 gives sn=scw=2. Treewidth≤2 by outerplanarity, ≥2 since a cycle exists. These elementary bounds independently confirm exact separation; they do not rely on Q5.1 manuscript.

## Optional independent diagnostic

For a small torsion list, a direct dynamic enumerator can compute whether a rank-one tableau is feasible by scanning labels in increasing order and maintaining pair (x,z) of row lengths. At a label i choose neither, top only, bottom only, or both; require new lengths x',z' between 0 and a, bottom-only step permitted when x>z (entry above already strictly smaller), simultaneous step permitted when x≥z+1 (strict vertical comparison), and q=x−z+1 divisible by m_i; top-only always permitted if x<a. A feasible final (a,a) is precisely a valid tableau. This diagnostic is not needed for the proof. The all-g combinatorial argument is deterministic.

No assertion that the lower order n/log²n is optimal; a stronger arithmetic profile might increase it. The significance is the full counterexample with degree three and exact constant treewidth/scramble/screewidth. It is a distinct question from the affirmative Q5.1 result and uses no conjectural inequality between screewidth and gonality.
