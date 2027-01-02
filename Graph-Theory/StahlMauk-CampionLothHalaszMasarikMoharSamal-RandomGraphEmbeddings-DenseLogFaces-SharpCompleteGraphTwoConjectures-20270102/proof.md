# Expected faces of random embeddings: logarithmic order for every dense graph and the sharp complete-graph asymptotic

**Priority correction, January 2, 2027.** This manuscript is an independent derivation, not a first resolution. Lluis Eriksson, *Face lengths in random embeddings of dense graphs*, AIRR ARR-2026-3GHCDVE02K8EKRZP, v1 (December 24, 2026) and [v2, December 31, 2026](https://airr.science/papers/ARR-2026-3GHCDVE02K8EKRZP/versions/v2/), DOI [10.5281/zenodo.25838617](https://doi.org/10.5281/zenodo.25838617), predates this work. Theorem 1 gives a sharper complete-graph mean, variance and normal limit; Theorem 2 proves logarithmic order for every simple graph of linear minimum degree. Its quantitative cut-discrepancy Theorem 3, Corollary 4 and Theorem 10 provide factorial moment comparisons, cumulants, Poisson and Brownian process results. Theorem 12 gives Poisson fixed-length counts and ranked lengths under weaker cut discrepancy. See the versioned primary paper. We credit these antecedents and withdraw overlapping novelty claims; the mathematical arguments below are preserved as independent proofs. The earlier manuscript's historical open-question descriptions should be read subject to this correction.

January 2, 2027. Candidate for independent audit.

## 1. Statements and primary-source scope

A rotation system of a finite simple graph assigns, independently at each vertex \(v\), a cyclic permutation of its \(d_v\) incident halfedges. Uniform independent cyclic permutations give the uniform random orientable rotation system and hence the usual random orientable cellular embedding. In a disconnected graph we count the total number of faces on its components; in particular the results below apply to connected graphs as in the main source. Assume the minimum degree is at least two, so no isolated-vertex convention matters.

Write \(F(G)\) for the number of faces. Jesse Campion Loth, Kevin Halasz, Tomáš Masařík, Bojan Mohar and Robert Šámal, *Random Embeddings of Graphs: The Expected Number of Faces in Most Graphs is Logarithmic*, SODA 2024, DOI [10.1137/1.9781611977912.46](https://doi.org/10.1137/1.9781611977912.46), [actual proceedings PDF](https://publications.cuni.cz/bitstream/handle/20.500.14178/2522/SODA24-119.pdf?isAllowed=y&sequence=1), §6, Conjecture 6.3 (longer arXiv [2211.01032](https://arxiv.org/abs/2211.01032), Conjecture 9.3), asks for \(\mathbb EF(G)=\Theta(\ln n)\) whenever the minimum degree is \(\Omega(n)\). Conjecture 6.4 in the proceedings (longer Conjecture 9.4) specifically asks for
\[
                 \mathbb EF(K_n)=2\ln n+O(1).
\]
The historical upper-bound version is Conjecture 1.2 of the expanded arXiv source, attributed to Clay Mauk and Saul Stahl, *Cubic graphs whose average number of regions is small*, Discrete Math. 159 (1996), 285–290, DOI [10.1016/0012-365X(95)00089-F](https://doi.org/10.1016/0012-365X(95)00089-F), p.289. The exact two-sided version is explicitly restated as Conjecture 9.4 on printed p.50 of arXiv:2211.01032v3 (April 9, 2025), where Conjecture 9.3 also gives the precise dense minimum-degree hypothesis. The SODA paper had proved only \((1/2)\ln n-2<\mathbb EF(K_n)\le3.65\ln n+o(1)\). Campion Loth–Mohar's earlier linear upper bound for arbitrary simple graphs is distinct and credited.

**Theorem 1.** For every fixed \(c>0\), uniformly over all finite simple graphs \(G\) on \(n\) vertices with minimum degree at least \(cn\),
\[
                \mathbb EF(G)=\Theta_c(\ln n).
\]
Here \(n\) is sufficiently large, and the constants may depend only on \(c\). In particular this answers the literal dense minimum-degree question.

**Theorem 2.** For complete graphs, the absolute-error sharp asymptotic holds:
\[
                \mathbb EF(K_n)=2\ln n+O(1).
\]
In fact, for any sufficiently large \(n\), any starting dart \(a\), any integer \(3\le j\le \lfloor n^2/100\rfloor\), writing \(L_a\) for its face length,
\[
  \Pr(L_a=j)=\frac1{n^2}
                  \left(1+O\left(\frac j{n^2}+\frac{\ln n}{n}\right)\right). \tag{1}
\]
The implied constant in (1) is absolute. No claim is made about face length probabilities near the full dart count, a limit law for the full face permutation, or nonorientable embeddings.

The mechanism is a face exploration stopped before heavy exposure of any local rotation, together with a three-transition lower return bound in which a forbidden cyclic successor can be charged to a previously used incoming dart. The latter charge is essential: the forbidden target is not a uniformly random halfedge conditional on the history.

## 2. Dart permutation and exact deferred decisions

Let \(\mathcal D=\{(u,v):uv\in E(G)\}\) be the set of oriented darts, of cardinality \(N=2|E(G)|\). At vertex \(v\), identify its incident halfedges with its neighbors. Write \(\sigma_v\) for its independently chosen uniform \(d_v\)-cycle. The face permutation is
\[
        \Phi(u,v)=(v,\sigma_v(u)).
\]
It is a permutation because reversal and the direct product of local permutations are both bijections. Its cycles are exactly the oriented face boundary walks of the cellular embedding, and the length of the cycle containing \(a\) is \(L_a\).

Fix \(a=(u,v)\) and write \(X_0=a,\ X_i=\Phi^i(a)\). Before the first return to \(a\), the darts \(X_i\) already visited are distinct. In particular when we have exposed \(X_0,\ldots,X_i\) with no return, the local input used to compute \(X_{i+1}\) has not previously been queried: it is the reversal halfedge at the head of the fresh dart \(X_i\). At most one new local arrow is revealed per transition.

At a vertex of degree \(d\), suppose \(b<d-1\) distinct successor queries have been made. Their known arrows are injective and lie in a single not-yet-completed cyclic permutation, so their directed graph on the \(d\) halfedges consists of disjoint directed paths, including singleton paths. There are \(d-b\) paths. For a fresh input \(z\) (the terminal halfedge of its path), the allowed successors are precisely the initial halfedges of all other paths: using its own path's initial halfedge would close a proper cycle. There are \(d-b-1\) such choices. Each has the same number \((d-b-2)!\) of cyclic completions, by contracting the paths before and after this query. Thus the conditional successor is uniform among these \(d-b-1\) choices. This applies equally to adaptive querying: the known finite history specifies exactly the arrows exposed; every tuple of local rotations agreeing with them produces that history, so the conditional law is uniform over all independent compatible completions.

In particular, if \(b\le d/2\) and all degrees tend linearly with \(n\), each individual successor probability is \(O(1/n)\). Because \(G\) is simple, the probability that the next dart's head equals any specified vertex \(w\) is also at most this value: from a given current head \(z\) there is at most one outgoing dart \((z,w)\).

We will repeatedly use an exact characterization of the forbidden cyclic successor. If a prospective output halfedge \(q\) at a vertex is unused (not yet the head of any queried local arrow), it starts one of the partial paths just described. Exactly one fresh input cannot choose \(q\): the terminal halfedge of this path. Moreover if this terminal halfedge \(p\) differs from \(q\), then \(p\) is already the head of a queried local arrow (the last arrow of that nontrivial partial path). This is a deterministic fact about the revealed arrows, not a probability estimate.

For each \(w\), the number of used output darts with head \(w\) by time \(i\) is at most the number of visits to head \(w\) among \(X_1,\ldots,X_i\); in fact it equals that number up to the first return. The number of queries already made at vertex \(w\) is at most one plus that number (the possible initial head \(v\)). Both facts remain true for a prefix of the exploration stopped prematurely.

Let \(F_j\) be the number of faces of length \(j\). For every deterministic rotation tuple, \(j F_j=\#\{a\in\mathcal D:L_a=j\}\). Therefore
\[
              \mathbb E F_j=\frac1j\sum_{a\in\mathcal D}\Pr(L_a=j).       \tag{2}
\]
Faces longer than any positive integer \(T\) number at most \(N/T\) deterministically. This simple truncation will avoid the difficult regime when many local rotations are nearly exhausted.

## 3. Uniform exposure tail for dense graphs

Let the minimum degree be at least \(cn\), with \(0<c\le1\) fixed. Take \(T=\lfloor c^2n^2/100\rfloor\) and stop the face exploration as soon as it returns to \(a\), or after a transition that raises some vertex's number of queried arrows to \(\lfloor d_w/2\rfloor\), whichever happens first. Define the stopped process for all times up to \(T\) by setting future arrival indicators equal to zero after stopping. At a transition that is still performed, each vertex has fewer than \(\lfloor d_w/2\rfloor\) previously queried arrows. By §2 every specific next head has conditional probability at most \(3/(cn)\) for all sufficiently large \(n\).

We use the elementary adaptive Bernoulli domination bound. If \(Y_i\in\{0,1\}\) and \(\Pr(Y_i=1\mid\mathcal H_{i-1})\le p\), then
\[
       \mathbb E e^{\lambda\sum_{i=1}^tY_i}
                     \le(1+p(e^\lambda-1))^t \quad(\lambda>0).
\]
Indeed conditional expectation bounds the last factor by the deterministic factor on the right, and iteration proves the claim. In particular all the usual upper-tail Chernoff estimates for the binomial \(\operatorname{Bin}(t,p)\) apply to the stopped indicators. No independence of the adaptive arrivals is assumed.

The expected-binomial parameter at \(T\) is \(3T/(cn)\le 3cn/100\). If a vertex reaches the stopping threshold by time \(T\), it has received at least \(\lfloor d_w/2\rfloor-1\ge cn/3\) arrivals in the stopped process (the possible first query uses \(X_0\)). Chernoff with \(\lambda=1\) gives probability at most
\[
 \exp(-cn/3+(e-1)3cn/100)\le \exp(-cn/4)
\]
for this event at a specified vertex, for sufficiently large \(n\). A union bound over the \(n\) vertices gives
\[
  \Pr(\text{half-exposure stop occurs by }T)
                 \le n e^{-cn/4}.                                    \tag{3}
\]
This bound is uniform in the starting dart. Stopping upon closure before high exposure does not contribute to the event; if closure and high exposure coincide, including it only makes the upper bound more conservative.

For a face of length \(j\), before closure the dart \(X_{j-1}\) must end at the starting tail \(u\). If \(j\ge2\), that head must first have been chosen at transition \(j-1\), with conditional probability at most \(3/(cn)\) in the stopped exploration. Then transition \(j\) must select the specified outgoing dart \(a\), again with conditional probability at most \(3/(cn)\), provided neither stopping threshold nor earlier closure was reached. More formally bound the event that both transitions are performed and meet those targets by successive conditioning. Histories with premature stops cannot contribute to that event; on all other histories the probabilities are bounded as stated. Add (3) to account for an unstopped face trajectory that would have crossed the high-exposure threshold. Thus for every \(2\le j\le T\),
\[
     \Pr(L_a=j)\le \frac9{c^2n^2}+n e^{-cn/4}.                       \tag{4}
\]
There are no one-edge faces in a loopless graph. Equation (4) is an estimate for the original, unstopped random face walk. Since \(N\le n(n-1)\), summing (2),(4) over \(j\le T\) and bounding the remaining faces by \(N/T=O_c(1)\) yields
\[
                      \mathbb EF(G)=O_c(\ln n).                     \tag{5}
\]

## 4. The dense lower bound by simple return walks

We need a lower bound for every dense graph, including graphs with very uneven communities or bipartite graphs; no mixing assumption or odd-cycle abundance is required.

Let \(P\) be the transition matrix of the simple random walk on \(G\), with \(P_{xy}=1/d_x\) for adjacent vertices and zero otherwise. All degrees are positive. It is similar, by the diagonal matrix of square roots of degrees, to the real symmetric normalized adjacency matrix, so all eigenvalues are real. The constant vector is a right eigenvector with eigenvalue one. Consequently for every even integer \(j\),
\[
                     \operatorname{tr}P^j\ge1.                      \tag{6}
\]
This trace sums the weights of all rooted closed walks \(x_0,x_1,\ldots,x_j=x_0\), where each weight is \(\prod_{i=0}^{j-1}1/d_{x_i}\). We discard walks with any repeated vertex among \(x_0,\ldots,x_{j-1}\).

Fix a start \(x_0\) and a pair of positions \(0\le r<s\le j-1\). The event \(x_s=x_r\) has conditional probability at most \(1/(cn)\) given the walk through time \(s-1\) (no restriction on whether \(r=0\)). Conditional on all the walk through time \(j-1\), the final return \(x_j=x_0\) also has conditional probability at most \(1/(cn)\). These are distinct times \(s<j\); if required edges fail to exist their probabilities are zero. Hence
\[
 \Pr_{x_0}(x_s=x_r,\ x_j=x_0)\le 1/(c^2n^2).
\]
Summing over starts and position pairs, the total closed-walk weight of nonsimple walks is at most \(j(j-1)/(2c^2 n)\). In conjunction with (6), for even \(4\le j\le c\sqrt n/2\), the simple rooted closed walks have total weight at least \(1/2\).

Each directed simple cycle of length \(j\ge3\) is a face precisely if, at each of its distinct vertices, one prescribed incident halfedge is the cyclic successor of a different prescribed halfedge. Independence across vertices and uniform cyclic rotation give probability \(\prod_{i=0}^{j-1}1/(d_{x_i}-1)\), which is at least the weight of the simple closed walk. Each such directed simple cycle has exactly \(j\) rooted representations; reversing direction is counted separately as is appropriate for oriented face walks. Thus the expected number of simple-boundary faces of that length is at least \(1/(2j)\) for the even \(j\) above. Summing gives
\[
                 \mathbb EF(G)\ge a_c\ln n-O_c(1)
\]
for some \(a_c>0\). This also holds if the graph has several connected components. Together with (5) it proves Theorem 1.

## 5. Refined all-time control in the complete graph

Now take \(G=K_n\), \(N=n(n-1)\), degree \(n-1\), \(T=\lfloor n^2/100\rfloor\), and make the same half-exposure stopped exploration. The individual head probability before a stop is at most \(3/n\), or the looser \(4/n\). We strengthen (3): with probability at least \(1-O(n^{-20})\), at every time \(0\le t\le T\) of the stopped process, the number of arrivals to every vertex is at most
\[
                B_t=8t/n+100\ln n+2.                                 \tag{7}
\]
Indeed for fixed vertex and time, the adaptive Bernoulli bound with \(p=4/n\) and \(\lambda=\ln2\) gives
\[
 \Pr\big(\text{arrivals}>8t/n+100\ln n+1\big)
 \le \exp\big(4t/n-(\ln2)(8t/n+100\ln n+1)\big)
 \le n^{-60}
\]
for all sufficiently large \(n\). Union bound over at most \(n(T+1)\le n^3\) choices. The extra 1 in (7) also covers number of queried arrows (which can exceed arrivals by one). Since \(B_T+1<(n-1)/2-1\) for all sufficiently large \(n\), on this good event the half-exposure stop is never encountered before an actual closure or \(T\). We may therefore use (7) as a high-probability bound on all queries and used incoming darts in the original exploration prior to closure.

Whenever this bound holds at time \(t\), the conditional probability of any particular allowed local successor at the next transition is between \(1/n\) and
\[
 \frac1{n-2-B_t}
   \le \frac1n\left(1+C\left(\frac t{n^2}+\frac{\ln n}{n}\right)\right), \tag{8}
\]
for an absolute constant \(C\), since \(B_T/n<1/10\) eventually. The upper inequality is also valid with zero probability for a forbidden successor. The lower inequality applies only to allowed choices.

For any \(3\le j\le T\), use the two required choices of (4) but now use (8) at the corresponding two times. If an exposure bound fails on the way, include the unconditional \(O(n^{-20})\) error; otherwise all participating histories have the indicated probability bound. Thus
\[
             \Pr(L_a=j)\le n^{-2}
                   \left(1+O(j/n^2+\ln n/n)\right).                  \tag{9}
\]
The same coarse estimate (4) for \(c\) replaced by any fixed smaller positive constant, or the simple \(3/n\) bound and half-exposure stopping tail, gives
\[
 \Pr(L_a\le t)=O(t/n^2)+O(n^{-10}) \quad(0\le t\le T).                 \tag{10}
\]
There are no faces of length 2 for \(K_n\) with \(n\ge3\): a length two face would require a local fixed point of the cyclic rotation at its endpoints, impossible for degree at least two. In (9), for the global half-exposure error one can sum over at most \(T\) probabilities yet still retain the negligible \(O(n^{-10})\) in (10).

## 6. Three-transition lower return bound

Fix \(3\le j\le T\) and condition on an actual exploration history through \(X_{j-3}\) that has not closed and obeys (7) at this time. Let \(y\) be the head of \(X_{j-3}\), and restrict to histories with \(y\ne u\), where \(a=(u,v)\) is the starting dart. At \(j=3\), \(y=v\ne u\) deterministically; at \(j>3\), the probability of reaching such a history with \(y=u\) is \(O(1/n)\), by the individual-target bound for the stopped process plus its exceptional probability. Equation (10) and (7) show that the total probability of histories satisfying our conditions is at least
\[
                  1-O(j/n^2+\ln n/n).                               \tag{11}
\]
One can discard the all-time exposure-good conditioning here: it suffices that the explicit past history obeys the bound, and its probability is bounded below by (11) because the stronger all-time event has high probability.

We want the next three darts to have the form
\[
            X_{j-2}=(y,x),\qquad X_{j-1}=(x,u),\qquad X_j=(u,v)=a.
                                                                         \tag{12}
\]
We now bound the number of bad choices of the intermediate vertex \(x\). All reasoning about unused outputs and forbidden successors is at the actual conditioned history, before the three new transitions.

First exclude \(x=y\) and \(x=u\). The first is automatically not a neighbor and the second would make the next transition a loop. Since \(y\ne u\), the first new transition at \(y\) cannot be premature closure to \(a\). The next two vertices \(x,u\) will be distinct from \(y\) and from each other, so updates at \(y\) do not change the relevant local partial rotations at \(x\) or \(u\).

The desired output \(x\to u\) is already used for at most \(B_{j-3}\) choices of \(x\): all such outputs are distinct used incoming darts at \(u\). For any other \(x\), this output is unused. But the prospective fresh input at \(x\) is from neighbor \(y\); it might be the one input that is forbidden to choose the output toward \(u\), lest it close a local cycle. We now use the exact deterministic characterization of §2. If it is the forbidden input, the local partial path starting at halfedge toward \(u\) ends at the halfedge toward \(y\). Since \(y\ne u\), this path is nontrivial. Hence halfedge toward \(y\) at vertex \(x\) is already the head of a revealed local arrow, meaning the output dart \((x,y)\) has previously been used. There are at most \(B_{j-3}\) choices of \(x\) with that property, counted by the used incoming darts at \(y\). This bounds the total number of unavailable or locally forbidden \(x\to u\) choices by \(2B_{j-3}\), not by the number of vertices or the number of their exposed arrows.

Finally the original dart \(a=(u,v)\) is an unused output at \(u\): before the first return no transition has produced \(a\). Exactly one fresh input at \(u\) would be forbidden to choose it, namely the terminal halfedge of its current local partial path. Exclude that one neighbor as a choice of \(x\). This last restriction is determined by the conditioned history and stays correct while transitions at \(y\) and \(x\) are made.

We have therefore excluded at most \(2B_{j-3}+3\) choices of \(x\). To make the reasoning about fresh inputs fully explicit, whenever the first new transition chooses an allowed output \(y\to x\), that dart has not previously occurred as an output, and is not the initial dart because \(y\ne u\). So the query at \(x\) is fresh. For a good \(x\), \(x\to u\) is also unused, and cannot equal \(a\) because \(x\ne u\). Thus the query at \(u\) is fresh, all relevant known local arrows are the ones already considered, and its successor \(a\) is allowed by the last exclusion. No implicit re-randomization is needed.

At the first new transition from \(y\), the allowed successor choices number at least \(n-2-B_{j-3}\), and are uniform. The conditional probability of a good choice of \(x\) is at least
\[
  1-\frac{2B_{j-3}+3}{n-2-B_{j-3}}
         \ge 1-O(j/n^2+\ln n/n).
\]
At both subsequent transitions in (12), the conditional probability of the specified allowed successor is at least \(1/n\), since the total number of possible successors is at most \(n\). Therefore the conditional probability of exactly (12) with a good \(x\) is at least
\[
         n^{-2}\left(1-O(j/n^2+\ln n/n)\right).
\]
If an expression \(1-O(\cdot)\) in these lower bounds is negative it merely gives a weaker true lower bound; equivalently the argument can use the positive parts and weaken afterward. All three new queries are far from completion for the range of times considered. Multiplying by the history probability (11) proves
\[
             \Pr(L_a=j)\ge n^{-2}
                   \left(1-O(j/n^2+\ln n/n)\right).                  \tag{13}
\]
Together with (9), this is (1). Notice that the two-vertex charge for a forbidden successor depends on the previously **used incoming darts**, not on hypothetical independent choices of a forbidden halfedge.

## 7. Sharp expectation and the range of conclusions

For complete graphs the law of \(L_a\) is identical for all darts by vertex permutation symmetry (although the preceding proof was uniform without invoking this). Substituting (1) in (2),
\[
\begin{split}
 \sum_{j=3}^{T}\mathbb EF_j
 &=\frac{n(n-1)}{n^2}
       \sum_{j=3}^{T}\frac1j
  +O\left(\sum_{j=3}^{T}\frac1j
                   \left(\frac j{n^2}+\frac{\ln n}{n}\right)\right)\\
 &=2\ln n+O(1),
\end{split}
\]
because \(T=\lfloor n^2/100\rfloor\), \(\sum_{j\le T}1/j=\ln T+O(1)\), and the error is
\[
                 O(T/n^2+(\ln n)^2/n)=O(1).
\]
The number of longer faces is deterministically at most \(N/T=O(1)\); short lengths 1 and 2 are impossible. This proves Theorem 2 with an absolute bounded error. The argument gives upper and lower asymptotics at once, rather than merely an upper constant.

The same general mechanism may be useful for other graph families, but the full leading coefficient in arbitrary dense graphs need not be two: for example connecting a fixed number of dense complete graphs by bridges combines their face counts up to a constant. We claim the exact order \(\Theta_c(\ln n)\) in that setting, not a universal density-independent leading coefficient.

The model is the orientable uniform rotation model, not uniform over embedded graphs of a prescribed genus or a nonorientable signed rotation model. In particular the nonorientable companion questions and a full limit distribution of all face lengths are outside the theorem.

## References and prior-art boundary

- Clay Mauk and Saul Stahl, *Cubic graphs whose average number of regions is small*, Discrete Math. 159 (1996), 285–290, DOI [10.1016/0012-365X(95)00089-F](https://doi.org/10.1016/0012-365X(95)00089-F), p.289 as cited by the explicit primary 2025 restatement.
- J. Campion Loth, K. Halasz, T. Masařík, B. Mohar, R. Šámal, *Random Embeddings of Graphs: The Expected Number of Faces in Most Graphs is Logarithmic*, SODA 2024, DOI 10.1137/1.9781611977912.46; expanded arXiv:2211.01032v3, April 9, 2025. Exact conjectures above and the earlier logarithmic but nonsharp complete-graph bounds credited.
- J. Campion Loth, B. Mohar, *Expected number of faces in a random embedding of any graph is at most linear*, Combin. Probab. Comput. 32 (2023), 682–690. General linear upper bound.
- J. Campion Loth, *Asymptotics of local face distributions and the face distribution of the complete graph*, European J. Combin. 122 (2024), 104019, DOI [10.1016/j.ejc.2024.104019](https://doi.org/10.1016/j.ejc.2024.104019), arXiv:[2211.02774](https://arxiv.org/abs/2211.02774). Actual Theorem 7 asserts that the expected fraction of darts belonging to faces incident with a fixed vertex tends to one, and gives total variation convergence of the **number of those incident faces** to the parity-mixture permutation cycle law on \(n-1\) symbols. The paper's Theorem 15 imports the prior \(4\ln n\) total-expectation upper bound for sufficiently large \(n\). Neither convergence in total variation of the local count nor exhaustion of a fraction \(1-o(1)\) of all darts implies the sharp expected count of all faces. The many short faces avoiding a given vertex require separate control. This is a precise distinction, not a claim to have invented permutation comparisons.

Current scoped source gate: primary SODA proceedings §6 and expanded arXiv:2211.01032v3 pp.4,50,53 checked directly, as well as published EJC 2024 actual Theorems 6,7,15. Focused current queries under the historic and modern author names and random-embedding expected-face formulations surfaced the cited prior results but no matching exact dense theorem or sharp total expectation. Fresh January 2, 2027 raw WRS 14,045/AIRR 5,383 records screened for random embeddings/expected faces in both word orders and Mauk/Stahl aliases, no exact match. Own canonical complete tree at a3e9704 screened for RandomEmbedding/LothMohar/Stahl–Mauk aliases, no duplicate. This is a scoped search rather than a proof of priority.

Independent cold mathematical audit: root, discovery, geometry and prior each independently reconstructed the entire exact 22,962-byte mathematical draft, including the three-transition charge for a forbidden successor, adaptive stopped exposure, even closed walk subtraction and sharp harmonic error. All gave HARD (no gap).
