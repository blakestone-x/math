# Sharp quenched node-fault connectivity windows on semidense regular networks

Author-side candidate mathematical result, frozen for independent cold audit. No external priority or peer-review claim.

## Exact source target and priority limitations

S. Takabe, T. Nakano and T. Wadayama, “Fault Tolerance of Random Graphs with respect to Connectivity: Mean-field Approximation for Semi-dense Random Graphs,” Phys. Rev. E 99 (2019), 050304(R), DOI 10.1103/PhysRevE.99.050304; arXiv:1712.07807v2, https://arxiv.org/pdf/1712.07807. The source's p.2 defines independently removed nodes, a survival graph induced on remaining nodes, and the probability that this graph is disconnected. The regular random graph subsection (ii), p.3, takes degree a log n with a>0 and predicts deletion threshold exp(-1/a). The discussion p.4 explicitly leaves rigorous predictions for ensembles other than Erdős–Rényi open. This note gives the regular-graph prediction rigorously, even conditional on typical original graphs, with a full critical-window law for every fixed vertex and edge connectivity order. It does not establish the scale-free ensemble prediction or justify the general cavity approximation.

Priority caution of substance: Giorgis Petridis, March 24, 2014 McGill DMO seminar, “Connectivity of random subgraphs of random regular graphs” https://www.cs.mcgill.ca/~dmo/winter2014/giorgis.html, describes exactly this general connectivity question as ongoing joint work with Guillem Perarnau (switching methods on a fixed subset of the vertices). Petridis's more recent CV https://www.math.uga.edu/sites/default/files/CVs/LongCVGPetridis_0.pdf lists a Perarnau–Petridis–Schick work on connectivity and small subgraphs as in preparation (2016). The seminar abstract gives no parameter range, theorem, critical-window result or proof. We found no accessible complete version in our conventional title/author searches; it would be inappropriate to assert first proof of the regular threshold. The deterministic quenched expansion criterion and all-fixed-order Poisson law below are exact independently checkable mathematical content, with priority provisional.

Other explicit primary prior:

* C. Greenhill, F. Holt and N. Wormald, “Expansion properties of a random regular graph after random vertex deletions,” European J. Combin. 29 (2008), 1139–1150, arXiv:math/0701863, https://arxiv.org/abs/math/0701863. Fixed degree, deletion n^{-alpha} with alpha bounded away from 0, not the present constant-deletion logarithmically growing degree.
* U. Ben-Shimon and M. Krivelevich, “Vertex Percolation on Expander Graphs,” arXiv:0710.2296, https://arxiv.org/abs/0710.2296. Bounded-degree, vanishing-deletion regime; foundational expander and component-counting context is credited.
* M. Krivelevich, “The phase transition in site percolation on pseudo-random graphs,” arXiv:1404.5731, https://arxiv.org/abs/1404.5731. Concerns sparse retained probability near 1/d and giant emergence, not the constant-retention connectivity window considered here. Also note later “Site percolation on pseudo-random graphs” DOI 10.1002/rsa.21141 (same giant-emergence setting).
* N. Cook, L. Goldstein and T. Johnson, “Size biased couplings and the spectral gap for random regular graphs,” Ann. Probab. 46 (2018), 72–125; arXiv:1510.06013v3, https://arxiv.org/pdf/1510.06013. Their Theorem 1.1 is used explicitly below for the uniform simple random regular graph. It gives absolute nontrivial adjacency eigenvalue bound O(sqrt(d)) with arbitrarily high polynomial probability for degree d=O(n^{2/3}), so covers logarithmic degree. The same needed degree regime follows from their cited Broder–Frieze–Suen–Upfal 1999 result.
* S. Takabe and T. Wadayama, arXiv:1801.02818, “k-connectivity of Random Graphs and Random Geometric Graphs in Node Fault Model,” treats ER, random intersection and geometric ensembles; its abstract does not include random regular graphs.

Internal repository exact source-ID search 1712.07807 returned no result. Conventional exact source/title, authors, regular-site-percolation/logarithmic-degree/Poisson-connectivity and site-specific AIxIV/TrueTuring searches did not reveal a complete exact result; no claim of exhaustive literature search. The Petridis seminar overlap must remain prominently credited.

## 1. Statements

Throughout, n tends to infinity along admissible graph sizes, all graphs are finite undirected simple graphs, and logarithms are natural. Let G_n be d=d_n regular on n vertices. Assume fixed constants 0<a_0<a_1<infinity and K,M<infinity with

\[
a_0\log n\le d\le a_1\log n,\qquad
\|A|_{\mathbf1^\perp}\|_{2\to2}\le K\sqrt d,\qquad
|N(u)\cap N(v)|\le M\quad(u\ne v). \tag{1}
\]

Here A is the adjacency matrix and N denotes the open neighborhood. Retain each vertex independently with probability p=1-\epsilon (the parameter may vary with n) and write H for the induced surviving graph. Assume p and epsilon stay in a fixed compact subset of (0,1). Fix an integer k>=1. A graph is k-connected if it has at least k+1 vertices and deleting any fewer than k vertices leaves it connected; for edge connectivity interpret the standard connected nontrivial-graph convention. Conventions for small graphs are asymptotically irrelevant because |V(H)| is linear in n with probability tending to one.

Define the exact low-degree mean

\[
L_{n,k}=n p\Pr\{\operatorname{Bin}(d,p)\le k-1\}
       =n p\sum_{j=0}^{k-1}{d\choose j}p^j\epsilon^{d-j}.
\tag{2}
\]

**Theorem A (quenched universal window).** Under (1),

\[
\begin{split}
\Pr(\delta(H)\ge k)&=e^{-L_{n,k}}+o(1),\\
\Pr(H\text{ is }k\text{-vertex-connected})&=e^{-L_{n,k}}+o(1),\\
\Pr(H\text{ is }k\text{-edge-connected})&=e^{-L_{n,k}}+o(1).
\end{split}\tag{3}
\]

The probabilities of disagreements between these events tend to zero. The error is uniform over all deterministic hosts obeying the fixed constants in (1), and all p in the prescribed compact interval. In any subsequence with finite L_{n,k}->L, the number of surviving vertices of degree less than k converges to Poisson(L); if L_{n,k}->infinity this count divided by L_{n,k} converges to 1 in probability.

**Theorem B (random regular version, full regular prediction).** Let G_n be uniform on labeled simple d-regular graphs, subject to nd even, d=Theta(log n). For any compactly interior deletion probability sequence, (3) holds both annealed and in probability for the conditional probabilities given G_n. The source's k=1 regular threshold follows: if d/log n->a>0 and epsilon is fixed in (0,1), then

\[
\Pr(H\text{ disconnected})\longrightarrow
\begin{cases}0,&\epsilon<e^{-1/a},\\
1,&\epsilon>e^{-1/a}.
\end{cases}\tag{4}
\]

No universal limiting value at equality is asserted without controlling integer-degree rounding. More precisely, if d/log n->a and

\[
d\log(1/\epsilon_n)-\log n-(k-1)\log d\longrightarrow x\in\mathbb R,
\tag{5}
\]

then put epsilon_*=e^{-1/a}, p_*=1-epsilon_*. The common limiting probabilities in (3) are

\[
\exp\left\{-\frac{p_*^k}{(k-1)!\epsilon_*^{k-1}}e^{-x}\right\}. \tag{6}
\]

Here (5) automatically implies epsilon_n->epsilon_* and compact interiority. When the expression in (5) tends to positive or negative infinity while epsilon_n stays compactly interior, the respective limits are 1 and 0. Formula (6) is an exact critical-window law, not merely a location of the threshold. For k=1 it handles the source's regular deletion prediction including the integer degree issue.

## 2. Low-degree Poisson law from a deterministic bounded-codegree condition

Write r=k-1, let I_v be the indicator that v survives and has at most r surviving neighbors, and X=sum_v I_v. Then E X=L:=L_{n,k}, since every host has the same exact degree d and retention is independent. Put q=P(I_v=1). Uniformly in p in the compact interval and d->infinity,

\[
q=p\sum_{j=0}^{r}{d\choose j}p^j\epsilon^{d-j}
 =(1+O(1/d))\frac{p^{r+1}}{r!\epsilon^r}d^r\epsilon^d. \tag{7}
\]

For r=0 this is exact; otherwise the j=r summand dominates all smaller j by ratios O(d^{-1}). In particular fixed positive constants uniformly bound q/(d^r epsilon^d) above and below.

For any fixed integer b>=1, consider ordered b-tuples of distinct vertices. Call one separated when every pair is at host graph distance greater than 2 (infinite distance allowed). Then the sets of retention variables used by the b indicators, namely the closed neighborhoods, are disjoint. Consequently joint indicator probability is exactly q^b. There are (n)_b-O_b(n^{b-1}(d+1)^2) separated tuples, since any vertex has at most 1+d+d(d-1) vertices at distance <=2 and each nonseparated tuple contains at least one such pair.

For an arbitrary distinct tuple v_1,...,v_b, let W=(union_i N(v_i))\setminus{v_1,...,v_b}. By first-order inclusion-exclusion and bounded codegree,

\[
|W|\ge bd-M{b\choose2}-b,\qquad |W|\le bd.
\tag{8}
\]

On simultaneous I_{v_i}=1, at most br distinct vertices of W survive: each surviving one is a surviving neighbor of at least one root, which may have at most r such neighbors. Disregard the constraints on the root variables themselves. Hence

\[
\Pr(\cap_i\{I_{v_i}=1\})
 \le\sum_{j=0}^{br}{|W|\choose j}p^j\epsilon^{|W|-j}
 \le C_{b,r,M}(d^r\epsilon^d)^b
 \le C'_{b,r,M}q^b. \tag{9}
\]

Constants may depend on the compact interval but not n or the graph. The argument includes adjacent roots and multiple common neighbors; they are not assumed independent. It also covers r=0 (adjacent roots in fact contribute zero).

Combining separated and all other tuples,

\[
\mathbb E(X)_b=L^b(1+O_{b,r,M}(d^2/n)). \tag{10}
\]

In particular when L->infinity, Var(X)/L^2=1/L+O(d^2/n)->0. When L tends to a finite limit, the usual factorial-moment criterion gives Poisson convergence (one may use ordinary moments expressed as finite linear combinations of factorial moments, with moment determinacy by the Poisson exponential generating function); X=0 probability then converges to e^{-L} by the half-integer CDF criterion. L->0 is also immediate from Markov. For L->infinity, X=0 probability tends to zero by Chebyshev. The resulting formula P(X=0)=e^{-L}+o(1) holds for arbitrary sequences, because any subsequence can be extracted along a further subsequence where L converges in [0,infinity]. All estimates are uniform in (1); the same subsequence argument establishes uniformity of the error, by choosing adversarial hosts and retention probabilities if needed. The event X=0 is equivalent to delta(H)>=k on the event |V(H)|>=k+1, of probability 1-o(1).

## 3. A separator cannot create a small nonsingleton component in the critical window

It remains to establish the converse implication in probability from minimum degree at least k to vertex connectivity at least k. In the regime L->infinity, there is nothing to prove: the minimum-degree event already has probability tending to zero. It suffices by subsequences to work with L=O(1). By (7) and d=Theta(log n),

\[
d\log(1/\epsilon)\ge \log n +r\log d-O(1)
                    \ge \log n-O(1). \tag{11}
\]

Let p_min>0 be the assumed common lower bound on p. Chebyshev or Chernoff implies that the number m of survivors satisfies m>=p_min n/2 with probability 1-o(1), uniformly.

Suppose H has minimum degree at least k but fails k-vertex-connectivity. For a set C of at most r surviving vertices, H-C has two or more components. Let S be one smallest component, and T=V(H)\setminus(S\cup C). Then S is connected in G, s=|S|<= (m-|C|)/2, and t=|T| >=(m-|C|)/2 >= p_min n/5 for all sufficiently large n. There is no host edge between S and T, since both sets survive. If S were a singleton, its only surviving neighbors would all be in C, contradicting the minimum degree k. Thus s>=2.

The standard expander mixing inequality follows directly from orthogonal projection onto 1: for disjoint S,T,

\[
|e_G(S,T)-d st/n|\le K\sqrt{d st}. \tag{12}
\]

Indeed subtract the constant parts from their two indicators and bound the remaining bilinear form by the operator norm in (1); centered vector norms are at most sqrt(s),sqrt(t). As e_G(S,T)=0, (12) gives st<= K^2 n^2/d. Therefore s<=D n/d, where D=5K^2/p_min (increase to D>=1 if necessary).

For any set S of size s<=D n/d, let N_all(S)=union_{u in S}N(u) (may include S). Sum of entries of A1_S equals ds; its support is N_all(S). Cauchy–Schwarz and the spectral hypothesis imply

\[
\begin{split}
d^2s^2&\le |N_{\rm all}(S)|\|A1_S\|_2^2,\\
\|A1_S\|_2^2&\le d^2s^2/n+K^2d s
             \le (D+K^2)d s.
\end{split}
\tag{13}
\]

Writing B(S)=N_all(S)\setminus S for the external boundary, (13) gives |B(S)|>=ds/(D+K^2)-s>=c ds for all sufficiently large n, where c=1/(2(D+K^2))>0. Also the bounded-codegree hypothesis gives, for any s,

\[
|B(S)|\ge ds-M{s\choose2}-s. \tag{14}
\]

Use the latter only for bounded s. Both bounds are deterministic and tolerate internal edges.

If S is a component after deletion of C (|C|<=r), then at most r vertices of B(S) survive. For any specified S with external boundary b_S=|B(S)|, we may disregard the requirement that S itself survives and get

\[
\Pr(|B(S)\cap V(H)|\le r)\le
C_r(1+ds)^r\epsilon^{b_S}.
\tag{15}
\]

This is simply the binomial sum, bounded using |B(S)|<=ds and compact interiority. This condition takes a union over all possible separators automatically; there is no additional factor n^r for choices of C.

In any graph of maximum degree d, the number of connected vertex sets of size s is at most n(4d)^{s-1}. One proof chooses a root and an ordered rooted spanning tree; every rooted plane tree shape on s vertices has at most d^{s-1} maps extending that root along edges, and the number of rooted plane tree shapes is Catalan_{s-1}<=4^{s-1}. Every connected set is generated by at least one such map. Repeated vertices or duplicate representations only increase the upper bound.

For each fixed 2<=s<s_0, combine (14) and (15) with this count and (11). The resulting sum over sets tends to zero because it is bounded by a fixed multiple of

\[
n d^{s-1+r}\epsilon^{ds}
 \le C_s\,n^{1-s}d^{s-1+r}\longrightarrow0. \tag{16}
\]

Here compact interiority absorbs epsilon^{-M choose(s,2)-s}. Choose s_0 fixed sufficiently large, say c s_0/2>r+2. For all s_0<=s<=D n/d, use (13), (15), and the bound (1+ds)^r<=C_D n^r. Their sum is at most

\[
C n^{r+1}\sum_{s=s_0}^{\lfloor Dn/d\rfloor}
 (4d)^s\epsilon^{cds}
 \le C n^{r+1}\sum_{s=s_0}^{\infty}n^{-cs/2}=o(1), \tag{17}
\]

since (11) yields epsilon^{cd}<=C n^{-c}, and 4d C=o(n^{c/2}). This proves that no such nonsingleton S exists with high probability. Together with the singleton argument it proves the minimum-degree event and k-vertex-connectivity agree asymptotically. The standard inequalities vertex connectivity <= edge connectivity <= minimum degree imply the same for k-edge-connectivity (complete graph conventions cause no difficulty); equivalently the k-vertex-connected event implies k-edge-connected by Menger's theorem, and the degree obstruction implies absence of k-edge-connectivity. The result is uniform because all constants depend only on the fixed assumptions. This proves Theorem A.

## 4. Uniform simple regular graphs satisfy (1) with high probability

The spectral part follows directly from Cook–Goldstein–Johnson, Theorem 1.1, statement lines 66–80 of the direct PDF. With degree d=Theta(log n), one may choose C_0=1, K_{\rm tail}=1; their constant alpha then gives our K, and the failure probability is at most 1/n for all large n.

Here is a self-contained bounded-codegree argument for the uniform simple model, avoiding conditioning a configuration model on simplicity (whose probability can be very small in this regime). For any fixed edge set F of at most six edges and an unordered edge uv not in F, restrict the sample to simple d-regular graphs containing F. If the restriction is impossible there is no contribution to subsequent estimates. Otherwise partition them by presence or absence of uv into classes A_F,B_F.

For G in A_F choose an oriented edge ab of G such that a,b,u,v are all distinct, ab not in F, and ua,vb are absent. Perform the two-edge switching

\[
G'=G-\{uv,ab\}+\{ua,vb\}. \tag{18}
\]

It preserves degrees, simplicity and F, removes uv, and lands in B_F. There are nd oriented edges. At most 4d have an endpoint in {u,v}, at most 2|F| represent an F edge, at most d^2 have a in N(u), and at most d^2 have b in N(v). These exclusions account for every prohibited choice (possibly overcounting). Therefore each G in A_F provides at least nd-4d-2|F|-2d^2>=nd/2 switchings for all sufficiently large n. For G' in B_F, a reverse choice must pick a in N_{G'}(u) and b in N_{G'}(v), and determines G uniquely; hence at most d^2 reverse switchings. Double-counting the oriented switch relation gives

\[
|A_F|\,nd/2\le |B_F|\,d^2,\qquad
\Pr(uv\in G\mid F\subset G)\le 2d/n. \tag{19}
\]

If A_F is empty the bound is trivial; if B_F is empty but A_F nonempty, the valid switching shows a contradiction. This checks conditional supports carefully.

If codegree of distinct u,v exceeds two, the graph contains a K_{2,3} with five distinct vertices. Reveal its six edge presences in order and repeatedly apply (19) (if any conditioning is impossible the joint probability is zero). Union bound over fewer than n^5 ordered choices gives

\[
\Pr(\max_{u\ne v}|N(u)\cap N(v)|\ge3)
\le n^5(2d/n)^6=64d^6/n=o(1). \tag{20}
\]

Thus random host satisfies (1) with M=2 and fixed spectral K with high probability. Theorem A is uniform conditional on such hosts. This proves both annealed and in-probability quenched conclusions of Theorem B. Equation (7) gives (4)-(6), since under (5) the leading factor n d^r epsilon^d is e^{-x+o(1)}.

## 5. Checks, boundaries and implications

* The source uses node breakdown probability epsilon, not edge deletion or retention. Consequently its threshold is exp(-1/a), not one minus that value. The proof exactly matches independently removed vertices.
* If d=a log n+O(1), epsilon exactly exp(-1/a), integer-degree rounding matters in n epsilon^d. Formula (2) preserves it. For source k=1, the survival probability in the centered critical window converges to exp[-(1-epsilon_*) e^{-x}].
* For fixed k>1, the transition occurs at a logarithmic-in-log degree correction in the failure exponent. Formula (6) gives the common vertex/edge connectivity limit, not simply isolated vertex elimination.
* The deterministic host hypothesis requires bounded pair codegree and absolute spectral norm O(sqrt(d)), each used in separate logical steps. It is not a result for all regular graphs. For instance, disjoint host cliques have high codegree and no mixing and would be counterexamples.
* The quenched result is stronger than the originally predicted annealed threshold, but the cited prior 2014 seminar may anticipate connectivity conclusions for the random host. No claim that either k=1 or k>1 results are first globally.
* No claim for k growing with n or for small retention near 1/d. Every probability assertion is asymptotic, not an exact finite graph reliability expression.
* No practical hardware reliability conclusion follows without validating the random regular model and independent failure assumptions.

The mathematical proof is entirely explicit except for the credited spectral theorem and standard Poisson moment criterion/graph connectivity inequalities. Independent cold audit requested, especially of small separators and the relative low-degree factorial moments.
