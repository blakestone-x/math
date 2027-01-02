# Arbitrarily large girth in modular and exact matching-cut and stable-cutset counting

## Abstract

For every fixed integer modulus \(m\ge2\) and every fixed girth bound \(g\), we extend the sharp subcubic nonzero-residue matching-edge-cut and stable-vertex-cutset hardness theorems to graphs of girth at least g. The matching-cut result holds on connected simple bipartite graphs of maximum degree three; the stable-cutset result holds on connected simple planar bipartite graphs of maximum degree three. The matching-cut step is an exact modular edge-substitution identity: replace every edge by an odd path of length one more than a suitable Fibonacci period modulo \(2m\); its two-endpoint crossing-flag signature reproduces the original single edge modulo \(m\) for every prescribed pair of spins. The stable-cutset construction instead uses long equality periods and extends its signed interaction paths by a unit-transfer segment, retaining all planar and degree promises. Moreover the constructions are polynomial in the numerical modulus, so repeated exact count queries at polynomially bounded primes and the Chinese remainder theorem give #P-hardness for the **ordinary integer counts** in the same arbitrarily large fixed girth classes. Maximum degree two remains polynomial-time solvable. These are count results, not claims about ordinary existence or polynomial-delay enumeration.

## 1. Precise statements and antecedents

On a connected finite simple graph \(G\), \(\mathrm{MC}(G)\) counts the distinct nonempty matching edge cuts crossing actual vertex bipartitions. A crossing set must be a matching, and no ordered coloring multiplicity is included. The function \(\mathrm{SC}(G)\) counts all independent vertex sets whose deletion leaves at least two nonempty connected components. We do not equate these functions. A matching whose deletion disconnects may contain redundant edges and need not be the crossing set of any bipartition. 

For each fixed \(m\ge2\), \(\mathrm{Mod}_m\mathrm P\) uses the nonzero convention for accepting path counts modulo \(m\), also for composite m.

**Theorem 1.** Fix \(m\ge2\) and \(g\ge3\). 
- Nonzero-residue matching-cut decision modulo \(m\) is \(\mathrm{Mod}_m\mathrm P\)-complete under deterministic polynomial-time many-one reductions, even on connected simple bipartite graphs of maximum degree at most three and girth at least g.
- Nonzero-residue stable-cutset decision modulo \(m\) is \(\mathrm{Mod}_m\mathrm P\)-complete under deterministic polynomial-time many-one reductions, even on connected simple **planar bipartite** graphs of maximum degree at most three and girth at least g.

For acyclic connected graphs girth is conventionally infinite. Both modular problems are polynomial-time solvable at maximum degree two, even for exact ordinary counts, as proved in [C]. Membership in the respective modular class is immediate by guessing each actual subset of edges or vertices exactly once and checking the corresponding property.

**Theorem 2.** For every fixed \(g\ge3\), computing the exact ordinary integer counts \(\mathrm{MC}\) and \(\mathrm{SC}\) is #P-complete under deterministic polynomial-time Turing reductions on the respective high-girth classes of Theorem 1. Both exact counts are polynomial-time solvable at degree at most two.

We prove the new high-girth strengthening using our separately audited modular parents [M] and [S], and explicitly credit the existing integer low-degree classification [C]. The classical matching-cut existence problem is already polynomial at degree three (Chvátal); stable-cutset existence is elementary in triangle-free connected graphs with a vertex whose neighborhood does not exhaust the graph, and the broad maximum-degree-four decision question is separate. The present modular or exact counting results do not close that decision question, or the distinct polynomial-delay enumeration question.

## 2. Exact crossing-flag signature of a long odd path

Recall from [M] that a good coloring is a vertex spin assignment by \(\{0,1\}\) in which each vertex has at most one opposite-spin neighbor. For a connected graph, fixing one root vertex to spin zero, the number of good colorings is exactly \(\mathrm{MC}(G)+1\), since a cut edge set determines the coloring once the root is fixed, and the extra assignment is monochrome.

Consider a path of length \(L\ge5\) between its two specified endpoints. Fix their spins \(x,y\). Record two flags \(u,v\in\{0,1\}\), indicating whether the first and last path edge cross spins, respectively. A good coloring on the path's internal vertices is precisely a nonadjacent subset of its L edge indices (the selected indices cross spins). Its parity is even when \(x=y\) and odd when \(x\ne y\), and once the first spin x is known, its selected indices determine the entire path coloring. Endpoints may have other graph neighbors, so we retain the two crossing flags to enforce their eventual good-coloring constraints separately.

Let \(F_0=0,F_1=1,F_{r+2}=F_{r+1}+F_r\), and let \(\eta_r\) be the even-minus-odd count of independent sets of the r-index path. Then
\(\eta_0=1,\eta_1=0,\eta_r=\eta_{r-1}-\eta_{r-2}\)
has period six \(1,0,-1,-1,0,1\); the total count of index-path independent sets is \(F_{r+2}\). These elementary path facts are already used and credited in [M,C,H].

For the four prescribed endpoint flags, let \(T_{uv}\) be the total number of nonadjacent crossing index subsets and \(D_{uv}\) their even-minus-odd difference. The exact table is
\[
\begin{array}{c|c|c|c}
uv & \text{remaining free consecutive indices}
       &T_{uv}&D_{uv}\\\hline
00 &2,\ldots,L-1&F_L&\eta_{L-2}\\
10 &3,\ldots,L-1&F_{L-1}&-\eta_{L-3}\\
01 &2,\ldots,L-2&F_{L-1}&-\eta_{L-3}\\
11 &3,\ldots,L-2&F_{L-2}&\eta_{L-4}
\end{array}                                                               \tag{1}
\]
Indeed selecting an endpoint flag forbids the immediately adjacent index, and fixes one selected index already (reversing parity if there is one such flag); unselecting an endpoint places no restriction on its neighbor. The remaining free indices constitute exactly the displayed ordinary paths; \(L\ge5\) ensures their descriptions have no overlap or exceptional small-length interpretation. Thus for equal endpoint spins the count is \((T_{uv}+D_{uv})/2\), and for unequal endpoint spins it is \((T_{uv}-D_{uv})/2\) as integers.

Choose \(P\) a positive multiple of six and of the Fibonacci pair period modulo \(2m\). The recurrence \((a,b)\mapsto(b,a+b)\) is a permutation of the finite pair-state set modulo \(2m\), since its inverse is \((u,v)\mapsto(v-u,u)\). Its orbit of \((0,1)\) therefore has a positive period \(P_0\le(2m)^2\). Take \(P=6gP_0\), for instance; this is even, large enough for the girth promise, and polynomial in the numerical m for fixed g. Then
\[
 F_P=0,\quad F_{P+1}=F_{P-1}=1\pmod{2m},\qquad
 \eta_P=1,\ \eta_{P-1}=1,\ \eta_{P-2}=0,\ \eta_{P-3}=-1 .
\]
Put \(L=P+1\), an odd integer at least seven. Substituting these residues in (1) gives
\[
\begin{array}{c|cc|cc}
uv&T_{uv}\bmod2m&D_{uv}\bmod 2m&
 \#\text{equal modulo }m & \#\text{unequal modulo }m\\\hline
00&1&1&1&0\\
10&0&0&0&0\\
01&0&0&0&0\\
11&1&-1&0&1
\end{array}                                                               \tag{2}
\]
The last two columns follow from the integer half-sums, since the preceding congruences are modulo \(2m\), not from inverting two in \(\mathbb Z/m\mathbb Z\). In particular (2) holds for even and composite moduli, with exactly the same proof.

This is precisely the single-edge crossing-flag signature: if the two spins agree an original edge has both crossing flags zero; if they disagree both crossing flags are one; each valid state has weight one, others zero. The equality is **of conditional counts modulo \(m\)**; the original long path may have many more actual spin configurations, and no assertion that flag-mismatched assignments are impossible over the integers is made.

## 3. Matching-cut girth amplification and modular hardness

Given any connected simple bipartite graph \(G\) of maximum degree three, replace each original edge by a fresh path of length \(L=P+1\) as in §2, with disjoint internal vertices, forming \(G^{[L]}\). Retain one fixed original root vertex. Condition on the spins at all original vertices and on the first/last crossing flags for each path. At each original vertex the good-coloring condition is exactly that the sum of the flags incident to it is at most one. All internal path constraints have already been accounted for by (1); the internal vertex sets of different paths are disjoint. Thus the conditional count is the product of the path signature entries, restricted by these flag conditions. Modulo \(m\), (2) removes every flag pattern except the unique single-edge-compatible pattern for the fixed original spins, with all surviving factors equal to one. Consequently the total good-coloring count with original root pinned is preserved exactly modulo \(m\):
\[
  \#\{\text{rooted good colorings of }G^{[L]}\}
     \equiv \#\{\text{rooted good colorings of }G\}\pmod m .
\]
Subtracting the unique monochrome rooted coloring gives
\[
                            \mathrm{MC}(G^{[L]})\equiv\mathrm{MC}(G)\pmod m.   \tag{3}
\]
There is no hidden division by two at this step, which is important for m even.

The long-path construction preserves connectedness, simplicity and maximum degree (new vertices have degree two). It preserves bipartiteness because \(L\) is odd. Any cycle in the new graph must traverse complete replacement paths for all its original edges and corresponds to a cycle of \(G\), because internal path vertices have degree two. Thus in the cyclic case its girth is L times the original girth, in particular at least g. If the input graph is a tree it remains acyclic with infinite girth. Planarity would also be preserved for planar inputs, but the known modular matching-cut hardness [M] only promises bipartite subcubic graphs, not planar ones; we do not infer planar matching-cut hardness.

Apply (3) to the connected simple bipartite subcubic hard instances of [M] for the chosen fixed \(m\). The resulting graph size multiplies by at most a constant factor depending on m,g. It is a deterministic many-one residue-preserving reduction onto the promised high-girth class. Hence Theorem 1's matching-cut part follows.

## 4. Stable-cutset high-girth construction

We use the separately proved planar bipartite subcubic modular result [S], and record explicitly why its construction may be modified to have arbitrarily large prescribed girth. We are **not** claiming the matching-cut flag identity (2) automatically preserves stable-cutset counts; that would conflate different counting models.

The parent starts from a parsimonious planar positive exactly-one three-variable formula source. Its planar intermediate independent-set graph J is obtained by replacing each clause by three terminal vertices forming a triangle and an auxiliary center adjacent to all three with signed conditional pendant weight. Each variable-to-terminal equality corridor is a path. After degree splitting, each incidence of an original J vertex has its own copy; consecutive copies form equality paths. Every original J edge is replaced by an even interaction path of length four whose three internal vertices each have a pendant path of length \(P_s-3\). Here \(P_s\ge6\) is an even multiple of the Fibonacci period modulo m, so with the ordinary independent-set edge matrix and a conditional diagonal weight,
\[
 A=\begin{pmatrix}1&1\\1&0\end{pmatrix},\quad
 A^{P_s}\equiv I,\qquad
 D=\operatorname{diag}(1,-1)\pmod m.
\]
The pendant contributes D because its two conditional path counts are \(F_{P_s-1}=1\), \(F_{P_s-2}=-1\) modulo m. The even edge gadget gives exactly
\[
                         A D A D A D A=-A\pmod m ,
\]
as explicitly proved in [S]. The count of the resulting graph before connecting components is the independent-set count of J times the unit sign \((-1)^{|E(J)|}\) modulo m. Every local path or signed interaction contributes one conditional factor; no rational interpolation occurs.

Choose \(P_s=6g P_1\), where \(P_1\) is the Fibonacci pair period modulo m (at most \(m^2\)). Thus \(P_s\) is even and large, with \(A^{P_s}=I\) and at least g. In the planar source and degree-splitting construction, all equality wires use this \(P_s\) and all relevant pendant lengths are adjusted accordingly. Modify every decorated length-four interaction path in the degree-splitting step by inserting an additional **plain** path segment of length \(P_s\) at one end of the original four-edge decorated block. The resulting path has length \(P_s+4\), still even. Its conditional transfer remains
\[
                   A^{P_s}(A D A D A D A)=-A\pmod m ,
\]
or \((-A)A^{P_s}\) if the plain segment is on the other end. The junction and newly inserted plain path vertices have degree two; the three original decorated internal vertices still have degree three with one pendant each. All replacement internal vertex sets remain disjoint. The new transfer is exact since summing over the junction inclusion bit is just matrix multiplication. Thus all modular independent-set count identities of the parent remain unchanged, including the unit sign, and bipartition, maximum degree and planarity are unchanged (replace an original edge by the longer path in its corridor).

For girth, first consider the disjoint components immediately after degree splitting. Removing pendant trees leaves a graph obtained from an auxiliary incidence-copy graph by replacing every edge with a path of length at least \(P_s\): edges joining consecutive copies use length \(P_s\), and edges corresponding to original J edges use length \(P_s+4\). The auxiliary graph consists of the disjoint consecutive-copy paths together with the original incidences, all with distinct ends. It has no self-loop because each original J edge connects separate vertices, and each consecutive copy pair is distinct. Even if treated as a multigraph, any cycle in its subdivided graph traverses at least one whole length-\(P_s\) path. In the actual simple graph, all internal vertices of such paths are distinct and degree two after removing pendant trees. A cycle cannot enter a pendant tree. Hence every cycle in each such modified component has length at least \(P_s\ge g\).

As in [S], choose an exterior pendant leaf of a decorated edge in each nontrivial planar component (possible by drawing one pendant on the outer side of an exterior edge), or the isolated vertex for an edgeless component. Connect consecutive components by the same neutral length-two connector with middle pendant path of length \(P_s-1\), whose conditional transfer is \(A\operatorname{diag}(1,0)A\) equal to all ones modulo m. Thus unit weights connect the components without changing independent-set counts. The chain connects initially different components, creating no cycle: every edge along its connecting path is a bridge in the resulting whole graph, and the pendants are trees. Planarity, bipartition and maximum degree three remain as in [S]; a chosen original leaf can accept at most two chain connections. Reserve a degree-two vertex h inside a copy-network equality path, separate from the exterior leaves.

Finally attach the parent stable-cutset cancellation gadget at h: a path of length \(P_s\) to an even cycle of length \(k=mP_s\), with all new vertices fresh. The attachment cycle has length at least g; its connecting path is a bridge path, so it creates no other cycle. All exact connectivity-cancellation formulas in [S, §4] use only \(F_{k-1}=F_{k+1}=1,F_k=0\pmod m\), \(k=0\pmod m\), and the analogous path-period residues; they remain valid with these choices. Specifically, if \(I_0,I_1\) count independent sets avoiding/containing h and \(d_0\) counts disconnected independent complements with h retained, then
\[
 \mathrm{SC}(G)=(M_0-k)I_0+k d_0+M_1 I_1,\qquad
 M_0=M_1=1,\ k=0\pmod m .
\]
The exactly k connected-preserving choices when h retained and the original remainder connected are none or one non-hinge cycle selection with the bridge path fully retained; when h removed both old and new parts have retained vertices. Thus the final stable-cutset count modulo m still equals the independent-set count of the connected pre-attachment graph, hence the original planar positive exactly-one count modulo m up to the known unit sign. The final graph is connected simple planar bipartite subcubic with girth at least g as proved.

For formula trivial no-clause cases, the parent can directly output yes/no instances. The fixed examples \(P_3\) (one stable cutset) and \(K_2\) (zero stable cutsets) are acyclic and therefore have infinite girth; they retain the high-girth promise. All nontrivial constructions remain of polynomial size for fixed m,g. This proves the stable-cutset part of Theorem 1.

## 5. Exact integer counting via polynomial-numeric-modulus CRT

We show Theorem 2 without asserting any polynomial-time reduction uniformly in the binary bit length of arbitrarily large m. What matters is that our explicit graph constructions are polynomial in the **numeric value** of m, in the original input size, and for fixed g. This follows from the finite pair periods: \(P_0\le4m^2\) for matching cuts (period mod \(2m\)), \(P_1\le m^2\) for stable cutsets (period mod m). Find either by iterating the invertible pair recurrence from \((0,1)\), stopping at its first return; at most the stated polynomial number of integer residue operations. Taking multiples by \(6g\) keeps all path lengths \(O_g(m^2)\); the stable attachment cycle has length \(mP_s=O_g(m^3)\). In the matching-cut source, the direct modular SAT-to-independent-set helper clique has \(m-1\) vertices and \(O(m^2)\) edges per helper; its subsequent occurrence networks and modular center paths from [M] are polynomial in these counts and \(P_0\). The additional high-girth subdivision multiplies by \(O_g(m^2)\). In the stable planar source the exact parsimonious planarization and positive exactly-one reduction are polynomial in the original formula size independently of m, all added paths are \(O_g(m^2)\), and the final attachment cycle \(O_g(m^3)\). Even the general nonplanar helper clique source would have polynomial numeric size; the planar source is used for the stronger topology promise. Thus there is an explicit polynomial bound on all generated graph sizes in formula size and numerical m for fixed g.

Take an arbitrary #SAT formula with n Boolean variables; its exact satisfying assignment count \(B\) lies in \([0,2^n]\). For matching cuts the parent [M] adds one accepting computation before the parsimonious formula-to-source reduction, so the final matching-cut count satisfies \(\mathrm{MC}\equiv B\pmod m\) exactly. Equation (3) preserves this residue. For the stable-cutset construction, the planar positive exactly-one source is a parsimonious image of the original formula (via its parsimonious 3SAT encoding and planarization). Equation (16) of [S], unchanged by the long-path substitutions above, gives \(\mathrm{SC}\equiv s_m B\pmod m\), where \(s_m=(-1)^{|E(J)|}\) is an explicitly known unit (compute the edge count of that intermediate graph). This unit, either one or minus one, can be inverted modulo m without any division by a nonunit. For trivially decidable formulas the #SAT count can be evaluated directly. Thus an oracle for the relevant **exact integer count** provides the original #SAT residue at any chosen polynomially bounded prime m, after the known affine/unit corrections.

Choose all primes at most \(B_n=C(n+1)^2\), for a sufficiently large fixed C. Their product exceeds \(2^n\) by the prime number theorem in its Chebyshev-theta form (even the elementary positive linear lower bound on \(\sum_{p\le x}\log p\) suffices for all sufficiently large n, with a fixed adjustment for small n). Primes in this polynomial range can be enumerated in deterministic polynomial time by elementary sieve or trial division; their count is at most \(B_n\). One may stop as soon as the product exceeds \(2^n\), to keep its bit size \(O(n+\log n)\); even the full product over this polynomial range has polynomial bit size. Every selected numerical modulus is \(O(n^2+1)\). At each selected prime, give the exact count oracle the constructed high-girth graph of polynomial size described above, then reduce the returned integer modulo that prime and perform the known correction. The integer oracle output itself has polynomial bit length, since the number of edge subsets or vertex subsets is at most \(2^{|E|}\) or \(2^{|V|}\) respectively for that polynomial-size graph. Chinese remaindering over the selected distinct primes reconstructs the unique integer \(B\in[0,2^n]\) because their product strictly exceeds \(2^n\). All arithmetic and the number of oracle calls are polynomial in the original input size for fixed g. This yields a deterministic polynomial-time Turing reduction from #SAT to each exact counting problem on the indicated high-girth class.

Both exact count functions are in #P by the same subset-verification algorithms as in §1. This proves Theorem 2. We do not claim parsimonious exact reductions, nor an efficient algorithm in \(\log m\) for an unbounded modulus input; the CRT argument explicitly uses only numeric moduli bounded by a polynomial.

## 6. Prior, source pins and scope

[M] *Counting matching edge cuts modulo every fixed modulus: sharp modular hardness on bipartite subcubic graphs*, immutable https://github.com/blakestone-x/math/blob/bc91010f808102e8eadc9362443273d80d451c93/Graph-Theory/Chvatal-MatchingCutModularCounting-AllFixedModuli-SharpSubcubicBipartiteHardness-FibonacciPeriodCenterPath-20270102/proof.md . Its modular source helper clique, one-extra-accepting-path shift and center-path relations are imported. Our new matching-cut ingredient is the entire endpoint-crossing-flag transfer (2) on a uniformly much longer odd path, rather than merely the even/odd endpoint-color count.

[S] *Stable vertex cutset counting modulo every fixed modulus: sharp planar bipartite subcubic hardness*, frozen exact mathematical/source packet 39,101 bytes; immutable https://github.com/blakestone-x/math/blob/502710d60283806c7164ccd926a586133fbd329b/Graph-Theory/LeMoscaMuller-StableCutsetModularCounting-AllFixedModuli-SharpSubcubicBipartiteHardness-PendantCycleCancellation-20270102/proof.md . Its exact parsimonious planar formula source, signed even interaction and pendant cycle cancellation are imported. The modification here only scales the periods and inserts a transfer-identity segment to make every cyclic portion of the final graph long. We do not repeat the entire planar reduction as a new result.

[C] *Exact counting of matching cuts and stable cutsets: sharp subcubic hardness despite polynomial decision*, immutable https://github.com/blakestone-x/math/blob/bc91010f808102e8eadc9362443273d80d451c93/Graph-Theory/ChvatalLeMoscaMuller-XiaZhangZhao-MatchingCutStableCutsetCounting-SharpSubcubicHardness-BipartitePlanarLineGraphs-20270102/proof.md . Its integer low-degree result and different rational interpolation mechanisms are credited. The new exact corollary here applies arbitrary fixed girth and, for stable cutsets, the different planar bipartite class rather than the earlier planar claw-free line-graph class.

[H] He Zixuan, *When inclusion-minimal and inclusion-maximal matching cuts have optimal size*, WRS-P014032 v1 (December 30, 2026), actual https://worldresearchstate.com/research/papers/WRS-P014032/v/1/paper.pdf , p.2, already uses nonadjacent path-index subsets with parity fixed by endpoint spins for optimization; this elementary path compression is explicitly credited. The new flag-resolving substitution proves an exact modular count equality for arbitrary incident constraints at original vertices.

The own existing high-girth matching-cut candidate, *Optimal degree-four NP-completeness of Matching Cut in bipartite graphs of every fixed girth* (December 28, 2026), actual immutable https://github.com/blakestone-x/math/blob/502710d60283806c7164ccd926a586133fbd329b/Graph-Theory/Feghali-Lucke-Paulusma-Ries-MatchingCut-DegreeFour-HighGirth-20261228/Proof.md , §1 is explicitly about NP-complete **existence** at maximum degree four, with a robust 4-regular immune random-configuration core. It credits Carl Feghali, Felicia Lucke, Daniel Paulusma and Bernard Ries, *Matching Cuts in Graphs of High Girth and H-Free Graphs*, Algorithmica 87 (2025), DOI 10.1007/s00453-025-01318-8, actual https://arxiv.org/abs/2212.12317 , their published high-girth degree-60 antecedent. These decision results are distinct from our degree-three modular/exact counts and deterministic flag-preserving subdivision. Neither earlier decision theorem is claimed newly.

The source parsimonious verifier-to-SAT and planar positive exact-one conversion (HMRS 1998) are credited in [M,S]. The finite Fibonacci pair permutation, PNT/Chebyshev prime supply and CRT are classical; the CRT corollary uses polynomial **numeric** modulus sizes in the new reductions, not a new prime distribution bound.

The direct current primary Stefan Kratsch and Van Bang Le, *On polynomial kernelization for Stable Cutset*, Discrete Applied Mathematics 383 (2026), 184–202, DOI 10.1016/j.dam.2025.12.026, actual https://www.sciencedirect.com/science/article/pii/S0166218X25007395 , studies kernelizations for existence and still explicitly leaves maximum-degree-four existence open. Its line-graph matching-cut equivalence is decision-level and not used as a count identity here.

The exact standalone diagnostic MatchingCutGirthAmplifier-FourCrossingFlags-ExactRegression-20270102.js (1,794 bytes) independently evaluates path colorings with pinned endpoint spins and crossing flags by a previous-crossing dynamic program and the rooted count of whole subdivided small graphs by summing all actual endpoint states. All PASS: 149 moduli 2–150, 2,384 crossing-flag cases, and 35 rooted graph substitution comparisons. The stable signed transfer, neutral connector and attachment identities are additionally covered by [S]'s independently replayed diagnostic. These checks supplement the uniform proof.

No ordinary existence lower bound, girth growing arbitrarily in final graph size, planar matching-cut hardness (modular or exact), planar claw-free/line-graph stable modular hardness, minimum or inclusion-minimal cutset hardness, or subcubic enumeration-delay claim is made. Current prior and independent audit receipts pending.


Independent Director cold HARD; current full own-tree scope checked. Recent prior Zixuan He, WRS-P014016 v1, Dec30, https://worldresearchstate.com/research/papers/WRS-P014016/v/1/paper.pdf, Theorem 1 concerns high-girth degree-four decision, not modular or exact counts. This distinct counting scope is retained.
