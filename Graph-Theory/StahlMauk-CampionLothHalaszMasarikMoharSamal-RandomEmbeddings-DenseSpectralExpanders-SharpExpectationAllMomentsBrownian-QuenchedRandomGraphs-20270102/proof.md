# Sharp random-embedding face laws for dense spectral expanders, including fixed-density random graphs

January 2, 2027. A deterministic expansion theorem for arbitrary dense, possibly irregular input graphs, not an assertion about all sparsity regimes.

**Priority and scope notice.** Lluis Eriksson, *Face lengths in random embeddings of dense graphs*, AIRR ARR-2026-3GHCDVE02K8EKRZP (v1 December 24, 2026; [v2 December 31, 2026](https://airr.science/papers/ARR-2026-3GHCDVE02K8EKRZP/versions/v2/ARR-2026-3GHCDVE02K8EKRZP-v2.pdf), DOI [10.5281/zenodo.25838617](https://doi.org/10.5281/zenodo.25838617)), precedes this work. Its Theorems 1–2 already give the complete-graph expectation with an explicit constant and the logarithmic expectation for every linear-minimum-degree graph. Under linear minimum degree and the quantitative cut-discrepancy condition \(\|A-pJ\|_\square\le C_0 n^{7/4}\), Theorem 3 and Corollary 4 give stronger factorial moment and cumulant estimates; Theorem 10 gives the Brownian process and short-face Poisson limits. Theorem 12 gives a ranked-face PD(1) limit and fixed counts under the weaker \(o(n^2)\) cut-discrepancy hypothesis. These cover the homogeneous complete-graph and fixed-positive-density random-graph specializations here. The distinct scope of this paper is the deterministic uniform spectral-gap theorem without vanishing cut discrepancy, including irregular and bipartite graphs with macroscopic cut discrepancy. The fixed-density random graph statement is retained as an alternate proof/illustration, not a priority claim; this paper does not establish a PD limit or matching cumulant errors.

## 1. Main theorem and previous results

Let \(G_n\) be any simple graph on \(n\) vertices, minimum degree at least \(cn\) for a fixed \(c>0\). Write \(d_v\) for vertex degrees, \(N_n=\sum_v d_v=2|E(G_n)|\), and \(P\) for the simple random-walk matrix, \(P(v,w)=1/d_v\) when \(v,w\) are adjacent and zero otherwise. Assume that \(G_n\) is connected and its nontrivial eigenvalues of \(P\) have absolute value at most a fixed \(\rho<1\). We allow the exception \(-1\) if \(G_n\) is bipartite: in that case both \(1\) and \(-1\) are simple eigenvalues and only the remaining eigenvalues are bounded by \(\rho\). The hypothesis is a uniform absolute spectral gap except for the compulsory bipartite periodicity. No regularity of the degrees or uniformity of codegrees is required.

Let \(F_n\) be the total number of faces in the uniform random orientable rotation model of \(G_n\); \(F_{n,j}\) is its number of faces of length \(j\). Set \(\lambda_n=\ln N_n=2\ln n+O_c(1)\).

**Theorem.** Uniformly over the preceding class, allowing both bipartite and nonbipartite graphs in a single sequence,
\[
                  \mathbb E F_n=\ln N_n+O_{c,\rho}(1).
                                                                  \tag{1}
\]
Moreover
\[
  (F_n-\lambda_n)/\sqrt{\lambda_n}\ \Rightarrow\ \mathcal N(0,1)
\]
with convergence of all absolute positive and signed nonnegative-integer moments. In particular \(\operatorname{Var}(F_n)\sim\ln N_n\). The logarithmic-length counting process
\[
 \left(\frac{\displaystyle\sum_{3\le j\le\lfloor N_n^t\rfloor}F_{n,j}
                      -t\lambda_n}{\sqrt{\lambda_n}}\right)_{0\le t\le1}
                                                                  \tag{2}
\]
converges in distribution in \(D[0,1]\) to standard Brownian motion.

There is also a finite moving-cell Poisson statement. Put \(J_n=\lceil(\ln n)^2\rceil\), \(T_n=\lfloor n^2\exp(-(\ln n)^{1/4})\rfloor\). For nonbipartite graphs set \(\kappa=1\) and call all lengths eligible; for bipartite graphs set \(\kappa=2\) and call only even lengths eligible. For a fixed number of disjoint sets \(A_i\subseteq[J_n,T_n]\) of eligible lengths, if \(\mu_{i,n}=\kappa\sum_{j\in A_i}1/j\to\mu_i<\infty\), then the counts of the corresponding faces converge jointly, with all mixed moments and total variation, to independent Poisson variables with means \(\mu_i\). This does not claim a universal Poisson mean \(1/j\) for arbitrary fixed small lengths in an irregular dense graph.

**Corollary (fixed density).** For every fixed \(0<p\le1\), for the Erdős–Rényi graph \(G(n,p)\) the conditional-on-graph laws above hold with probability tending to one over the input graph, with the same uniform moment and expectation bounds over a high-probability class. Thus the joint graph-and-rotation model satisfies
\[
             \mathbb E F(G(n,p))=\ln(pn^2)+O_p(1),
\]
the corresponding total-count CLT and all centered moment limits, and logarithmic-length Brownian limit. Here and below, for disconnected graphs one may either use the sum of component face counts, including one per isolated vertex, or the one-exterior-face convention; the distinction is irrelevant in this corollary because the graph is connected except with exponentially small probability. We do not assert the all-\(p(n)\) formulas from the source.

Our preceding paper [E] independently proved the dense minimum-degree \(\Theta(\ln n)\) estimate and complete-graph \(2\ln n+O(1)\) estimate; companion [C] independently proved complete-graph centered moments and Brownian process. These already appear in the earlier Eriksson paper [Er], with stronger estimates. The present theorem extends these asymptotic laws to dense spectral expanders without requiring cut quasirandomness. For example, balanced complete bipartite graphs satisfy the spectral hypothesis with no nontrivial nonzero eigenvalues but have \(\|A-pJ\|_\square=\Omega(n^2)\) for every \(p\), so neither cut-discrepancy condition of [Er] applies. The difference is in the graph class, not improvement of [Er]'s sharper quantitative conclusions on its own class.

Primary context: Campion Loth–Halasz–Masařík–Mohar–Šámal, arXiv:[2211.01032v3](https://arxiv.org/pdf/2211.01032), April 9, 2025, Theorem 1.10 gives \(\mathbb EF(G(n,p))\le H_n^2+1/p\); Conjecture 1.13 asks for the asymptotic \((1+o(1))\ln(p n^2)\) over their random embedding model, and §9 asks for related typical-graph and higher-moment assertions. The fixed-density regime is already addressed by [Er]; we give an alternate transfer from the uniform deterministic spectral theorem and bounded expectation error, not the unrestricted changing-density range. EJC 2024 local incident-face distribution is credited as in [C].

## 2. Conditional exploration with a spectral terminal observable

Use the notation of [E,C]. A face is a cycle of the dart permutation \(\Phi(u,v)=(v,\sigma_v(u))\), where the \(\sigma_v\)'s are independent uniform cyclic permutations of the neighbors of each vertex. Fix a root dart \(a=(u,v)\). Every new query during exploration before closure is fresh. As required later, we allow the history to include earlier completed faces disjoint from the chosen root. Every dart of an earlier completed face has already occurred as both input and output; the new root and its current orbit lie outside these faces. Conditional on any actual previous roots and queried arrows, local rotations are uniform over their compatible completions. A root selected uniformly from the remaining darts imposes no additional restriction beyond the known completed faces.

If \(b_w\) arrows at vertex \(w\) have been revealed and \(b_w<d_w-1\), each fresh local input has a uniform successor among \(d_w-b_w-1\) choices. The other choices are the already used output halfedges and the one additional start of the input's own directed local path, which is forbidden to prevent premature closure of the local cyclic permutation. Thus if \(b_w\le B<c n/2-2\) uniformly, the probability of any particular next head is at most \(C_c/n\), and its conditional distribution as a probability measure on the vertex set differs from the row \(P(w,\cdot)\) in total variation by exactly the fraction of deleted choices,
\[
             \frac{b_w+1}{d_w}\le C_c(B+1)/n.                    \tag{3}
\]
For an allowed choice, its probability differs from \(1/d_w\) by relative error \(O_c((B+1)/n)\).

We will use \(B\) to bound both the number of queries and the number of previously used output darts entering each vertex. These may differ by the number of starting darts if several walks have been explored; the per-segment estimates below explicitly include the latter. Recall the exact local forbidden-output characterization: an unused output \(q\) starts one partial directed path, and only its terminal input \(p\) is forbidden to choose \(q\). If \(p\ne q\), then \(p\) is already the output of one revealed arrow.

### 2.1 Three-transition smoothing

At some actual surviving history, suppose the current dart has head \(y\). Assume the uniform bounds \(B\) on all query counts and used incoming darts, including earlier completed faces, with \(B<c n/2-2\). Consider closure exactly three transitions later via the darts
\[
                     (y,x),\quad(x,u),\quad(u,v)=a .
\]
If \(y=u\), such three-step closure is impossible: its first two transitions would immediately reverse the dart \(u\to x\) at \(x\), requiring a fixed point in the local cyclic rotation, whereas every degree is at least two. For \(y\ne u\), the possible \(x\)'s must be common neighbors \(x\in N(y)\cap N(u)\); in particular \(x\ne y,u\).

Exclude those \(x\)'s for which \(y\to x\) is already used or forbidden to the current local input at \(y\), at most \(B+1\). Exclude at most \(B\) further choices where \(x\to u\) is already a used incoming dart at \(u\). Where it is unused, if it is forbidden to input from \(y\), then the partial local path at \(x\) starting toward \(u\) ends toward \(y\); because \(y\ne u\), it contains at least one arrow, so \(x\to y\) is already a used output. There are at most \(B\) such choices by the used incoming darts at \(y\). Finally, the current root \(a\) is unused output at \(u\); it is forbidden to exactly one fresh input, thus exclude at most one additional choice of \(x\). None of the three new local query vertices coincide, so these checks at \(x,u\) are unaffected by the earlier new transitions. The first two outputs cannot be the root since \(y,x\ne u\), and they are unused so both next queries are fresh. This verifies that every remaining \(x\) is an actual possible three-transition closure, and these are all the ways to close at that exact time under the stated history.

For each allowed \(x\), the probability of its three specified successors differs by relative \(O_c((B+1)/n)\) from \(1/(d_y d_x d_u)\), by (3) and the allowed-successor formula. The full sum of these baseline weights over the common neighbors is
\[
                        g(y)=\frac{P^2(y,u)}{d_u}.
\]
It is \(O_c(n^{-2})\) uniformly in all \(y,u\), because the last transition in \(P^2\) has probability at most \(1/(cn)\) and \(d_u\ge cn\). At most \(3B+2\) choices were deleted, each with baseline weight \(O_c(n^{-3})\). Thus for \(y\ne u\) the actual conditional three-transition closure probability is
\[
                       g(y)+O_c((B+1)/n^3).                     \tag{4}
\]
For \(y=u\) it is zero, differing from \(g(y)\) by \(O_c(n^{-2})\). This explicit exceptional case will have probability \(O_c(1/n)\) in the lookback argument. It cannot be ignored just by averaging over \(y\) without a head-probability estimate.

### 2.2 Ordinary-walk spectral estimate

Let \(D\) be the diagonal matrix of the degrees and \(S=D^{1/2}P D^{-1/2}\), the symmetric normalized adjacency. Its normalized \(1\)-eigenvector \(e\) has coordinates \(\sqrt{d_x/N_n}\). For bipartite graphs the normalized \(-1\)-eigenvector \(e_-\) has coordinates \(s_x e_x\), with signs \(s_x=+1,-1\) on the two sides (the total degrees on the sides are equal). Each row of \(S\) has Euclidean norm at most
\[
 \left(\sum_{z\sim x}\frac1{d_xd_z}\right)^{1/2}\le (cn)^{-1/2}.
\]
On the orthogonal complement of \(e\), and also of \(e_-\) in the bipartite case, powers of \(S\) have operator norm at most \(\rho^L\) at exponent \(L\ge0\). Insert the two exterior factors \(S\) on the left and right at exponent \(L+2\). Cauchy–Schwarz using row norm bounds then gives
\[
 P^{L+2}(y,u)
  =\frac{d_u}{N_n}
       \begin{cases}
       1,&\text{nonbipartite},\\
       1+(-1)^{L+2}s_y s_u,&\text{bipartite},
       \end{cases}
       +O_{c}(\rho^L/n).                                         \tag{5}
\]
The factor \(\sqrt{d_u/d_y}\) from similarity is uniformly bounded because \(cn\le d_y,d_u<n\). This is a **pointwise** entry error reduced by \(1/n\) through the two smoothing steps, rather than just a global total variation estimate. Dividing by \(d_u\), the error in the closure observable is \(O_c(\rho^L/n^2)\).

### 2.3 Lookback coupling, early killing, and relative error

We give the estimate in a form usable both for one face and for successive face experiments. Suppose at most \(r-1\) earlier good faces, each of length at most \(T\), were completed and a fixed remaining root \(a\) was selected. The previous good histories have at most \(B_{\rm old}\) queries and used incoming darts per vertex. In the current segment suppose a past-count bound \(B_j^{\rm new}\) has conditional failure probability at most \(\xi\) up to time \(j\); the construction of these bounds is in §3. We may stop the exploration when its incremental bound fails, recording this exceptional event, and assume the total cap \(B=B_{\rm old}+B_j^{\rm new}+3<c n/2-2\); the three extra arrows cover the final local transition estimates. Any change in a claimed exact length probability due to this artificial stop is at most \(\xi\). Choose \(L\) with \(0\le L\le j-3\) and let \(i=j-L-3\). On a surviving good history through time \(i\), denote its head by \(y_0\). Couple the next \(L\) head transitions with a simple random walk of \(L\) steps started at \(y_0\), using at each still-running transition the ordinary row and the actual conditional row. By the elementary maximal coupling for finite distributions and (3), at each such step the conditional mismatch probability is at most \(C_c(B+1)/n\); the total is at most \(C_c L(B+1)/n\). If the actual process closes or stops we kill its trajectory, and define the comparison walk to continue normally. We now account separately for these killing events:

- Conditional on the actual history at time \(i\), closure at the first next transition has probability at most \(C_c/n\) (it can occur only if the current head is \(u\)). Closure after any specified further transition requires the preceding arrival at \(u\) and then the root choice; each target has conditional probability at most \(C_c/n\) while still running. A union bound over the lookback therefore makes the premature closure probability at most \(C_c(1/n+L/n^2)\), even conditional on the history at \(i\), apart from the artificial exposure stop.
- Artificial stopping from an exceeded exposure cap has unconditional conditional-on-previous-faces probability at most \(\xi\). We do not claim that this failure probability is uniform after further conditioning on the history at time \(i\); instead it is integrated over that history by the law of total probability.
- For \(L\ge1\), the head \(y\) at the end of a surviving \(L\)-step lookback equals \(u\) with conditional probability at most \(C_c/n\) by its last fresh choice. If \(L=0\) and \(i\ge1\), the probability of such a surviving head \(y_0=u\) is at most \(C_c/n\) from the last head choice before time \(i\), averaged over those histories. If \(i=L=0\), the starting head \(v\ne u\). Thus in every case the total contribution of the \(y=u\) exceptional term in (4) is \(O_c(n^{-3})\) after averaging.

The closure functional \(g(y)=P^2(y,u)/d_u\) is uniformly bounded by \(C_c n^{-2}\). On histories where the coupling has no mismatch and no killing, it has the same value in the actual and comparison walks at their common head \(y\). On failures its absolute expectation difference is at most that bound times the failure probability (with an extra absolute \(\xi\) permitted for the real face paths that would have exceeded the exposure cap). Consequently, using (4), the conditional expectation of closure at the final three steps can be replaced, after integrating over good surviving histories at time \(i\), by the ordinary walk functional
\[
                 (P^L g)(y_0)=P^{L+2}(y_0,u)/d_u
\]
with absolute error
\[
  O_c\left(\frac{(L+1)(B+1)}{n^3}
             +\frac1{n^3}+\frac L{n^4}+\xi\right).               \tag{6}
\]
Here the local three-step error (4), the mismatch error \(O(n^{-2}L(B+1)/n)\), the premature closure probability multiplied by \(O(n^{-2})\), and the \(y=u\) exception have each been included. One can implement the comparison on a common probability space by continuing the ideal walk independently on all branches of actual stopping, so the ideal transition law given the initial history is exactly \(P\) at every step. There is no assumption of approximate independence of the actual heads.

The probability of failing to survive through time \(i\) from the root at all is \(O_c(j/n^2)+\xi\) by the same two-target union bound starting at a fresh root (the first step cannot close because \(u\ne v\)). Its effect on the ordinary functional estimate is thus \(O_c(j/n^4+\xi)\).

For a nonbipartite graph (5) gives the leading functional \(1/N_n\) independently of the history. For a bipartite graph, every traversed head flips sides at each step; thus \(s_{y_0}=(-1)^i s_v\), \(s_u=-s_v\), and the factor \(1+(-1)^{L+2}s_{y_0}s_u=1+(-1)^j\) since \(i+L+3=j\). The actual odd length probability is zero identically. For eligible lengths the leading term is \(\kappa/N_n\), with the convention in §1. Incorporating (5),(6) and the survival loss, we obtain the uniform two-sided bound
\[
 \boxed{\ 
   \Pr(L_a=j)=\frac{\kappa}{N_n}
   +O_c\left(n^{-2}
         \left[\rho^L+\frac{(L+1)(B+1)}{n}
                          +\frac j{n^2}\right]+\xi\right)
    \quad(3\le j,\ 0\le L\le j-3,\ j\text{ eligible}).\ }         \tag{7}
\]
All terms preceding \(\xi\) may be multiplied by constants depending only on \(c\). In deriving (7) the \(1/n\) and \(L/n^2\) exceptional errors are absorbed by \((L+1)(B+1)/n\). For ineligible odd bipartite lengths the probability is exactly zero. A separate unconditional upper bound \(C_c n^{-2}+\xi\), without spectral mixing, follows from the ordinary two-final-target argument and is useful for the tails below.

## 3. Exposure bounds and the sharp expectation

Choose constants \(a_c,b_c>0\) sufficiently large (depending only on \(c\)); for example take \(a_c=16/c\) and \(b_c\ge100\). Put \(B_t=a_c t/n+b_c\ln n+3\). Stop before any local rotation passes half its degree. Before this stop each next specified head probability is at most \(4/(cn)\); the adaptive Bernoulli exponential bound, with \(\lambda=\ln2\), shows the probability a specified vertex receives more than \(a_c t/n+b_c\ln n+1\) incoming darts by a specified time is at most
\[
     \exp(4t/(cn)-(\ln2)(a_c t/n+b_c\ln n+1)).
\]
The same bound holds for the stopped process after assigning zero arrival indicators after stopping. For a single segment the number of fresh local queries is at most arrivals plus one. Pick \(T_0=\lfloor c n^2/(100a_c)\rfloor\); then for large \(n\), \(B_{T_0}+3<c n/2-2\). With \(b_c\) sufficiently large, a union bound over vertices and times \(t\le T_0\) gives conditional failure probability at most \(n^{-30}\) for the entire single segment started at any root, and the half-degree stop is never reached before closure or horizon on the good event. Thus in (7) for a single face and \(j\le T_0\) we may take \(B=B_j+3\) and \(\xi=n^{-30}\).

For completeness the same adaptive argument applies after a good history of at most \(r-1\) completed faces of lengths \(\le T\). Increase \(b_c\) to a constant \(b_{c,r}\) large enough that the conditional failure exponent is \(20r+20\) after the union bound. Each segment has bound \(b(t)=a_c t/n+b_{c,r}\ln n+3\) for its own arrivals and current queries; the previous good segment totals are at most \((r-1)b(T)\). For \(T\le T_0/r\), the sum \(r b(T)+3<c n/2-2\) eventually. Therefore the same conditional failure bound \(n^{-20r-20}\) holds for any actual previous good histories and root choice. This is an independent incremental-budget proof, not conditioning on a rare later face length. It justifies the hypotheses in §2.3 and all later successive experiments.

For the expectation take \(j\le T_0\), \(3\le j\) eligible, and choose
\[
 L_j=\min\left(j-3,\left\lceil\frac{\ln(n^2/j)}{|\ln\rho|}\right\rceil\right).
\]
If \(\rho=0\) replace it in this choice and in upper bounds by \(1/2\). This harmlessly ensures \(\rho\in(0,1)\). Then
\[
 \rho^{L_j}\le \rho^{j-3}+j/n^2,\qquad
       L_j+1\le C_\rho(1+\ln(n^2/j)).
\]
Use (7) and the exact dart identity \(\mathbb E F_{n,j}=j^{-1}\sum_{a}\Pr(L_a=j)\). Since \(N_n\le n^2\), the accumulated error in summing over eligible \(j\le T_0\) is at most a constant times
\[
 \sum_{j=3}^{T_0}
          \frac1j\left(\rho^{j-3}+j/n^2
              +(1+\ln(n^2/j))\left(j/n^2+\ln n/n\right)\right)
            +O(n^{-28}\ln n)=O_{c,\rho}(1).                        \tag{8}
\]
Indeed the exponentially decreasing series is summable, \(\sum_{j\le T_0}(1+\ln(n^2/j))/n^2=O(1)\) by comparison with the integrable function \(1+\ln(1/x)\) on \((0,1]\), and the term with \(\ln n/n\) is bounded by \(O((\ln n)^3/n)\). The main term is \(\kappa\sum 1/j\) over eligible lengths between 3 and \(T_0\), which is \(2\ln n+O_c(1)\) in both cases (in the bipartite case twice the harmonic sum over even indices). Lengths 1 and 2 do not occur, since the graph is loopless and every local rotation has degree at least two. Longer faces number at most \(N_n/T_0=O_c(1)\) deterministically. Finally \(\ln N_n=2\ln n+O_c(1)\). This proves (1) with its full bounded absolute error. The variable lookback length is important: using a fixed logarithmic mixing length at every \(j\) would not give the summable error in (8).

## 4. Mixed factorial moments in the growing length window

Fix any number \(r\) of successive faces and take \(T=T_n\) as in §1. For \(J_n\le j\le T_n\) choose \(L=\lceil(\ln n)^{1/4}\rceil\), which is no greater than \(j-3\) for sufficiently large \(n\). Use the conditional per-segment bounds of §3 with \(B\le r b(T_n)+3\). Since \(T_n/n^2\le e^{-(\ln n)^{1/4}}\), (7) gives for every eligible \(j\) in this window, every actual good previous history and every fresh root
\[
    \Pr(L_a=j)=\frac{\kappa}{N_n}(1+O_{c,\rho,r}(\epsilon_n)),    \tag{9}
\]
where \(\epsilon_n=o((\ln n)^{-A})\) for every fixed \(A>0\). For instance use a constant multiple of
\[
  \rho^{\lceil(\ln n)^{1/4}\rceil}
       +(1+(\ln n)^{1/4})\left(e^{-(\ln n)^{1/4}}+\ln n/n\right)
       +n^{-20r}.
\]
The additive conditional exposure failure is negligible after dividing by the leading order \(1/N_n\). The bound remains true if we require the segment to be good, because the difference of probabilities is at most its uniform conditional failure probability. By iterating over successive actual good histories, and bounding the probability of the first bad segment by \(r n^{-20r-20}\), for every list \((j_1,\ldots,j_r)\) in the eligible window the ordinary sequential face experiment has joint length probability
\[
      \left(\frac{\kappa}{N_n}\right)^r(1+O_{c,\rho,r}(\epsilon_n)).
                                                                  \tag{10}
\]
For the two tails (and any cutoffs \(T\le T_0/r\)), the upper bound alone from the two-target estimate gives instead \(C_{c,r}N_n^{-r}\) uniformly for all eligible lists of lengths between 3 and \(T\), with no lower cutoff required. We have used \(N_n\asymp_c n^2\) and summed the negligible first-bad event. These uniform estimates apply whether the root darts are subsequently fixed or selected uniformly from the remaining unvisited darts; we use the latter.

For disjoint length cells \(A_i\) in the eligible window, denote their counts by \(Z_i\) and \(\mu_i=\kappa\sum_{j\in A_i}1/j\). Equation (6) of [C] is the exact inverse size-bias identity for successive uniformly chosen roots: a fixed ordered list of distinct faces with lengths \(j_h\) is selected with probability \(\prod_h j_h/(N_n-\sum_{k<h}j_k)\) given the realized embedding. Multiplying the reciprocal and summing over specified length cells therefore yields the mixed factorial moment. Substitution of (10) and
\[
  \prod_{h=1}^r (N_n-\sum_{k<h}j_k)N_n^{-r}
                    =1+O_{c,r}(T_n/n^2)
\]
gives
\[
      \mathbb E\prod_i (Z_i)_{r_i}
                  =(1+O_{c,\rho,r}(\epsilon_n))\prod_i\mu_i^{r_i},
       \qquad \sum_i r_i=r,                                      \tag{11}
\]
enlarging \(\epsilon_n\) by another superpolylogarithmically small term if needed. The uniform joint upper bound instead gives \(\mathbb E\prod_i (Z_i)_{r_i}\le C_{c,r}\prod_i(\sum_{j\in A_i}1/j)^{r_i}\) for arbitrary eligible cells up to a cutoff \(T_0/r\), including small or mid-long lengths. This identity and bound treat each completed face exactly once, not each possible root once.

## 5. Centered moments, Poisson length cells and the functional limit

We give the transfer details to specify how the omitted short initial range, bipartite periodicity and final long faces are handled. The interval \([J_n,T_n]\) contains eligible lengths with total harmonic weight
\[
 \mu_n=\kappa\sum_{\substack{J_n\le j\le T_n\\j\ \mathrm{eligible}}}1/j
      =2\ln n-(\ln n)^{1/4}-O(\ln\ln n+1),
 \qquad |\mu_n-\lambda_n|=o(\sqrt{\lambda_n}).                     \tag{12}
\]
Uniformly in either parity convention the weighted harmonic sum up to a given threshold is \(\ln(\text{threshold})+O(1)\), since twice the sum over even indices equals the harmonic sum over half the threshold. Equation (11) at all fixed orders gives the corresponding count in this window the factorial moments of \(\operatorname{Poisson}(\mu_n)\) with relative error superpolylogarithmically small. The Stirling conversion and finite centered expansion of [C, §4] show the normalized ordinary centered moments converge to all normal moments: the error in each unnormalized centered moment of order \(r\) is \(O_r(\epsilon_n(1+\mu_n)^r)=o(1)\). The method of moments and bounded higher even moments give weak convergence and convergence of all positive absolute moments. For finite limiting harmonic cells the same mixed factorial formula proves the stated independent Poisson convergence, all mixed moments, and total variation on the finite-dimensional integer lattice exactly as in [C].

For each fixed integer \(r\ge1\), the number of omitted short faces of lengths \(3\le j<J_n\) has \(r\)-th moment \(O_{c,r}((1+\ln J_n)^r)\) by the uniform upper factorial bound in §4, converted to powers. Let \(Q_n=\lfloor T_0/r\rfloor\). The number of faces with \(T_n<j\le Q_n\) has \(r\)-th moment \(O_{c,r}((1+(\ln n)^{1/4})^r)\) from the same bound and the harmonic weight of that interval. The number with \(j>Q_n\) is deterministically at most \(N_n/Q_n=O_{c,r}(1)\). Combining these, the count of all omitted faces has \(L^p\) norm \(o(\sqrt{\lambda_n})\) for every fixed real \(p>0\) (choose integer \(r\ge p\)). Hence replacing the window count by the full count, and using (12) to center at \(\lambda_n\), preserves the normal distribution and all centered-moment limits by the [C, §5] argument. This proves the total-count result.

We also verify the hypotheses of the functional transfer in [C, §6]. For the window count truncated at \(N_n^t\) let \(C_n(t)\) be its cumulative count and \(H_n(t)\) its cumulative weighted harmonic expectation parameter (with the chosen eligibility convention). Uniformly over \(0\le t\le1\), harmonic sums and \(N_n\asymp_c n^2\) give
\[
    |H_n(t)-t\lambda_n|
               \le C_c + O(\ln J_n+(\ln n)^{1/4})
                         =o(\sqrt{\lambda_n}).                   \tag{13}
\]
Indeed \(\ln(\min(T_n,\lfloor N_n^t\rfloor))\) differs from \(t\lambda_n\) by at most \(\ln N_n-\ln T_n+O(1)=O_c((\ln n)^{1/4})\), and omitting lengths below \(J_n\) costs at most \(\ln J_n+O(1)\). Every harmonic increment \(H_n(t)-H_n(s)\) for \(0\le s<t\le1\) is at most \(\lambda_n(t-s)+C\), uniformly in either parity regime, because truncation only reduces increments and the eligible weighted harmonic function differs from \(\ln(\text{threshold})\) by an absolute constant. Thus all grid ingredients of [C, §6] apply: finite-dimensional mixed moments of disjoint increment cells match those of independent Poisson increments with superpolylogarithmically small error from (11); their means divided by \(\lambda_n\) converge, by (13), to the corresponding time differences. On the grid of mesh \(1/\lceil\lambda_n\rceil\), the centered fourth moment at two distinct grid times is bounded by a constant times the square of their time difference after normalization, using the Poisson formula \(h+3h^2\) and the \(O_{c,\rho}(\epsilon_n(1+\lambda_n)^4)\) centered-moment error. Piecewise linear interpolation extends this fourth bound to all times by splitting into at most three intervals and Minkowski, giving tightness in \(C[0,1]\). Each one-grid-bin count has all fixed moments bounded uniformly by (11), since its harmonic weight is bounded. A union bound at moment order \(q>2\) over \(O(\lambda_n)\) bins makes the maximum bin count \(o_{\mathbb P}(\sqrt{\lambda_n})\), so the continuous interpolation differs from the actual step process by a vanishing uniform error. These are exactly the argument and hypotheses of [C, §6.1–6.3]; no independence assumption is used for finite-\(n\) increments. The finite-dimensional and tightness conclusions yield the standard Brownian motion for the normalized window process centered by \(H_n(t)\). Finally the omitted face count above bounds the uniform difference between full and window processes, and (13) gives the uniform deterministic centering correction. This proves (2) including the endpoint.

## 6. Fixed-density random graph transfer

Let \(0<p<1\) be fixed. With probability \(1-e^{-\Omega_p(n)}\), the binomial graph on \(n\) vertices has every degree at least \(pn/2\) and every distinct pair of vertices at least \(p^2n/2\) common neighbors, for sufficiently large \(n\). This follows from the elementary binomial laws \(\operatorname{Bin}(n-1,p)\), \(\operatorname{Bin}(n-2,p^2)\), Chernoff lower-tail bounds and union over \(n+n(n-1)/2\) choices (one may loosen the constants to \(p/3,p^2/3\) without affecting the assertion). Positive common-neighbor counts imply connectivity for large \(n\).

On this event the two-step random walk has uniform minorization: for distinct \(y,u\),
\[
 P^2(y,u)=\sum_{x\in N(y)\cap N(u)}1/(d_y d_x)
                        \ge p^2/(2n).
\]
On the diagonal the same inequality holds from the degree estimate, since the sum over \(d_y\) neighbors gives at least \(1/n\). Hence \(P^2(y,\cdot)\) dominates \(\alpha\) times the uniform distribution on all \(n\) vertices, with \(\alpha=p^2/3>0\), uniformly in \(y\). Write \(P^2=\alpha J_n/n+(1-\alpha)Q\) for a stochastic matrix \(Q\) (here \(J_n\) is the all-ones matrix). Acting on real functions modulo constant functions, \(P^2\) contracts the oscillation seminorm \(\max f-\min f\) by factor at most \(1-\alpha\), because \(J_n f\) is constant and stochastic \(Q\) cannot increase oscillation. All eigenvalues of \(P\) are real by symmetry similarity. For any nonconstant eigenvector of \(P\), its oscillation is nonzero and the factor \(\lambda^2\) of \(P^2\) is bounded by \(1-\alpha\). Thus there is a uniform absolute gap \(\rho=\sqrt{1-\alpha}<1\) and no eigenvalue \(-1\). This verifies the theorem's deterministic structural hypothesis on the high-probability class, without an assumption of a random-matrix spectral norm estimate.

The theorem gives the sharp expectation and moment/functional limits conditional on any graph in this class, uniformly in the estimates used to prove them. In particular its centering satisfies \(\lambda_n=\ln N_n=\ln(pn^2)+O_p(1)\), because \(N_n\) lies between \(pn^2/2\) and \(n^2\). This bounded difference is negligible relative to the CLT scale and in the functional limit (one may replace \(N_n^t\) by \((pn^2)^t\): their logarithms differ by a bounded amount, and the preceding tightness and vanishing maximal-bin argument controls such a uniformly vanishing change in the rescaled log-time). On the exponentially rare exceptional graphs the number of faces under either of the indicated conventions is at most \(2|E|+n\le n^2+n\), a deterministic bound. Their contribution to the mean and to every fixed normalized moment is therefore negligible. For weak convergence of the whole count and the process a discarded event of vanishing probability is sufficient. This gives the joint graph-and-rotation conclusions, as well as the stated quenched high-probability version. At \(p=1\) they follow from [E,C] or directly from the general nonbipartite expansion theorem.

## 7. Sources and scope

[Er] Lluis Eriksson, *Face lengths in random embeddings of dense graphs*, ARR-2026-3GHCDVE02K8EKRZP v1 (December 24, 2026) and [v2](https://airr.science/papers/ARR-2026-3GHCDVE02K8EKRZP/versions/v2/ARR-2026-3GHCDVE02K8EKRZP-v2.pdf) (December 31, 2026), DOI 10.5281/zenodo.25838617. Actual v2 primary read: p. 1 Theorems 1–2, p. 2 equation (1), Theorem 3 and Corollary 4, and Theorems 10 and 12. Earlier orientable results and stronger homogeneous cumulant estimates take priority as detailed above.

[E] *Expected faces of random embeddings: logarithmic order for every dense graph and the sharp complete-graph asymptotic*, independently audited companion January 2, 2027, [immutable proof](https://github.com/blakestone-x/math/blob/ced033d73719c65c5c58f34a0aa0e31f78146653/Graph-Theory/StahlMauk-CampionLothHalaszMasarikMoharSamal-RandomGraphEmbeddings-DenseLogFaces-SharpCompleteGraphTwoConjectures-20270102/proof.md).

[C] *Total-face central limit theorem and logarithmic length Brownian process for random complete-graph embeddings*, independently audited January 2, 2027 companion, [immutable proof](https://github.com/blakestone-x/math/blob/030965494c3d3ad467013016813e080727ec5320/Graph-Theory/StahlMauk-CampionLothHalaszMasarikMoharSamal-RandomCompleteGraphEmbeddings-GlobalFaceCLT-AllCenteredMoments-LogLengthBrownianProcess-20270102/proof.md). The inverse size-bias formula and factorial-to-moment/grid transfer are credited and used as proved there. The new ingredient in the present paper is the conditional spectral mixing lookback of §2 and its summable error, including irregular degrees and periodic bipartite walks.

- Campion Loth, Halasz, Masařík, Mohar, Šámal, SODA 2024, DOI 10.1137/1.9781611977912.46, expanded arXiv:2211.01032v3. Their general \(G(n,p)\) conjecture covers more than fixed positive \(p\); no unrestricted sparse-regime claim is made.
- J. Campion Loth, EJC 122 (2024), 104019, DOI 10.1016/j.ejc.2024.104019, Theorems 6–7: local incident-face distribution and a large covered dart fraction in complete graphs, not the total face count of deterministic expanders.

We restrict throughout to simple input graphs, the orientable independent cyclic rotation model, and the precise uniform dense spectral hypothesis. No claims are made about arbitrary dense graphs lacking a uniform spectral gap, other than the separately proved logarithmic order from [E]; no arbitrary nonorientable model or changing-density threshold is inferred. The bipartite periodicity is explicitly included. Current source screen corrected after direct retrieval of [Er]: the preceding complete-graph and all-linear-minimum-degree expectation results and homogeneous CLT/Brownian results were already in [Er]. The earlier title/alias searches missed that record. Its main quantitative comparison requires cut quasirandomness; our spectral theorem includes nonquasirandom connected graphs with a uniform absolute gap (and periodic bipartite graphs), for which those conclusions are not supplied by that hypothesis. No claim about all changing p, first fixed-p result, first complete-graph result, or worldwide priority.

Cold mathematical review: root, prior, geometry, discovery each independently reconstructed the exact 33,136-byte mathematical draft. All HARD, including weighted common-neighbor forbidden deletion and y=u case, two-sided entrywise spectral smoothing, integrated killing/coupling error, parity, summable variable lookback, conditional mixed moments and omitted tails, Brownian grid, and fixed-p Doeblin/oscillation argument.
