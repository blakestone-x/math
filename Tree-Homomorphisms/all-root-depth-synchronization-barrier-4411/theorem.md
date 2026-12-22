# An unbounded-ratio obstruction to depth-synchronized tree certificates

For a rooted tree, a depth-synchronized homomorphism maps all vertices at the same root-distance d to a common target color f(d), with consecutive colors adjacent. This architecture includes arbitrary walks, not only monotone sweeps, cyclic phases or independent biased increments. Edge/vertex statistics depend only on layer sizes n_d. A universal linear threshold for all layer profiles would imply the desired global tree theorem, but is false.

Fix w≥2, R≥2. Take any rooted tree with layer sizes n0=1, n1=w+1, n2=…=n_R=2w, n_{R+1}=w. Such a tree exists: root has w+1 children; at depth1 choose w−1 to have two children and remaining two to have one child each; continue all 2w strands to depth R, then extend w strands one more edge. Edge count E=2wR+1. Root charge n1−2=w−1; layer d≥1 charge is n_{d+1}−n_d, so charges c1=w−1, c_R=c_{R+1}=−w and all others0. This charge profile holds regardless of internal branching realizing the layer counts.

In every depth-synchronized map to an odd m-edge target path (m≥3), depth0 and1 form one target edge bearing positive charge w−1 at both endpoints; depth R and R+1 similarly form one edge bearing negative charge −w at both endpoints. Consequently for any distribution of such maps expected vertex charges are sums of incident F_j, where F_j=(w−1)Pr(positive pair lies on edge j)−w Pr(negative pair lies on edge j), j=0,…,m−1. Sum F_j=−1. At each target interior vertex we need F_{i-1}+F_i≥0 to obtain the normalized density certificate.

For even j, the other m−1 edge indices partition into adjacent pairs without crossing j; their sums are all nonnegative, implying F_j≤−1. Hence every odd edge has F_j≥1 by interior nonnegativity against its even neighbor. Thus (m−1)/2≤Σ_{j odd}F_j≤w−1. If w<(m+1)/2, impossible. No edge-load hypothesis was used. This is exactly the elementary charge argument behind repository 4254's balanced-packet obstruction, here applied to the entire unrestricted time-walk architecture.

For fixed odd m≥5 and w=2 (or comparable sparse width), R may be arbitrarily large, so E/m is unbounded while this prescribed root admits no depth-synchronized certificate. The actual trees in the explicit realization have many long bare terminal stems and are dominating for large R by known 4239/4243 criteria; no genuine nondomination asserted. This also does not exclude a different root whose synchronized maps work. It excludes proofs relying on a universal weighted-depth-profile statement, even with arbitrary within-arm reversals. Future research must exploit branch-specific moves or select roots with additional structure.

Exploratory LP for small random positive layer profiles was implemented only to guide discovery; the above proof is exact and needs no numeric computation. No novelty claim beyond relation to existing 4254 architecture barrier.

## Root-independent and random-root obstruction at quadratically large source size

The stronger theorem below subsumes the prescribed-root barrier as an obstruction to any proof exclusively using depth synchronization, even if each separate sampled map may select its own root adaptively.

**Theorem.** Fix odd m≥5 and positive integers w,R with
\[
 2w-1<(m-2R-1)/2.
\]
Build T on two adjacent hubs u,v; at each hub attach w pairs of bare pendant arms, one length R and one length R+1 in each pair. Then T admits no normalized path-domination certificate supported only on maps synchronized by distance from *some* source root (allowed to vary separately between maps). Yet E=2w(2R+1)+1 can grow quadratically in m, and these trees actually dominate the target for large m under the [known mixed pendant-reach theorem 4147](../mixed-pendant-arm-transport-4147/theorem.md).

Proof. Each hub has charge 2w−1; since hubs adjacent, their distances from every root differ by one. Their images in any depth-synchronized map therefore form one target edge with charge 2w−1 on each endpoint. The 4w leaves are arranged in 2w pairs at the respective hubs. If the map's root lies outside a pair's two open arms, distances to the two tips differ by precisely one, so their two images are endpoints of a target edge, carrying −1 each. At most one pair contains the root in one of its open arms. Designate this pair as exceptional if it exists, otherwise designate an arbitrary pair. All 2w−1 remaining negative pairs map to target edges as described.

For every sampled map define an edge vector F by putting +2w−1 on the positive hub-pair edge and −1 on each nonexceptional leaf-pair edge, summing collisions. Write L_i for the number of exceptional tips at color i. The exact vertex charge is the incident sum of F less L. Average these quantities over any putative certificate distribution, even one with a random root. For the averages we have
\[
 \sum_j F_j=0,\qquad \sum_{j\text{ odd}}F_j\le2w-1,\qquad
 F_{i-1}+F_i\ge L_i\quad(1\le i<m).
\]
The two exceptional tips have source distance 2R+1, so in every map their target labels consist of one even y and one odd z with |y−z|≤2R+1 (parity follows since the target path is bipartite).

For each even edge index j, the complement among 0,…,m−1 partitions into consecutive pairs: to its left these pairs meet odd interior vertices i<j, and to its right they meet even interior vertices i>j. Interior nonnegative charge and total F zero therefore imply
\[
 F_j\le -\sum_{i<j,\ i\mathrm{\ odd}}L_i
         -\sum_{i>j,\ i\mathrm{\ even}}L_i.
\]
For odd k∈{1,3,…,m−2}, the inequality at interior vertex k and this bound for j=k−1 give
\[
 F_k\ge\sum_{i\le k,\ i\mathrm{\ odd}}L_i+
          \sum_{i\ge k,\ i\mathrm{\ even}}L_i .
\]
Summing over odd k counts an exceptional even label y exactly y/2 times, and an exceptional odd label z exactly (m−z)/2 times. Thus
\[
 2w-1\ge \sum_{k\text{ odd}}F_k
 \ge\mathbb E[(y+m-z)/2]\ge(m-2R-1)/2,
\]
contrary to the hypothesis. No edge-load constraints were used. QED.

For odd m sufficiently large choose w=floor(m/20), R=floor(m/5), giving E~m²/25 and the strict inequality above. All 4w pendant arms are disjoint except common attachments and have lengths ≤m−1; their usable even reach in 4147 is at least actual length, with aggregate≥E−1. Therefore for large m the E≥48m and reach≥16m guards of that prior actual-domination theorem hold. The ratio E/m diverges while the entire all-root synchronized architecture fails, including arbitrary backtracks or root selection based on target phase. This is not a counterexample to the desired linear threshold. It means any universal linear proof must allow genuinely distinct maps on branches at equal source depth.

The prescribed-leaf-root variant described to the parent can also be checked by the same residual-leaf argument: n1=1, n2=w,n3=2w−1,n4=…=n_R=2w−2,n_{R+1}=w−1 (R≥4). Charges c0=c3=−1, c1=c2=w−1, c_R=c_{R+1}=−(w−1), all others zero. Two residual opposite-parity charges distance three, and same proof forces w−1≥(m−3)/2 regardless R. The all-root theorem above is stronger.

Prior-art relation: repository 4254's balanced co-moving crown argument uses incident charge edge sums, with no exceptional pair. The new residual-charge distance inequality allows an arbitrary exceptional pair and yields an all-root, root-randomized obstruction whose actual domination is known. No external priority claim; independent cold proof audit passed.
