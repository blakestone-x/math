# Susceptibility covariance polynomials in subcritical random graphs: a proof of Janson–Łuczak Conjecture 5.11

## Abstract

We prove Janson–Łuczak's Conjecture 5.11 on equality of the covariance polynomials of the centered component-size power sums in the joint central limit theorem and the independently derived exact covariance asymptotics. The proof controls the moments of a Doob martingale that reveals the independent edges one at a time. Changing one edge only merges two subcritical components, and their sizes have uniformly bounded moments when the mean degree is bounded away from one. The edge's Bernoulli sparsity is retained after conditioning, so all even centered moments are bounded at the natural fluctuation scale in the uniformly subcritical regime. In particular the fourth-moment estimate requested by the authors follows. Uniform integrability identifies the two polynomials on a nonempty real interval and therefore everywhere. The published joint Gaussian covariance is consequently explicit for all component-size powers, throughout the asymptotic range of the original theorem.

## 1. Source and precise result

S. Janson and M. J. Łuczak, *Susceptibility in subcritical random graphs*, Journal of Mathematical Physics 49 (2008), 125207, DOI 10.1063/1.2982848. Published author copy: https://www2.math.uu.se/~svantejs/papers/sj218-JMP.pdf#page=14 . Preprint arXiv:0806.0252v1 https://arxiv.org/pdf/0806.0252 . We use the published version, whose Theorem 5.10 includes the factor n in the covariance, the degree bound 4k−3 for its diagonal covariance polynomial, and the assumption n²t→∞. The preprint contains evident typographical differences in these places; they are already corrected in the journal and are not part of the present claim.

For a graph G with components C_1,…,C_K and an integer k≥2, put
$$S_k(G)=\sum_{j=1}^K |C_j|^k.$$
In the source's continuous-time Erdős–Rényi model, each possible edge is independently present by time t with probability p=1−e^−t. Write S_k(t) for the statistic of that graph. The source's Theorem 3.4 gives explicit mean polynomials p_k(x). Its Theorem 5.10 proves joint asymptotic normality for the S_k in the regime n²t→∞, 1−nt$\gg$n^−1/3, with covariance polynomials $\hat P_{k,l}(x)$. Its Theorem 6.1 derives the actual covariances
$$\operatorname{Cov}(S_k(t),S_l(t))
=n P_{k,l}((1-nt)^{-1})+O\!\left(\frac{nt}{(1-nt)^{2k+2l}}\right),\quad
P_{k,l}(x)=p_{k+l}(x)-\frac{p_{k+1}(x)p_{l+1}(x)}x. \tag{1}$$
The published Conjecture 5.11 (p. 125207-14) asks whether $\hat P_{k,l}=P_{k,l}$ for all k,l≥2. Immediately preceding the conjecture the authors indicate that it would suffice to prove a fourth central moment bound of order n² for nt≤1/2.

**Theorem 1.** For every k,l≥2, the polynomial identity
$$\widehat P_{k,l}(x)=P_{k,l}(x)
=p_{k+l}(x)-\frac{p_{k+1}(x)p_{l+1}(x)}x \tag{2}$$
holds. Thus Conjecture 5.11 is true. All the source's mean, covariance and joint-normality conclusions are retained; (2) identifies the covariance polynomial previously left implicit in Theorem 5.10. In particular the statement is not restricted to t bounded away from the critical window; the polynomial identity fixes the covariance throughout the original theorem's domain.

The following independent moment estimate is the main new step.

**Theorem 2.** Fix c∈(0,1), integers k≥2 and even q≥2. For any n≥1 and any p∈[0,c/n], in G(n,p),
$$\mathbb{E}|S_k-\mathbb{E}S_k|^q\le C_{c,k,q}\left[n^2p+(n^2p)^{q/2}\right]. \tag{3}$$
In particular at t≤c/n, p=1−e^−t≤c/n, and the centered qth moment is O(n^{q/2}), uniformly in that time range. At c=1/2 and q=4 this is precisely the sufficient estimate proposed by Janson–Łuczak.

## 2. Uniform moments of an individual subcritical component

**Lemma 2.1.** For every a≥1 there is a finite constant B_{a,c} such that for every n, p≤c/n, vertex v and graph G with independent Bernoulli(p) edges except that any chosen fixed edge is absent, one has
$$\mathbb{E}|C(v)|^a\le B_{a,c}.$$

Proof. Breadth-first exploration of C(v) reveals at each processed vertex the edges to as-yet undiscovered vertices. Each freshly revealed edge is independent Bernoulli(p); an edge prescribed absent cannot create a discovery. Conditional on the previous investigation, the number of new vertices is bounded stochastically by Bin(n,p). Use fresh independent Bernoulli variables to pad the list of at most n available trials to n, and replace any prescribed-zero trial by an independent Bernoulli trial for the bound. This couples the queue size exploration with a Galton–Watson process having iid Bin(n,p) offspring, starting with one ancestor. The domination includes the total number of processed vertices.

For completeness this Galton–Watson total progeny T has an exponential-tail bound uniform in n and p≤c/n. Let Y_1,Y_2,… be the iid offspring counts (extend the sequence independently if the queue dies). The event T≥m for m≥2 requires the queue still to be nonempty after processing m−1 ancestors and therefore
$$\sum_{j=1}^{m-1}Y_j\ge m-1.$$
For λ>0,
$$\mathbb{E} e^{\lambda Y_j}=(1+p(e^\lambda-1))^n\le e^{c(e^\lambda-1)}.$$
Since c<1, choose λ>0 small enough that $a_0=\lambda-c(e^\lambda-1)>0$. Markov's inequality gives P(T≥m)≤e^−a_0(m−1). All total-progeny moments are uniformly finite, proving the lemma. No independence of two component sizes is needed later.

## 3. Edge martingale and higher moments

Order the N=binom(n,2) possible edges deterministically. Let X_i be their independent Bernoulli(p) indicators and F_i=σ(X_1,…,X_i), with F_0 trivial. Write F(X)=S_k of the resulting graph and
$$M_i=\mathbb{E}[F(X)\mid\mathcal{F}_i]-\mathbb{E}F(X),\qquad D_i=M_i-M_{i-1}.$$
These are a Doob martingale and its differences. For edge i let Δ_i be the change in F when this edge is forced present rather than absent, all other indicators being fixed. Then Δ_i depends only on the indicators other than X_i. Set
$$g_i=\mathbb{E}[\Delta_i\mid\mathcal{F}_{i-1}].$$
Independence of X_i and all later indicators, conditional on the past, gives the exact identity
$$D_i=(X_i-p)g_i. \tag{4}$$
Indeed the conditional expectation of F with X_i=1 is the conditional expectation with X_i=0 plus g_i; averaging over X_i gives the previous-step martingale value.

### 3.1. Uniform pivotal moments

In the graph with edge i absent, let C and C' be the components of the two endpoints. If they are the same, Δ_i=0. Otherwise, with sizes a,b,
$$\Delta_i=(a+b)^k-a^k-b^k,\qquad 0\le\Delta_i\le(a+b)^k.$$
The graph with edge i absent has all other edge variables independent Bernoulli(p). For the chosen q, Lemma 2.1 and (a+b)^{kq}≤2^{kq−1}(a^{kq}+b^{kq}) imply
$$\mathbb{E}|\Delta_i|^q\le C_{c,k,q},\qquad \mathbb{E}|g_i|^q\le C_{c,k,q}. \tag{5}$$
The second inequality is conditional Jensen. Both bounds hold uniformly over i, even though the random variable g_i may depend on all previously revealed edges. The first bound is unconditional over those earlier edges; it does not assert an impossible uniform bound for every past.

### 3.2. Preserve the sparse factor when conditioning

For 2≤r≤q, a Bernoulli variable satisfies E|X_i−p|^r≤2p. Combining (4) with measurability of g_i yields
$$\mathbb{E}[|D_i|^r\mid\mathcal{F}_{i-1}]
=|g_i|^r\,\mathbb{E}|X_i-p|^r\le 2p |g_i|^r.$$
Consequently, by (5),
$$\big\|\mathbb{E}[|D_i|^r\mid\mathcal{F}_{i-1}]\big\|_{q/r}
\le 2p\,\|g_i\|_q^r\le C_{c,k,q}p. \tag{6}$$
This conditional estimate is important. A direct norm bound for D_i alone would lose the small factor p for products of different differences.

### 3.3. Elementary even-moment summation

Let A=||M_N||_q. All variables are bounded for each fixed n, so all quantities below are finite. For i≤N, M_i=E[M_N|F_i], and conditional Jensen gives ||M_i||_q≤A.

Because q is an even integer, |M_i|^q=M_i^q. Expand the binomial (M_{i−1}+D_i)^q and take expectations. The term linear in D_i vanishes because E[D_i|F_{i−1}]=0. For 2≤r≤q, conditional expectation and Hölder yield
$$\begin{aligned}
|\mathbb{E}[M_{i-1}^{q-r}D_i^r]|
&\le \mathbb{E}\!\left[|M_{i-1}|^{q-r}\mathbb{E}(|D_i|^r\mid\mathcal{F}_{i-1})\right]\\
&\le A^{q-r}\big\|\mathbb{E}[|D_i|^r\mid\mathcal{F}_{i-1}]\big\|_{q/r}
\le C_{c,k,q} p A^{q-r}.
\end{aligned}$$
The r=q case is interpreted with no factor of M and follows directly from (6). Summing over i and the binomial coefficients (and using M_0=0) gives
$$A^q\le C_{c,k,q}Np \sum_{r=2}^q A^{q-r}. \tag{7}$$
If A=0 there is nothing to prove. If A≥1 the sum is at most (q−1)A^{q−2}, giving A^2≤C_{c,k,q}Np and hence A^q≤C(Np)^{q/2}. If 0<A<1 the sum is at most q−1, giving A^q≤CNp. These cases imply (3), since M_N=S_k−ES_k and N≤n²/2. This proves Theorem 2 without invoking a martingale moment theorem. In particular the same proof applies to all even orders, rather than only the fourth moment.

## 4. Identifying the polynomials: proof of Theorem 1

Fix any a∈(0,1/2), choose t=a/n and x=(1−a)^−1∈(1,2). These t satisfy the published Theorem 5.10 hypotheses: n²t=an→∞ and 1−nt=1−a$\gg$n^−1/3. For each finite collection of integers k≥2, the centered variables
$$Y_{k,n}=n^{-1/2}\big(S_k(t)-n p_k(x)\big)$$
converge jointly in distribution to centered Gaussian variables with covariance $\hat P_{k,l}(x)$, by that theorem. We recall explicitly that the source's polynomials describe this joint asymptotic law, not merely an unspecified family of marginal scales.

By Theorem 3.4 at fixed a, \(\mathbb{E}S_k(t)=np_k(x)+O_{k,a}(1)\). Hence replacing np_k(x) by ES_k(t) changes Y_{k,n} by a deterministic O(n^−1/2), which has no effect on the limiting distribution. Write
$$W_{k,n}=n^{-1/2}(S_k(t)-\mathbb{E}S_k(t)).$$
Theorem 2 with q=4 gives sup_n E|W_{k,n}|⁴<∞. In particular
$$\sup_n \mathbb{E}|W_{k,n}W_{l,n}|^2
\le \sup_n\sqrt{\mathbb{E}|W_{k,n}|^4\mathbb{E}|W_{l,n}|^4}<\infty.$$
Thus all the products are uniformly integrable. Joint convergence, the continuous mapping theorem, and uniform integrability imply
$$\lim_{n\to\infty}\frac{\operatorname{Cov}(S_k(t),S_l(t))}{n}
=\lim_{n\to\infty}\mathbb{E}[W_{k,n}W_{l,n}]
=\widehat P_{k,l}(x).$$
But (1) from the source gives the same limit exactly equal to P_{k,l}(x): its error is O_{k,l,a}(1) before division by n. Therefore $\hat P_{k,l}(x)=P_{k,l}(x)$ for every x∈(1,2). Both are polynomials, so equality on this interval implies equality identically. This proves (2) for every k,l≥2. The reasoning does not require a new analysis near criticality: the polynomial identity transports the exact covariance to the full asymptotic regime of Theorem 5.10.

## 5. Further explicit consequence: moment convergence away from criticality

For any fixed a∈(0,1) and any fixed finite collection k_1,…,k_s≥2, the vector of n^−1/2 centered S_{k_j}(a/n) converges jointly to its Gaussian limit with the explicit covariance (2), and all mixed moments of any fixed degree converge to those of that Gaussian vector. Indeed choose c with a<c<1 and an even integer q exceeding the degree of the desired moments. Theorem 2 supplies uniform qth moment bounds for every coordinate. Products of coordinate powers of total degree d<q are uniformly bounded in L^{q/d} by Hölder. This proves uniform integrability and hence mixed moment convergence. It includes all uniformly subcritical fixed parameters, not only the interval used to identify the polynomials.

For clarity, (3) is not claimed uniform as c↑1; the constants depend on c. No new standardized high-moment bound is asserted at arbitrary critical-window scales. The global source-range conclusion (2) follows by the polynomial identity, not by applying the fixed-c estimate where c tends to one.

## 6. Attribution and scope

The mean polynomials, Gaussian convergence with covariance polynomials, and actual covariance asymptotics are all results of Janson–Łuczak (2008), explicitly used here. We prove their named equality conjecture using an elementary higher-moment martingale estimate. The proof uses standard independent edge exposure, binomial subcritical branching-process domination, conditional Jensen and Hölder; no priority is claimed for these individual tools. It is the conjecture's precise fourth-moment route, completed by retaining the Bernoulli sparsity in the conditional moments, that supplies the equality.

The journal source is directly verified, including Theorem 5.10, Conjecture 5.11, Theorem 6.1, and Eq. (6.1). The author PDF p. 125207-14 explicitly retains the conjecture. Current and historical source-specific searches through December 31, 2026, including direct exact-ID checks against the existing repository and WRS/AIRR, found no matching resolution; only the cited source and adjacent susceptibility work. The direct published version is authoritative in preferring the corrected normalization over the arXiv preprint. The result concerns the explicit covariance polynomial equality, not a first proof of central limit behavior for random graph component statistics.
