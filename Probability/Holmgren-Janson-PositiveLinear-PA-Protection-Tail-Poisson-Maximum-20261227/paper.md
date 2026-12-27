# Positive linear preferential attachment: exact factorial protection tail and all maximum windows

**Candidate, 27 December 2026.** Independent audits and refreshed priority required. Same broad Holmgren–Janson protection project, a distinct model extension, no extra named-problem count.

## 1. Model, statements, and prior

The rooted increasing tree grows by choosing an existing vertex with probability proportional to \(a+b d_v\), where \(d_v\) is its outdegree, \(a>0,b>0\) are fixed. Set
\[
\delta=b/(a+b)\in(0,1),\quad q=1-\delta,\quad
w_j=q+\delta j.
\]
Total normalized attachment weight at size \(n\) is \(N=n-\delta\); a fringe of size \(m\) has total weight \(m-\delta\). The plane-oriented recursive tree is \(a=b\), i.e. \(\delta=q=1/2\). All statements below use distance to the nearest **descendant** leaf, not the undirected graph rank of Stepanyants et al. (2026). The strictly negative slope bounded offspring models, including binary search trees, are not covered; neither are superlinear weights.

Holmgren–Janson, *Fringe trees, Crump–Mode–Jagers branching processes and m-ary search trees*, arXiv:1601.03691 (published Probability Surveys), Example 6.4 gives the exact linear preferential attachment family and its CMJ representation; §10 defines protection and limiting fringe rank. https://www2.math.uu.se/~svantejs/papers/sj306.pdf printed pp30–32,54. General fixed-size fringe limits and preferential-attachment fixed-type multivariate CLTs are prior: Holmgren, Janson, Šileikis, EJC 24(2), P2.51 (2017), https://www.combinatorics.org/ojs/index.php/eljc/article/view/v24i2p51 . Gołębiewski–Klimczak, *Protection Number of Recursive Trees*, ANALCO2019 pp45–53, DOI10.1137/1.9781611975505.5, studies root protection distributions for plane-oriented and non-plane recursive trees; abstract verified, full scope unavailable. We explicitly do not claim novelty for those root distributions or basic increasing-tree recursions. The 2024 Heuberger–Selkirk–Wagner paper on maximum protection is for simply generated conditioned Galton–Watson trees, a distinct model. No exact all-positive-slope growing extremal theorem found by conventional source searches; internal current default-branch search for preferential attachment protection, exact ANALCO DOI, and protection rank preferential attachment all returned no matches. Specialist full catalogs not exhaustively accessed. No first-priority assertion.

For vertex \(v\), let \(K(v)\) be its descendant protection number. For random size-\(n\) tree define \(M_n=\max_v K(v)\), \(C_{n,k}=\#\{v:K(v)\ge k\}\), and let \(P_k\) be the limiting expected fraction of such vertices. Define
\[
\mu_m=\frac{q^m\Gamma(q)}{\Gamma(m+2-\delta)},\qquad
\lambda_{n,k}=(n-\delta)\mu_{k+1}.
\]

**Theorem (candidate).**
(i) As \(k\to\infty\),
\[
P_k=\mu_{k+1}(1+O(k^{-1}))
=\frac{q^{k+1}\Gamma(q)}{\Gamma(k+3-\delta)}(1+O(k^{-1})).
\]
(ii) If \(k=k(n)\to\infty\) and \(\lambda_{n,k}\) is bounded, \(C_{n,k}\) is asymptotically Poisson with this parameter in total variation.
(iii) For every sequence \(k(n)\to\infty\), regardless of whether the parameter is bounded,
\[
{\mathbb P}(M_n<k)=e^{-\lambda_{n,k}}+o(1).
\]
Consequently \(M_n/(\log n/\log\log n)\to1\) in probability, and there is a deterministic integer sequence \(h_n\) such that \(M_n\in\{h_n,h_n+1\}\) with probability tending to one. This gives every integer maximum window, with a sharp first-order parameter. No claim of fixed additive centering convergence across all n.

## 2. Increasing-tree recursion and uniform asymptotic

For each increasing unordered labelled rooted tree \(T\), assign weight \(\prod_{v}\prod_{j=0}^{d_v-1}(q+\delta j)\) (empty product one). Every parent sequence produces exactly one increasing labelled tree and its probability is this weight divided by the deterministic product \(\prod_{j=1}^{n-1}(j-\delta)\). The weighted exponential generating function of all nonempty trees is therefore
\[
T_0(x)=\sum_{m\ge1}\frac{\Gamma(m-\delta)}{\Gamma(q)m!}x^m
=\frac{1-(1-x)^\delta}{\delta}.
\]
Set \(U_0=\delta T_0=1-(1-x)^\delta\); for k≥1 set \(U_k\) equal to the same weighted EGF restricted to trees with root protection at least k, multiplied by \(\delta\).

The increasing-tree root-removal rule gives
\(T_{k+1}'=\phi(T_k)-1\), where
\[
\phi(t)=\sum_{j\ge0}\frac{t^j}{j!}\prod_{\ell=0}^{j-1}(q+\delta\ell)
=(1-\delta t)^{-q/\delta}.
\]
Indeed removing the smallest root partitions the other labels into unordered child blocks, each satisfying protection at least k; requiring a nonleaf root removes the empty child list. Hence
\[
U_{k+1}'(x)=\delta[(1-U_k(x))^{-q/\delta}-1],\quad U_{k+1}(0)=0 .
\]
In particular \(U_1(x)=U_0(x)-\delta x\), so \(U_1(1)=q<1\). Coefficients are nonnegative, each \(U_k\) decreases coefficientwise in k, and first nonzero term is \(\delta q^k x^{k+1}/(k+1)!\), the unique rooted path. Set \(D_k=U_k(1)\), finite for k≥1.

Write \(Lh(x)=\int_0^x h\). The function \(F(u)=\delta[(1-u)^{-q/\delta}-1]\) satisfies \(F'(0)=q\), and on the compact interval [0,q] has \(0\le F(u)-qu\le C u^2\) with C finite. Thus \(D_{k+1}\le C_1 D_k/(k+2)\), using \(U_k(x)\le D_k x^{k+1}\). So \(\sum D_k<\infty\). For
\(A_k=\sup_{0<x\le1}(k+1)!U_k(x)/(\delta q^k x^{k+1})\),
\(F(u)\le q u(1+C_2 D_k)\) when \(u\le D_k\), and integration yields \(A_{k+1}\le A_k(1+C_2D_k)\). Since \(A_1<\infty\), all \(A_k\) uniformly bounded.

Now \(U_{k+1}=q L U_k+R_k\) with \(0\le R_k\le C_3 q^{2k}x^{2k+3}/[(k+1)!^2(2k+3)]\). Unrolling from k=1,
\[
U_k=q^{k-1}L^{k-1}U_1+\sum_{i=1}^{k-1}q^{k-1-i}L^{k-1-i}R_i.
\]
Since \(U_1=\delta q x^2/2+O(x^3)\) uniformly on [0,1] (positive coefficients with finite sum), first term equals \(\delta q^k x^{k+1}/(k+1)!+O(q^k x^{k+2}/(k+2)!)\), constants depending on fixed \(\delta\). Each normalized remainder after division by \(\delta q^k x^{k+1}/(k+1)!\) is bounded by
\[
C_4 q^{i-1}\binom{2i+2}{i+1}\frac{(k+1)!}{(k+i+2)!}
\le C_5 \frac{(4q)^i}{(k+2)^{i+1}}.
\]
The sum is \(O(k^{-2})\) for large k. Thus uniformly for \(x\in(0,1]\)
\[
U_k(x)=\frac{\delta q^k x^{k+1}}{(k+1)!}(1+O(k^{-1})).
\]
The constants may depend on the fixed slope; no parameter-uniform limit at the degenerate edges is claimed.

## 3. Exact finite fringe means and limiting protection tail

For \(1\le m<n\), the expected number of size-m fringe subtrees is
\[
(n-\delta)\nu_m,\quad \nu_m=\frac{q}{(m-\delta)(m+1-\delta)}.
\]
This standard fringe size formula also follows directly. A fringe of size m is hit with probability \((m-\delta)/(n-\delta)\); on hitting it, its size increases by one. For m=1 there is one new singleton per insertion, and loss probability \(q/(n-\delta)\) per old singleton. The mean recurrence on n>m is satisfied by the displayed formula, using \((m+1-\delta)\nu_m=(m-1-\delta)\nu_{m-1}\) for m>1 and \((1+q)\nu_1=1\). At n=m+1, the only possible size-m fringe root is vertex2; all further insertions chose its component with telescoping probability \(\prod_{j=2}^m(j-1-\delta)/(j-\delta)=q/(m-\delta)\), exactly matching the formula. This also covers m=1,n=2.

Conditional on a given nonroot fringe's size and membership history, its internal growth is the same preferential attachment rule, because its aggregate hit probability depends only on its size and a hit selects its vertices proportionally to their normalized weights. Thus its shape conditional on size m is the size-m tree law. Let \(p_{k,m}\) be probability its root has protection ≥k. Then \(P_k=\sum_m \nu_m p_{k,m}\), because for finite n the nonroot expectation is \((n-\delta)\sum_{m<n}\nu_m p_{k,m}\) and the root contributes at most one. The series \(\sum_m\nu_m=1\).

The coefficient of \(U_k\) at \(x^m\) equals \(\delta\Gamma(m-\delta)p_{k,m}/[\Gamma(q)m!]\). The beta identity gives
\[
P_k=\frac{q}{\delta}\int_0^1U_k(x)(1-x)^{q-1}dx.
\]
This identity follows from nonnegative summation and \(\int_0^1x^m(1-x)^{q-1}dx=m!\Gamma(q)/\Gamma(m+1+q)\). Apply the uniform normalization to obtain \(P_k=\mu_{k+1}(1+O(1/k))\).

The minimal size for k-protection is k+1, and at this size the fringe must be a path. Its probability conditional on size m equals \(\prod_{j=1}^{m-1}q/(j-\delta)=q^{m-1}\Gamma(q)/\Gamma(m-\delta)\), so its expected empirical density is \(\mu_m\). Thus the expected number of **nonroot** k-protected vertices not of the minimal path type is at most \((n-\delta)(P_k-\mu_{k+1})=O(\lambda_{n,k}/k)\) whenever k+1<n.

## 4. All growing path counts via exact tuple recurrence

Let \(Z_m(n)\) be the number of fringe subtrees that are paths of exactly m vertices, including the root if applicable. For an ordered list of r sizes \(\mathbf m=(m_1,\ldots,m_r)\), let \(C_{\mathbf m}(n)\) count ordered tuples of pairwise vertex-disjoint such fringe paths of the specified sizes. This definition, crucially, excludes nested fringes when sizes differ; equal-size distinct fringes are automatically disjoint. Let \(C_\emptyset=1\), \(S=\sum_i m_i\), \(A=S-r\delta\), \(N=n-\delta\). Define deterministic normalized means
\[
X_{\mathbf m}(n)=\frac{\mathbb E C_{\mathbf m}(n)}{\prod_i\mu_{m_i}}.
\]

Each old tuple survives one insertion exactly when attachment is outside its union, of mass A. A newly formed path of size \(m_i\ge2\) arises only by extending the tip of an old size \(m_i-1\) path, with tip weight q (any other insertion cannot turn an old nonpath into a path). Other tuple fringes cannot change unless hit; disjointness ensures they survive this extension, and the preceding tuple is uniquely determined. For \(m_i=1\), the new vertex is a new singleton; this forms a disjoint tuple iff the attachment was outside all other specified fringe paths, with mass \(A-q\). There cannot be two new tuple paths caused by one insertion: every newly formed fringe path contains the new vertex, hence two would intersect. Thus conditional expectation and the ratio \(\mu_{m-1}/\mu_m=(m+1-\delta)/q=(m+q)/q\) give the exact recurrence for \(n\ge S\):
\[
X_{\mathbf m}(n+1)=
(1-A/N)X_{\mathbf m}(n)
+\sum_{i:m_i\ge2}(m_i+q)X_{\mathbf m-e_i}(n)/N
+\sum_{i:m_i=1}(1+q)(1-(A-q)/N)X_{\mathbf m\setminus i}(n).
\]
All coefficients nonnegative in this range. The singleton term uses \(\mu_1=1/(1+q)\).

For each fixed r we show uniformly over positive tuple sizes and \(n\ge S\)
\[
|X_{\mathbf m}(n)-N^r|\le C_r S^2 N^{r-1}.
\]
Here and below constants depend on fixed \(\delta\). Empty tuple is exact. Choose \(C_r\ge C_{r-1}\). At n=S and r≥2, there is no disjoint tuple covering the whole tree: the member containing the global root would contain all vertices. Hence X=0, and the bound holds. At r=1,n=m=S the only possible path is the whole tree and its probability divided by \(\mu_m\) is \((m-\delta)(m+1-\delta)/q=O(S^2)\), also consistent. These initial bounds are uniform.

For the induction over n and total size (using already established smaller r as needed), insert the leading predictions N^r for tuples of length r and N^{r-1} for length r−1 into the recurrence. If s is the number of singleton sizes, then
\[
\sum_{i:m_i\ge2}(m_i+q)+(1+q)s=A+r.
\]
The resulting expression is \(N^r+r N^{r-1}-(1+q)s(A-q)N^{r-2}\), differing from \((N+1)^r\) by at most \(K_r(S+1)N^{r-2}\). This includes r=1 (binomial remainder zero), and small N≥q is harmless with constants depending on q. The term A−q is nonnegative when s>0.

The propagated absolute error, using induction for all subtuples of total size S−1, is at most
\[
 C_r (1-A/N)S^2 N^{r-1}
 + C_r (A+r)(S-1)^2 N^{r-2},
\]
where the singleton coefficient \(1-(A-q)/N\le1\) was enlarged to one. Rearranging gives
\[
 C_r S^2 N^{r-1}+C_r[r S^2-(2S-1)(A+r)]N^{r-2}.
\]
Subtract from the desired \(C_r S^2(N+1)^{r-1}\) and use \((N+1)^{r-1}\ge N^{r-1}+(r-1)N^{r-2}\). The available gap is at least
\[
C_r[(2S-1)(A+r)-S^2]N^{r-2}.
\]
Since \(A+r=S+rq\), the bracket is \(S^2-S+(2S-1)rq\), positive even at S=1 and bounded below by a positive constant times \(S+1\) uniformly in S≥1 for fixed q,r≥1. Choose \(C_r\) large enough to dominate the leading residual and base case. This closes induction (all subtuples have total size smaller, and for the same tuple n increases). The bound is proved.

For \(\mathbf m=(m,\ldots,m)\), exact equality \(C_{\mathbf m}(n)=(Z_m(n))_{\underline r}\) now gives for fixed r
\[
\mathbb E (Z_m(n))_{\underline r}
=[(n-\delta)\mu_m]^r[1+O_r(m^2/n)]
\]
uniformly whenever \(rm\le n\) and \(n\ge2\), with the error statement particularly strong at m=o(\sqrt n). No unproved transfer from fixed fringe CLTs to growing patterns is used.

If m→∞ and \(\lambda=(n-\delta)\mu_m\) tends to a finite limit, then either m=o(\sqrt n) and factorial moment convergence implies Poisson convergence, or along m≥c√n the parameter vanishes by factorial decay, and the expectation (exact for m<n) or the whole-path probability for m=n yields convergence to zero. For m>n, count identically zero. Along bounded-parameter sequences this proves total variation convergence to Poisson(\(\lambda\)) by the subsequence principle: any subsequence of parameters has a convergent subsubsequence, and convergence on the nonnegative integers implies total variation to the fixed limiting distribution. For \(\lambda\to\infty\), Stirling gives \(m=O(\log n/\log\log n)\), and the first and second factorial moments imply \({\rm Var}(Z_m)/({\mathbb E}Z_m)^2\to0\). Hence a path exists with probability tending to one.

## 5. Global root, maximum and count

Need one extra point: the global root is excluded from finite fringe means, and its protection may not be replaced by a generic fringe law. We show its protection ≥2 probability tends to zero. The root child degree tends to infinity a.s.: at each next insertion probability of choosing root is at least \(q/(n-\delta)\), and the conditional probability of no such choice over any sufficiently long future interval is bounded by the corresponding product of deterministic failure probabilities, tending to zero. Thus infinitely many root child insertions occur a.s.

Fix \(0<\varepsilon<1/2\) and start at \(n_0=\lfloor(1-\varepsilon)n\rfloor\). Conditional on the tree at n0, probability of no root child birth before n is bounded by
\(\exp[-(q+\delta d_{\rm root}(n_0))\sum_{j=n_0}^{n-1}(j-\delta)^{-1}]\to0\)
a.s., since the sum tends to a positive constant and \(\delta>0\). Let \(\tau\) be the first subsequent root child birth, if any. Conditional on the history at that stopping time, the child has zero descendants. The probability it ceases to be a leaf by n is at most \(q\sum_{j=n_0}^{n-1}(j-\delta)^{-1}\) by its leaf attachment weight and a union bound over first hits. Consequently
\(\limsup_n{\mathbb P}(K(\text{root})\ge2)\le q\log(1/(1-\varepsilon))\).
Let \(\varepsilon\downarrow0\). This proves the required root exclusion, uniformly for any sequence k≥2.

For bounded \(\lambda_{n,k}\), the expected excess nonroot count beyond minimal paths is \(O(\lambda_{n,k}/k)\) when k+1<n, and zero otherwise; the root event is negligible. Therefore \(C_{n,k}=Z_{k+1}(n)\) with probability tending to one as \(k\to\infty\). The path law just proved establishes total variation to Poisson(\(\lambda_{n,k}\)) including parameter tending to zero. For \(\lambda_{n,k}\to\infty\), a minimal fringe path exists with high probability, so \(M_n\ge k\) whp. Combining these by subsequences proves the asserted CDF for every \(k(n)\to\infty\).

The scale \(\log n/\log\log n\) follows by Stirling from \(\log\mu_{k+1}=-k\log k+O(k+\log k)\), applying the CDF at factors \(1\pm\eta\). For two-point concentration let j be the largest integer with \(\lambda_{n,j}\ge1\), so \(j\to\infty\) and consecutive ratio \(q/(j+3-\delta)\) is \(O(j^{-1})\). If \(\lambda_{n,j}\le\sqrt j\), then \(\lambda_{n,j+1}\to0\) while \(\lambda_{n,j-1}\to\infty\), so \(M_n\in\{j-1,j\}\) whp. Otherwise \(\lambda_{n,j}\to\infty\) and \(\lambda_{n,j+2}\to0\) from \(\lambda_{n,j+1}<1\), so \(M_n\in\{j,j+1\}\) whp. Use j-1 or j as deterministic \(h_n\) accordingly.

## Scope and remaining directions

The exact growing disjoint path tuple estimate, not merely a fixed-pattern fringe CLT, gives the full maximum window for all positive linear preferential attachment choices. The proof is entirely elementary given weighted increasing-tree counting. Negative slope families have qualitatively different root protection and are not covered. The uniform-attachment zero-slope case has the separate earlier proof with factorial path law; its EGF derivation and root argument are different at that edge. No undirected maximum rank statement for PA, no increasing number of factorial moments, and no novelty claim pending independent direct prior checks.
