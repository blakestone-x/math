# An infinite counterexample family to Peca-Medlin's greedy comb-burning conjecture

26 December 2026 UTC. Internally independently audited complete disproof of source Conjecture 2, exact burning numbers on an infinite family. Internal GitHub exact arXiv ID search returned zero. Direct primary source arXiv:2603.00304v1 (27 Feb 2026), John Peca-Medlin, "Burning rooted graph products", §§2 and 3.3.1, Algorithms 1–2 pp6–7 and Conjecture2 p18 directly read. Two independent mathematical audits passed on exact frozen 8,834-byte source SHA96dfec6136646488ac1380d0cc1dd392c38ce6622ff8be339ced7c9da0b2c890. External archive priority not cleared; no first-disproof claim or external peer review.

## Theorem

For every integer q≥1 put
  T=8q+1, n=4, m=16q²+8q.
Then b(C_{4,m})=T but every GreedyComb(T;4,m;S) with S∈{1,2,3,4} fails. In particular the conjecture that for n≤m the actual burning number equals min_{1≤S≤n} T_greedy^(S) is false, on infinitely many combs. Here C_{n,m}=P_n rooted product P_m, with n teeth each consisting of m vertices including its root on the n-vertex spine. The first counterexample in this family is C_{4,24}, actual b=9. We do not claim minimal counterexample over all n,m or solve all comb burning numbers.

## 1. Source algorithm reduction to exact integer capacities

Label vertices (j,y) with tooth j∈{1,...,n}, depth y∈{0,...,m−1}; spine y=0. In same tooth distance is |y−y'|, across teeth y+y'+|j−j'|. Burning with T rounds corresponds to balls of radii T−1,T−2,...,0. Source §1 explicitly states covering equivalence; here our constructive sequence even satisfies distinct legal unburned ignition vertices directly.

Source Algorithm1 tooth-dominant regime n<m (strict in all our examples), given T≥n, first ignites spine vertex (S,0) in round1. After radius T−1 coverage, each tooth has unburned terminal path of length
   L_j=max(0,m−T+|j−S|).
Indeed covered depths 0..T−1−|j−S|, and all roots covered since T≥n. Source Algorithm2 then repeatedly chooses a longest remaining component of this path forest; for available radius r it starts at distance r from its top (or bottom if shorter), and removes min(2r+1,L) vertices as a prefix, leaving max(0,L−(2r+1)). It explicitly updates only this chosen component; no use of other tooth impacts from this path-forest subroutine. Thus its success depends only on multisets of residual lengths, using odd capacities 2T−3,2T−5,...,1 in that order. Ties among longest paths give the same multiset. Source Algorithm1 line1 has swapped dummy bounds relative its own prose; source Proposition5 explicitly labels j∈[n] teeth, i∈[m] heights, so the intended comb is unambiguous. Conjecture2 p18 asks equality b(C_{n,m})=min_{S=1,...,n} T_greedy^(S) for all n≤m.

For our parameters L=m−T=16q²−1. Up to reflection of S, initial sorted length multiset has either
   corner: L+(3,2,1,0);
   inner: L+(2,1,1,0).
All lengths positive. Greedy capacities are the odd integers 16q−1,16q−3,...,1 descending.

## 2. Exact burning construction for all q

Choose first ignition (2,0), so target residual lengths in tooth order are
   (16q², 16q²−1, 16q², 16q²+1).
Partition the remaining capacities into 4 bins with EXACT these sums. Base q=1 capacities 15,13,11,9,7,5,3,1 respectively assigned to teeth
   (2,1,3,4,4,3,1,4).
Bin sums respectively 16,15,16,17. To pass from q to q+1, append new eight capacities 16q+1,16q+3,...,16q+15, pairing minimum with maximum, second minimum with second maximum, etc. Each of four pairs sums 32q+16, exactly the increment 16(q+1)²−16q². Add one pair to each tooth. This constructs the partition by induction, all capacities used once.

To realize actual balls in each residual tooth path, partition it into consecutive blocks of lengths equal to its assigned capacities, ordered by decreasing capacity (earlier ignition first). For a block of odd length 2r+1, use its middle vertex as ignition for that radius r at time T−r. Every such ball lies exactly within its block: its center is at depth at least T−|j−2|+r>r, so radius r never reaches the root or another tooth. This yields pairwise disjoint final balls on these residual paths, disjoint from the first ball (all depths start at T−|j−2|). Together all balls cover the graph exactly. At each ignition time its vertex is not already burned by prior fires, since their final balls are disjoint from its own; earlier-time reach is a subset of final reach. Thus b≤T, with a legally realizable sequence, not simply abstract capacities.

For q=1 (T=9, m=24), first (2,0), then explicit centers in order of rounds 2..9 are (2,16), (1,14), (3,13), (4,11), (4,19), (3,21), (1,22), (4,23), all coordinates 1-based tooth, 0-based depth. To verify: initial residual starts depths (8,9,8,7), lengths (16,15,16,17). Radius7 center tooth2 depth16 covers9..23; radius6 tooth1 center14 covers8..20; radius5 tooth3 center13 covers8..18; radius4 tooth4 center11 covers7..15; radius3 tooth4 center19 covers16..22; radius2 tooth3 center21 covers19..23; radius1 tooth1 center22 covers21..23; radius0 tooth4 center23 covers23.

## 3. Exact lower bound forbids any smaller number of rounds

Suppose 8q rounds suffice, so maximal radius is 8q−1. Each tooth vertex with depth y≥8q−1 is at distance ≥8q from any other tooth (even its adjacent root), hence can be covered only by balls centered on that tooth. Each radius r ball covers at most 2r+1 such vertices, whatever its center. There are
   4(m−(8q−1)) = 64q²+4
such vertices, but sum_{r=0}^{8q−1}(2r+1)=(8q)²=64q², impossible. Fewer rounds cannot help since any covering with t≤8q can be padded by unused ignitions and increased radii to give a covering in 8q rounds; equivalently monotonicity of coverage time. Thus b≥8q+1=T. Together construction b=T exactly.

## 4. Greedy fails for all q and all starting teeth, independently of ties

Base q=1, capacity order 15,13,11,9,7,5,3,1. Sorted nonincreasing residual trajectories:
corner initial (18,17,16,15):
   (17,16,15,3), (16,15,4,3), (15,5,4,3), (6,5,4,3),
   (5,4,3,0), (4,3,0,0), (3,1,0,0), (2,1,0,0).
inner initial (17,16,16,15):
   (16,16,15,2), (16,15,3,2), (15,5,3,2), (6,5,3,2),
   (5,3,2,0), (3,2,0,0), (2,0,0,0), (1,0,0,0).
Both fail; ties are irrelevant because only residual multiset enters algorithm. Reflections S=4 or3 have same trajectories.

For induction q≥2, start with sorted lengths A_j=L+d_j (j=0,1,2,3), with d sorted nonincreasing as above. Consecutive gaps d_j−d_{j+1}∈{0,1}, total spread≤3. In first four steps the largest capacities 16q−1−2j go to the four initially longest paths in descending order, each once: any previously selected path loses at least 16q−7≥25 while initial spread≤3, so it becomes shorter than every still-unselected path. Lengths remain positive. After these four steps their values are A_j−(16q−1−2j). They are strictly INCREASING in j, because consecutive difference is 2−(d_j−d_{j+1})≥1. Thus order reverses; spread≤6.

In the next four steps capacities 16q−9,16q−11,16q−13,16q−15 go once to every path in the reversed order: each capacity ≥17>6, so again assigned paths become shorter than all unassigned paths. No truncation at zero occurs in these eight steps: each initial minimum L=16q²−1 exceeds even the sum of the two largest of these capacities for q≥2 (sum 32q−4). For initial index j the second capacity is 16q−15+2j; total removed there exactly
   (16q−1−2j)+(16q−15+2j)=32q−16.
Consequently residual multiset after eight steps equals L' + d with L'=16(q−1)²−1, exactly the q−1 starting multiset of the SAME type (corner or inner). All remaining capacities are 16(q−1)−1,...,1 in descending order. Induction gives nonzero leftovers for every q and every S. In fact leftover sorted tuples exactly base case, (2,1,0,0) corner and (1,0,0,0) inner.

Every T'<T is infeasible for any genuine burning, by §3. Since source greedy success is a valid burning cover, no such smaller T' can succeed. All S fail at T. Therefore min_S T_greedy^(S)>T=b, contrary to Conjecture2. This is a complete disproof even without establishing the exact value of min greedy >T. The source itself supplies a corner greedy bound T_greedy≤ceil√(nm); our nm=64q²+32q is strictly between (8q+1)² and (8q+2)² for q≥1, so its earlier proved bound also yields min_S T_greedy=T+1, if cited. This optional conclusion uses the source's prior greedy upper bound and is not needed for disproof.

## Scope / references

John Peca-Medlin, arXiv:2603.00304v1, source §1 ball-cover equivalence, §2 Algorithms1–2, §3.3.1 Conjecture2 and optional prior upper bound. This concerns the specific tooth-dominant greedy optimality conjecture, not the general Burning Number Conjecture (already proved for combs by the source). Internal exact repo ID query empty; External priority unresolved, no novelty or first-disproof claim. Independent proof checks and exact integer simulations passed.