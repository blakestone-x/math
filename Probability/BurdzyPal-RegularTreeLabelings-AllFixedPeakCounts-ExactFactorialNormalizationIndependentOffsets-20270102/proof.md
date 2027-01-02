# All fixed numbers of peaks in uniform regular-tree labelings: exact factorial normalization and independent marked offsets

January 2, 2027. Complete mathematical proof.

## 1. Statements and source scope

We use the notation of Burdzy–Pal, *Twin peaks*, Random Structures & Algorithms 56 (2020), 432–460, arXiv:1606.08025v2, especially their Proposition 6.3 (hook probabilities), Lemma 6.4(i) (two-cut multiplicity), and Theorem 7.2 (two peaks in regular trees). The exact two-peak limiting normalization and offsets, including binary branching, were established in our parent manuscript, immutable main commit 22dd3e2aaac7fe7a78f9137431dcbe23c7ff1941, proof blob 871035cfa6ce7c7e3b7eb144cb473355c14f3cd7. All definitions and constants below agree with that parent. This is an extension to every fixed peak count, not a result on arbitrary graph labelings or the Burdzy–Pal torus conjecture.

Fix d≥2. Let G_k be the radius-k ball of the infinite (d+1)-regular tree, rooted at o. Write S_h=(d^{h+1}−1)/(d−1), N=N_k=1+(d+1)S_{k−1}. Give its vertices uniformly random distinct labels. Let Q be the number of peaks, and p_o the probability of exactly one peak, located at o. Put a_0=1 and a_j=(d+1)d^{j−1} for j≥1, and define
\[
 w_r=\prod_{j=1}^r(a_j-1)^{-1},\quad w_0=1,\quad Z=\sum_{r\ge0}a_rw_r,
\]
\[
 u_{h,l}=\prod_{j=1}^l\frac{S_{h-j}}{S_h-S_{h-j}},\quad
 Z_h=\sum_{l=0}^h d^lu_{h,l},\quad
 L_h=\prod_{j\ge1}(1-S_h/S_{h+j})^{-1},\quad
 \pi_h=(d-1)d^{-h-1}.
\]
The empty products are 1. Put
\[
 W_t=\sum_{h\ge t}\pi_h L_h d^{h-t}u_{h,h-t},\qquad
 \nu_t=W_t-\pi_t,\qquad K=\sum_t\nu_t.
\]
As in the parent, all these sums converge; L_h>1 is uniformly bounded and the root-shift weights are bounded by a summable sequence decaying quadratically in their logarithm, so W_t≥π_t L_t>π_t and K>0.

**Theorem.** For each fixed p≥1, as k→∞,
\[
 \mathbb P(Q=p)\sim p_o Z\frac{(NK/2)^{p-1}}{(p-1)!}.
 \tag{1}
\]
Conditional on Q=p, the global maximum location U_k and the unordered subordinate peak marks converge in total variation (in the infinite tree with the ray extension convention below) to independent U and p−1 iid marks (T,Ξ). Here P(U=a)=w_{|a|}/Z; P(T=t)=ν_t/K; Ξ is an independent uniform infinite radial ray (uniform first edge among d+1, then d forward edges). For a vertex v of height t=k−|v|, its ray mark is its deterministic root path extended independently uniformly beyond v. For any two actual distinct vertices v,w whose randomly extended rays do not share all of the shorter prefix, their common ancestor depth is exactly the shared initial-ray length. Consequently, if subordinate peaks are assigned a uniformly random order, jointly their heights, central peak depth, and all offsets
\[
 d(U_k,V_i)-k,\qquad d(V_i,V_j)-2k
\]
converge in law to
\[
 |U|-T_i-2C(U,\Xi_i),\qquad -T_i-T_j-2C(\Xi_i,\Xi_j),
\]
respectively, independently sampled as above before taking the shared-prefix functions C. There is no assertion about the relative ranks of the subordinate peak labels.

The proof relies on a uniform clustered-cut domination, needed because adjacent and nested cuts cannot simply be treated as independent.

## 2. Exact finite cut identity

Orient every edge toward the higher label, and write b_v for the resulting outdegree. A peak has b_v=0. Since the total outdegree is N−1,
\[
 \sum_{v:b_v>0}(b_v-1)=Q-1.\tag{2}
\]
For an r-edge cut set F, let E_F be the event that each component of G_k−F has exactly one peak when only its internal edges are considered. A forest component with each outdegree≤1 has exactly one zero-outdegree vertex, by summing the outdegrees over its edges. Thus E_F is exactly the condition that at most one outgoing edge is retained at every vertex.

For a labeling with q original peaks and r=p−1, there are p−q new, or fake, peaks if E_F holds. They must be chosen from the nonpeaks. If fake set D is fixed, then all outgoing edges are cut at its vertices, and each other nonpeak retains exactly one of its b_v outgoing edges. Each edge has exactly one tail, so these choices determine the cut set uniquely. With B=∏_{b_v>0}b_v, the cut multiplicity for the fake set D is therefore B∏_{v∈D}b_v^{-1}. In particular it is zero for q>p, and the exact unrestricted cut multiplicity for q≤p is
\[
 B\, e_{p-q}((1/b_v)_{b_v>0}),\tag{3}
\]
where e_j denotes elementary symmetric polynomial. This identity is valid on every finite tree, not just regular trees. Crucially, (3) is not exactly a binomial coefficient times B: fake peaks of outdegree>1 have a smaller multiplier.

For fixed p, (2) implies at most p−1 nonpeaks have b_v>1 and B≤2^{q−1} (use b≤2^{b−1}). At most O_p(N^{p-q-1}) possible fake sets intersect those exceptional vertices. Thus for 0≤p−q≤p−1, uniformly in each labeling of q≤p peaks,
\[
 e_{p-q}=\binom{N-q}{p-q}+O_p(N^{p-q-1}).\tag{4}
\]
When p=q the equality is exact with no error. A further important deterministic fact: if q=p and any b_v≥3, every valid cut has at least two adjacent cut edges, because at least b_v−1 edges at v must be removed. If all nonpeaks have b_v≤2, equation (2) gives B=2^{p−1} exactly.

Define the raw cut mass
\[
 R_p(k)=\sum_{|F|=p-1}\mathbb P(E_F).
\]
For given F and component root choices a_C, the probability of precisely these component peaks is
\[
 \prod_C p_C(a_C)=\prod_{v\in G_k}H_v^{-1},\tag{5}
\]
where H_v is the number of vertices whose oriented path (towards a_C in its component) passes through v, including v itself. This is the hook formula: a one-peak tree must have all edges pointing to its peak, and induction on the child subtrees gives their independent rank-order probabilities. For the root-o orientation of G_k, use s_v as the hook size, so s_o=N and s_v=S_{k-|v|} otherwise. Normalize (5) by p_o=∏s_v^{-1}; its ratio is ∏s_v/H_v.

## 3. Clustered-cut hook domination

The following estimate applies to every fixed r, with all constants depending only on d,r, irrespective of k or the selected r-edge set F:
\[
 \frac{\mathbb P(E_F)}{p_o}\le C\prod_{i=1}^m d^{h_i(r_i-1)}.\tag{6}
\]
Here m cut clusters, each of r_i edges, can be selected deterministically such that each has graph diameter bounded by a constant, and h_i is the largest height of a vertex in its bounded skeleton defined next. The number of ways to realize a cluster of r_i edges and height h_i is at most C N d^{-h_i}. Constants can be increased finitely without affecting (6).

Choose a fixed integer J≥4 with d^{J−2}>r and so large that C_d r d^{-J}<1/2, with C_d sufficiently large for the subtree-size ratio bound below. Begin with each cut edge as its own connected skeleton (including both endpoints). Merge any pair of skeletons at distance ≤4J+2, replacing them by the minimal tree connecting their union; repeat until no such pair remains. The process terminates after ≤r−1 mergers, and each skeleton has ≤C_{r,J} vertices and bounded diameter, since each merger adds at most 4J+1 intermediate vertices. Expand each skeleton by adding all vertices within distance J of it in G_k. These expanded skeletons S_i are connected, still of uniformly bounded size and diameter, pairwise separated by distance >2J+2. All endpoints of the cut edges of a cluster lie in its skeleton; every vertex outside the skeleton union is at distance >J from every cut endpoint. Every branch leaving an expanded skeleton contains no cut within distance J of its attachment vertex (all same-cluster cuts are inside, and all other expanded skeletons are >2J+2 away). The number of cut edges within S_i is r_i; no cut edge leaves it. Heights vary by at most its bounded diameter. If the skeleton is near the leaves so that h_i is below a sufficiently large fixed constant, then every ratio s_v/H_v on it is uniformly bounded. We may henceforth suppose h_i sufficiently high, so every skeleton vertex has degree d+1 in G_k.

We first claim each branch of G_k leaving a high skeleton at a vertex z contains an intact full descendant subtree of size at least c d^{h_i}, connected to z by a retained path whenever the attachment edge is retained. In fact the attachment edge is not cut. For a downward branch, select the d^{J−2} descendants at distance J−1 from z through that branch. Their paths to z are uncut. At most r of their full descendant subtrees contain cut edges; choose one without cuts. Height changes by at most J−1. For an upward branch (if z has an original parent outside the skeleton), that parent's child branch different from the branch to z exists because d≥2, and choose d^{J−2} descendants at distance at most J+1 from z, more precisely go up once, down once to a different child, then J−2 edges downward, total J. Their paths are uncut and at least one full descendant subtree contains no cut. All selected descendant trees are beyond the skeleton because the skeleton is connected and the branch leaves it; the large-height assumption ensures the paths exist. Root degree d+1 only gives more choices. Since the heights of z and h_i differ by a bounded amount, the claimed size follows. Call such an intact terminal *heavy* when the oriented retained edge at z points into z from the external branch. In that case all vertices in the intact subtree have their path to the component root through z, because the tree is acyclic and oriented uniquely towards that root.

Fix arbitrary forest peak choices, hence their rooted orientations. In a high skeleton, call a vertex good if a heavy terminal enters the skeleton there or enters some skeleton vertex whose directed path within the retained skeleton passes through it. Then H_v≥c d^{h_i}, so its hook ratio is bounded. Call remaining vertices bad and denote their set by A. If a retained edge joins A to a good vertex, it must point out of A, since goodness propagates forward along retained skeleton edges; if a retained edge joins A to the exterior, it must likewise point out of A by the heavy-terminal property. Let c_0 be the number of components of the original induced forest on A, and j the number of its internal cut edges. The retained induced forest on A has c_0+j components. Each has at most one outgoing retained boundary edge, since in a connected rooted tree component the unique path towards the root leaves at most once. The original boundary of A in the full tree has exactly (d−1)|A|+2c_0 edges, using degree d+1 and |A|−c_0 internal edges. The number of removed edges internal to or leaving A is consequently at least
\[
 j+(d-1)|A|+2c_0-(c_0+j)=(d-1)|A|+c_0.
\]
Every such removed edge belongs to this cluster. For nonempty A, this implies |A|≤r_i−1. Each bad hook ratio is at most C d^{h_i} (since H_v≥1 and s_v≤C d^{h_i}); hence the full skeleton hook product is bounded by C d^{h_i(r_i−1)}. The same bound holds for low skeletons with no need to charge bad vertices. In particular a singleton-cut cluster has bounded skeleton ratio regardless of height.

We next control the remaining hook factors and sum over every possible choice of forest peaks. The topmost original vertex u of a forest component is either o or a child endpoint of a cut. The path from u to its chosen peak a is the unique downward path in the original rooted tree; precisely along it, except the terminal vertex, the outgoing retained edge points downward instead of towards the original parent. For any vertex v outside all skeletons whose outgoing edge points upward or is absent, every original descendant connected to v by a retained path contributes to H_v. If a cut below v has depth-distance l from v (distance to its child endpoint), it removes at most a fraction C_d d^{-l} of s_v. The same bound holds for v=o with s_o=N. Since all cuts are at distance >J from outside vertices, this gives
\[
 s_v/H_v\le (1-\sum_{e\text{ below }v}C_d d^{-l(v,e)})^{-1}.
\]
Choose J as above so the sum is <1/2. Taking logarithms and summing over these v gives at most 2C_d∑_e∑_{l≥1} d^{-l}, since each fixed cut has only one original ancestor at any given distance. Thus their total ratio is universally bounded. A chosen terminal peak is included in this bound, even if the path to it was downward.

The downward-pointing vertices outside the skeleton union decompose along each component root path into at most m+1 contiguous segments, because each skeleton is connected. Consider a segment of length L, starting at v. Unless v is a leaf (when it could not point downward), it has at least one child branch different from the path's next step. The distance from every cut endpoint is >J, so this side branch contains a full uncut descendant subtree of size ≥c s_v connected to v by uncut edges: choose d^{J−2}>r subtrees as above when height≥J, and if height<J there are no cuts below v, so choose the entire child subtree. All this mass is upstream of v in the orientation towards a; it passes through every vertex on the subsequent segment. Meanwhile the original hooks decay as s_{v_i}≤C d^{-i}s_v after i downward steps. The product on this segment is thus bounded by
\[
 C^L d^{-L(L-1)/2}.\tag{7}
\]
This sequence, even multiplied by any fixed exponential factor per unit length, has a finite sum and bounded maximum over L≥0. All earlier segments can be bounded by this maximum.

For a fixed component, the topmost u is fixed by its cut edges. If its chosen peak lies in a skeleton, there are only O(1) possibilities. If it lies outside, its original downward path either never meets any skeleton (necessarily u=o outside), or has a last skeleton vertex z among O(1) choices. Given z, or u in the first case, the remaining path of length l has at most C_d d^l possible endpoints; the last outside downward segment has length at least max(0,l−2), so the bound (7) for it is summable over these choices. All prior path segments cost at most a constant independently of their length, and all non-downward outside ratios were bounded globally. Therefore summing the normalized ratio in (5) over all p peak choices costs at most a further constant times the product of skeleton bounds, even though no component independence of the skeleton ratios was assumed. This proves (6).

Finally to count clusters: choose a largest-height anchor vertex in the expanded skeleton; there are at most C_d N d^{-h_i} vertices of its height (including the central root). All cut edges in this cluster are within bounded distance of the anchor, giving only O(1) possible patterns. This bounds the count also if the original merging procedure is not translation-equivariant, and any ordering/tie choices can be fixed. Thus all claims of the domination lemma hold.

## 4. Tightness and asymptotic factorization of raw cut masses

Let r=p−1. For r=0 no cuts are made and the root-shift probability weights are given by the parent; the argument below for r≥1 extends it. For a cluster with r_i=m≥2, its total weighted contribution under (6), summed over height and position, is at most
\[
 C N\sum_{h=0}^k d^{h(m-2)}=
 \begin{cases} O(N(k+1)),&m=2,\\ O(N^{m-1}),&m>2.\end{cases}
\]
For singleton clusters the analogous bound is C N, and restricting their heights to >H gives C N d^{-H}. Multiply these bounds for clusters, harmlessly overcounting by allowing independent placements and summing over finitely many compositions of r. Consequently, after division by p_o N^r, all configurations with any cluster of size≥2 contribute O((k+1)/N) and those with singleton cut endpoints of height>H contribute O(d^{-H}) (adjust H by the fixed expansion radius for the skeleton-height distinction). This also proves R_p(k)=O(p_oN^r), and the same bounds hold for marked measures in total mass.

Now fix H and consider singleton cut edges whose child endpoint height h_i≤H. Among all r-tuples of such edges, exclude pairs whose last common ancestor is at depth>k−J_k, where J_k→∞ and k−J_k→∞, for example J_k=⌊k/2⌋. For every first edge, at most C d^{J_k} possible second edges share the specified ancestor, so there are O(N^{r-1}d^{J_k}) exceptional tuples. If such a tuple already has a multiple cluster it has been treated; otherwise the uniform bound (6) is constant. Thus the exclusion is negligible. The remaining cuts each detach a full descendant d-ary tree B_i of height h_i; these are disjoint and shallow, and there is one central component A containing o. All remaining cuts have one singleton cluster for sufficiently large k. Write j_i=k−h_i and |B_i|=S_{h_i}. Root the components at o and child endpoints v_i. Hook cancellation gives the ratio
\[
 L(F)=\prod_{v\in A}\frac{s_v}{s_v-\sum_{i:v_i\text{ descends from }v}S_{h_i}}.
\tag{8}
\]
The corresponding product for a single cut is L_{k,h} from the parent. We claim uniformly for the good cuts just specified,
\[
 L(F)=(1+o(1))\prod_i L_{h_i}.\tag{9}
\]
Indeed in comparing (8) with the product of single-cut ratios the only changed factors are common ancestors of ≥2 v_i; at these vertices height is ≥J_k and all removed sizes ≤rS_H. For sufficiently large k the elementary log difference between a product of (1−x_i)^{-1} and (1−∑x_i)^{-1} is bounded by C_{r,H}/s_v², by Taylor's formula. Summing along at most r² common-ancestor chains from height J_k upwards bounds this by O_{d,r,H}(d^{-2J_k}). For each individual cut the finite product tends to L_{h_i} uniformly over h_i≤H, as the parent shows directly using S_h/S_{h+j}≤d^{-j} and the root factor N/(N−S_h). This proves (9).

Root shifts in B_i have the exact weights u_{h_i,l}, summing to Z_{h_i}. Root shifts in A from o obey the usual adjacent-edge ratio s/(|A|−s), where s is the actual component descendant size at the child. For fixed H, |A|=N−O_{r,H}(1); every original child subtree at depth l has size at most S_{k-l}≤d^{-(l−1)}S_{k−1}. For all sufficiently large k, |A|−s≥c_d N, so each downward shift ratio at depth l is bounded by C_d d^{-l}. Their product over a root-to-peak path of length b is bounded by C_d^b d^{-b(b+1)/2}, an absolutely summable envelope even after vertex counts a_b. For any fixed vertex a, each factor converges uniformly over the good cuts to 1/(a_l−1) at depth l, because deleted mass is O_{r,H}(1). Thus the central component's root weight converges in total variation as a finite measure on vertices to μ(a)=w_{|a|}, with total mass Z. Also, conditional on all specified component peaks, the probability the global highest label is in A is exactly |A|/N=1−O_{r,H}(N^{-1}) by independent uniform rank interleaving. The exceptional ordering events are negligible.

For marked raw measures, extend each subordinate root to an independent infinite uniform ray beyond its vertex, and only record the highest component peak as its vertex. Treat all p−1 other marks as unordered (symmetric product). There is no requirement that the generated extension rays have disjoint tails. The raw normalized measure for component peaks is
\[
 \mathscr R_p^k=(p_o N^{p-1})^{-1}\sum_{|F|=p-1}
 \mathbb P(E_F,\,\text{highest location and subordinate marks}\in\cdot).
\tag{10}
\]
For independent uniformly chosen ordered cut edges, their child heights have probabilities a_{k-h}/(N−1), converging for every h to π_h. Conditional on one such height h and one subtree-root displacement l=h−t, the cut endpoint is uniform at depth k−h, its descendant root uniform among d^l positions, and the independently extended full ray is therefore uniform. The weight from (9) and its detached root probabilities is L_h d^l u_{h,l}. Under independent cut selections, these weighted marked measures factor exactly. Restriction to good distinct cuts of heights≤H changes the resulting normalized finite measure by o(1) in total variation, since the bad count O(N^{r−1}d^{J_k}) is negligible and weights bounded for fixed H. The central factor converges uniformly in TV as established above, and unordered cuts divide the ordered count by r!. This proves for each fixed H the product limit with h≤H. Let H→∞ using the uniform cluster tail estimate and absolute convergence of the weighted height series. Writing \(\mathcal W\) for the measure on (t,ray) assigning mass W_t and independent uniform ray, and using \(\odot\) for pushforward of a tensor product of ordinary measures by unordered concatenation of marks, we obtain
\[
 \mathscr R_p^k\longrightarrow_{\rm TV}
 \mu\otimes\mathcal W^{\odot(p-1)}/(p-1)!.
 \tag{11}
\]
This is a convergence of finite measures, not merely of their total masses. For p=1, the same statement follows directly from the root ratio formula for the uncut tree.

## 5. Compensation of fake peaks and true marked limit

Let \(\mathscr S_q^k\) be the measure of a labeling with exactly q true peaks, with highest location and unordered subordinate ray-extended height marks, weighted by B=∏_{b_v>0}b_v and divided by p_o N^{q−1}. Let \(\Pi\) be the probability measure with height probabilities π_t and independent uniform ray. For fixed p≥q≥1, the normalized weighted selection of p−q fake peaks from the nonpeaks in a labeling converges uniformly (over all such labelings) in total variation to \(\Pi^{\odot(p-q)}/(p-q)!\), since:
- at most q vertices are excluded as actual peaks;
- at most q−1 vertices have modified weight 1/b_v≠1;
- replacing the distinct uniform selections without replacement by iid uniform selections from all N vertices incurs O_p(1/N) error, from collision and exclusions;
- the height distribution of a uniform vertex is a_{k-h}/N for h<k and 1/N at h=k, and converges to π in total variation by pointwise convergence and normalization; its uniform ray extension conditioned on every nonroot height is exactly uniform, also at the root by definition.

This uniform approximation applies to the actual highest/true peak measure without requiring any independence in the original labeling. In detail condition on the entire labeling, generate independent rays for its true peaks, and use fresh independent ray extensions for fake peaks; the cut multiplicity formula (3) gives precisely the weighted distinct selections, and the highest vertex never changes because it is always a true peak. Since \(\mathscr S_q^k\) has total mass bounded by \(\mathscr R_q^k\) (all exact q-peak valid cuts contribute weight B, with no fakes), the uniform approximation causes o(1) total variation error after normalized summation. Accounting for the normalization powers N^{q−1}N^{p-q}=N^{p−1} yields the triangular identity
\[
 \mathscr R_p^k=\sum_{q=1}^p
 \mathscr S_q^k\odot\Pi^{\odot(p-q)}/(p-q)!+o_{\rm TV}(1).
 \tag{12}
\]
Here unordered concatenation alters only subordinate marks, leaving the highest vertex coordinate unchanged. The q=p summand is exact prior to approximation.

Induction on p, using (11) and the continuity in TV of tensor products and pushforwards, identifies the unique limits of \(\mathscr S_p^k\). The binomial identity for convolution of symmetric products of finite signed measures gives exactly
\[
 \mathscr S_p^k\longrightarrow_{\rm TV}
 \mu\otimes (\mathcal W-\Pi)^{\odot(p-1)}/(p-1)!.
 \tag{13}
\]
Indeed insertion of this right-hand family in the sum (12) gives (11) by expanding \((\mathcal W-\Pi+\Pi)^{\odot(p-1)}\); the p-th unknown occurs with coefficient one. Coordinates can equivalently be randomized into a uniform order, which is a Markov kernel and preserves this TV convergence. The measure \(\mathcal W-\Pi\) is nonnegative, of total mass K, already evident from its height weights ν_t>0.

For q=p labelings with some outdegree≥3, every valid cut has two adjacent removed edges. These belong to a common multiple cluster in our construction. Their B-weighted measure has normalized mass at most the total contribution of multiple clusters to \(\mathscr R_p^k\), which tends to zero by §4. All other p-peak labelings have B=2^{p−1} exactly by (2). Since B≥1, their unweighted exceptional mass is negligible too. Removing B in (13) thus divides the entire limiting measure by 2^{p−1}. Taking its total mass gives (1), and normalizing by that positive mass proves the stated conditional marked TV convergence.

Finally, U is a finite vertex almost surely, and each pair of independent uniform rays has finite shared prefix almost surely. For finite k the subordinate vertex depths are k−T_i, and the T_i converge jointly to finite values. Under the TV coupling with the limiting marks, with probability tending to one these depths exceed all the relevant shared-prefix lengths and |U|. Every actual common-ancestor depth then equals its marked-ray counterpart. The elementary tree distance formula depth(v)+depth(w)−2depth(LCA) proves the offset limits jointly, as claimed. For p=1 the assertions reduce to the one-peak hook root law. For p=2 they agree with the parent (which in addition gives explicit O(kd^{-k}) error and moment convergence). No error rate or all-moment assertion is made here for general fixed p.

## 6. Scope, prior and reproducibility

Primary: K. Burdzy and S. Pal, *Twin peaks*, RSA 56 (2020), 432–460, https://arxiv.org/abs/1606.08025 (actual v2), https://doi.org/10.1002/rsa.20883. Their hook formula and two-cut lemma are credited explicitly. Parent exact two-peak manuscript at immutable GitHub main commit 22dd3e2aaac7fe7a78f9137431dcbe23c7ff1941 (proof blob 871035cfa6ce7c7e3b7eb144cb473355c14f3cd7; PDF blob 6a50e369fffe89e61ee92a9cda24bbb9d94131d7). This extension uses its explicit constants, not a first two-peak asymptotic claim. Independent current gate 17:10–17:12 UTC: live AIRR catalogue 5,406 records and complete cached WRS 14,045 titles were independently ranked twice using normalized mathematical-statement aliases (random labels, local maxima, regular trees, fixed peak count, joint offsets, cut factorial; rooted-tree labellings, conditional distribution and local peaks). The nearest WRS-P012220, actual Dec 24 version 1 text, is Boppana–Lewis random tree search stopping-time mass-function modes, not vertex-label local maxima; WRS-P008782 peak-weighted Eulerian tree columns and AIRR edge-magic labellings and independence-polynomial peaks are distinct. Direct current searches including Hexagon recover Burdzy–Pal's two-peak regular-tree theorem, while Hexagon 2612.02567 concerns graceful rank labelings. No exact fixed-p conditional normalization or mark law found by those scoped searches. Existing own exact two-peak parent is pinned; broad own path aliases found no additional all-p theorem. No priority or external-review claim.

Exact finite diagnostic `AllFixedPeakCounts-ExactFiniteCutMultiplicityDiagnostic-20270102.js` (2,010 bytes) checked 6,480 complete labelings and all 512 edge orientations of the radius-two degree-three tree, 56,032 exact polynomial-coefficient comparisons for (3), also checking every exact-q branching case has adjacent cuts. PASS. The asymptotic theorem is not inferred from this finite check. The discovery and combinatorics lanes independently reconstructed the full mathematical proof, including high clustered-cut hook losses, weighted fake peak subtraction and total-variation inversion (both HARD). At 17:15 UTC the live WRS index was recovered and reconfirmed exactly 14,045 records, unchanged from the prior complete cache. 
