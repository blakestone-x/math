# Continuity and full support of the Erdős–Tenenbaum dyadic-divisor occupancy law

Blake Stone — January 1, 2027

## Abstract

Let \(\tau^+(n)\) be the number of dyadic intervals \((2^j,2^{j+1}]\) containing a divisor of \(n\). Hall and Tenenbaum proved that \(\tau^+(n)/\tau(n)\) has a limiting distribution in natural density; the continuity problem was raised explicitly by Erdős and Tenenbaum in 1981 and again by Tenenbaum in his 2013 retrospective. We prove that its distribution function is continuous and strictly increasing on \([0,1]\). The argument uses a new monotone representation of the law by normalized lengths of unions of logarithmic intervals in an independent geometric prime-factor model. Zeta-distributed integers identify this representation without requiring any uniform approximation of the large prime factors of ordinary uniform integers. A quantitative prime-block rank-smoothing argument, using the equal-subsums theorem of Ford, Green and Koukoulopoulos, then excludes every positive atom: a close divisor ratio from a growing prime block typically uses a positive proportion of its primes, so adding a sub-standard-deviation number of randomly ordered prime factors strictly lowers the limiting normalized union length. The known bound at zero excludes the remaining possible atom. A two-prime construction, followed by a conditional tail bound, proves full support.

## 1. Statement and antecedents

Put \(w=\log 2\). For an integer \(n\ge1\), let \(\tau(n)\) denote its number of positive divisors, and
\[
 \tau^+(n)=\#\{j\in\mathbb Z:(2^j,2^{j+1}]\cap\{d:d\mid n\}\ne\varnothing\}.
\]
The convention includes \(j=-1\) for the divisor 1 and agrees with [3, p. 6]. The earlier [1, p. 18] instead uses \([2^j,2^{j+1})\). The discrepancy between the two occupancy counts is at most \(2(V_2(n)+1)\), since only the bins adjacent to a divisor that is an exact power of two can differ. Dividing by \(\tau(n)\) makes this discrepancy tend to zero in natural density: \(V_2(n)\) is tight by the bound \(\#\{n\le X:2^A\mid n\}\le X2^{-A}\), and \(\tau(n)\to\infty\) in density by finite-prime CRT approximation and the divergence of the sum of reciprocal primes. In detail, for a fixed finite collection of primes the divisibility indicators have their independent Bernoulli law in the natural-density limit, so their sum has variance at most its mean, which tends to infinity as the collection grows; each distinct prime factor contributes to \(\tau(n)\ge2^{\omega(n)}\). Thus the endpoint conventions have the same limiting law and any established density bound at continuity points transfers between them. The ratio takes values in \((0,1]\). In [1, Theorem 1, p. 19], Erdős and Tenenbaum proved that for every \(\epsilon>0\) the upper density of its sublevel set at \(z\in[0,1]\) is at most \(C_\epsilon z^{1-\epsilon}\), and explicitly suggested a continuous increasing limiting distribution on \([0,1]\). Hall and Tenenbaum [2, Chapter 4] established the existence of this limiting law, as reported by Tenenbaum [3, p. 7, Eq. (15)], together with
\[
 \frac{z}{\sqrt{\log(2/z)}}\ll\nu(z)\ll z\log(2/z)\quad(0<z<1)
\]
at continuity points (and therefore by one-sided limits where appropriate). Tenenbaum [3, p. 7, Theorem 1] proved its continuity at 1 and explicitly asked to determine its discontinuities, if any. In particular no atom at zero is possible by [1] or [2].

**Theorem 1.** The limiting distribution function \(\nu\) of \(\tau^+(n)/\tau(n)\) is continuous on \(\mathbb R\) and strictly increasing on \([0,1]\). In particular, every real \(z\) is a continuity point and
\[
 \lim_{X\to\infty}\frac1X\#\{n\le X:\tau^+(n)/\tau(n)\le z\}=\nu(z).
\]
For all \(0\le a<b\le1\) the limiting measure gives \((a,b)\) positive mass. There are no discontinuity points in the question of [3].

The existence of the ordinary limiting distribution, the estimates above, continuity at the endpoints, and the deep input on close divisors are all prior results. The new assertions are the identification below, exclusion of all interior atoms, and full support.

## 2. A pathwise monotone representation

For \(h>0\) and a finite integer \(m\), define
\[
 U_h(m)=\bigcup_{d\mid m}[\log d-h,\log d),\qquad
 F_h(m)=\frac{|U_h(m)|}{h\tau(m)}.
\]
Here length is Lebesgue measure. In the rest of the article \(F=F_w\). The half-open convention does not affect length. If \((m,r)=1\),
\[
 U_h(mr)=\bigcup_{a\mid r}(\log a+U_h(m)),\qquad F_h(mr)\le F_h(m). \tag{1}
\]
Also, for \(0<t\le h\),
\[
 |U_t(m)|\ge(t/h)|U_h(m)|. \tag{2}
\]
Indeed, ordering logarithms \(x_1<\cdots<x_{\tau(m)}\), the union length is \(h+\sum_{i\ge2}\min(h,x_i-x_{i-1})\).

For \(s\ge1\), let \(V_p^{(s)}\) be independent geometric valuations with
\[
 \mathbb P(V_p^{(s)}\ge a)=p^{-as}\quad(a=0,1,2,\ldots),
 \qquad M_y^{(s)}=\prod_{p\le y}p^{V_p^{(s)}}.
\]
For \(s=1\), the finite-cutoff quantities \(F_h(M_y^{(1)})\) decrease pointwise in \(y\) by (1), so the limit \(F_h^\infty\) exists in \([0,1]\). For \(s>1\), only finitely many valuations are nonzero almost surely. The full product \(N_s\) then satisfies
\[
 \mathbb P(N_s=n)=\frac{n^{-s}}{\zeta(s)}. \tag{3}
\]
We will prove that
\[
 \nu=\mathcal L(F_w^\infty). \tag{4}
\]
We first quantify the approximation by finite prime cutoffs, in a way uniform over \(s\ge1\).

### 2.1. Uniform tail collision control

For a prime \(p\nmid m\), define
\[
 B(m,p)=\frac1{\tau(m)}
 \#\{(d,d'):d,d'\mid m,\ |\log d-\log d'-\log p|\le w\}.
\]
If \(r\) is coprime to \(m\), each counted pair of divisors of \(m\) extends to \(\tau(r)\) distinct pairs of divisors of \(mr\) by multiplying both entries by the same divisor of \(r\). Hence \(B(m,p)\le B(mr,p)\) whenever the expressions are defined. Counting intersections of the constituent interval pairs gives
\[
 0\le F(m)-F(mp)\le B(m,p)/2. \tag{5}
\]
Exactly the same bound will apply to occupied-grid-point overlap, since two intervals of width \(w\) in the half-open convention contain at most one common point of a lattice with spacing \(w\).

Fix a parameter \(\lambda\) with \(\log 2<\lambda<1\). Divide the primes above \(Y\) into bands \(I_T=\{p:e^T<p\le e^{2T}\}\), where \(T=2^j\log Y\), \(j=0,1,\ldots\). Let \(A_T=M_{e^{2T}}^{(s)}\) and let \(G_T=\{\tau(A_T)\le T^\lambda\}\). By elementary geometric exponential moments, for sufficiently small fixed \(\vartheta>0\),
\[
 \mathbb E_s e^{\vartheta\Omega(A_T)}
 =\prod_{p\le e^{2T}}\frac{1-p^{-s}}{1-e^\vartheta p^{-s}}
 \ll_\vartheta T^{e^\vartheta-1}.
\]
The bound is uniform over \(s\ge1\), by Mertens' estimate and the convergent \(O_\vartheta(\sum_p p^{-2})\) error; take \(\vartheta<\log 2\). Since \(\tau(m)\le2^{\Omega(m)}\), choosing \(\vartheta\) small so that \(\vartheta\lambda/\log 2>e^\vartheta-1\) gives
\[
 \mathbb P_s(G_T^c)\ll T^{-\kappa} \tag{6}
\]
for a fixed \(\kappa>0\).

For each \(p\in I_T\), set \(A_{T,p}=\prod_{q\le e^{2T},q\ne p}q^{V_q^{(s)}}\). It is independent of \(V_p^{(s)}\). Put \(M_{p-}^{(s)}=\prod_{q<p}q^{V_q^{(s)}}\). On \(G_T\) and \(V_p^{(s)}=1\), \(B(M_{p-}^{(s)},p)\le B(A_{T,p},p)\), and \(\tau(A_{T,p})\le T^\lambda\). Therefore
\[
\begin{aligned}
 &\mathbb E_s\sum_{p\in I_T}1_{G_T}1_{\{V_p^{(s)}=1\}}
       B(M_{p-}^{(s)},p)\\
 &\quad\le\sum_{p\in I_T}p^{-s}\mathbb E_s[1_{\{\tau(A_{T,p})\le T^\lambda\}} B(A_{T,p},p)]\\
 &\quad\le 2\,\mathbb E_s\left[\frac{1_{\{\tau(A_T)\le T^\lambda\}}}{\tau(A_T)}
 \sum_{d,d'\mid A_T}\sum_{\substack{p\in I_T\\|\log d-\log d'-\log p|\le w}}p^{-s}\right].
\end{aligned} \tag{7}
\]
The last inequality follows by first conditioning on \(V_p^{(s)}=0\), whose probability is \(1-p^{-s}\ge1/2\), then dropping that indicator. The inner prime sum is \(O_w(T^{-1})\), uniformly in the log-ratio, by the ordinary prime number theorem upper bound on any fixed-ratio interval meeting \((e^T,e^{2T}]\). Thus (7) is at most \(C_w T^{\lambda-1}\). Finally the probability of any square at a prime \(p>Y\) is at most \(\sum_{p>Y}p^{-2}\le1/(Y-1)\). Summing geometric bands, (6), (7), and Markov's inequality prove
\[
 \lim_{Y\to\infty}\sup_{s\ge1}
 \mathbb P_s\left(\text{some square above }Y\text{ or }
   \sum_{p>Y,\ V_p^{(s)}=1} B(M_{p-}^{(s)},p)>\eta\right)=0
 \qquad(\eta>0). \tag{8}
\]
All events involving infinitely many primes are obtained by monotone limits. The same proof works conditionally on prescribing a fixed finite integer \(m\) as \(M_Y^{(1)}\), for all sufficiently large \(Y\) exceeding its largest prime. In that case the outside valuations remain independent, and \(G_T\) is replaced by \(\{\tau(A_T)\le\tau(m)T^\lambda\}\). The constant in (7) acquires a fixed factor \(\tau(m)\), and (6) holds unchanged for the outside product. In particular (8) holds in this conditional setting as \(Y\to\infty\), with \(m\) fixed.

### 2.2. Zeta-Abel identification of the dyadic law

For real \(\theta\), define the periodic grid count
\[
 G(m,\theta)=\frac1{\tau(m)}\#\big(w\mathbb Z\cap(\theta+U_w(m))\big).
\]
It is bounded between 0 and 1, piecewise constant with finitely many discontinuities on a period, and
\[
 G(n,0)=\tau^+(n)/\tau(n),\qquad
 \frac1w\int_0^w G(m,\theta)\,d\theta=F(m). \tag{9}
\]
Indeed \(jw\in[\log d-w,\log d)\) precisely when \(d\in(2^j,2^{j+1}]\), and the integral formula is the ordinary shift-average counting identity. If \(p\nmid m\), then
\[
 G(mp,\theta)=\tfrac12[G(m,\theta)+G(m,\theta+\log p)]-E(m,p,\theta),\qquad
 0\le E(m,p,\theta)\le B(m,p)/2. \tag{10}
\]
The same pair intersection argument as (5) proves the bound.

For \(s>1\), let \(M=M_Y^{(s)}\), \(R=N_s/M\). On the no-square-above-\(Y\) event, iterate (10) in increasing prime order, using that averaging translates is a positive contraction on bounded functions. It gives
\[
 \left|G(N_s,0)-\frac1{\tau(R)}\sum_{r\mid R}G(M,\log r)\right|
 \le\tfrac12\sum_{p>Y,\ V_p^{(s)}=1}B(M_{p-}^{(s)},p). \tag{11}
\]
By (8) the approximation is uniform in probability as \(Y\to\infty\).

For fixed \(Y\), the empirical divisor phases \((\log r\bmod w)_{r\mid R}\) become Haar-uniform in probability on the circle as \(s\downarrow1\). To see this, for any fixed integer \(k\ne0\) the absolute Fourier coefficient is a product of numbers of modulus at most one, the factors being
\[
 \frac{1+e^{2\pi i k\log p/w}+\cdots+e^{2\pi i k V_p^{(s)}\log p/w}}{1+V_p^{(s)}}.
\]
When \(V_p^{(s)}=1\) its modulus is \(|\cos(\pi k\log p/w)|\). In each fixed period of log-prime space, a fixed subinterval of positive length has this modulus at most \(1/2\). The sum of \(1/p\) over such primes is divergent by the prime number theorem on fixed-ratio intervals (the contribution in the \(j\)-th period is \(\gg_k 1/j\) for all large \(j\)). For a finite subset of these primes the expectation of the full product is bounded by \(\prod_p(1-\tfrac12 (1-p^{-s})p^{-s})\), since the other factors have modulus at most one. First \(s\downarrow1\), then enlarge the finite subset; the bound tends to zero. Thus every nonzero Fourier coefficient tends to zero in mean, proving weak convergence in probability by trigonometric polynomial approximation. Since the limit is Haar, the same convergence of integrals holds for any fixed bounded periodic function with finitely many discontinuities, by upper/lower continuous approximation.

For fixed \(Y\), the independent random integer \(M_Y^{(s)}\) converges in total variation to \(M_Y^{(1)}\) as \(s\downarrow1\); this follows for each of the finitely many prime valuations by its geometric formula. The independence of \(M\) and \(R\), and approximation by a finite collection of values of \(M\), show that the divisor-phase average in (11) differs from \(F(M)\) by a quantity tending to zero in probability for each fixed \(Y\).

Now first \(s\downarrow1\), then \(Y\to\infty\). The error in (11) vanishes in this order by (8); \(F(M_Y^{(1)})\downarrow F_w^\infty\) almost surely. It follows by testing bounded Lipschitz functions that \(G(N_s,0)\) tends in distribution to \(F_w^\infty\). On the other hand, the already known ordinary weak convergence to \(\nu\) implies this same convergence for the zeta distributions: for a bounded continuous test \(H\) on \([0,1]\), let \(A(x)=\sum_{n\le x}H(G(n,0))\). Then \(A(x)=x(\nu(H)+o(1))\), and
\[
 \frac{\sum_{n\ge1}H(G(n,0))n^{-s}}{\zeta(s)}
 =\frac{s\int_1^\infty A(t)t^{-s-1}\,dt}{\zeta(s)}
 \longrightarrow\nu(H).
\]
Here the finite initial interval contributes \(O(1)/\zeta(s)\), the tail error is arbitrarily small relative to the same integral for \(\lfloor t\rfloor\), and \(\zeta(s)\to\infty\). This proves (4), with no quantitative natural-density-to-prime-model transfer at large primes required. In particular \(\mathbb P(F_w^\infty=0)=0\) by the antecedent upper-density bound in Section 1.

## 3. Rank smoothing and absence of atoms

We work from now on in the \(s=1\) independent model. A finite block of primes at high log-scales has almost purely squarefree exponents. The following probabilistic observations will be used with such a block.

### 3.1. Close ratios require many block primes

Choose a fixed sufficiently small \(c\in(0,1)\) as specified below and put
\[
 \mathcal P_T=\{p:\exp(T^c)<p\le\exp(T)\},\qquad
 \mu_T=\sum_{p\in\mathcal P_T}\frac1p=(1-c)\log T+o(1).
\]
Here \(T\to\infty\). Write \(\mathcal B_T=\{p\in\mathcal P_T:V_p^{(1)}\ge1\}\), whose inclusion probabilities are independent \(1/p\). The probability of a square within this block tends to zero.

We need the following two properties together, both with probability \(1-o(1)\):

(i) The block has distinct squarefree divisors \(d,d'\), formed from \(\mathcal B_T\), with \(0<|\log(d/d')|<w/2\).

(ii) Every such ratio, after canceling common factors, uses at least \(b\mu_T\) distinct prime factors for a sufficiently small absolute constant \(b>0\) (depending on the chosen \(c\)).

Property (i) is a direct use of the equal-sum theorem of Ford, Green and Koukoulopoulos [4]. Their Problem 1 defines \(\beta_k\) by existence with probability tending to one of \(k\) distinct subsets with equal sums in the independent logarithmic random set on \([D^{c'},D]\), where each integer \(i\) is included with probability \(1/i\), for \(c'<\beta_k\). Their Theorem 2 gives \(\beta_k>0\) for some fixed \(k\ge2\) (indeed much stronger bounds); their Section 2.2 gives the prime-logarithm discretization and §2.3 applies it to close divisors. For precision, choose \(0<c<c'<\beta_k\). Set \(K=\lceil(\log T)^2\rceil\), \(D=\lfloor KT\rfloor-1\), and bins \((\exp(i/K),\exp((i+1)/K)]\) for \(\lceil D^{c'}\rceil\le i\le D\). They lie inside \(\mathcal P_T\) except possibly for endpoint equalities, and any boundary endpoint can be assigned by the indicated half-open convention. The choice \(c<c'\) ensures the lower endpoints eventually exceed \(\exp(T^c)\); the upper endpoints are at most \(\exp T\). The prime number theorem with its classical error term \(\pi(x)=\operatorname{Li}(x)+O(xe^{-a\sqrt{\log x}})\) implies, uniformly on these bins, that the sum of prime reciprocals in bin \(i\) is
\[
  \int_{i/K}^{(i+1)/K}\frac{du}{u}
       +O(e^{-a'\sqrt{T^c}})
  =1/i+O(i^{-2}+e^{-a'\sqrt{T^c}}).
\]
This follows by partial summation, decreasing \(a'\) if necessary. Occupancy probabilities for independent primes differ from those reciprocal sums by \(O(i^{-2}+e^{-a'\sqrt{T^c}})\), by the elementary union bound and pair correction. The bins are independent and the sum of these errors tends to zero. Hence their occupancy set is within \(o(1)\) total variation of the logarithmic random set used in [4]. With probability \(1-o(1)\) there are two distinct occupied index subsets with equal sums. The total number of occupied bins is \(O(\log T)\) with probability \(1-o(1)\), by its independent Bernoulli mean and variance. Taking a single selected prime in each occupied bin, the corresponding logarithmic divisor sums differ by at most \(O(\log T/K)=o(1)\); they are distinct by unique factorization. This proves (i), with the strict bound \(w/2\).

For (ii), consider any signed family of \(h\) distinct primes in \(\mathcal P_T\) with coefficients \(\pm1\) and with its signed log-sum of absolute value \(<w/2\). Once all but one prime and all signs are fixed, the remaining prime lies in a fixed-ratio interval of logarithmic length at most \(w\). Its sum of reciprocals within the block is \(O_w(T^{-c})\), again by the prime number theorem. Summing over ordered distinct prime tuples weighted by the product of \(1/p\), including their signs, and dividing by \(h!\), the expected number of these signed families entirely present in \(\mathcal B_T\) is at most
\[
 C_w T^{-c}\frac{2^h\mu_T^{h-1}}{h!}.
\]
For \(1\le h\le b\mu_T\), use \(h!\ge(h/e)^h\). For \(b<1\) the expression \((2e\mu_T/h)^h\) increases on this range and is at most \(\exp(b\mu_T\log(2e/b))\). Choose \(b>0\) small enough that \(b(1-c)\log(2e/b)<c/2\). The sum over this range is then \(o(1)\), since \(T^{-c}\exp(b\mu_T\log(2e/b))\le T^{-c/2+o(1)}\) and the remaining factors are polynomial in \(\log T\). This proves (ii) by Markov's inequality. Cancellation of common factors is essential here: the support being bounded below consists of the primes appearing in exactly one of the two divisors.

### 3.2. Strict loss from a newly completed ratio

The following deterministic observation makes the smoothing argument work even after letting all external prime cutoffs tend to infinity. Suppose \(C\subset C'\) are finite sets of distinct block primes, \(m\) uses only primes outside the block, and \(P=\prod_{p\in C}p\), \(P'=\prod_{p\in C'}p\). Assume there exist divisors \(d,d'\mid P'\) with \(|\log(d/d')|<w/2\) whose supports differ on at least one prime of \(C'\setminus C\). Write \(d=ae,d'=a'e'\) with \(a,a'\) divisors of \(P'/P\) and \(e,e'\) divisors of \(P\). By hypothesis \(a\ne a'\). Among the translates forming \(U_w(mP')\) from \(U_w(mP)\), the copies at \(\log a\) and \(\log a'\) contain respectively the intervals centered at logarithms of \(ae t,a'e't\) for every \(t\mid m\). Their pairwise overlapping intervals all have the same relative alignment and length \(>w/2\). The intersection of the two translates therefore contains a translate of \(U_{w/2}(m)\), whose length is at least \(|U_w(m)|/2\) by (2). The deficit of the union length relative to the sum of all translated lengths is at least this intersection length. Consequently
\[
 F(mP')\le F(mP)-\frac{F(m)}{2\tau(P')}
          \le\left(1-\frac1{2\tau(P')}\right)F(mP). \tag{12}
\]
The last inequality uses (1). Letting arbitrary outside prime cutoffs grow gives (12) also for the associated infinite-model limits with the indicated block replaced by \(C\) and by \(C'\). In particular the loss is strictly positive whenever the earlier infinite-model value is positive. Nothing in this conclusion requires a lower bound on the value uniformly over outside configurations.

### 3.3. Poisson rank smoothing

Replace the independently included block primes by the following equivalent model up to total variation \(o(1)\). Independently of the outside valuations, draw \(J\) with the Poisson law of mean \(\mu=\mu_T\), and an infinite ordered iid sample of primes \(P_1,P_2,\ldots\) from \(\mathcal P_T\) with probabilities \((1/p)/\mu\). The occupancy of the first \(J\) samples has independent Poisson counts of means \(1/p\); the sum of the differences from independent Bernoulli variables of means \(1/p\) is \(O(\sum_{p\in\mathcal P_T}p^{-2})=o(1)\). The original geometric block has a square with probability at most this same sum. Thus the distribution of the full block valuations is approximated in total variation by assigning exponent one to each occupied prime, and no other exponent. Formulae for monotonicity will use these occupied sets at every rank, including ranks beyond \(J\). Let
\[
 h=\lfloor\mu^{1/4}\rfloor,\qquad C_j=\{P_1,\ldots,P_j\}.
\]
Conditionally on the outside valuations and the entire iid sequence, write \(L_j\) for the limit normalized occupancy length with block \(C_j\). It is a nonincreasing sequence by (1), and \(J\) is independent of this conditional information.

The laws of \(J\) and \(J+h\) are within \(o(1)\) in total variation. Indeed the Poisson mass function is unimodal, so its distance from its unit translate is its maximum mass, which is \(O(\mu^{-1/2})\) by Stirling's formula; telescope \(h\) translates. Also \(J+h\le2\mu\) with probability \(1-o(1)\). Among the first \(\lfloor2\mu\rfloor\) draws the probability of any repeated prime is at most \(O(\mu^2)\sum_p[(1/p)/\mu]^2=o(1)\).

The unordered set \(C_{J+h}\) thus has properties (i),(ii) with probability \(1-o(1)\), since its distribution differs by \(o(1)\) from that of \(C_J\) and the original model. Choose from this unordered set a deterministic pair \(d,d'\) satisfying (i), for example the lexicographically first among such pairs; it has at least \(b\mu\) differing prime factors by (ii). Conditional on \(J\) and the unordered set of \(J+h\) distinct draws, their ordering is uniform: every order has the same product of iid sampling probabilities. Consequently the probability that none of the \(h\) newly added positions belongs to the differing support is at most
\[
 (1-b/2)^h=o(1)
\]
on \(J+h\le2\mu\). Applying (12), we conclude
\[
 \mathbb P(L_J=L_{J+h},\ L_J>0)=o(1). \tag{13}
\]
This estimate holds without conditioning on the earlier infinite-model value. If the outside configuration makes it zero, it is simply excluded by the displayed indicator.

For any fixed \(a>0\), the ranks \(j\ge0\) with \(L_j=a\) form an interval of integers, possibly empty or unbounded. At most \(h\) of those ranks can have \(L_{j+h}\ne a\). Conditionally on the outside and iid sequence, the probability of \(J\) in this latter set is at most \(h\max_j\mathbb P(J=j)=o(1)\), uniformly in \(a\) and the conditioning. Therefore (13) gives
\[
 \sup_{a>0}\mathbb P(L_J=a)\le h\max_j\mathbb P(J=j)
                    +\mathbb P(L_J=L_{J+h},L_J>0)=o(1). \tag{14}
\]
The law of \(L_J\) differs by \(o(1)\) total variation from that of \(F_w^\infty\), since only the finite prime-block law was changed. Letting \(T\to\infty\) in (14) rules out every positive atom of \(F_w^\infty\). Together with no atom at zero from (4), this proves the continuity assertion of Theorem 1.

## 4. Full support

Given \(x\in(0,1)\) and \(\epsilon>0\), we first construct a fixed integer \(m\) with \(|F(m)-x|<\epsilon/2\). Choose a positive integer \(a\) so large that \(x_a=(2a+1)/(a+1)^2<x\). Consider \(m=p^aq^a\) for primes \(p<q\) with \(\log(q/p)=\delta\in(0,w)\). If \(\log p>2a w+w\), the logarithms \(i\log p+j\log q\), \(0\le i,j\le a\), form \(2a+1\) disjoint layers according to \(i+j\); different layers, even after adding intervals of width \(w\), remain disjoint. Within a layer of cardinality \(r\), the points form an arithmetic progression of spacing \(\delta\), so that the length of the occupied interval union in that layer is \(w+(r-1)\delta\). Summing over layers gives exactly
\[
 F(p^a q^a)=x_a+(1-x_a)\delta/w.
\]
The prime number theorem supplies arbitrarily large pairs \(p<q\) with \(\log(q/p)\) arbitrarily close to the desired \(\delta=w(x-x_a)/(1-x_a)\in(0,w)\), by taking \(p\) arbitrarily large and choosing \(q\) in a fixed relative interval about \(p e^\delta\). This constructs the fixed \(m\).

Next choose \(Y\) sufficiently large, exceeding its prime factors, and prescribe \(M_Y^{(1)}=m\). This is an event of strictly positive probability, a finite product of positive geometric probabilities. By the conditional form of (8), with probability tending to one as \(Y\to\infty\) under this prescription the sum of all subsequent losses in (5) is less than \(\epsilon/2\). More explicitly, choose \(Y\) so that the conditional probability of no squares above \(Y\) and total collision sum at most \(\epsilon\) is positive. Then \(|F_w^\infty-F(m)|\le\epsilon/2\), and slightly shrinking the two original tolerances if necessary gives positive unconditional probability to \(|F_w^\infty-x|<\epsilon\). Every open subinterval of \((0,1)\) thus has positive mass. By (4) this proves full support and strict increase, completing Theorem 1.

## 5. References and scope

[1] P. Erdős and G. Tenenbaum, *Sur la structure de la suite des diviseurs d'un entier*, Annales de l'Institut Fourier 31(1), 1981, pp. 17–37, DOI 10.5802/aif.815. Direct primary PDF https://www.renyi.hu/~p_erdos/1981-35.pdf, printed p. 19, Theorem 1 and ensuing explicit remark conjecturing continuous increasing distribution.

[2] R. R. Hall and G. Tenenbaum, *Divisors*, Cambridge Tracts in Mathematics 90, Cambridge University Press, 1988, Chapter 4. Prior existence and bounds for the dyadic occupancy distribution, specifically as reported in [3, Eq. (15)]. The book was not independently available in full during this investigation; the precise prior result used is directly documented by Tenenbaum's later survey.

[3] G. Tenenbaum, *Some of Erdős' unconventional problems in number theory, thirty-four years later*, in *Erdős Centennial*, Bolyai Society Mathematical Studies 25, 2013. Primary author PDF https://tenenb.perso.math.cnrs.fr/PPP/Erdos-100.pdf, printed pp. 6–7, Eq. (15), explicit two residual questions following it, and Theorem 1 (continuity at 1). We answer the second question, not the first question of improving Eq. (15).

[4] K. Ford, B. Green, and D. Koukoulopoulos, *Equal sums in random sets and the concentration of divisors*, Inventiones Mathematicae (2023), DOI 10.1007/s00222-022-01177-y, arXiv:1908.00378, actual PDF https://arxiv.org/pdf/1908.00378, Problem 1 (p. 3), Theorem 2 (p. 4), §2.2 Lemma 2.2 and §2.3 proof of Theorem 3. We directly credit their positive fixed-block equal-subsum exponent and the prime-logarithm discretization procedure. The use of that result here differs from obtaining a maximum number of close divisors: we need a lower bound on the number of primes in the *differing supports* of a close pair and use independent rank fluctuations to exclude equal values of an entire limiting occupancy law.

The classical prime number theorem, Mertens bounds, geometric prime-factor law under zeta sampling, Poisson approximation, and Abel transfer of an already established natural limiting distribution are standard. The theorem makes no claim on the optimal quantitative modulus of continuity or absolute continuity of the measure.

Scope and review: direct 1981 and 2013 primary passages were located, current exact queries found them and secondary problem descriptions (including Erdős problem 448, whose original mean/density question is already resolved), but no proof of the interior no-atoms/full-support statement. Raw WRS 14,045 and AIRR 5,212 semantic index searches found no directly matching result; seven unrelated broad AIRR false positives were inspected. The fresh untruncated repository index at snapshot a2913e6c contained 86,278 paths and zero hits on Erdős 448/Tenenbaum dyadic divisor distribution/divisor occupancy/continuity variants. Two independent mathematical reviews and the coordinating review reconstructed the entire proof, including uniform tail collision estimates, zeta-Abel transfer, FGK log-bin coupling and differing-support lower bound, strict overlap after passing to the infinite model, Poisson plateau condition, and full support by the conditional tail bound. All three found no mathematical obstruction. These are internal independent checks, not claims of external refereeing.
