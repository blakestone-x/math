# Total-face central limit theorem and logarithmic length Brownian process for random complete-graph embeddings

**Priority correction, January 2, 2027.** This manuscript is an independent derivation, not a first resolution. Lluis Eriksson, *Face lengths in random embeddings of dense graphs*, AIRR ARR-2026-3GHCDVE02K8EKRZP, v1 (December 24, 2026) and [v2, December 31, 2026](https://airr.science/papers/ARR-2026-3GHCDVE02K8EKRZP/versions/v2/), DOI [10.5281/zenodo.25838617](https://doi.org/10.5281/zenodo.25838617), predates this work. Theorem 1 gives a sharper complete-graph mean, variance and normal limit; Theorem 2 proves logarithmic order for every simple graph of linear minimum degree. Its quantitative cut-discrepancy Theorem 3, Corollary 4 and Theorem 10 provide factorial moment comparisons, cumulants, Poisson and Brownian process results. Theorem 12 gives Poisson fixed-length counts and ranked lengths under weaker cut discrepancy. See the versioned primary paper. We credit these antecedents and withdraw overlapping novelty claims; the mathematical arguments below are preserved as independent proofs. The earlier manuscript's historical open-question descriptions should be read subject to this correction.

January 2, 2027. Companion to the exact expectation theorem via successive face explorations. Candidate for cold audit.

## 1. Results and distinction from local distribution

In the uniform orientable rotation model of \(K_n\), write \(F_n\) for the total number of faces, \(F_{n,j}\) for the number of faces of length \(j\), and \(N=n(n-1)\) for the number of darts. Let \(\lambda_n=2\ln n\).

**Theorem 1.** The total face count satisfies
\[
 \frac{F_n-2\ln n}{\sqrt{2\ln n}}\ \Rightarrow\ \mathcal N(0,1).
\]
Every positive absolute moment and every nonnegative integer ordinary moment of the normalized variable converges to the corresponding moment of the standard normal. In particular
\[
     \operatorname{Var}(F_n)\sim2\ln n,\qquad
     \mathbb E F_n^p\sim (2\ln n)^p\quad(p>0).
\]
Euler's formula immediately gives the corresponding total genus central limit theorem, with centering \((2-n+\binom n2-2\ln n)/2\), scale \(\sqrt{2\ln n}/2\), and reflection of the normalized variable (irrelevant for a centered normal). This is the usual orientable genus of the whole graph, not the local genus at a vertex.

**Theorem 2.** The process
\[
       W_n(t)=\frac{\displaystyle\sum_{3\le j\le \lfloor n^{2t}\rfloor}F_{n,j}
                              -2t\ln n}{\sqrt{2\ln n}},\qquad 0\le t\le1,
                                                                  \tag{1}
\]
converges in distribution in Skorokhod \(D[0,1]\) (indeed via continuous interpolations with vanishing uniform error in probability) to a standard Brownian motion. In (1) there are no faces of length beyond \(N\), and empty sums are zero.

**Theorem 3 (finite length cells).** Set
\[
        T_n=\left\lfloor n^2\exp\big(-(\ln n)^{1/4}\big)\right\rfloor .
\]
For each fixed number of disjoint sets \(A_{i,n}\subseteq\{3,\ldots,T_n\}\), if the harmonic weights \(\mu_{i,n}=\sum_{j\in A_{i,n}}1/j\) converge to finite limits \(\mu_i\ge0\), then
\[
        \left(\sum_{j\in A_{i,n}}F_{n,j}\right)_i
                \Rightarrow (\operatorname{Poisson}(\mu_i))_i
\]
with independent limiting coordinates, including convergence of all fixed mixed moments and joint total variation on the integer lattice. In particular the counts of any fixed distinct lengths \(j\ge3\) converge jointly to independent Poisson variables with means \(1/j\). The assertion about finite harmonic cells does not claim joint total variation for the entire vector of all lengths up to \(T_n\).

The primary context is Campion Loth–Halasz–Masařík–Mohar–Šámal, arXiv:[2211.01032v3](https://arxiv.org/pdf/2211.01032), April 9, 2025, whose §9 (printed p.51, last paragraph before references) explicitly notes that higher moments of the total face count are widely open even for a complete graph. Our independently audited companion [E] proves the exact expectation \(\mathbb EF_n=2\ln n+O(1)\), and indeed an absolute-error pointwise face length estimate up to a small fixed multiple of \(n^2\). Here we extend the deterministic forbidden-successor charge to successive disjoint face explorations and control the mixed factorial moments on a growing range.

Campion Loth's published *Asymptotics of local face distributions and the face distribution of the complete graph*, EJC 122 (2024), 104019, DOI [10.1016/j.ejc.2024.104019](https://doi.org/10.1016/j.ejc.2024.104019), arXiv:2211.02774, Theorem 7 concerns only the number of faces incident with **one fixed vertex** and the fraction of darts belonging to such faces. That local count has a uniform-permutation-like law on \(n-1\) symbols. It is not the total count studied here; in particular the local law does not control the number of short faces avoiding that vertex. We credit it precisely as an important antecedent and make no novelty claim about that local distribution.

## 2. Sequential stopped explorations

For clarity we recall the exact local facts from [E]. The face permutation is
\(\Phi(u,v)=(v,\sigma_v(u))\), where each \(\sigma_v\) is an independently uniform cyclic permutation of its \(n-1\) neighbors. A partially revealed local cyclic permutation, with \(b<n-2\) arrows exposed, is a disjoint union of directed paths, including singleton paths. For a new input (terminal halfedge of one path), the successor is uniform among the \(n-2-b\) starts of other paths. This conditional law remains true for adaptive histories, because the arrows revealed are exactly the constraints on compatible local rotations.

An unused local output halfedge \(q\) starts one of the local paths; precisely its terminal halfedge is the forbidden fresh input for \(q\). If that terminal \(p\) differs from \(q\), then \(p\) has already appeared as the output of some revealed local arrow. In particular, in a face exploration, if at \(x\) the unused successor toward \(u\) is forbidden to an input from \(y\ne u\), the output dart \(x\to y\) must have been used before. This fact holds for any partial local rotations coming from the history, regardless of how many different face walks created those arrows.

Fix an integer \(r\ge1\), and a cutoff \(T\) with \(3\le T\le n^2/(1000r)\). Consider the following experiment. Pick a dart uniformly from all \(N\) darts, follow its face, and then pick another uniformly from darts outside that completed face. Continue for \(r\) faces, always excluding the previously completed faces. If one length exceeds \(T\), or all darts have been used before choosing \(r\) faces, define the experiment to fail the event that all \(r\) lengths are at most \(T\). We may stop each exploration at \(T\) steps if it has not returned by then. On events of interest at most \(rT<N\) darts are excluded, so a fresh root always exists.

We must treat the history of earlier completed faces as actual conditioning, not as independent new rotations. The procedure for picking a root from remaining darts depends only on the completed face walks (and independent root-selection randomness). Thus it supplies no extra restriction on compatible rotation tuples. Conditional on actual earlier roots and arrows, and even after fixing the next randomly chosen root, the law of the unexplored rotations is the same uniform law over compatible completions. Every dart of an earlier completed face appeared as both an input to the global face permutation and an output, including its root at the closing transition. As \(\Phi\) is a permutation, the orbit of a dart outside previous completed faces cannot meet them. Within the current face, before returning to its own root all darts traversed are distinct. Consequently every successive local query is fresh, and the current root is an unused output until the first closure of this current face. These facts justify importing the exact local constraints from [E] into this experiment.

### 2.1 Conditional exposure control

Let \(K_r\) be a sufficiently large fixed constant depending only on \(r\), for example \(K_r=1000(r+1)\), and set
\[
           b(t)=8t/n+K_r\ln n+2,\qquad b=b(T).
\]
Call the history through an already completed segment good if the incremental number of queries at every vertex, and the incremental number of used output darts entering every vertex, during that segment are at most \(b(t)\) at each time \(t\) of that segment. After \(i-1\) completed good segments the total previous number of arrows queried at any vertex, and the total used incoming darts at any vertex, are at most \((i-1)b\). The constants are chosen to include the possible initial query head of each segment.

Condition on any such actual good history, and any next remaining root. Stop the next segment if it reaches half the local degree at any vertex, or closes, or reaches \(T\). Before the half-degree threshold each next head has conditional probability at most \(4/n\), by the fresh-query law. Define future indicators to be zero after stopping. The same adaptive Bernoulli exponential bound as in [E] gives, for any fixed vertex and time \(t\),
\[
 \Pr(\text{segment arrivals}>8t/n+K_r\ln n+1)
 \le \exp(4t/n-(\ln2)(8t/n+K_r\ln n+1))
 \le n^{-K_r/2}.
\]
Take a union bound over at most \(n(T+1)\le n^3\) choices. Number of incremental queries at any vertex differs from incoming-dart arrivals by at most one. Thus with conditional probability at least \(1-n^{-20r-20}\), all these bounds hold throughout this stopped segment. Moreover for large \(n\)
\[
           (i-1)b+b=r b\le8rT/n+rK_r\ln n+2r<(n-1)/2-1.
\]
On this event the half-degree stop was never reached, so the same incremental bounds apply to the real segment until closure or cutoff. The probability of a bad next-segment exposure is at most \(n^{-20r-20}\), **uniformly over every conditioned good completed history and root**. This is why we keep separate per-segment budgets rather than conditioning on a rare global event after previous faces were closed. At any time of a good next segment the total number of used incoming darts and queried arrows per vertex is at most \((i-1)b+b(t)\le rb\).

### 2.2 Conditional length probabilities

Still fix a previous good history and any fresh root \(a=(u,v)\). The two final choices argument from [E] gives, for \(3\le j\le T\),
\[
 \Pr(L_a=j)
 \le (n-2-rb)^{-2}+n^{-20r-20}
 \le n^{-2}\left(1+C_r\left(\frac T{n^2}+\frac{\ln n}{n}\right)\right). \tag{2}
\]
In the first inequality, apply the conditional target bound separately at the two final transitions on all histories obeying the incremental exposure bound, adding the conditional failure probability. To make forward conditioning explicit, one may additionally stop as soon as an incremental bound is exceeded: on every transition still performed the asserted conditional target probability is valid, and traces that cross the incremental bound can contribute only the failure term. No conditioning on future goodness is required at any step.

For the corresponding lower bound, condition on an actual history through transition \(j-3\) of the current segment, surviving and obeying its past incremental bounds. From (2) or the coarse two-choice estimate, the probability it closed earlier is \(O_r(j/n^2)+n^{-10r-10}\). If \(y\) is the head at time \(j-3\), discard \(y=u\), a probability at most \(O(1/n)+n^{-20r-20}\) when \(j>3\), and impossible when \(j=3\) since \(y=v\). We use [E]'s exact three-transition mechanism, with total exposure including the earlier completed faces. Choose \(x\) at the next transition, excluding \(x=u,y\); the at most \(rb\) choices for which \(x\to u\) is already a used output; the at most \(rb\) choices for which it is unused but forbidden to input from \(y\) (then \(x\to y\) is a used output); and the one forbidden input at \(u\) for the unused current root output \(u\to v\). The count of used incoming darts applies across all the segments and is bounded by \(rb\) at each of \(u,y\). Thus a good \(x\) is chosen with probability at least \(1-(2rb+3)/(n-2-rb)\). The subsequent transitions \(x\to u\) and \(u\to v\) are allowed, fresh, and each selected with conditional probability at least \(1/n\). Updates at the three distinct vertices \(y,x,u\) do not interfere with the already checked local paths at the later vertices. None of the first two new darts can be the current root or any dart of an earlier closed face. This closes the new face at exactly \(j\).

As in [E], these lower and upper estimates give
\[
      \Pr(L_a=j)=n^{-2}(1+O_r(\varepsilon_n(T))),\qquad
      \varepsilon_n(T)=T/n^2+\ln n/n,                              \tag{3}
\]
uniformly in every past good completed history and root, for \(3\le j\le T\). The lower estimate uses only past-good histories; discarding failures is justified by the uniform conditional exposure bound. Since each current segment is bad with conditional probability at most \(n^{-20r-20}\), we may require its goodness as well in (3), changing the absolute probability by at most that amount. For the coarser fixed-fraction cutoff in §5 only the upper bound \(C_r n^{-2}\) is needed.

Iterating (3), and adding the small probability of ever encountering a bad segment, now gives, for every deterministic ordered list of allowed lengths \((j_1,\ldots,j_r)\in[3,T]^r\),
\[
  \Pr(L_1=j_1,\ldots,L_r=j_r)
        =n^{-2r}(1+O_r(\varepsilon_n(T)))                         \tag{4}
\]
whenever \(\varepsilon_n(T)\to0\). Here on the left the ordinary sequential root experiment is used, not the artificially good-conditioned experiment. Indeed the probability of these lengths and all good segments is the product of bounds (3) for a good length step, by integrating each over all actual previous good histories. The complementary probability is at most \(r n^{-20r-20}=o(n^{-2r}\varepsilon_n(T))\) by the uniform bound at the first bad segment. For \(T\) a small fixed multiple of \(n^2/r\) the same proof gives the uniform upper bound
\[
                   \Pr(L_1=j_1,\ldots,L_r=j_r)\le C_r n^{-2r}.      \tag{5}
\]
This includes any rare histories discarded by the good-event argument. Nothing in the proof asserts independence of consecutive face walks.

## 3. Exact size bias removal and mixed factorial moments

Suppose \(A_1,\ldots,A_s\) are disjoint sets of lengths in \(\{3,\ldots,T\}\) and write
\[
       Z_i=\sum_{j\in A_i}F_{n,j},\qquad
       \mu_i=\sum_{j\in A_i}1/j .
\]
For nonnegative integers \(r_i\) with sum \(r\), the product \(\prod_i(Z_i)_{r_i}\), with \((z)_q=z(z-1)\cdots(z-q+1)\), counts the ordered lists of \(r\) distinct faces with membership in the prescribed cells. Order the slots in groups indexed by \(i\); let \(A_{(h)}\) denote the prescribed cell of slot \(h\). Conditional on an entire realized embedding, the successive uniformly chosen roots select a particular ordered list of distinct faces of lengths \(j_1,\ldots,j_r\) with probability
\[
                    \prod_{h=1}^r\frac{j_h}{N-\sum_{k<h}j_k}.
\]
The numerator counts the possible roots of that face; the denominator counts all remaining darts. This statement is about the root selection **given** an embedding and does not use the conditional exposure argument. Multiplying its reciprocal exactly removes the size bias; summing over all such ordered lists and then averaging proves
\[
 \mathbb E\prod_{i=1}^s(Z_i)_{r_i}
  =\sum_{j_1\in A_{(1)},\ldots,j_r\in A_{(r)}}
       \Pr(L_1=j_1,\ldots,L_r=j_r)
            \prod_{h=1}^r\frac{N-\sum_{k<h}j_k}{j_h}.               \tag{6}
\]
If a list fails due to cutoff its corresponding contribution is zero. Because \(rT<N\), all denominators are positive in every list on the right. Distinct faces, rather than ordered roots of the same face, are counted exactly once after size bias removal.

For \(T=o(n^2)\), uniformly over all such lists,
\[
 \prod_{h=1}^r (N-\sum_{k<h}j_k)\, n^{-2r}
             =1+O_r(1/n+T/n^2).
\]
Use (4) in (6). It follows that, with implied constants depending only on \(r\) and independently of the length sets,
\[
 \boxed{\quad
     \mathbb E\prod_i(Z_i)_{r_i}
         =\left(1+O_r(\varepsilon_n(T))\right)\prod_i\mu_i^{r_i}.
       \quad}                                                     \tag{7}
\]
If any relevant cell is empty, both sides are zero exactly. If \(r=0\), both sides are one exactly. The error is genuinely relative for nonempty cells, however small the harmonic masses. For \(T\le n^2/(1000r)\) without \(\varepsilon_n(T)\to0\), (5),(6) give the upper bound
\[
                  \mathbb E\prod_i(Z_i)_{r_i}
                          \le C_r\prod_i\mu_i^{r_i}.               \tag{8}
\]
This is all the information needed for the longer-face moment estimates; in particular we do not assume a Poisson law up to fixed fractions of the full dart count.

## 4. Poisson cell laws and central limit theorem for the short count

Take \(T=T_n\) of §1. Then for every fixed \(r\) it lies in the permitted range eventually, and
\[
  \varepsilon_n:=\varepsilon_n(T_n)
          =O\big(e^{-(\ln n)^{1/4}}+\ln n/n\big)
                    =o((\ln n)^{-A}) \quad\text{for every }A>0.    \tag{9}
\]
Let \(Z_n=\sum_{j=3}^{T_n}F_{n,j}\), and set
\[
 \mu_n=\sum_{j=3}^{T_n}1/j
           =2\ln n-(\ln n)^{1/4}+O(1).
\]
For all fixed \(r\), (7) gives
\[
                \mathbb E(Z_n)_r=\mu_n^r+O_r(\varepsilon_n\mu_n^r). \tag{10}
\]
The factorial moments of a Poisson variable \(P_n\) of mean \(\mu_n\) are exactly \(\mu_n^r\). Converting powers into falling factorials by the finite Stirling identities, and expanding a centered power, shows for every fixed integer \(r\ge1\)
\[
 \left|\mathbb E(Z_n-\mu_n)^r
            -\mathbb E(P_n-\mu_n)^r\right|
                        \le C_r\varepsilon_n(1+\mu_n)^r=o(1).
\]
Indeed each product of a factor \(\mu_n^{r-k}\) from centering and a power/factorial moment of order at most \(k\) is \(O_r(\varepsilon_n(1+\mu_n)^r)\), and there are finitely many such terms. Thus normalized moments of \((Z_n-\mu_n)/\sqrt{\mu_n}\) agree with those of the standardizing Poisson variable up to an error tending to zero. That Poisson variable has limiting standard normal moments as can be seen from \(\exp(\mu_n(e^{t/\sqrt{\mu_n}}-1-t/\sqrt{\mu_n}))\), whose power series converges to \(\exp(t^2/2)\) uniformly near \(t=0\). The method of moments (normal law is determinate) proves normal convergence for the short count, and bounded higher even moments give convergence of every positive absolute moment. Since \(\mu_n/\lambda_n\to1\) and \(|\mu_n-\lambda_n|=o(\sqrt{\lambda_n})\), the same statements hold with centering and scaling at \(\lambda_n=2\ln n\).

For disjoint cells of finite limiting harmonic masses, (7) immediately gives convergence of every fixed mixed factorial moment to that of the independent Poisson vector. Mixed ordinary moment convergence follows by finite conversion, and distributional convergence follows from the multivariate method of moments or the finite-dimensional Cramér–Wold criterion (each linear combination of independent Poisson variables has finite exponential moments and hence is determinate). In particular the joint probability of every particular lattice point converges, by weak convergence and taking neighborhoods of that point of radius less than \(1/2\). Tightness then gives total variation convergence on the finite-dimensional countable lattice, by splitting into a fixed finite box and its complement. This proves Theorem 3 without an unwarranted assertion about all length counts simultaneously.

## 5. All centered moments of the full count

It remains to transfer not only weak convergence but also the centered moment asymptotics from the short count to the total. A bound on the expected number of longer faces alone would give only convergence in probability after normalization. We need corresponding bounds for every moment.

Fix a positive integer \(r\), and take \(Q_n=\lfloor n^2/(1000r)\rfloor\). For sufficiently large \(n\), \(T_n<Q_n\). Let
\[
             Y_n=\sum_{T_n<j\le Q_n}F_{n,j}.
\]
The length cell in this formula has harmonic mass
\[
     \sum_{T_n<j\le Q_n}1/j
            \le C_r+(\ln n)^{1/4}.
\]
Using (8) at each order \(1,\ldots,r\) (with the same cutoff \(Q_n\), which is allowed for every such order) shows
\[
               \mathbb E Y_n^r=O_r(1+(\ln n)^{r/4}).              \tag{11}
\]
All faces longer than \(Q_n\) number at most \(N/Q_n=O_r(1)\) deterministically. Consequently the full missing count \(R_n=F_n-Z_n\ge0\) satisfies
\[
                    \mathbb E R_n^r=O_r(1+(\ln n)^{r/4}).         \tag{12}
\]
This argument does not merely use Markov's inequality on the known total expectation; it controls the number of mid-long faces by the joint conditional exploration upper bound. For arbitrary real \(p>0\), choose an integer \(r\ge p\) and apply the elementary \(L^r\) to \(L^p\) comparison to obtain
\[
                     \|R_n/\sqrt{\lambda_n}\|_{L^p}\to0.        \tag{13}
\]
We can therefore add \(R_n\) to the normalized short count without affecting its distribution or any positive absolute moment. For \(p\ge1\) this follows from the triangle inequality for \(L^p\) norms, and for \(0<p<1\) use \(\big||x|^p-|y|^p\big|\le |x-y|^p\). Signed integer moments converge as well (weak convergence and bounded higher even moments, or the algebraic difference of powers and Hölder's inequality). This proves Theorem 1 including the variance asymptotic, since the normalized first moment tends to zero and the normalized second moment to one. For the raw positive moment assertion write \(F_n/\lambda_n=1+(F_n-\lambda_n)/\lambda_n\); the normalized fluctuation bounds imply convergence to one in every \(L^p\), as needed. Euler's formula supplies the genus statement.

## 6. Brownian process in logarithmic length

We prove Theorem 2 rather than infer it merely from a one-dimensional central limit theorem. Define the truncated cumulative count
\[
 C_n(t)=\sum_{3\le j\le \min(T_n,\lfloor e^{\lambda_n t}\rfloor)}F_{n,j},
 \qquad
 H_n(t)=\sum_{3\le j\le \min(T_n,\lfloor e^{\lambda_n t}\rfloor)}1/j .
\]
The process \(C_n(t)\) is a right-continuous step function. Because harmonic sums satisfy \(H_m=\ln m+O(1)\), including the finitely small cases separately, uniformly for \(0\le t\le1\),
\[
 H_n(t)=\min(\lambda_n t,\ln T_n)+O(1),\qquad
             \sup_t |H_n(t)-\lambda_n t|=O((\ln n)^{1/4}+1).      \tag{14}
\]
Set \(\widetilde W_n(t)=(C_n(t)-H_n(t))/\sqrt{\lambda_n}\).

### 6.1 Finite-dimensional distributions

For any fixed time partition \(0=t_0<\cdots<t_s\le1\), let \(U_{i,n}=C_n(t_i)-C_n(t_{i-1})\) and \(\Delta_i=H_n(t_i)-H_n(t_{i-1})\). These are counts in disjoint length cells and their harmonic weights. For every fixed mixed factorial moment their values agree with those of independent Poisson variables of means \(\Delta_i\), with the relative error (7),(9). Since \(0\le\Delta_i\le O(\lambda_n)\), every fixed ordinary mixed moment after centering and division by the appropriate power of \(\sqrt{\lambda_n}\) differs from its independent-Poisson counterpart by a quantity tending to zero: convert each power to finitely many falling factorials and expand the centering, bounding the total error by \(C_r\varepsilon_n(1+\lambda_n)^r\) even before normalization. By (14), \(\Delta_i/\lambda_n\to t_i-t_{i-1}\). The independent normalized Poisson increments converge in all fixed moments to the independent centered normal increments of variances \(t_i-t_{i-1}\). The multivariate method of moments gives convergence of \((\widetilde W_n(t_i))_i\) to the standard Brownian finite-dimensional distributions. When \(t_s=1\), the missing final deterministic harmonic mass in (14) divided by \(\lambda_n\) still tends to zero.

### 6.2 Uniform fourth moment bound on a deterministic grid

Let \(m_n=\lceil\lambda_n\rceil\) and grid \(t_k=k/m_n\), \(0\le k\le m_n\). For two distinct grid points \(s<t\), their time difference is at least \(1/m_n\). The harmonic difference \(h=H_n(t)-H_n(s)\) satisfies \(0\le h\le \lambda_n(t-s)+C\), by the harmonic sum bound and the truncation (which only reduces increments). Thus \(h\le C'\lambda_n(t-s)\) on this grid.

Apply (7) for orders up to four to the single increment cell. Its centered fourth moment differs from the Poisson centered fourth moment \(h+3h^2\) by at most \(C\varepsilon_n(1+h)^4\) (expand the fourth power and use the exact finite falling-factorial identities). In particular, using \(h\le O(\lambda_n)\) and (9), for all sufficiently large \(n\),
\[
\begin{split}
  \mathbb E|\widetilde W_n(t)-\widetilde W_n(s)|^4
  &\le \lambda_n^{-2}\big(h+3h^2+C\varepsilon_n(1+\lambda_n)^4\big)\\
  &\le C''|t-s|^2 .                                             \tag{15}
\end{split}
\]
For the last step use \(\lambda_n(t-s)\ge\lambda_n/m_n\ge1/2\), and \(\varepsilon_n(1+\lambda_n)^4=o(1)\). If the increment cell is empty the random increment is zero and (15) remains true.

Let \(V_n\) be the piecewise linear interpolation of \(\widetilde W_n\) at these grid points. It starts at zero. Bound (15) extends to all real \(s,t\in[0,1]\) for \(V_n\), with a possibly larger universal constant. Within a single grid interval of width \(\delta=1/m_n\), an increment of length \(a\le\delta\) is \(a/\delta\) times the full grid increment, so its fourth moment is at most \(C(a/\delta)^4\delta^2\le C a^2\). For an arbitrary interval, split it into the two partial grid intervals at its ends and the whole grid interval between them (one or more consecutive full intervals), omitting empty pieces. The total is a sum of at most three increments, each with \(L^4\) norm at most \(C^{1/4}\sqrt{\text{length}}\), by either the preceding bound or (15). Minkowski and Cauchy–Schwarz give \(L^4\) norm at most \(C^{1/4}\sqrt{3|t-s|}\), proving the claimed fourth moment bound. The usual uniform Kolmogorov tightness criterion for continuous processes on a compact interval now implies tightness of \(V_n\) in \(C[0,1]\): the fourth exponent gives a power \(2>1\), and the initial value is fixed. This argument uses only fourth moments of genuine grid increments, not an assertion of independent increments within a finite \(n\) process.

### 6.3 Maximal grid error and endpoint transfer

Let \(D_{k,n}=C_n(t_{k+1})-C_n(t_k)\ge0\) be each grid-bin count. Its harmonic mass is uniformly bounded because the grid width is \(1/m_n\), hence \(\lambda_n/m_n\le1\), and the harmonic sum increments obey the preceding bound. By (7) and finite factorial-to-power conversion, for any fixed integer \(p\ge1\), \(\sup_{k,n}\mathbb E D_{k,n}^p=O_p(1)\) for sufficiently large \(n\). Markov and a union bound over \(m_n\) bins give, for every \(\eta>0\) and fixed integer \(p>2\),
\[
       \Pr\left(\max_k D_{k,n}>\eta\sqrt{\lambda_n}\right)
              \le C_p m_n/(\eta^p\lambda_n^{p/2})\longrightarrow0.
\]
Both cumulative functions \(C_n,H_n\) are nondecreasing. Within a grid interval their individual deviations from their values at either endpoint are bounded by the full count increment \(D_{k,n}\) and the uniformly bounded harmonic increment, respectively. Hence
\[
                  \sup_t |V_n(t)-\widetilde W_n(t)|\to0
                       \quad\text{in probability}.               \tag{16}
\]
Tightness of the continuous interpolations and the already proved Brownian finite-dimensional convergence now give \(V_n\Rightarrow B\), standard Brownian motion, in \(C[0,1]\); the finite-dimensional law determines the only possible continuous subsequential limit. Equation (16) implies \(\widetilde W_n\Rightarrow B\) in \(D[0,1]\) with its usual Skorokhod topology, since uniform difference tending to zero in probability is stronger than the corresponding Skorokhod distance condition.

Finally the difference between the actual cumulative count in (1) and its truncated version \(C_n(t)\) is nonnegative and bounded for all \(t\) by \(R_n=F_n-Z_n\). By (13) it is negligible in probability uniformly after normalization. The difference between the deterministic centerings is negligible uniformly by (14). Thus \(W_n-\widetilde W_n\) has vanishing uniform norm in probability, and Theorem 2 follows. No face-count independence across finite \(n\) lengths or across finite \(n\) walks was used.

## 7. Sources and limitations

[E] *Expected faces of random embeddings: logarithmic order for every dense graph and the sharp complete-graph asymptotic*, January 2, 2027, independently audited [companion manuscript (immutable)](https://github.com/blakestone-x/math/blob/ced033d73719c65c5c58f34a0aa0e31f78146653/Graph-Theory/StahlMauk-CampionLothHalaszMasarikMoharSamal-RandomGraphEmbeddings-DenseLogFaces-SharpCompleteGraphTwoConjectures-20270102/proof.md). The basic deferred rotations and three-transition forbidden-successor mechanism, and the total mean theorem, are from this companion. We explicitly reprove the new conditional history and mixed factorial estimates required here.

- Campion Loth, Halasz, Masařík, Mohar, Šámal, SODA 2024, DOI 10.1137/1.9781611977912.46, expanded arXiv:2211.01032v3. Actual §9 last paragraph records higher moments as a major further open direction, even for complete graphs.
- J. Campion Loth, EJC 122 (2024), 104019, DOI 10.1016/j.ejc.2024.104019, actual Theorem 7 local incident-face count and large covered dart fraction; not the total-count or logarithmic length process result.
- Related classical genus central limit theorems for random chord diagrams and random polygon gluings concern different embedding models and are not being claimed as new.

The results concern all faces of a uniformly random orientable embedding of the fixed complete graph; they do not give a limit law for individual macroscopic face proportions, a uniform full permutation cycle law, or any assertion for nonorientable embeddings. The truncation for the factorial asymptotics is explicitly submacroscopic; the full normal and Brownian statements come from the quantitative control of the omitted counts, not from assuming that the remaining macroscopic cycles are uniform.

Current source gate: direct Campion Loth EJC 2024 Theorems 6–7 and 15 checked, and expanded arXiv:2211.01032v3 Section 9 printed p.51 directly identifies total-count higher moments as open. Focused January 2, 2027 searches on global complete-graph genus/face central limit theorem, variance, rotation model and logarithmic length Brownian process found no exact global or functional theorem; the EJC local result and random graphs on prescribed surfaces are different. Fresh raw WRS 14,045/AIRR 5,383 embedding/face and author aliases did not contain matching results; own full canonical tree at a3e9704 and parent release gate show only the pinned expectation theorem in this lane. Scoped screen, not exhaustive proof of priority.

Independent cold mathematical review: root, prior and geometry independently checked exact 28,838-byte mathematical draft, including conditional compatible completions across completed face histories, rare-first-bad event errors relative to joint length probabilities, exact size bias removal, mid-long cutoff and centered moment control, grid fourth-moment and maximal-bin Brownian tightness. All HARD, no identified gap.
Discovery independently returned HARD on the same exact 28,838-byte mathematical draft: verified successive histories, size bias, centered moments, mid-long bounds and full Brownian grid tightness. Final peer group all four HARD.
