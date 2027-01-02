# Nonorientable random embeddings: sharp logarithmic face expectation and full Gaussian laws from signed-flag reversal

January 2, 2027. Answers the nonorientable complete-graph expectation conjecture in the literal independent fair-sign model and extends the spectral expansion theory to that model.

**Prior scope.** Lluis Eriksson's earlier *Face lengths in random embeddings of dense graphs* (ARR-2026-3GHCDVE02K8EKRZP, v1 December 24, 2026; [v2 December 31, 2026](https://airr.science/papers/ARR-2026-3GHCDVE02K8EKRZP/versions/v2/ARR-2026-3GHCDVE02K8EKRZP-v2.pdf), DOI 10.5281/zenodo.25838617) establishes the orientable dense expectation, complete-graph leading term and finer cumulants, and Brownian and Poisson results under cut quasirandomness. Its construction explicitly attaches bands without twists (p. 1). It is an orientable antecedent, not the independent signed-rotation model examined here. Our orientable papers [E,C] independently recovered parts of that earlier work; no priority is claimed for those orientable conclusions. The distinct content here is the signed-flag reversal/fresh-arrow argument and the sharp signed-model limits, including Conjecture 9.5.

## 1. Exact source and theorem statements

We use the signed rotation model in Campion Loth–Halasz–Masařík–Mohar–Šámal, [arXiv:2211.01032v3](https://arxiv.org/pdf/2211.01032), April 9, 2025, §9, printed p.50: choose a uniformly random cyclic rotation at every vertex of a fixed graph, independently, and a sign for every edge, independently and with probability \(1/2\) for either sign. This is the standard combinatorial representation of a random possibly nonorientable embedding. Their Conjecture 9.5 asks that the expected number of faces of a nonorientable random embedding of \(K_n\) be at most \(\ln n+O(1)\). Their separate Conjecture 9.6 compares the expectation in this model with the orientable expectation for every graph; the present work does not claim this universal comparison.

Let \(F_n^{-}\) denote the number of faces under the signed model for a simple graph \(G_n\) on \(n\) vertices, \(N_n=2|E(G_n)|\), and \(d_v\) the degrees.

**Theorem 1.** For complete graphs,
\[
                       \mathbb E F^-(K_n)=\ln n+O(1).
                                                                  \tag{1}
\]
In particular Conjecture 9.5 holds, with the matching lower bound and exact leading constant. More generally if \(\min_v d_v\ge cn\) for a fixed \(c>0\), then
\[
                         \mathbb E F^-_n=\Theta_c(\ln n).
                                                                  \tag{2}
\]
Neither assertion requires a conditioning that the sampled surface be nonorientable; this is the literal independent fair-sign law in the source.

**Theorem 2.** Suppose, in addition to minimum degree at least \(cn\), the graph \(G_n\) is connected and the simple random-walk matrix \(P\) has all eigenvalues other than \(1\) bounded in modulus by a fixed \(\rho<1\), except that \(-1\) is allowed if \(G_n\) is bipartite. In that case both \(1,-1\) are simple. Put \(\lambda_n^-=\tfrac12\ln N_n\). Uniformly over this class,
\[
 \mathbb E F^-_n=\tfrac12\ln N_n+O_{c,\rho}(1),\qquad
        (F^-_n-\lambda_n^-)/\sqrt{\lambda_n^-}\Rightarrow\mathcal N(0,1).
                                                                  \tag{3}
\]
The normalized variables converge in every positive absolute moment and every nonnegative integer signed moment, so in particular \(\operatorname{Var}(F^-_n)\sim\tfrac12\ln N_n\). Writing \(F^-_{n,j}\) for the number of faces of length \(j\), the logarithmic-length process
\[
 \left(\frac{\sum_{3\le j\le\lfloor N_n^t\rfloor}
                        F^-_{n,j}-t\lambda_n^-}{\sqrt{\lambda_n^-}}\right)_{0\le t\le1}
                \Rightarrow B(t)
                                                                  \tag{4}
\]
in Skorokhod \(D[0,1]\), where \(B\) is standard Brownian motion. This includes \(K_n\) (its nontrivial random-walk eigenvalues are all \(-1/(n-1)\)) and fixed positive-density \(G(n,p)\) in the same quenched and joint senses as the orientable spectral-expander companion [S].

Thus in this deterministic expander class the nonorientable expected face count has half the orientable leading term, with a bounded error. The universal all-graph inequality Conjecture 9.6 is beyond our conclusion.

We also obtain a finite moving-cell Poisson law. Let \(J_n=\lceil(\ln n)^2\rceil\), \(T_n=\lfloor n^2 e^{-(\ln n)^{1/4}}\rfloor\). Set \(\kappa=1\) and allow all lengths for nonbipartite graphs, or \(\kappa=2\) and allow even lengths only in the bipartite case. For a fixed number of disjoint eligible length cells \(A_i\subseteq[J_n,T_n]\), whose weights \((\kappa/2)\sum_{j\in A_i}1/j\to\mu_i<\infty\), the face counts converge jointly to independent \(\operatorname{Poisson}(\mu_i)\), with all fixed mixed moments and total variation. No universal fixed small-length mean is asserted for general irregular expanders.

The essential signed-model fact is that an oriented boundary exploration can never revisit a local rotation arrow, not even in its reverse use. This follows from a free reversal involution on signed flags that pairs distinct face-permutation cycles. The sign of the root's underlying edge, if previously unexposed, contributes a fresh fair factor \(1/2\) at the closing transition. We prove both facts explicitly rather than treating the signed walk as an ordinary orientable walk with independent sign choices at every step.

## 2. Exact signed flag permutation and reversal

For each vertex \(w\), let \(\sigma_w\) be its random cyclic permutation of neighbors. Write \(\tau_{xy}=\tau_{yx}\in\{+1,-1\}\) for the independent edge signs. Let \(\mathcal D=\{(x,y):xy\in E(G)\}\) be the dart set, and use the signed flag set
\[
                    \Omega=\mathcal D\times\{+1,-1\}.
\]
For a flag \((a,s)\) with \(a=(x,y)\), the sign records the traversal sense at the head \(y\). Define
\[
 \Phi(a,s)=(b,s\tau_b),\qquad
                     b=(y,\sigma_y^s(x)),                        \tag{5}
\]
where \(\sigma_y^s\) means successor for \(s=+1\), predecessor for \(s=-1\), and \(\tau_b\) is the sign of its unordered edge. This is a permutation: given an output \(((y,z),t)\), recover \(s=t\tau_{yz}\) and uniquely \(x=\sigma_y^{-s}(z)\).

The usual ribbon-neighborhood description explains (5). Give each vertex disc its chosen local orientation and place the incident halfedges in the order \(\sigma_w\). Each edge is a rectangular band attached according to its sign; traveling on a chosen side along an edge and then around the next adjacent corner of the vertex uses successor or predecessor depending on the travel sense, and crossing the next band multiplies that sense by the band sign. This is precisely (5), up to the arbitrary convention labeling positive band orientation. Both directions of every boundary component can be followed in this way. Capping the boundary components gives the cellular embedding, so each unoriented boundary component is a face. We will show directly below that the two traversals are distinct cycles of \(\Phi\).

Let \(\bar a\) denote the reverse dart of \(a\). Define
\[
                          R(a,s)=(\bar a,-s\tau_a).               \tag{6}
\]
It is a free involution, since there are no loops. If \(b=(y,\sigma_y^s(x))\) is the output dart in (5), then
\[
 R\Phi(a,s)=(\bar b,-s),\qquad
 \Phi R\Phi(a,s)=(\bar a,-s\tau_a)=R(a,s).
\]
Here \(\bar b\) arrives at \(y\) from \(\sigma_y^s(x)\), and the sign \(-s\) turns back to neighbor \(x\). Thus \(R\Phi R=\Phi^{-1}\). Formula (6) is exactly reversal of orientation along the same physical ribbon side. It maps any \(\Phi\)-cycle to another cycle of the same length and reverses its cyclic order.

We claim that when all degrees are at least two, these two cycles are always distinct. Suppose a cycle of length \(l\) were invariant by \(R\). Label its flags by \(i\in\mathbb Z/l\mathbb Z\) with \(\Phi(i)=i+1\). The relation with \(\Phi^{-1}\) makes \(R(i)=c-i\) for some \(c\). If \(l\) is odd, this has a fixed point, contrary to freeness. If \(l\) is even and \(c\) even it again has a fixed point. If \(l\) is even and \(c\) odd, some adjacent pair \(i,i+1\) is swapped by \(R\), by solving \(2i=c-1\) modulo \(l\). That means \(\Phi(a,s)=R(a,s)\) for some flag. Its output dart must be \(\bar a\), requiring \(\sigma_y^s(x)=x\). A cyclic rotation of \(d_y\ge2\) neighbors has no fixed point. This is also impossible. Hence every face corresponds to a pair of distinct \(\Phi\)-cycles, and no cycles of lengths 1 or 2 occur (a two-dart loop would require an immediate reversal).

Write \(L_b\) for the length of the \(\Phi\)-cycle containing a flag \(b\). Since \(|\Omega|=2N_n\), the precise counting identity is
\[
               \mathbb E F^-_{n,j}=\frac1{2j}
                                \sum_{b\in\Omega}\Pr(L_b=j).
                                                                  \tag{7}
\]
The number of faces longer than \(T\ge1\) is at most \(N_n/T\) deterministically because each such face uses \(2j\) flags. These factors of two are separate from the closing-sign factor below.

## 3. Why both successor and predecessor queries remain fresh

Explore the orbit of a starting flag \(b_0=(a,s_0)\) until first return to it. Every step requires one local successor or predecessor of the current incoming halfedge, with its already known current sense \(s\), and then uses the sign of the outgoing edge to determine the new sense. Reveal local arrows of the underlying forward permutation \(\sigma_w\) only when queried, and reveal an edge signature only when first traversed as an *output* edge (the starting flag has a prescribed sense and does not initially reveal its incoming edge's signature). The queried inverse arrow is recorded equivalently as the corresponding forward arrow.

A local forward arrow \(p\to q\) at vertex \(w\) can be used in exactly two oriented turns: incoming from \(p\) with sense \(+\), or incoming from \(q\) with sense \(-\). The same oriented use repeats exactly the same flag. The opposite use is precisely \(R\) applied to the output flag of the previous turn, by the calculation \(R\Phi(a,s)=(\bar b,-s)\) in §2. The latter lies on the reverse cycle, which is distinct from the current cycle. Thus before closure of a single orientation no known local arrow is queried again in either sense.

For successive face walks, remove all flags of the completed forward cycle and of its paired reverse cycle before choosing another root. Even if previous reversals have not been explicitly explored, their flags are known: after completing a cycle every edge traversed on it has been revealed as an output, including the original incoming root edge at its closing step, so all the signs required for (6) are known. The completed pair consists of entire cycles of \(\Phi\); a fresh remaining root has an orbit disjoint from both cycles of every previous face. Hence any use of a local arrow revealed while exploring an earlier face, in either direction, would be either a flag of its explored cycle or the reversal of one of its output flags, i.e. a flag of its removed reverse cycle. This is impossible. The no-reuse statement therefore holds across all successive face experiments, provided both orientations of each completed face are excluded.

Given any actual history of revealed local arrows, signs, and root choices, the compatible random rotation systems and signatures remain uniformly distributed over all configurations satisfying those constraints. Indeed reproducing the arrows and signatures reproduces all explored paths, and the probabilities of all root choices depend only on the already completed faces and the corresponding removed flags, all determined by that revealed history. Selecting the next root uniformly from the remaining flags does not reveal any further unknown signature or arrow. In particular each unexposed signature remains independent and fair conditional on such a history. The same statement holds if the next root is fixed as a specified remaining flag. We use no independence of already revealed sign-dependent choices.

If there are \(b\) known forward arrows at a vertex of degree \(d\), before \(d-1\) arrows are exposed their partial graph consists of disjoint directed paths. An unqueried successor is uniform among the \(d-b-1\) starts of other paths, as in the orientable proof [E]. For an unqueried predecessor apply the same argument to the reversed partial arrows: there are the same number of choices, uniformly distributed. Thus in either sense, as long as at most \(B<cn/2-2\) local arrows have already been revealed, the probability of any specified next head is at most \(C_c/n\), and the conditional next-head law differs in total variation from the ordinary random-walk row by at most \(C_c(B+1)/n\). The signature determining the next sense is revealed *after* the head has been chosen; it cannot change that conditional head distribution.

This permits exactly the adaptive arrival bounds of the orientable companions [E,S]. For a segment of length at most \(T\) stop before any local degree is half exposed and, after stopping, set future arrival indicators to zero. The conditional probability of any specified arrival is at most \(4/(cn)\). The exponential bound for such adaptive indicators,
\(\mathbb E e^{\theta\sum_{k\le t}Y_k}\le(1+p(e^\theta-1))^t\)
when every conditional success probability is at most \(p\), follows by elementary iterative conditioning. Thus, by the same Chernoff proof as [S, §3], for every fixed number \(r\) of segments use separate incremental budgets
\[
             b(t)=a_c t/n+b_{c,r}\ln n+3,                         \tag{8}
\]
with \(a_c=16/c\) and \(b_{c,r}\) sufficiently large. For each conditional history of \(r-1\) or fewer completed good segments, the next increment bound holds at all vertices and times up to \(T\) with conditional failure probability at most \(n^{-20r-20}\). Here a good segment has at most \(b(t)\) arrivals to each vertex and at most \(b(t)\) queries at each vertex throughout it; the latter can exceed arrivals by at most one from the initial query. Take \(T\le T_0/r\) with \(T_0=\lfloor cn^2/(100a_c)\rfloor\). Then the total cap \(r b(T)+3<cn/2-2\) for large \(n\), so the half-exposure stop is never reached on the good event. For a single segment the bound may instead use its current time \(j\), uniformly for \(j\le T_0\). The proof is identical to [S] because inverse-query freshness and the conditional head probability were the only needed facts.

There is an additional useful summary of exposure: say a local halfedge toward neighbor \(u\) at vertex \(x\) is **touched** if it occurs as either input or output of any revealed local arrow at \(x\). This status does not depend on whether the arrow was queried as successor or predecessor. In the actually explored turns, touching this halfedge means either a traversal entering \(x\) from \(u\) (its local input), or a traversal leaving \(x\) toward \(u\) (its local output). The number of distinct \(x\) with this status is at most the total queries at \(u\) plus the total explored arrivals at \(u\), plus the number of initial roots with tail \(u\). The latter term covers an initial dart entering \(x\) from \(u\) that did not arise from a prior query at \(u\). Therefore on a history with at most \(B\) queries and \(B\) arrivals per vertex and at most \(r\) segment roots,
\[
         \#\{x:\text{halfedge toward }u\text{ at }x\text{ touched}\}
                         \le 2B+r .                              \tag{9}
\]
This is a bound on distinct neighbor choices, not on a random forbidden halfedge. We never count unqueried reverse-cycle arrows as extra exposures: reverse cycles determine no new local arrow beyond those already revealed, as proved above.

## 4. Dense order without sign mixing

We first prove (2). The two-final-target argument in [E] applies to the signed flag exploration without trying to force its final sense. For it to close at length \(j\ge2\) the preceding head must be the starting tail, and the next output dart must be the starting dart. Conditional head probabilities are each at most \(C_c/n\), before high exposure, by §3. Using (8) for the single face, the original unstopped length probability satisfies \(\Pr(L_b=j)\le C_c/n^2+n^{-30}\) for all \(3\le j\le T_0\), uniformly starting flags. The sum in (7) gives \(O_c(\ln n)\) from these lengths, and the remaining faces number \(O_c(1)\).

For the lower bound we recall the simple closed walk trace argument from [E]. The reversible simple walk on a minimum-degree-\(cn\) graph has \(\operatorname{tr}P^j\ge1\) at even lengths. For any two positions \(0\le r<s<j\) the repeated-vertex event at \(s\) and final return at \(j\) require two conditional choices, each of probability at most \(1/(cn)\). Summing over all starts and repeats costs \(O_c(j^2/n)\). Thus the total probability weight of rooted directed simple closed walks of length even \(4\le j\le c\sqrt n/2\) is at least \(1/2\).

For any such simple directed cycle, and either starting sense, the \(j\) independent edge signatures along it must multiply to \(+1\) for the sense to close, which has probability \(1/2\). Conditional on a signature assignment with this property, each specified turn at the distinct vertices succeeds independently with probability \(1/(d_v-1)\), successor or predecessor as appropriate. The product is at least the simple walk weight \(\prod 1/d_v\). For each rooted directed simple cycle there are two starting senses; the divisor \(2j\) in (7) removes both orientation copies and all roots. It follows that \(\mathbb E F^-_{n,j}\ge 1/(4j)\) for these even \(j\). Summing yields \(\Omega_c(\ln n)\). This proves (2) for all dense simple graphs, without spectral hypotheses.

## 5. The fresh-signature closure and spectral mixing

For the sharper results condition on any actual earlier good completed face histories and then a fixed remaining root flag \(b_0=(a=(u,v),s_0)\) whose underlying edge sign \(\tau_a\) is still unexposed. This last hypothesis is automatically satisfied for the very first root, and will be handled by averaging at successive roots in §7.

At any surviving history within this face, expose signatures only at output edges. The probability that \(\tau_a\) is learned before a specified time \(j\) in the current segment is at most
\[
                         C_c j/n^2+\xi,                          \tag{10}
\]
when the exposure cap has conditional failure probability \(\xi\). To verify, the first output cannot use edge \(a\): starting at head \(v\), this would immediately reverse to \(u\), impossible for either sense when \(d_v\ge2\). A traversal of either direction of this edge at any later step requires the preceding transition to arrive at a specified endpoint and then to choose its other endpoint, two conditional target choices each bounded by \(C_c/n\) while running under the cap. A union bound over both orientations and steps gives (10), adding the failure probability. The argument works conditional on every earlier good history and this fresh-sign root, even if its endpoints were often visited in other faces.

### 5.1 Exact local three-transition estimate

Let \(y\) be the current head in a good surviving history in the current segment. Suppose \(\tau_a\) remains unexposed at that history. The desired final three darts of any three-transition return must be
\[
                           (y,x),\quad(x,u),\quad(u,v)=a .
                                                                  \tag{11}
\]
If \(y=u\), they require an immediate reversal on the first two steps and are impossible, independently of signs. Otherwise \(x\in N(y)\cap N(u)\) and \(x\ne y,u\). Exclude \(x=v\) as well, since the last two darts would then immediately reverse each other. With these exclusions the edge \(a\) cannot occur in either of the first two transitions of (11): the first has neither endpoint \(u\), and the second has other endpoint \(x\ne v\). Thus \(\tau_a\) stays unexposed until the final traversal.

We construct good intermediate choices that work for **both** possible senses at the later vertices. At the first transition from \(y\) exclude outputs already used or forbidden in its actual current sense; there are at most \(B+1\) such choices. For the second transition \(x\to u\), exclude every \(x\) for which the halfedge toward \(u\) at \(x\) is already touched, so it is unused as an output for either traversal sense. By (9) these cost at most \(2B+r\) choices. If such an untouched output is forbidden to the input from \(y\) in either sense, its partial path (in the corresponding forward or inverse local representation) starts toward \(u\) and ends toward \(y\). Since \(y\ne u\), this path is nontrivial and the halfedge toward \(y\) at \(x\) is touched. By (9) these cost at most another \(2B+r\) choices. This implication is deterministic in the local partial arrows. It does not treat the earlier signs or either forbidden input as fresh random variables.

Finally the halfedge toward \(v\) at vertex \(u\) is untouched. Any earlier input there from \(v\) or output toward \(v\) would require a traversal of the underlying edge \(a\), revealing \(\tau_a\). The sole exception that the current starting dart arrived at vertex \(v\) from \(u\) is not a query at \(u\). Any initial root in an earlier completed face already revealed its edge on closure, so introduces no exception. Each traversal sense at \(u\) has at most one forbidden input for this untouched output. Exclude both corresponding neighbors \(x\), at most two additional choices.

Thus at most \(C(B+r+1)\) common-neighbor choices have been removed. At each remaining \(x\), all three head targets in (11) are allowed no matter what senses are reached at \(x,u\). The vertices \(y,x,u\) are distinct, so their prospective checks are not affected by earlier new local arrow updates. All queries are fresh as in §3. The probability of the three particular head choices is
\[
                   (d_y d_x d_u)^{-1}(1+O_c((B+1)/n)),
\]
uniformly even when conditioning on the intervening senses, by the allowed choice law (local query counts at \(x,u\) have not changed in the other two updates). The final output \(a\) now reveals a fair independent \(\tau_a\). Exactly one of its two values makes the final sense equal to \(s_0\), regardless of the sense at \(u\). Thus there is an exact additional factor \(1/2\) in the closure probability along this head path. This is why we required choices that work for both possible later senses and excluded using the edge prematurely.

The upper bound is just as direct: over every possible \(x\) in (11) that can successfully close, the three head choices have probability at most their baseline weight times \(1+O_c((B+1)/n)\). For such a path \(\tau_a\) remains unexposed until its last edge, as shown above, so closure to the correct sense contributes at most (indeed exactly when head path feasible) the factor \(1/2\). Ignoring the bad \(x\)'s gives the upper bound. Summing the baseline weights and using \(\sum_x (d_y d_x d_u)^{-1}=g(y)=P^2(y,u)/d_u\) over common neighbors, and each removed term \(O_c(n^{-3})\), yields
\[
   \Pr(\text{closure exactly three transitions later}\mid\text{history})
     =\tfrac12 g(y)+O_{c,r}((B+1)/n^3) \quad(y\ne u).            \tag{12}
\]
The constant absorbs the fixed \(r\). If \(y=u\), the left side is zero and \(g(y)=O_c(n^{-2})\). Even on a history where \(\tau_a\) is already known, the crude upper bound for closure in exactly three transitions is \(C_c n^{-2}\): no more than \(n\) intermediate \(x\)'s, each requiring three individual head targets. We make no claim about a fair factor on those histories.

### 5.2 Lookback and parity

Apply the ordinary spectral smoothing and adaptive lookback coupling of [S, §2.2–2.3] to the head process. We specify all changes to justify it in the signed model. Its next-head conditional law still differs from the simple walk row in TV at most \(C_c(B+1)/n\) by §3; even though the sense may depend on the whole previous path, this bound is uniform conditional on the full history. The ordinary walk comparison uses only the head and the actual sign process remains in the history. Thus a coupling over \(L\) transitions has mismatch probability at most \(C_c L(B+1)/n\) while the signed process is alive. If the trajectory is killed by earlier closure, exposure stop, or early reveal of the root-edge sign, the comparison walk continues independently.

The early closure probability during this lookback, conditional on a given surviving history before it, is at most \(C_c(1/n+L/n^2)\) by the first one-target and later two-target bounds (not assuming any additional fresh sign). Exposure-cap failures have integrated probability at most \(\xi\); as in [S] we use their unconditional conditional-on-previous-faces bound rather than conditioning on a particular rare history at the start of lookback. The total early-root-sign exposure probability through the history preceding the final three transitions is bounded by (10), also integrated over histories. The final-three closure observable \(\tfrac12 g(y)\) is uniformly \(O_c(n^{-2})\). On all clean histories use (12); on earlier-root-sign-exposure histories the conditional final-three closure probability is at most \(C_c n^{-2}\), so their total contribution or deletion costs \(O_c(n^{-2}(j/n^2+\xi))+\xi\). It is crucial to multiply such failure probabilities by the bound on the actual final-three probability; simply subtracting a probability \(O(j/n^2)\) from a rare length law of order \(n^{-2}\) would not prove a relative estimate.

The exceptional case \(y=u\) at the end of the lookback has total probability \(O_c(1/n)+\xi\): if the lookback has positive length this follows from the last fresh head choice, and if it is empty but the preceding history has positive length it follows from that history's last transition averaged over histories; if both lengths are zero the initial head is \(v\ne u\). Thus its contribution to replacement by the ordinary functional is \(O_c(n^{-3})+O(\xi)\). The probability of actual earlier closure before the lookback starts is \(O_c(j/n^2)+\xi\), since the root cannot close in one step and every later closure requires two head selections. Its lost main functional mass is \(O_c(j/n^4+\xi)\). These are all the exceptional contributions; no future-good conditioning is invoked in the transition probabilities.

With lookback length \(0\le L\le j-3\), conditional on the earlier good completed faces and fresh-sign root (if any), comparison with \(P^L(\tfrac12 g)(y_0)=P^{L+2}(y_0,u)/(2d_u)\), followed by the spectral estimate of [S, Eq.5], now gives
\[
 \boxed{\quad
 \Pr(L_{b_0}=j)=\frac{\kappa}{2N_n}
   +O_{c,r}\left(n^{-2}
       \left[\rho^L+\frac{(L+1)(B+1)}n+\frac j{n^2}\right]+\xi\right)
       \quad(3\le j,\ j\text{ eligible},\ 0\le L\le j-3).
       \quad}                                                    \tag{13}
\]
Here \(B\) bounds total earlier plus current queries and incoming arrivals in the relevant capped histories. The spectral main term is \(1/(2N_n)\) in the nonbipartite case and \(1/N_n\) for even bipartite lengths; odd bipartite face lengths are impossible. Indeed the same sign-of-bipartition argument as [S] gives the factor \(1+(-1)^j\), because the head parity alternates regardless of traversal sense. The error estimate collects the mismatch probability \(O(L(B+1)/n)\) scaled by \(n^{-2}\), the premature killing, exposure and exceptional-head terms just described, and the spectral pointwise error \(\rho^L/n^2\). A cap failure can always be bounded by its unscaled \(\xi\). For any already-known-signature root the same argument without spectral smoothing gives the separate uniform upper bound \(C_c n^{-2}+\xi\) by the two final head choices, which suffices below.

## 6. Sharp signed expectation

For the first face rooted at any fixed flag, its underlying edge is unexposed by our procedure (the sense of that initial flag is fixed). Thus (13) applies with the single-segment time-dependent total bound \(B=B_j+3=O_c(j/n+\ln n)\), \(\xi\le n^{-30}\) and \(3\le j\le T_0\), by §3. Choose the variable lookback of [S],
\[
 L_j=\min\left(j-3,\left\lceil\frac{\ln(n^2/j)}{|\ln\rho|}\right\rceil\right),
\]
using \(\rho=1/2\) in the estimate if the actual bound is zero. Then \(\rho^{L_j}\le\rho^{j-3}+j/n^2\), and \(L_j+1=O_\rho(1+\ln(n^2/j))\). The harmonic sum of the relative error in (13) divided by \(j\) is \(O_{c,\rho}(1)\) just as [S, Eq.8]:
\[
 \sum_{3\le j\le T_0} j^{-1}
   \left(\rho^{j-3}+j/n^2+
          (1+\ln(n^2/j))(j/n^2+\ln n/n)\right)=O_{c,\rho}(1).
\]
The exponentially decaying part is summable, the \(j/n^2\) part with log lookback is an integrable Riemann sum, and the \(\ln n/n\) part is \(O((\ln n)^3/n)\). The extra exposure probability contributes \(O(n^{-28}\ln n)\) after the flag count.

Substitute (13) into (7): since there are \(2N_n\) flags and the divisor is \(2j\), the contribution of an eligible length has leading term \(\kappa/(2j)\). The weighted sum over all eligible lengths up to \(T_0\) is therefore \(\ln n+O_c(1)\) in either parity case. Faces longer than \(T_0\) number at most \(N_n/T_0=O_c(1)\), so
\[
                       \mathbb E F^-_n=\tfrac12\ln N_n+O_{c,\rho}(1).
\]
This proves the general expectation theorem in (3) and the sharp complete-graph conjecture (1). In the complete graph one could also use its exact common-neighbor counts in (12) without any longer spectral lookback. We use the spectral proof so no separate argument is needed.

## 7. Sequential roots and the signed factorial moments

Consider \(r\) successive unoriented faces, picking each root flag uniformly among the remaining flags and removing both reversal-related cycles of each completed face. The local arrow freshness across such histories was proved in §3. The conditional total bounds of §3 hold after every good prior completed history of lengths \(\le T\le T_0/r\), with per-segment failure probability \(n^{-20r-20}\). As before, if a segment does not close by its cutoff, the ordered target-length experiment fails.

Not every remaining root flag has an unexposed underlying edge sign: a previous face may have traversed the other side of the same edge. We do not impose an unverified fair-sign property in this case. After at most \(r-1\) completed faces each of length at most \(T\), at most \((r-1)T\) unordered edge signatures have been exposed, because each step reveals at most one sign and no additional signs are needed for the previously removed reverse cycles. Each exposed edge accounts for at most four flags, and at least \(2N_n-2(r-1)T\) flags remain. Hence the conditional probability that the next uniformly sampled root's underlying edge is exposed is at most
\[
                       \frac{4(r-1)T}{2N_n-2(r-1)T}
                                  =O_{c,r}(T/n^2).               \tag{14}
\]
This conditional bound is deterministic in the prior completed histories. Conditional on any remaining fresh-sign root, the law of unknown signs is fair independent as proved in §3, including when the root was sampled after the old faces were removed. Conditional on any exposed-sign root, use the coarse upper length probability \(C_c n^{-2}+n^{-20r-20}\), rather than an incorrect factor \(1/2\).

For \(T=T_n\), \(J_n\le j\le T_n\) eligible, use \(L=\lceil(\ln n)^{1/4}\rceil\), \(B\le r b(T_n)+3\), and (13) for each fresh-sign root. As in [S] the relative length error is superpolylogarithmically small:
\[
 \Pr(L_{b_0}=j)=\frac{\kappa}{2N_n}(1+O_{c,\rho,r}(\epsilon_n))
\]
with \(\epsilon_n=o((\ln n)^{-A})\) for every fixed \(A>0\). The extra mixture of exposed-sign roots changes the relative estimate by \(O_{c,r}(T_n/n^2)\) because their fraction (14) is small and their conditional length probability is \(O_c(n^{-2})\), the same rare scale as the main term. It is not enough to discard them merely by an additive bound on their fraction. Enlarging \(\epsilon_n\) by \(O(T_n/n^2)\) preserves its superpolylogarithmic decay. The same conditional statement is valid if we require the current segment to be good, since the uniform failure probability is \(n^{-20r-20}\).

Iterating over the actual previous good histories, averaging each uniform remaining-root choice, and adding the total probability at the first bad segment, we obtain for every ordered list of eligible target lengths in the window,
\[
     \Pr(L_1=j_1,\ldots,L_r=j_r)
           =\left(\frac{\kappa}{2N_n}\right)^r
                           (1+O_{c,\rho,r}(\epsilon_n)).           \tag{15}
\]
The additive failure \(r n^{-20r-20}\) is negligible relative to \(N_n^{-r}\epsilon_n\). For arbitrary eligible lengths up to \(T\le T_0/r\) without a lower cutoff, iterating the same coarse two-target upper proves a uniform joint upper bound \(C_{c,r}N_n^{-r}\), including the first-bad probability. These arguments justify conditional length probabilities across distinct completed faces without assuming their independence.

We now remove the exact size bias. Given the entire signed embedding, each actual unoriented face of length \(j\) has exactly \(2j\) possible root flags by the distinct reversal pair of §2. After choosing faces of lengths \(j_k\) for \(k<h\), the number of remaining flags is \(2N_n-2\sum_{k<h}j_k\). Thus a particular ordered list of distinct actual faces with lengths \((j_1,\ldots,j_r)\) is sampled with conditional probability
\[
             \prod_{h=1}^r\frac{2j_h}{2N_n-2\sum_{k<h}j_k}.
\]
This is exactly \(\prod_h j_h/(N_n-\sum_{k<h}j_k)\). Taking reciprocal and averaging as in [C, Eq.6] gives the mixed factorial moment for any disjoint length cells \(A_i\), with \(r_i\) slots devoted to cell \(i\) and \(\sum r_i=r\). Using (15), we get
\[
 \mathbb E\prod_i(Z_i)_{r_i}
    =(1+O_{c,\rho,r}(\epsilon_n))
           \prod_i\left(\frac{\kappa}{2}\sum_{j\in A_i}1/j\right)^{r_i},
                                                                  \tag{16}
\]
where \(Z_i=\sum_{j\in A_i}F^-_{n,j}\), all cells in the eligible growing window. We have enlarged the error by \(O_r(T_n/n^2+1/n)\) for the harmless remaining-flag count product. For any disjoint eligible cells up to \(T_0/r\), the coarse joint upper instead yields \(C_{c,r}\prod_i(\sum_{j\in A_i}1/j)^{r_i}\). Both statements count ordered distinct **unoriented faces**, not oriented traversal cycles; the precise root-pair calculation is necessary for the coefficient in (16).

## 8. Total moments and functional Brownian transfer

The arguments of the orientable companions [C,S] apply with the signed weights \(\kappa/(2j)\). We give the checks explicitly for this change of constants. The sum of these weights over eligible positive lengths up to \(M\) is \(\tfrac12\ln M+O(1)\), both in the bipartite case with even lengths and in the nonbipartite case. Thus the counting window \([J_n,T_n]\) has total weight
\[
        \mu_n=\tfrac12\ln N_n+O_c((\ln n)^{1/4}+\ln\ln n)
                    =\lambda_n^-+o(\sqrt{\lambda_n^-}).
\]
Its count \(Z_n\) has all fixed falling-factorial moments \(\mu_n^r(1+O_r(\epsilon_n))\) by (16). The difference between every unnormalized centered ordinary moment of \(Z_n\) and the corresponding centered moment of a Poisson variable of mean \(\mu_n\) is \(O_r(\epsilon_n(1+\mu_n)^r)=o(1)\), by finite powers-to-falling-factorial conversion and expansion of the centering. The standardized Poisson law tends to the standard normal with all moments, so the method of moments and higher even moment bounds give the analogous normal and absolute-moment limits for the standardized window count. Finite disjoint cells of bounded limiting weights also have the independent Poisson mixed moment and distributional limits, including total variation as in [C].

For any fixed integer \(r\ge1\), the number of omitted short faces has \(r\)-th moment \(O_{c,r}((1+\ln J_n)^r)\) by the coarse upper factorial bound of §7; mid-long faces in \((T_n,\lfloor T_0/r\rfloor]\) have \(r\)-th moment \(O_{c,r}((1+(\ln n)^{1/4})^r)\). Those beyond \(\lfloor T_0/r\rfloor\) number \(O_{c,r}(1)\) deterministically by (7)'s flag partition. Thus the count of all omitted faces divided by \(\sqrt{\lambda_n^-}\) tends to zero in every finite \(L^p\), using integer moments of order at least \(p\). This proves the centered total moment conclusions and variance asymptotic in (3), not only convergence in distribution.

For the logarithmic process, let \(C_n(t)\) be the cumulative count of eligible window faces of length \(\le N_n^t\), and \(H_n(t)\) its cumulative signed harmonic weight. Uniformly over \(0\le t\le1\),
\[
       |H_n(t)-t\lambda_n^-|
                     =O_c((\ln n)^{1/4}+\ln\ln n)
                             =o(\sqrt{\lambda_n^-}).
\]
Each increment weight on \([s,t]\) is at most \(\lambda_n^-(t-s)+O(1)\), by the harmonic sum estimate and truncation which only reduces increments. For finite disjoint time intervals the mixed factorial formula (16), with its superpolylogarithmically small error, makes every fixed standardized centered mixed moment asymptotic to that of independent Poisson increments with those weights, hence to independent normal increments with variances the time lengths. This gives Brownian finite-dimensional convergence.

On the grid of mesh \(1/\lceil\lambda_n^-\rceil\), a nonempty increment's fourth centered moment is at most \(h+3h^2+C\epsilon_n(1+\lambda_n^-)^4\), with \(h\le\lambda_n^-(t-s)+C\), by (16) and centering. Dividing by \((\lambda_n^-)^2\) and using that distinct grid times have \(\lambda_n^-(t-s)\ge1/2\) gives \(C|t-s|^2\) uniformly. As in [C, §6], piecewise linear interpolation extends this fourth moment bound to all real times by splitting at the two enclosing grid boundaries and applying Minkowski to at most three pieces. It gives tightness in \(C[0,1]\) by the usual Kolmogorov criterion. Each grid bin has bounded harmonic weight hence bounded moments of every fixed order, by (16), so a union bound over \(O(\lambda_n^-)\) bins at some moment order \(p>2\) makes the maximum bin count \(o_{\mathbb P}(\sqrt{\lambda_n^-})\). Monotonicity of the cumulative count and harmonic function therefore gives vanishing uniform error between the continuous interpolation and the original centered step process. Tightness plus Brownian finite-dimensional convergence proves convergence of this step process in \(D[0,1]\). Finally the omitted faces just bounded give vanishing uniform stochastic difference for the full process, and the deterministic centering difference is negligible above. This proves (4).

Every argument here uses the uniform face count over the two orientation cycles, and the signed-model constants have been retained through the size bias, harmonic measure, centered moments and grid scaling. We have not claimed joint uniform permutation law for the full signed flag permutation.

## 9. Fixed-density random graphs and conditioning on nonorientability

The fixed-\(p\) graph transfer is the same deterministic-to-random step as [S, §6]. With probability \(1-e^{-\Omega_p(n)}\), every degree is at least \(pn/3\) and each distinct pair of vertices has at least \(p^2n/3\) common neighbors, by binomial Chernoff bounds and a union bound. On this event \(P^2\) minorizes a fixed positive multiple of the uniform probability measure, so its oscillation contraction gives an absolute spectral gap as in [S]. The deterministic estimates above are uniform on this class. The number of faces is bounded by \(2|E|+n\) even on exceptional graphs if an isolated component face is counted, hence their exponentially small probability is harmless for every fixed moment and all the convergence assertions. The joint graph-and-signed-rotation expectation is \(\tfrac12\ln(pn^2)+O_p(1)\), with the associated CLT, centered moments and logarithmic-length Brownian limit. This concerns fixed strictly positive \(p\), not all changing-density regimes.

For a connected graph, the signed rotation surface is orientable precisely when the signs are switchable to all positive by choosing a sign for each vertex's reference orientation. Indeed a global surface orientation restricts to those reference signs on the vertex discs, and consistency across each edge band is exactly the product condition; conversely consistent disc orientations extend across all bands. For connected \(n\)-vertex, \(m\)-edge graphs, precisely \(2^{n-1}\) of the \(2^m\) edge-sign assignments satisfy this condition (vertex sign vectors are identified only under a common sign flip). Thus the probability of orientability under independent fair signs is \(2^{-(m-n+1)}\), exponentially small in \(n^2\) on our dense connected graph class. Conditioning instead on genuinely nonorientable sampled surfaces would not change any of the displayed asymptotics, centered moments or weak limits, by the same deterministic face-count bound. The theorem is first and foremost stated for the literal source's independent fair-sign law; no different distribution over surface equivalence classes is silently substituted.

## 10. References and scope

- J. Campion Loth, K. Halasz, T. Masařík, B. Mohar, R. Šámal, *Random Embeddings of Graphs: The Expected Number of Faces in Most Graphs is Logarithmic*, SODA 2024, DOI 10.1137/1.9781611977912.46, expanded arXiv:2211.01032v3, printed p.50 Conjectures 9.5–9.6. Exact independent signed-rotation model and the complete-graph upper conjecture credited. The all-graph comparison conjecture 9.6 remains outside the result.
- Yichao Chen, *Pre-signed graphs: A reformulation of signed graphs and their embeddings*, Advances in Applied Mathematics (2026), 103053, [DOI 10.1016/j.aam.2026.103053](https://doi.org/10.1016/j.aam.2026.103053), develops pre-signed graph face enumeration and average Euler-genus machinery. Also Chen, *Pre-signed graphs II: The average non-orientable genus of the random graph*, European Journal of Combinatorics 137 (September 2026), 104413, [DOI 10.1016/j.ejc.2026.104413](https://doi.org/10.1016/j.ejc.2026.104413), gives a linear-in-n bound for the gap between average and maximum nonorientable genus of a random graph (Archdeacon's conjecture). These are adjacent signed-embedding antecedents, not the sharp logarithmic face-count laws proved here.
- B. Mohar and C. Thomassen, *Graphs on surfaces*, Johns Hopkins University Press, 2001, signed rotation systems and ribbon neighborhoods. The ordinary model is classical; the proof above uses an explicit signed-flag representation.
- [E] independently audited orientable expectation companion, [immutable proof](https://github.com/blakestone-x/math/blob/14a1a39a70905eae5f11a252f014fe9b7b4525f0/Graph-Theory/StahlMauk-CampionLothHalaszMasarikMoharSamal-RandomGraphEmbeddings-DenseLogFaces-SharpCompleteGraphTwoConjectures-20270102/proof.md).
- [C] orientable complete-graph all-centered-moment CLT and Brownian process companion (independent proof of results already covered by Eriksson), [immutable proof](https://github.com/blakestone-x/math/blob/14a1a39a70905eae5f11a252f014fe9b7b4525f0/Graph-Theory/StahlMauk-CampionLothHalaszMasarikMoharSamal-RandomCompleteGraphEmbeddings-GlobalFaceCLT-AllCenteredMoments-LogLengthBrownianProcess-20270102/proof.md).
- [S] orientable dense spectral-expander expectation and fluctuation companion, [immutable proof](https://github.com/blakestone-x/math/blob/74dba8b5c6ad12dfcc28095532afe3cfd035825b/Graph-Theory/StahlMauk-CampionLothHalaszMasarikMoharSamal-RandomEmbeddings-DenseSpectralExpanders-SharpExpectationAllMomentsBrownian-QuenchedRandomGraphs-20270102/proof.md). Its spectral smoothing and summable lookback, and the exact moment/grid transfer of [C], are explicitly used above. The additional signed reversal and exposure argument, fresh-root-sign factor, and exact root weighting are the new mechanism.

This proof does not imply a universal comparison inequality for all graph classes, or a result for arbitrary edge-sign probabilities, multigraphs, sparse graph sequences, or arbitrary global surface sampling distributions. The stated finite moving-cell laws need not describe every fixed short length on a general irregular graph sequence.

Independent cold mathematical review: discovery, geometry and prior each independently reconstructed the exact 42,237-byte mathematical draft, all HARD; the director independently reconstructed the 44,412-byte corrected-priority version, HARD. Verified free signed reversal, opposite-arrow freshness across paired face removals, touched-halfedge charging and fresh-root-edge fair factor, averaged early exposure/killing costs at rare-event scale, parity and inverse size-bias, harmonic estimates, centered moments and Brownian grid. Source gate distinguishes Eriksson's exact orientable prior and Yichao Chen's 2026 EJC pre-signed-graph genus results (linear bounds on random-graph genus gap, not the present sharp signed logarithmic law). Current strengthened title/abstract unordered-normalized source scan, including exact sentinel retrieval of Eriksson's actual v2, identified no matching signed sharp law; the orientable prior has been corrected explicitly. These are scoped searches, not a worldwide priority guarantee. The immutable corrected orientable parents are linked above.

Finite exact diagnostic: `SignedRotationFlags-ExactReversalFreshnessDiagnostic-20270102.js`, exhaustive 8 signed triangle, 1024 signed K4 and 256 signed K2,3 rotation/sign assignments. Checks free reversal, inverse identity, distinct reversed cycles and absence of forward/inverse arrow reuse, exact 2m arrows and 4m flags; face-count sums respectively 12, 1744, 416.
