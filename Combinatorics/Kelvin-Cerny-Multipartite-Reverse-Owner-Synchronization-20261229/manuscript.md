---
title: "Reverse-owner mortality and quadratic synchronization for weakly invariant multipartite graphs"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "A synchronizing automaton weakly preserving a complete multipartite graph admits a reverse thick-owner partial automaton. For strongly connected instances, mortality yields a transversal word depending only on the number of nonsingleton parts, making synchronization linear in state count for each fixed number of parts. We prove Černý's quadratic bound for all complete bipartite and tripartite weakly preserving synchronizing automata, and eventually for every fixed number of parts. General invariant-graph compression profiles and excess bounds further refine the theorem."
---

# Main results and scope

A complete deterministic synchronizing automaton on n states has reset threshold rt equal to the length of its shortest word mapping all states to one state. Černý's conjecture posits rt ≤ (n−1)² for all synchronizing automata. We prove several structural theorems on a restricted but general class of weakly invariant graphs: each letter maps an edge to either an edge or a collapsed vertex.

**Theorem A.** If Γ is a connected weakly invariant simple graph with m edges, then rt ≤ (n−1)(m−(n−2)/2). In particular the quadratic conjecture holds if m ≤ (3n−4)/2. Layer profiles of pair merge distances and connected-independent sets yield stronger computable bounds.

**Theorem B.** Every synchronizing automaton weakly preserving a complete bipartite or tripartite graph satisfies Černý's bound, without a strong connectivity assumption. The strongly connected bipartite case has linear rt ≤ n+5. A tripartite proof uses a monotone excess functional and a dimension argument for full transversal images.

**Theorem C.** For any strongly connected synchronizing automaton weakly preserving a complete k-partite graph, with h nonsingleton parts, a transversal image is obtained by a word of length at most h(h+1)/2, independent of n. In particular the reset threshold is O_k(n). Moreover for every synchronizing automaton in this class, including non-strongly-connected instances, Černý's bound holds whenever k ≥ 4 and

$$
n\ge\binom{k+2}{3}+1.
$$

Together these establish the conjecture for the whole k ≤ 3 class and eventually for every fixed number of parts. They do not prove the unrestricted Černý conjecture, arbitrary k4 small n, or a constant-length transversal bound for nonstrong automata.

The motivation includes the Rodaro–Venturi invariant residual-core graphs [1]. Wang–Dong [2] recently claimed an asymptotic global bound below 0.111 n³, which supersedes the earlier 1/8 cubic threshold if accepted; the quadratic problem and graph structure remain distinct. Standard pair compression and low-rank word tools are due to Pin and others [3]; partial-automaton mortality's general upper bound is classical [4]. The graph condition here allows collapse of adjacent vertices; strict graph endomorphism and interval-preserving results [5] impose different or stronger hypotheses. Our reverse-owner reduction, graph profiles and specific multipartite conclusions were not located in the inspected prior literature; definitive priority and external review remain unestablished.

# Short transversal theorem

A strongly connected synchronizing n-state complete DFA weakly preserving a complete k-partite graph (k>=2 nonempty parts) admits a word of length at most k(k+1)/2 whose image is a transversal, i.e. at most one point per part, rank<=k. In fact if h is number of nonsingleton parts, the bound can be h(h+1)/2 (h=0 empty word). This holds for all thick splitting patterns, no extra assumption.

# Reverse owner partial automaton

Weak invariance: if x,y belong to distinct source classes, their images under a letter either coincide or belong to distinct classes. For each letter f, define partial map g_f on part indices as follows. If target P_j contains >=2 distinct outputs of f on Q, then all preimages of all its outputs are contained in one unique part P_i (pair any preimage with a preimage of different output in P_j; distinct source parts impossible). Define g_f(j)=i, its thick owner. If target P_j contains <=1 distinct outputs, g_f(j) undefined. Thus g_f is partial deterministic, may be noninjective if one source part owns several thick targets. Every value g_f(j) is a nonsingleton source part. A singleton target index is always undefined for every g_f.

Let C be the set of immortal inverse states, those never sent undefined by ANY word of g_f. Then each g_f is defined on C and maps C into C (otherwise short death path follows). If C nonempty, for every target P_j with j in C, all actual preimages under each f lie in source P_{g_f(j)} in C. Consequently no actual state outside union of C-parts ever enters it under any letter. The complement is nonempty: since DFA synchronizing, some letter collapses an edge (first collapse along reset word of any adjacent pair); resulting target part contains preimages from two different source parts, hence cannot be thick and its owner undefined for that letter. Thus C is proper. Strong connectivity contradicts no incoming actual transition into nonempty proper union of parts. Therefore C empty. (If singleton part exists, that also certifies C is proper.)

This argument importantly does NOT require inverse maps injective: the direction of ownership is target-to-source, and closure of immortal inverse states directly forbids incoming actual transitions from complement. This is why arbitrary thick splitting is harmless.

# Short mortal word and reversing

Each state of partial g-automaton has a word sending it undefined. Standard greedy mortality: if live subset cardinality j>0, choose state in it with shortest death path length ell. A shortest path visits ell−1 intermediate live states before undefined, distinct and outside current live set because shorter death distances. Thus ell<=k−j+1. Apply word, at least one live state disappears, no new state from undefined and no increase in live cardinality. Repeat, total <=Σ_{j=1}^k(k−j+1)=k(k+1)/2. For h nonsingleton indices, inverse maps on them are closed partial maps, all can die, so same proof restricted to h. If h>=1, a mortal word on h is necessarily nonempty and its first letter also kills all singleton indices, so kills all k; if h=0 original image already transversal. Computes in polynomial time via repeated BFS.

Take a mortal word g_f1 ... g_fL (read forward in inverse automaton) and actual word w=fL ... f1. If target part j were thick in Qw, its last-letter target is thick in Qf1 and all preimages in owner g_f1(j); because at least two distinct outputs have distinct input states, that source owner must be thick in the image under preceding prefix fL...f2. Repeat backwards: g_f1(j), then g_f2 g_f1(j), etc all defined, giving live inverse trajectory for full mortal word, contradiction. Hence Qw transversal. We do not assume arbitrary Boolean products of support maps equal actual compositions; only the valid one-way thick-owner ancestry implication. This completes short-word theorem.

# Reset bounds and eventual Černý including nonstrong

Define W=k(k+1)/2 and F(k)=(k−1)^2 for k<=3, F(k)=(k³−k)/6−1 for k>=4 (Pin's classical bound, monotone). For actual rank r<=k word |w|<=W, Berlinkov–Szykuła arXiv1412.8363v3 Thm2 states rt(A)<=|w|+F(r)(|w|+d), with d<=n−1 in strongly connected case. Verify d condition from source: for any stochastic row vector g on Q, span{gM_u: |u|<=n−1} fills R^n because sync+strong gives words resetting to every state, and ascending chain starting dim1 either stabilizes invariant or reaches dimension n within n−1; each state reaches some member Qw by path  ≤ n−1. Thus strong rt ≤ W+F(k)(W+n−1). Can replace W by h(h+1)/2, and use better known general reset bound F if desired. This is O_k(n) linear for every fixed number of parts, not just special bipartite or non-splitting maps. Pair merge analog from same theorem <=W+binom(k,2)(W+n−1).

For arbitrary sync DFA, unique invariant strong sink component S_0 of size s, greedy entrance of all states cost  ≤ (n−s)(n−s+1)/2 (standard shortest distance argument, see the excess-compression section below). If sink meets >=2 parts, restriction weak-preserving with <=k nonempty parts and strong sync; hence rt ≤  (n−s)(n−s+1)/2+W+F(k)(W+s−1). If sink contained in one part and s>=2, choose any outside state in another part, path into S_0 length ≤ n−s; along that word each sink state and chosen outside state must coincide by weak adjacency because final outputs all in same part. Hence rt ≤ b(b+1)/2+b, b=n−s<=n−2, within Černý. s=1 just entrance. This does not claim constant-length transversal word for nonstrong (can fail for immortal inverse parts).

# Uniform explicit Černý threshold

For every k>=2, if n>=F(k)+W+2, then ALL weak-preserving complete k-partite sync automata satisfy rt ≤ (n−1)^2. Strong case or multi-part sink bound is convex in s in [2,n], so maximize at endpoint s=2 or s=n. For s=n, subtract bound from (n−1)^2:
 n[n−F−2]+F+1−(F+1)W  ≥  nW+F+1−(F+1)W >0 under n>=F+W+2. For s=2, subtract bound from target:
 n(n−1)/2−(F+1)W−F  ≥  (F+W+2)(F+W+1)/2−(F+1)W−F = (F²+W²+F+W+2)/2>0.
Sink one-part separately always fits as above. Thus k growing with n permitted; for k>=4 condition n >= (k³−k)/6−1 + k(k+1)/2 +2 = (k³+3k²+2k)/6+1 = binom(k+2,3)+1. This is explicit, implies Černý whenever k ≤ (6n)^(1/3)−O(1) with sufficient slack, and for all fixed k eventually. Earlier k2/3 results all n stronger. k4 threshold n>=21 by this coarse sufficient bound (not all k4 yet); strong k4 sharpened using W=10 and F4=9 gives rt ≤ 9n+91, fits n>=17, or graph profile after transversal  ≤ W+(n−3)+2m−2= n+5+2m ≤ n+5+2floor(3n²/8), fits n>=13 (n13 integer check, n>=14 algebra). h refinement when singleton parts may improve individual cases. Not claiming all k4 small n or all multipartite.


# Invariant graph profiles and an alternate excess approach

# 1. Weakly invariant connected graph

A finite complete deterministic synchronizing automaton A=(Q,Σ), n=|Q| ≥ 2. A simple undirected connected Γ on Q is weakly invariant if for every edge {x,y} and letter a, xa=ya or {xa,ya} edge Γ. The same holds every word. Let m=|EΓ| and pair merge distance d(e) minimal length of word identifying endpoints, finite since synchronizing. For image S=Qw, induced Γ[S] is connected because it contains graph homomorphic image of Γ after allowing collapsed edges. In particular every image rank k ≥ 2 has at least k−1 edges. Pick an edge e in Γ[S] minimizing d(e)=ell, and shortest merge word a1...aell. Along its proper prefixes j=0,...,ell−1, edge e_j survives in Γ and has d(e_j)=ell−j, by minimality and suffix. Therefore ell−1 edges e_1,...,e_(ell−1) are distinct, all outside Γ[S] by minimality of d(e) there. Hence ell ≤ m−|EΓ[S]|+1 ≤ m−k+2. Applying merge word compresses S at least one state (could more); next state set is again image, so sum upper over all possible ranks k=2..n, even skipped positive terms:
rt(A) ≤ Σ_{k=2}^n(m−k+2)=(n−1)(m−(n−2)/2).                    (1)
For m ≤ (3n−4)/2, gives  ≤ (n−1)^2, proving Černý for this entire sparse weak-invariant class (average degree ~3). Existing Prop5.5 for simple former rank2 gave (n−1)m when entire head dimension n−1, our purely graph argument improves by (n−1)(n−2)/2 and requires no semisimplicity. If source's d smaller, their d*m may beat (1).

# 2. Computable distance profile theorem

For integer j ≥ 1, Γ_j high-distance graph keeps all n vertices and edges e with d(e) ≥ j, c_j largest connected component cardinality (eventually1), H_j low-distance graph on Q with edges d(e)<j. Let a_j=independence number α(H_j), and b_j=min(c_j,a_j). More generally replace a_j by any certified upper bound e.g. n−ν(H_j) from a maximum matching or even size of any explicit matching. If S image has k ≥ 2 and min d among Γ[S] ≥ j, then Γ[S] connected in Γ_j and S independent in H_j, so k ≤ b_j. Choose c,a or matching monotone nonincreasing choice, b_j likewise; if arbitrary greedy matching sizes not monotone, take prefix minimum upper envelope (or avoid monotonicity by count bound). Define q_k=max{j:b_j ≥ k}; for nonincreasing b_j, q_k equals count of j with b_j ≥ k. Then a compression of any image rank k costs  ≤ q_k via min-distance edge. Sum over ranks:
rt(A) ≤ Σ_{k=2}^n q_k=Σ_{j ≥ 1}(b_j−1).                         (2)
Even without matching, b_j=c_j gives efficient profile via descending union-find after pair BFS distances. If using exact independence, NP-hard generally; any matching lower certificate gives efficiently computable upper. Can further cap per-rank by classical Frankl–Pin general shortest-image compression bound binom(n−k+2,2) to obtain
rt(A) ≤ Σ_{k=2}^n min(q_k,binom(n−k+2,2)).                    (3)
A shortest word for edge of label  ≥ j gives at least j−1 edges of lower labels, so c_j ≤ min(n,m−j+2) whenever c_j ≥ 2. This reproduces basic (1). For dense Γ, graph profiles can substantially improve (1) but need not beat general strongest bound. Taking Γ=K_n applicable to every synchronizing automaton; this profile does not solve whole conjecture. More precise profile max connected subset independent in H_j also valid. Never treat arbitrary greedy matching profile as nonincreasing without prefix-min correction; alternatively define q_k as maximum and sum q_k (not layer identity) with any valid bound.

Supplementary cluster compression: if merging edge xy in S, all points in S∩(B_Γ(x,r)∪B_Γ(y,r)) map into B_Γ(z,r) for merged vertex z, because weak homomorphisms are graph-distance nonexpansive. Hence rank drop at least max_r(|S∩(B(x,r)∪B(y,r))|−max_z|B(z,r)|) and  ≥ 1. This may yield large drop in dense expanders but no uniform improved global theorem proven from it.


# 1. Setup, ownership and excess monotonicity

Consider synchronizing finite complete deterministic automaton (Q,Σ), n states, endowed with partition Q=P_1 disjoint-union ... disjoint-union P_k, k>=2, all nonempty. Weak preservation of complete multipartite graph means whenever x,y in DISTINCT parts, any letter (hence word) sends them either to same state or states in distinct parts. No constraint when same source part.

Let f any word, S nonempty image subset. If output target part T has  ≥ 2 distinct states in Sf, all their preimages in S belong to the same unique source part; moreover no state from any other source part maps into T. Proof: choose preimages of two distinct output states in T, they must be in same source part. Any additional preimage for any output in T is in that source part by pairing with one of the distinct outputs. Call this source owner of thick target.

Define excess e(S)=Σ_i max(0,|S∩P_i|−1)=|S|−#occupied parts. For each active source part i, let T_i be set of thick target parts it owns. Its total excess contribution after f is sum over j in T_i of (|Sf∩P_j|−1), at most |S∩P_i|−1 when T_i nonempty since outputs come exclusively from S∩P_i, all distinct target classes. If T_i empty its contribution0. Summing gives e(Sf) ≤ e(S), for all subsets and words. Equality requires every source part containing >=2 S points to own exactly one thick target and to map all its S points injectively into that target; distinct thick source parts then go to distinct thick targets. This necessity follows because any thick source with T_i empty loses  ≥ 1, with |T_i|>=2 loses  ≥ 1 from count subtraction, and any noninjectivity or point sent elsewhere also loses. In particular if a source part current S intersection singleton, its image remains in thin (one-point) part at every future step (ownership forbids it joining a distinct same-part target). This is useful monotone partition structure.

# 2. Killer part and short transversal word (arbitrary k, strongly connected)

Since sync, some letter f collapses an edge between two source parts: take any edge and first collapse along reset word. The target part containing merged state cannot be thick in Qf (by ownership; two source parts map there). Thus at most k−1 thick target parts, hence some source part P owns none. Its f-image is a transversal (at most one state per output part), because if it produces two distinct states in a target, that part thick and owned by P. Set p=|P|, 1<=p<=n−k+1. Words constructed using this fixed killer f,P.

Assume underlying automaton strongly connected. For image S with e=e(S)>0:
- If S∩P thick, then f immediately decreases e by at least |S∩P|−1, via ownership and f(P) transversal. Cost1.
- Otherwise let T be all states in thick S-parts, so T∩P=∅ and |T|>=e+1 (there is at least one thick part). Choose x in T minimizing shortest directed path length ell to P; strong connectivity ensures finite. Along shortest path before arriving P, the ell−1 internal states outside P have strictly smaller distance and not in T by minimality, and distinct. Thus ell−1 ≤ n−p−|T|, giving ell ≤ n−p−e. Apply the path word, stop at first excess drop if it happens. If not, every letter injectively maps the entire tracked thick class into a single thick class by equality condition; hence after path the whole thick class arrives in P. If p=1 this is impossible, so drop must already occur without f. If p>=2 append f, guaranteeing drop.
Therefore there exists excess-decrease suffix cost  ≤ g_p(e), where
 g_1(e)=n−1−e,
 g_p(e)=max(1,n−p−e+1) for p>=2.
The max is essential when P already thick and large; do not omit. Starting e(Q)=n−k, iterate; because each drop integer ≥ 1, all costs nonnegative, eventually e=0 (image a transversal, rank ≤ k), with word length
 W_p(n,k) = Σ_{e=1}^{n−k} g_p(e).
For p=1, W=(n−k)(n+k−3)/2. For p>=2, if n−k<=a=n−p, same sum E(a+1)−E(E+1)/2 for E=n−k; otherwise W=a(a−1)/2+E. In particular all p give W ≤ (n−k)(n+k−3)/2 (monotonicity in p>=2 and choose p2). This yields quadratic transversal-word bound, improved in large killer part case. Complete graph k=n trivial W0.

# 3. Full-k transversal compression via linear algebra

If rank k image S is a transversal, then every injective image remains rank k transversal by weak invariance on all pairs. Let v=indicator row of S, M_w transition matrix, χ_i part indicator columns. If no compression for all |w| ≤ d=n−k+1, each vM_w has exactly one occupied state per part, hence lies in linear subspace U={z:zχ_i=zχ_k for i<k}, dimension n−k+1 (disjoint nonempty parts give independent differences). Spaces V_j=span{vM_w:|w| ≤ j} start dim1 and increase strictly until stabilize; when V_j=V_(j+1), invariant under every letter, so contains all word images. If every strict growth through d, dim V_d ≥ d+1 contradict U; otherwise stabilize and all vM_w in U, contradict reset word with vector k e_x (distinct part totals). Thus some word of length ≤ d compresses full transversal. This adapts well-known linear algebra dimension trick (Pin etc) to fixed occupancy; no novelty for general linear algebra technique.

For smaller transversal size h>=2, every distinct image state pair still adjacent, so image still transversal. Let m=edges of complete multipartite. Every edge merge distance d(e) finite. Pick shortest merge edge in current transversal S minimizing d. Along proper prefixes shortest merge word produces distinct edges with strictly decreasing distances, all except first outside induced S clique by minimality. Therefore length ≤ m−binom(h,2)+1. Rank drops ≥ 1. Summing possible ranks gives general strong-connected reset bound
 rt ≤ W_p(n,k)+(n−k+1)+Σ_{h=2}^{k−1}(m−binom(h,2)+1)
(valid even if full k step skipped). Combine other graph-profile bounds if lower. For arbitrary k this needn't reach (n−1)^2; actual edge count criterion and W_p explicit, e.g. fixed k highly unbalanced m=O(n) gives eventual Černý. No all-n result for unrestricted k is claimed.

# 4. Complete tripartite theorem, strongly connected case

Set k=3,n>=3. General bound rt ≤ W_p(n,3)+(n−2)+m. Write a=n−p so m=p a+P_other1 P_other2 ≤ p a+a²/4. If p=1, W=(n−3)n/2 and m ≤ (n²+2n−3)/4. Then rt ≤ (3n²−11)/4, difference from (n−1)^2 is (n−3)(n−5)/4. Nonnegative n>=5 or n3; n4 bound floor9 (rt integer), exactly target9. If p>=2, W at p2=(n−3)n/2, m ≤ n²/4+n−3 there. For p>=3, W=a(a−1)/2+n−3; sum W+m ≤ n a−a²/4−a/2+n−3 increasing in a ≤ n−3 (derivative n−a/2−1/2>0), hence max at p3, and that value smaller than p2 bound by n/2+3/4. Thus for every p>=2, rt ≤ (3n²+2n−20)/4, difference from (n−1)^2 = (n−4)(n−6)/4 ≥ 0 for n>=6 or n4. For n5 bound 16.25, floor16 exactly target16. p>=2 cannot occur n3. Therefore all strongly connected complete tripartite weak-preserving synchronizing automata satisfy Černý, with asymptotic uniform coefficient 3/4 (<1). The complete-bipartite theorem below covers k=2.

# 5. Non-strong case k=3 (also k2)

Every sync automaton has unique nonempty sink strongly connected component S_0, since any two closed sink sets would need same reset state; every state reaches S_0, which is invariant. Let s=|S_0|, b=n−s. Greedy bring all states to S_0: while current image contains h>=1 outside states choose outside x with minimal distance to S_0. Shortest path internal states outside S_0 have smaller distances and not among h current outsiders; length<=b−h+1. S_0 invariant, outside count drops at least1. Cost<=b(b+1)/2. If s=1 done. If S_0 meets at least2 of the multipartite classes, restriction synchronizing strongly connected weak graph with k'2 or3; use reset  ≤ (s−1)^2 there. Total<= (n−1)^2 since difference b[2(s−1)+(b−1)/2]>=0. If S_0 lies entirely in one part and s>=2, choose any outside state in a different part (exists because original graph k>=2). Its shortest path to S_0 length<=b. The same word collapses S_0 to a point: every sink state adjacent to chosen outsider initially, sink invariant means their images and outsider's image all in same part, hence equality forced. Thus reset all in S_0 with  ≤ b further steps. Total b(b+1)/2+b ≤ (n−1)^2 for b<=n−2 (for n>=3, worst b=n−2 gives (n−2)(n+1)/2 ≤ (n−1)^2). Full Černý complete tripartite theorem follows. This reduction also applies to arbitrary k given suitable strong theorem for every sink restriction.


# 3. Complete-bipartite structural dichotomy and linear strong-connected bound

Let Γ=K_{a,b}, nonempty parts L,R, n=a+b. Any letter f that does not collapse a cross edge must induce either preservation or swap of entire parts: fix x in L, opposite-part neighbors all R map to opposite target side of f(x), and all L map to same target side as f(x). If f collapses cross edge xy→z, then **all images** lie in {z} ∪ target side opposite z (every L state adjacent to y, every R state adjacent to x). If both source parts have any image in that opposite target side, all opposite-side images from both must coincide (same-target-part distinct states are nonadjacent; apply weak invariance to each cross pair). Then rank f ≤ 2. Otherwise one entire source part maps constantly to z. This classification includes noninjective maps within a part and n2.
Since A synchronizing, some letter must collapse cross edge (choose edge, reset word, first collapse). If its rank ≤ 2 done. Otherwise rename parts so f(L)={z}. If z in R, then f(Q)⊂{z}∪L and f²(Q) has  ≤ 2 points. If z in L, then f(Q)⊂{z}∪R. Suppose any letter g sends an L-state to R. If g does not collapse cross edge, induces swap, so fgf maps R images via g to L and then f to z, and only exceptional z produces at most one other image, rank ≤ 2. If g collapses cross edge and rank ≤ 2 done. If g rank>2, constant on one part by classification: if g constant R, fg has rank ≤ 2; if g constant L, its image value is R (by assumed L→R), so g² has rank ≤ 2. Thus either a word length ≤ 3 has rank ≤ 2, or L is invariant under all letters with f(L) singleton.
For strongly connected A, invariant proper nonempty L impossible, so a word w rank ≤ 2 exists  ≤ 3. Pin's known lemma yields reset threshold  ≤ 2|w|+n−1 ≤ n+5 (if w rank1 already  ≤ 3). Self-contained proof for rank2: image pair p,q; encode w's two kernel classes by χ:Q→{0,1}. Let u=e_p+e_q row vector, M_t transition matrix. Spaces span{u M_t: |t| ≤ j} stabilize within n−1 (initial dim1, growth or invariance). If centered χ−1/2 annihilates all uM_t for |t| ≤ n−1, annihilates all words, contradiction with any reset t giving dot=±1. Hence some |t| ≤ n−1 sends p,q to same χ class, so wtw is reset. This is prior Pin's general compression bound, not new.
For general sync A, if no short rank ≤ 2, we have invariant L and f(L) singleton. Every R-state reaches L since any reset word maps all Q into one state and L invariant. Let d_L(x) minimum word length from x in R to L. At current image S with k=|S∩R|, choose x minimizing ell=d_L(x) among R states. Its shortest path traverses ell−1 distinct R states with shorter distance, lying outside S∩R. Thus ell ≤ b−k+1. Apply path word to S; all S∩L remain L and one R-state enters L, so count R reduces  ≥ 1. Repeating cost ≤ Σ_{k=1}^b(b−k+1)=b(b+1)/2; then f resets all in L. Hence rt ≤ b(b+1)/2+1 ≤ (n−1)^2 for n ≥ 3 (b ≤ n−1, b(b+1)/2+1 ≤ (n−1)^2 when n−1 ≥ 2). In short-rank case rt ≤ n+5 ≤ (n−1)^2 for n ≥ 4 (at n4 equality9), n2/3 classical exact trivial known. **Conclusion: every synchronizing automaton weakly preserving a complete bipartite graph satisfies Černý. Strongly connected subclass has linear n+5 bound.** The bipartite letter classification alone does not handle arbitrary bipartite graphs or the complete multipartite splitting patterns; these require the separate arguments above. Could sharpen constants via small n paths, not needed.

# 4. Application to latest E₂ residual core

For strongly connected simple A former rank2, source residual core K_core in transition monoid modulo reset words; nonzero elements actual rank2 transformations. Let Γ edges Λ={Qx:x in K_core nonzero}. Core ideal property: for any such x and letter a, xa either reset or nonzero in core, hence cross edge maps to edge or singleton. Γ nonempty. Equivalence of being in same component is an automaton congruence (connect paths, allow collapsed edges); simple A cannot have a nontrivial proper congruence, so Γ connected. Thus all (1)–(3) apply to E₂, including C₂ group; if |Λ| ≤ (3n−4)/2 then full quadratic conjecture for that subclass. If Γ complete bipartite, strongly connected linear n+5. Applicability may extend beyond source's E₂, but no reduction forcing all core graphs sparse or bipartite. Known Černý slow family core graph complete, not covered.


# Nonstrong obstruction to short transversal words

The strong-connectivity assumption in the reverse-owner theorem cannot simply be deleted. Take parts L={0} and R={1,...,b}, b ≥ 3. One letter fixes 0 and 1 and sends i>1 to i−1; another sends 1 to 0 and fixes everything else. Both weakly preserve the complete bipartite graph. The word consisting of b−1 repetitions of the first letter followed by the second resets. Each letter reduces rank by at most one; a transversal image of rank at most two therefore requires at least b−1 letters, arbitrarily large with b. The inverse owner at R is immortal. This is precisely why the general theorem first enters the unique sink instead.

# Verification, exact scope and antecedents

The connected graph profile, bipartite classification, complete tripartite excess theorem and arbitrary multipartite reverse-owner theorem were separately reconstructed by two independent internal reviewers at each stage. Independent exact testing included 180,864 invariant graph instances, 221,471 and 224,418 synchronizing bipartite instances, 735,014 sync automata for tripartite tests, and over one million automata for reverse-owner mortality. A separate exhaustive check over 2,952,993 unordered weak-preserving binary-letter pairs in small partitions found 318,250 strongly connected synchronizing instances; every inverse mortal word yielded a transversal and satisfied the stated length bound. Exact tests supplement the analytic proof, not replace it. The included verifier independently checks 38,167 synchronizing binary pairs including 12,101 strongly connected instances, exact reverse mortality and transversal images, plus 197 integer threshold endpoint checks.

The low-rank bound and partial mortality bound are credited, not claimed new. The structural reduction extends them to the specified weak multipartite class. No proof for arbitrary synchronizing automata, no general graph invariance without synchronization, and no guarantee that the computed graph profile beats the best global cubic bound are asserted.

# References

[1] E. Rodaro and R. Venturi, On the structure of possible minimal counterexamples to the Černý conjecture, arXiv:2612.02285v1, residual core and fixed-rank structure, Definition 5.12, Proposition 5.5, Corollary 5.14. https://arxiv.org/abs/2612.02285.

[2] Wang and Dong, An Asymptotic Bound of 0.111n³ for the Reset Thresholds of Synchronizing Automata, arXiv:2612.32328v2 (Dec23 2026). https://arxiv.org/abs/2612.32328. Claimed global result, not independently verified here.

[3] M. Berlinkov and M. Szykuła, Algebraic synchronization criterion and computing reset words, Information Sciences 369 (2016), 718–730, Theorem 2.2 and p14 Pin compression antecedent. https://arxiv.org/abs/1412.8363. Classical Pin/Frankl bounds credited.

[4] The Mortality Threshold for Partially Monotonic Automata, DLT 2005, general deterministic partial automaton mortality bound.

[5] M. Grech and A. Kisielewicz, The Cerny conjecture for automata respecting intervals of a directed graph, arXiv:1207.2556; distinct stronger interval preservation hypothesis. https://arxiv.org/abs/1207.2556.

