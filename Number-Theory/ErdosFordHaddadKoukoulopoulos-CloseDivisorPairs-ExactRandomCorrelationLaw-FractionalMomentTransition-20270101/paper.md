# The normalized close-divisor pair count: a full-support continuous law with exact moment transition

Blake Stone — January 1, 2027

## 1. Historical setting and theorem

Let $\tau(n)$ count the positive divisors of $n$. For a fixed $h>0$, put
\[
 R_h(n)=\frac1{\tau(n)}\#\{(a,b):a\mid n,\ b\mid n,\ 0<\log(b/a)<h\}.
 \tag{1}
\]
Erdős problem 449 concerns $h=\log2$, asking whether $R_h(n)$ tends to zero in natural density. This question is **already disproved**: the current registry attributes to Kevin Ford the stronger observation that $R_{\log2}(n)>K$ on a set of positive density for every fixed $K$, by Cauchy–Schwarz from the dyadic occupancy statistic in problem 448. It also cites Hall–Tenenbaum, *Divisors* (Cambridge, 1988), Section 4.6, for the argument on an essentially identical problem; that exact book passage was inaccessible and we make no priority claim about its uninspected details. See https://erdosproblems.ai/wiki/problems/divisors/E0449 and the exact current statement https://erdosproblems.ai/problems/449, and OEIS A399440. We prove a different, distributional statement, using the sharp 2025 coupling theorem of Haddad and Koukoulopoulos.

**Theorem.** For every fixed $h>0$, under uniform sampling $n\in\{1,\ldots,X\}$ and $X\to\infty$, $R_h(n)$ converges in distribution to a finite nonnegative random variable $R_h^\infty$. Its distribution has no atoms, has full support $[0,\infty)$, and has the exact moment threshold
\[
 \mathbb E(R_h^\infty)^q<\infty\quad(0<q<1),
 \qquad
 \mathbb E(R_h^\infty)^q=\infty\quad(q\ge1).
 \tag{2}
\]
In particular $\mathbb E R_h(n)$ diverges under natural-density sampling. The limit has exact tail power exponent $-1$, with the two-sided logarithmic bounds proved below. Moreover the entire symmetric normalized divisor-ratio measure
\[
 \mathcal W(n)=\frac1{\tau(n)}
       \sum_{a,b\mid n}\delta_{\log(b/a)}
 \tag{3}
\]
converges jointly in law on all bounded log-ratio windows, in the topology given by total variation on each fixed bounded window. The limit is locally finite almost surely and supported on the fixed countable set $\Lambda=\{\log r:r\in\mathbb Q_{>0}\}$, with atom 1 at zero. On every bounded window its law has support equal to the norm-closure of the finite arithmetic profiles restricted to that window. The exact canonical construction is specified in Section 2.

The finiteness of fractional moments in (2) is about the limiting law; no convergence of arithmetic fractional moments, or precise tail asymptotic, is claimed. Our proof of law convergence uses a high-prime transfer not needed for the earlier normalized adjacent-gap and dyadic occupancy results. The latter used rank smoothing based on the equal-sum theorem of Ford–Green–Koukoulopoulos; that antecedent is explicitly credited in Section 6.

## 2. Signed-exponent profile and model

For a prime valuation $v\ge0$ and integer $e$, define
\[
 w_v(e)=
 \begin{cases}
  (v-|e|+1)/(v+1),& |e|\le v,\\
  0,& |e|>v.
 \end{cases}
 \tag{4}
\]
Then $w_v(0)=1$, and $\sum_{e\in\mathbb Z}w_v(e)=v+1$. A signed exponent vector $\boldsymbol e$ of finite support encodes a reduced divisor ratio. For a finite integer $n$,
\[
 \mathcal W(n)=\sum_{\boldsymbol e}\prod_p w_{v_p(n)}(e_p)
              \,\delta_{\sum_p e_p\log p}.
 \tag{5}
\]
Indeed at a prime of valuation $v$ exactly $v-|e|+1$ ordered pairs of divisor exponents have difference $e$, and the normalized denominator factors as $\tau(n)=\prod_p(v_p(n)+1)$. Different vectors give different log ratios, by unique factorization. In particular its mass on $(-h,h)$ is exactly $1+2R_h(n)$, with the diagonal vector contributing 1. All weights are nonnegative and increasing when any prime valuation grows.

Let $(V_p)_p$ be independent geometric variables with $\Pr(V_p\ge a)=p^{-a}$, and $M_Y=\prod_{p\le Y}p^{V_p}$. Define the formal increasing measure $\mathcal W^\infty$ by (5) with the infinite valuation vector, summing all finite-support vectors. We will prove local finiteness, almost-sure and moment convergence of the finite prime profiles, and natural-density convergence. On every bounded window the difference between a profile and its $Y$-smooth restriction is the positive measure of patterns using a prime greater than $Y$. This exact decomposition distinguishes all-pair count from adjacency count.

## 3. Fractional moment estimate in the independent prime model

Fix $0<q<1$ and put $\theta=q-1\in(-1,0)$. For $v=V_p$ set
\[
 A_p=\mathbb E(v+1)^\theta,\quad
 B_p(e)=\mathbb E\big[(v+1)^\theta w_v(e)\big]\quad(e\ge1).
\]
These quantities satisfy
\[
 A_p\ge1-1/p\ge1/2,\quad
 B_p(e)/A_p\le2p^{-e},\quad
 A_p+2\sum_{e\ge1}B_p(e)=\mathbb E(v+1)^q.
 \tag{6}
\]
The last identity follows by summing (4). Directly from the geometric distribution,
\[
 \mathbb E(V_p+1)^q=1+(2^q-1)/p+O_q(p^{-2}).
\]
Consequently Mertens' estimate implies
\[
 \mathbb E\tau(M_Y)^q\ll_q(\log Y)^{2^q-1},\qquad
 \prod_{Y_0<p\le Y}\mathbb E(V_p+1)^q
 \ll_q(\log Y/\log Y_0)^{2^q-1}\quad(Y\ge Y_0\ge3). \tag{7}
\]

For $T\ge2$ let $S_{T,H}$ be the total weight of all signed patterns of absolute log ratio at most a fixed $H>0$ whose largest active prime lies in $(e^T,e^{2T}]$. Only valuations through $Y=e^{2T}$ matter, since higher primes with exponent zero contribute one. We claim
\[
 \mathbb E[S_{T,H}\tau(M_Y)^\theta]
 \ll_{q,H} T^{-1}\mathbb E\tau(M_Y)^q. \tag{8}
\]
To see this, expand the nonnegative sum using (5) and independence. A pattern with support $D$ has tilted expectation $\prod_{p\le Y}A_p$ times $\prod_{p\in D}[B_p(|e_p|)/A_p]$. Distinguish its largest active prime $p$ and its sign. Hold all the other exponents fixed and temporarily remove $p$ from the pattern. When $|e_p|=1$, the log-window condition restricts $\log p$ to an interval of length $2H$. Uniformly over its location inside $[T,2T]$ the reciprocal prime sum is $O_H(1/T)$: an interval of this bounded logarithmic length lies in $[u,e^{2H}u]$ with $u\ge e^T/e^{2H}$, and the prime number theorem upper bound gives $O_H(1/\log u)$. When $|e_p|\ge2$, even ignoring the ratio condition, the total over $p>e^T$ and exponents of $p^{-e}$ is $O(e^{-T})$, by comparison with the sum over all integers. There are two signs. The upper bound (6) thus permits summing the distinguished factor at cost $O_H(1/T)$, dropping the conditions that it be largest and absent from the remaining pattern only for this upper bound. The remaining signed exponents can be summed over all primes through $Y$ using (6), giving the product $\prod_p\mathbb E(V_p+1)^q$ after the common factors $A_p$. This proves (8).

Hölder's inequality with conjugate exponents $1/q$ and $1/(1-q)$, using the exact identity $S^q=(S\tau^{q-1})^q\tau^{q(1-q)}$, now gives
\[
 \mathbb E S_{T,H}^q
 \le \big(\mathbb E[S_{T,H}\tau(M_Y)^\theta]\big)^q
             \big(\mathbb E\tau(M_Y)^q\big)^{1-q}
 \ll_{q,H} T^{2^q-1-q}. \tag{9}
\]
The exponent $\kappa_q=q+1-2^q$ is strictly positive for $0<q<1$, by strict convexity of $2^q$ below its chord between 0 and 1. Thus summation over $T=2^jT_0$ and $(\sum_i x_i)^q\le\sum_i x_i^q$ for nonnegative $x_i$ shows
\[
 \mathbb E\big\|\mathcal W^\infty-\mathcal W(M_{e^{T_0}})\big\|_{[-H,H]}^q
   \ll_{q,H} T_0^{-\kappa_q}. \tag{10}
\]
Here $\|\cdot\|_{[-H,H]}$ denotes the total variation mass on the specified window. The notation for the formal measure is justified by monotone convergence of finite cutoffs; (10) gives a finite value almost surely, and establishes both local finiteness and almost-sure convergence in each window. Adding the finite prefix moment gives (2)'s upper moment assertion. By intersecting the probability-one events for integer $H$ we obtain a locally finite measure on all $\mathbb R$.

We also record a conditional version essential for support. Fix $m$ with prime factors at most $e^{T_0}$, and condition on $M_{e^{T_0}}=m$. On the future independent prime range $(e^{T_0},e^{2T}]$, use the tilt only for its own divisor number. In (8) the signed exponents on the fixed prefix contribute exactly $\sum_{\boldsymbol e}\prod_p w_{v_p(m)}(e_p)=\tau(m)$; the remaining product from (7) is bounded by $C_q(2T/T_0)^{2^q-1}$. The same distinguished-prime estimate and Hölder therefore give
\[
 \mathbb E[S_{T,H}^q\mid M_{e^{T_0}}=m]
 \ll_{q,H}\tau(m)^q T^{-q}(T/T_0)^{2^q-1}.
\]
Summing $T=2^jT_0$ yields
\[
 \mathbb E\big[\|\mathcal W^\infty-\mathcal W(m)\|_{[-H,H]}^q
                  \mid M_{e^{T_0}}=m\big]
 \ll_{q,H}\tau(m)^q T_0^{-q}. \tag{11}
\]
The constants are uniform in $m,T_0$ once $T_0\ge2$ and the prefix assertion holds. This estimate is stronger than dividing an unconditional expectation by the possibly very small cylinder probability.

## 4. Transfer to natural density by the sharp Arratia coupling

The independent-model result alone would not imply ordinary natural-density convergence for unbounded positive divisor ratios. We give a separate large-prime approximation, based on a recent exact coupling.

### 4.1 Continuous Poisson pattern estimate

For $L=\log X$ let $\mathcal Z_L$ be a Poisson point process on $(0,\infty)$ with intensity $e^{-z/L}dz/z$. Fix $a_0>0$, $B>0$. On points above $a_0$, consider finite signed patterns of distinct points with weights $2^{-|D|}$, signs $\pm1$, whose signed sum has absolute value at most $B$. Let $U_T$ be the weight of those patterns with largest point in $(T,2T]$, $T\ge2a_0+2$. Uniformly in $L>0$,
\[
 \mathbb E U_T^q\ll_{q,a_0,B} T^{-\kappa_q}. \tag{12}
\]
Indeed let $N$ count the points in $[a_0,2T]$, a Poisson variable of mean at most $\log(2T/a_0)$; thus $\mathbb E 2^{qN}\le(2T/a_0)^{2^q-1}$. Tilt by $2^{\theta N}$, distinguish the largest point, and apply the elementary Poisson insertion identity (Campbell–Mecke). In the remaining configuration, hold a signed pattern of the other points fixed. For either sign the distinguished point must lie in a real interval of length $2B$ in $(T,2T]$, whose intensity is at most $2B/T$. Its pattern weight is $1/2$ and its extra tilt factor is $2^\theta$. Dropping the largest-point restriction on the others raises the bound. Summing all signed patterns of the remaining $N$ points gives total weight $(1+2\cdot1/2)^N=2^N$. Thus
\[
 \mathbb E[U_T2^{\theta N}]\le C_{q,B}T^{-1}\mathbb E2^{qN}.
\]
This insertion identity follows directly by conditioning the finite Poisson count in $[a_0,2T]$, expanding the sum with one distinguished point and reindexing the Poisson probabilities $e^{-\lambda}\lambda^k/k!$ by $k\mapsto k-1$; no independence of patterns is presumed. Hölder exactly as in (9) proves (12). Summing dyadically from $T_0$ gives, uniformly in $L$,
\[
 \mathbb E \left(\sum_{j\ge0} U_{2^jT_0}\right)^q
       \ll_{q,a_0,B}T_0^{-\kappa_q}. \tag{13}
\]
The processes have finitely many points above $a_0$ for every finite $L$.

### 4.2 Coupling and deterministic map of signed patterns

Haddad and Koukoulopoulos, *On Arratia's coupling and the Dirichlet law for the factors of a random integer*, J. École Polytechnique Math. 12 (2025), 1565–1604 (DOI 10.5802/jep.317), Theorem 1 (manuscript p.2), https://dms.umontreal.ca/~koukoulo/documents/publications/coupling.pdf, prove an optimal form of Arratia's 2002 conjecture. For $N_X$ uniform on $\{1,\ldots,X\}$, write its prime factors, counting multiplicity, as $P_1\ge P_2\ge\cdots$ with trailing ones. They construct a coupling with a Poisson–Dirichlet sequence $(v_i)$ of parameter 1 in decreasing order such that
\[
 \mathbb E D_X\ll1,\qquad
 D_X=\sum_{i\ge1}|\log P_i-Lv_i|,\quad L=\log X. \tag{14}
\]
We use exactly this theorem, not a bound on an ordinary independent prime-factor approximation.

The classical gamma-process representation of PD(1) states that the decreasing points $y_i$ of a Poisson process $e^{-y}dy/y$ have independent total $S=\sum_i y_i$ with exponential law of mean one and normalized vector $(y_i/S)$ of PD(1) law. Equivalently, extend the coupling (14) by drawing $S\sim\operatorname{Exp}(1)$ independently of the PD sequence and the other coupled variables, and put $z_i=SLv_i$. This has marginal Poisson intensity $e^{-z/L}dz/z$ (the scaling of the gamma process). Independence of $S$ and the normalized jumps is the usual gamma-process identity, e.g. Kingman's Poisson–Dirichlet construction. We use only this identity and (14), not any conditional independence between the integer and the Poisson points.

For any desired small exceptional probability, choose constants $K<\infty$ and $0<\sigma<\Sigma<\infty$ so that, uniformly in $X$,
\[
 D_X\le K,\quad \sigma\le S\le\Sigma,\quad
 \sum_{p:v_p(N_X)\ge2}v_p(N_X)\le K \tag{15}
\]
hold with at least that probability's complement. The first bound follows from (14) and Markov, the second from the exponential law, and the third from the uniform expectation bound
\[
 \sum_p\mathbb E[v_p(N_X)1_{\{v_p(N_X)\ge2\}}]
 \le\sum_p\bigl(2p^{-2}+\sum_{r\ge3}p^{-r}\bigr)<\infty,
\]
using $\Pr(p^r\mid N_X)\le p^{-r}$. No dependence assumptions are made in combining these three events.

On the good event (15), we compare a signed exponent pattern of the integer to signed individual factor slots. For a prime of valuation $v$, encode exponent $e\ne0$ by assigning its sign to the first $|e|$ of its $v$ occurrences in the ordered list, and zero to the others. This is an injective coding over all exponent patterns. Its slot-pattern weight $2^{-\sum_p|e_p|}$ is equal to the arithmetic weight at primes of valuation 1; at primes of valuation at least two the ratio between arithmetic weight and this slot weight is at most $2^v$, because the arithmetic weight is at most one. Therefore the total arithmetic weight of any encoded pattern is at most $2^K$ times its slot weight on (15).

Set $a_0=\sigma\log2/2$. Delete from the encoded pattern all slots with $z_i<a_0$. Among slots with an actual prime $P_i\ge2$ there are at most $2K/\log2$ such slots, because $Lv_i=z_i/S<\log2/2$ at each and their individual discrepancies in (14) are at least $\log2/2$. Trailing-one slots were always zero. The erased points have total absolute signed size at most $a_0\,2K/\log2\le\Sigma K$. For a fixed retained pattern, summing the slot weights of every possible erased sign configuration contributes at most $2^{\lceil2K/\log2\rceil}$ times the retained weight, since the three choices at each erased slot have weights $1,1/2,1/2$. This estimate remains an upper bound when restricted to the injectively encoded arithmetic patterns. It is uniform in $X$.

Now suppose the integer pattern has absolute log sum at most $H$ and contains a prime with $\log p>T_0>2K+2a_0/\sigma$. Every selected slot at that prime has Poisson point at least $S(T_0-K)>\sigma T_0/2$, so that slot is retained. By the $\ell^1$ discrepancy (14), its full signed Poisson sum differs from $S$ times its arithmetic log sum by at most $\Sigma K$. Erasing the tiny points changes it by at most another $\Sigma K$. Thus its retained pattern has absolute Poisson sum at most $B=\Sigma(H+2K)$, with largest point exceeding $\sigma T_0/2$. Comparing weights and possible erased choices as above proves the deterministic inequality on (15):
\[
 \|\mathcal W(N_X)-\mathcal W((N_X)_{\le e^{T_0}})\|_{[-H,H]}
 \le 2^{K+\lceil2K/\log2\rceil}
      \!\!\sum_{\substack{\text{retained Poisson patterns}\\
                      |\sum e_i z_i|\le B,\ \max z_i>\sigma T_0/2}}
                      2^{-|D|}. \tag{16}
\]
Here the subscript on the integer denotes its smooth part. Almost surely the Poisson points are distinct. We have overcounted all possible retained patterns, including ones using additional Poisson points with trailing integer factors one; hence there is no need for an exact matching of the two point counts.

Fix a desired error tolerance $\varepsilon>0$. After making the exceptional probability in (15) arbitrarily small by choosing fixed constants, apply (13) and Markov to the right of (16). Letting $T_0\to\infty$, with those constants held fixed, proves
\[
 \lim_{T_0\to\infty}\ \limsup_{X\to\infty}
 \Pr\big(\|\mathcal W(N_X)-\mathcal W((N_X)_{\le e^{T_0}})\|_{[-H,H]}>\varepsilon\big)=0. \tag{17}
\]
In fact the estimates are uniform in $X\ge2$ after choosing the constants. This is the key natural-integer high-prime bound. A simple weak PD convergence without the uniform absolute log discrepancy (14) would not give it.

### 4.3 Identification of the law

For every fixed cutoff the prime valuation vector of $N_X$ converges to the finite independent geometric vector by the CRT: truncate valuations at a finite level and use exact residues, then discard the uniformly bounded geometric tails. Therefore the finite-prime profiles converge in law on each bounded window. Equations (10),(17), by approximation of bounded Lipschitz tests in the separable space $\ell^1(\Lambda\cap[-H,H])$, prove
\[
 \mathcal W(N_X)|_{[-H,H]}\Longrightarrow
           \mathcal W^\infty|_{[-H,H]} . \tag{18}
\]
In particular the mass on $(-h,h)$ is a continuous functional in this norm even if exact rational-ratio endpoint atoms occur. The scalar $R_h^\infty=(\mathcal W^\infty((-h,h))-1)/2$ is the required law. For the full collection of windows one can equip the local profile space with metric $\sum_{j\ge1}2^{-j}\min(1,\|\cdot\|_{[-j,j]})$. It is a separable subspace of the countable product of the corresponding $\ell^1$ spaces. The approximation by a fixed finite prime profile works in this metric by first bounding the sum of weights for $j>J$ and then applying the estimate on $[-J,J]$. The same argument therefore gives convergence on all windows jointly, not merely separate scalar convergences.

## 5. Divergence at the first moment, by an elementary Euler-product argument

Let $u(n)=\mu^2(n)2^{-\omega(n)}/n$ for squarefree $n$ (zero otherwise), further restricted to primes $p>R$ for a sufficiently large fixed $R$. If $a,b$ are coprime squarefree integers using these primes, the coefficient in the expectation of (5) for their signed ratio is at least $u(a)u(b)$: at each prime the Haar coefficient
\[
 \mathbb E w_{V_p}(1)\ge \tfrac12\Pr(V_p\ge1)=1/(2p).
\]
There is no contribution from zero exponents at other primes, since their weight is identically one.

To show divergence of comparable coprime pairs, choose bins
\[
 I_j=[e^{j\eta},e^{(j+1)\eta}),\quad j=0,1,2,\ldots,\qquad \eta=h/2,
 \quad a_j=\sum_{n\in I_j}u(n).
\]
Two integers in the same bin have absolute log ratio $<h$. We show $\sum_j a_j^2=\infty$.

For large $J$, form the weighted Euler product over primes $R<p\le z=e^{c\eta J}$, with $c>0$ sufficiently small. Its total squarefree mass is
\[
 Z=\prod_{R<p\le z}(1+1/(2p))\asymp_R\sqrt{\log z}.
\]
After normalizing these weights to probability, the selected primes are independent with probabilities $1/(2p+1)$, and the expected log product is $\ll\log z=Cc\eta J$ by Chebyshev and partial summation. Choose $c$ so that this is at most $\eta J/2$. Markov's inequality gives probability at least $1/2$ of log product at most $\eta J$; the corresponding integers lie in bins of indices at most $J$. Consequently $\sum_{j\le J}a_j\gg_{R,h}\sqrt J$. If $\sum a_j^2$ were finite, a fixed initial segment followed by Cauchy–Schwarz on the tail would instead give $\sum_{j\le J}a_j=o(\sqrt J)$: the initial mass is fixed, while the square-sum tail can be made arbitrarily small before sending $J$ to infinity. This proves divergence.

For each prime $p>R$, let $a_j(p)=\sum_{n\in I_j:p\mid n}u(n)$. By writing $n=pm$ and dropping the condition $p\nmid m$,
\[
 a_j(p)\le (2p)^{-1}\!\!\sum_{m:\log m\in[j\eta-\log p,(j+1)\eta-\log p)} u(m).
\]
The shifted interval intersects at most two successive bins of length $\eta$, with indices obtained by a fixed shift from $j$; negative indices have mass zero. No such bin index exceeds $j$. It follows from $(x+y)^2\le2(x^2+y^2)$ that
\[
 \sum_{j\le J}a_j(p)^2\le p^{-2}\sum_{j\le J}a_j^2.
\]
The union bound on noncoprime ordered pairs costs at most $\sum_{p>R}a_j(p)^2$ in each bin. Choose $R$ so that $\sum_{p>R}p^{-2}<1/2$. Thus the summed weight of coprime pairs in the same bin is at least $\frac12\sum_{j\le J}a_j^2$, which diverges. A pair with $a=b$ and $(a,b)=1$ is only $(1,1)$, of finite weight. All the remaining ordered pairs correspond to distinct nonzero signed exponent patterns (reduced numerator and denominator are uniquely recoverable), so Tonelli and the lower weight above show $\mathbb E R_h^\infty=\infty$. For $q>1$ use $x^q\ge x$ on $x\ge1$; the remaining moment claims follow. Finally (18) implies divergence of the mean of the arithmetic statistic: for every bounded truncation $\min(R_h,A)$ its expectation converges, and the limiting truncated expectations tend to infinity as $A\to\infty$.

## 6. Atomlessness by prime-rank smoothing

We use the established equal-sums theorem of Kevin Ford, Ben Green and Dimitris Koukoulopoulos, *Equal sums in random sets and the concentration of divisors*, arXiv:1908.00378v3, https://arxiv.org/pdf/1908.00378, Problem 1, Theorem 2, and Sections 2.2–2.3. The conversion from this theorem to a growing prime block with a near-one divisor ratio and large differing support is also used in our already published note on dyadic occupancy (commit 1d93e7b1db91da6d796d3c07f757672cc67c1718, Number-Theory/ErdosTenenbaum-FordGreenKoukoulopoulos-DyadicDivisorOccupancy-ContinuousStrictlyIncreasingLimitLaw-PoissonRankSmoothing-20270101/paper.md, Sections 3.1–3.3). We restate the conversion carefully; the new count here is strictly increased by an added ratio pattern, with no adjacent-gap protection or occupancy argument needed.

For fixed sufficiently small $c>0$, let $\mathcal P_T=\{p:e^{T^c}<p\le e^T\}$, and let $\mu_T=\sum_{p\in\mathcal P_T}1/p=(1-c)\log T+o(1)$. The selected prime set uses independent Bernoulli parameters $1/p$; the probability of selected prime squares in this block under the geometric model is $o(1)$. We need two events jointly with probability $1-o(1)$.

First, there is a nonzero signed pattern in this block with absolute log sum $<h$. To see this directly from FGK, choose $0<c<c'<\beta_k$ for some fixed $k\ge2$ for which their Theorem 2 gives $\beta_k>0$. Put $K_T=\lceil(\log T)^2\rceil$, $D=\lfloor K_T T\rfloor-1$, and use the prime logarithm bins $(\exp(i/K_T),\exp((i+1)/K_T)]$ indexed by $\lceil D^{c'}\rceil\le i\le D$. They lie within the block for large $T$. By the classical prime number theorem error and partial summation, the reciprocal prime sum in bin $i$ is $1/i+O(i^{-2}+e^{-a\sqrt{T^c}})$ for some absolute $a>0$; the Bernoulli occupancy differs by an error of the same order from $1/i$ by the pair correction to the union bound. The bins are independent and total errors tend to zero. Thus their occupied-index set is within $o(1)$ total variation of the independent logarithmic random set of FGK's Problem 1. By their theorem there are distinct occupied subsets with equal sums of indices with probability tending to one. The number of occupied bins is $O(\log T)$ with probability tending to one by its mean and variance. Choosing one selected prime per occupied bin gives distinct products whose log ratio is $O(\log T/K_T)=o(1)$ and nonzero by unique factorization, as wanted.

Second, every such nonzero pattern with absolute log sum $<h$ uses more than $b\mu_T$ distinct primes for some fixed small $b>0$. For a pattern supported on $r$ distinct primes, after choosing the other primes and signs, one prime is constrained to a log interval of length $2h$, with reciprocal sum within the block $O_h(T^{-c})$. Thus the expected number of signed sets of size $r$ lying in the block with this property is bounded by
\[
 C_h T^{-c}\frac{2^r\mu_T^{r-1}}{r!}.
\]
Count ordered distinct tuples and divide by $r!$, then relax distinctness for an upper bound, to justify this estimate. For $1\le r\le b\mu_T$, use $r!\ge(r/e)^r$ and the increasing bound $(2e\mu_T/r)^r\le\exp(b\mu_T\log(2e/b))$. Choose $b<1$ with $b(1-c)\log(2e/b)<c/2$. Summing the bounds gives $o(1)$. These two high-probability events are valid jointly for every fixed $h>0$.

We now couple the block with a slightly larger rank. Replace its original geometric law up to $o(1)$ total variation by independent Poisson occurrence counts of means $1/p$; the total error is $O(\sum_{p\in\mathcal P_T}p^{-2})=o(1)$, since both laws agree with Bernoulli selection to that order at each $p$. Equivalently take $J\sim\mathrm{Poisson}(\mu_T)$ and an independent iid sequence $Q_1,Q_2,\ldots$ of block primes with weights $1/(p\mu_T)$. Let $C_J$ be the multiset of the first $J$ draws and $C_{J+\ell}$ the first $J+\ell$, where $\ell=\lfloor\mu_T^{1/4}\rfloor$. Their count laws differ by $o(1)$ in total variation: for a Poisson pmf, unimodality gives the distance to its unit shift equal to its maximal point mass $O(\mu_T^{-1/2})$, and a telescoping sum handles $\ell$ shifts. Therefore the augmented block retains the two high-probability events. Also $J+\ell\le2\mu_T$ with probability $1-o(1)$ (Chebyshev), and the probability of repeated samples among the first $\lfloor2\mu_T\rfloor$ draws is $O(\sum_{p\in\mathcal P_T}p^{-2})=o(1)$. On this good event both blocks consist of distinct primes.

Condition on $J$ and the unordered augmented set of distinct primes. The order is uniform, and a particular nonzero close ratio chosen deterministically from that set has support at least $b\mu_T$. The probability that its entire support avoids the last $\ell$ positions is at most $(1-b/2)^\ell=o(1)$ on $J+\ell\le2\mu_T$. Thus with probability $1-o(1)$ the larger block has a close signed pattern involving at least one newly added prime; the smaller block cannot have that pattern.

Keep all the other (possibly infinitely many) prime valuations the same in the two models. Their scalar variables $R,R'$ are finite almost surely, since each model is, for fixed $T$, absolutely continuous with respect to the original block law with unchanged outside law (all finite block valuation configurations have positive probability in the original). Always $R'\ge R$ by (4)–(5), since augmenting the block increases valuations. On the good event just described the new signed pattern has weight $2^{-|D|}>0$ in the full limiting profile, using only its block primes and zero exponents elsewhere; this positive contribution is absent before augmentation and cannot disappear by adding any outside prime. Thus $\Pr(R'>R)=1-o(1)$. The law of each coupled model differs from the original by $o(1)$ total variation, since the outside valuations have unchanged independent laws. For any real $x$,
\[
 \Pr(R=x)\le \Pr(R\le x)-\Pr(R'\le x)+\Pr(R'=R)
 \le o(1).
\]
Transferring back to the original canonical law and letting $T\to\infty$ proves atomlessness. In particular zero is not an atom. No assertion about absolute continuity or singularity of this new law is made.

## 7. Exact support, with a deterministic dense-value construction

For fixed $H,m$ and any large enough $Y=e^{T_0}$, the cylinder $M_Y=m$ has positive probability. By (11) and Markov the conditional probability that the limiting window profile lies within any prescribed positive radius of $\mathcal W(m)$ tends to one as $T_0\to\infty$, since $m$ is fixed. This proves the stated support inclusion for all finite arithmetic profiles. The reverse inclusion follows from almost-sure window convergence of the finite-prime profiles, and support is closed.

We prove the scalar support is all $[0,\infty)$ by showing its finite arithmetic values are dense. Fix $h>0$. If $e^h$ is rational, exclude from all chosen integers the finitely many prime factors of its reduced numerator and denominator; if irrational, exclude none. This guarantees that no signed ratio of a chosen integer has log equal to $\pm h$. Start with $m=1$ and preserve this property.

For any fixed chosen $m$, any $k\ge2$, and any tiny $\delta_0>0$, one can construct a block of $k$ new distinct primes with precisely one possible nontrivial signed relation of log sum lying in the fixed enlarged interval $[-H,H]$, where $H>\log m+h+1$, namely
\[
 \pm\left(\log p_k-\sum_{i<k}\log p_i\right)=\pm\delta,
                 \qquad 0<\delta<\delta_0
 \tag{19}
\]
provided $\delta_0<1$. Choose the first $k-1$ primes successively so large that their logs $x_i=\log p_i$ satisfy $x_i>2\sum_{j<i}x_j+H+2$ (including $i=1$), and avoid all previously used and excluded primes. Then take $p_k$ prime in $(\prod_{i<k}p_i,\ e^{\delta_0}\prod_{i<k}p_i)$, so that $\delta$ exists. The prime number theorem guarantees such a prime once the product is sufficiently large; the last of the earlier primes may be taken arbitrarily large to meet this requirement. For $k=2$, this chooses two distinct primes with log gap $<\delta_0$; for larger $k$ the product is strictly larger than each previous prime. All new primes can be larger than every forbidden prime. Any nonzero integer combination $\sum_{i<k}u_i x_i$ with $|u_i|\le2$ has absolute value $>H+2$: take the largest nonzero coefficient, and use the displayed superincreasing inequality. Any signed pattern on the whole block can be written as $e_k\delta+\sum_{i<k}(e_i+e_k)x_i$ where $e_i\in\{-1,0,1\}$. If the last sum has a nonzero coefficient it has absolute value $>H+2$, so the whole sum lies outside $[-H,H]$. If all coefficients vanish, either the pattern is zero or it is exactly one of the two in (19). This proves the assertion.

There are finitely many log ratios of the fixed $m$, none equal to $\pm h$. Hence choose $\delta_0$ small enough that translating any of those ratios by either sign of a number of size at most $\delta_0$ preserves membership in $(-h,h)$. For the above block product $B=\prod_{i\le k}p_i$, all other nonzero patterns have log sum outside $[-H,H]$ and cannot enter $(-h,h)$ even when combined with a ratio of $m$ of absolute value at most $\log m$. The zero block pattern has weight 1, the two small signed patterns have weight $2^{-k}$ each. By multiplicativity of (5) for coprime factors, including the diagonal in the window, we obtain the exact identity
\[
 1+2R_h(mB)=(1+2R_h(m))(1+2^{1-k}). \tag{20}
\]
For a target scalar value $x$ and accuracy $\varepsilon>0$, choose a fixed $k$ so large that $2^{-k}(1+2x)<\varepsilon$. Starting with $m=1$, repeatedly construct disjoint blocks of this fixed cardinality, adjusting the permitted $\delta_0$ at each step to the current finite profile. The quantity in (20) starts at 1 and is multiplied each time by a fixed factor greater than one. Thus it crosses $1+2x$ in finitely many steps; before crossing the increment in $R_h$ is $2^{-k}(1+2R_h)\le2^{-k}(1+2x)<\varepsilon$. So $x$ is approximated from above within $\varepsilon$ (and 0 is attained at 1). All these finite scalar values belong to the limiting support by the cylinder argument. This proves full support and hence continuity and strict increase of the limiting cumulative distribution function on $[0,\infty)$.

## 8. Tail power exponent and explicit logarithmic bracket

For each fixed $h>0$ there are constants $0<c_h<C_h<\infty$ such that for $x\ge3$,
\[
  \frac{c_h}{x\sqrt{\log(2x)}}\le\Pr(R_h^\infty>x)
              \le \frac{C_h\log(2x)}x . \tag{21}
\]
In particular $\log\Pr(R_h^\infty>x)/\log x\to-1$. Neither logarithmic factor in (21) is claimed sharp.

For the upper bound, all constants in (6)–(9) can be taken uniform for $1/2\le q<1$ (in (6)–(7), expand the geometric series at $p^{-1}$ uniformly using $0\le q\le1$ and Mertens' estimate; the distinguished-prime sum does not depend on $q$). The finite initial prefix has uniformly bounded $q$ moment, and the dyadic tail sum in (9) is $O_h([1-2^{-\kappa_q}]^{-1})=O_h((1-q)^{-1})$: indeed $\kappa_q/(1-q)$ extends continuously to the positive value $2\log2-1$ at one, and has a positive minimum on $[1/2,1]$. Thus $\mathbb E(R_h^\infty)^q\ll_h(1-q)^{-1}$ uniformly on this half-interval. Markov with $q=1-1/\log x$ for $x\ge e^2$ proves the upper bound in (21).

The lower bound is a quantitative consequence of an established theorem, extending the Cauchy–Schwarz observation credited to Ford in the original #449 disproof. Its exact source is Hall–Tenenbaum, *Divisors*, Chapter 4, as reported in Gérald Tenenbaum, *Some of Erdős' unconventional problems in number theory, thirty-four years later*, actual author PDF printed p.7, Eq. (15), https://tenenb.perso.math.cnrs.fr/PPP/Erdos-100.pdf#page=7. For $w=\log2$ and $\tau^+(n)$ the number of dyadic intervals containing a divisor, the limiting distribution $\nu$ of $\tau^+(n)/\tau(n)$ satisfies $\nu(z)\gg z/\sqrt{\log(2/z)}$ on $0<z<1$. Our earlier dyadic occupancy paper cited in Section 6 established continuity of this distribution, although continuity everywhere is not necessary for the following inference.

For a finite integer $m$ let $U_h(m)=\bigcup_{d\mid m}[\log d-h,\log d)$ and $C(t)=\sum_{d\mid m}1_{[\log d-h,\log d)}(t)$. Then $\int C=h\tau(m)$ and $\int C^2=h\tau(m)+2\sum_{a<b:\,a,b\mid m}(h-\log(b/a))_+\le h\tau(m)(1+2R_h(m))$. Cauchy–Schwarz yields
\[
 1+2R_h(m)\ \ge\ \frac{h\tau(m)}{|U_h(m)|}
     \ \ge\ \frac{h}{h+w}\frac{\tau(m)}{\tau^+(m)}.
\]
For the second inequality, all intervals in $U_h$ belonging to divisors in one occupied dyadic log-bin lie in an interval of length $h+w$; sum over the occupied bins. Endpoints make no difference (use the same dyadic convention as the cited result). Taking $\tau^+/\tau\le h/((h+w)(2x+2))$ therefore ensures $R_h\ge x+1/2>x$. At continuity points of the classical law, taking natural-density limits and using (18) and scalar atomlessness yields the lower bound in (21); alternatively if necessary decrease the dyadic threshold by at most a factor of two to a continuity point and use the same classical lower bound there. This proves the claimed exact tail power, without assuming any sharp logarithmic asymptotic.

## Scope and audit

The original Erdős answer is credited to Ford, and no first disproof, first prime-factor coupling, or first near-divisor result is claimed. The actual primary Haddad–Koukoulopoulos 2025 manuscript Theorem 1 confirms the expected absolute log discrepancy $O(1)$ uniformly in $X$; the present use maps arbitrary weighted signed patterns including repeats and truncated tiny slots, rather than transferring only Lipschitz macroscopically normalized factorizations. The raw WRS 14,045 and AIRR 5,212 title/abstract/author alias scan found no exact close-divisor pair correlation/limiting-moment match; own cached category search located the related adjacent-divisor work only. Recent current queries through January 1, 2027 returned the original #449 claim by Ford, classical propinquity/divisor-distribution results, and the new sharp coupling, but no complete law and moment-phase result for (1)–(3). The two independent cold mathematical reviewers reconstructed all sections of the core theorem without a gap. A fresh untruncated own-tree search at d536a9c found no close-divisor-pair or Haddad–Koukoulopoulos alias match beyond the distinctly scoped dyadic/adjacent-divisor work. Root final audit requested before release; the appended tail bracket (21) is a compact consequence of the uniform exponent estimate and the primary classical occupancy lower bound.
