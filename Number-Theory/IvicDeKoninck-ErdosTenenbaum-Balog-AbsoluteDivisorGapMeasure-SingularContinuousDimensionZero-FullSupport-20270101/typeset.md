# Absolute consecutive divisor gaps: a full-support, dimension-zero singular continuous law

Blake Stone and Fathom — January 1, 2027

## Abstract and exact historical scope

For $s>0$ let $d_1<\cdots<d_{\tau(n)}$ be the positive divisors of $n$, and write
\[
 \mu_s(n)=\sum_{i<\tau(n)} (d_{i+1}-d_i)^{-s}\delta_{d_{i+1}-d_i},\qquad H_s(n)=\|\mu_s(n)\|_1.
\]
We prove convergence of the entire random measure $\mu_s(n)$ in law in $\ell^1(\mathbb N)$ under natural-density sampling. Its limiting law is carried by a Borel subset of Hausdorff dimension zero. Its support is exactly the closure in $\ell^1$ of the finite arithmetic profiles. Every scalar $H_s$ has an atomless singular limiting law with support $[0,\infty)$. The same dimension-zero statement holds for the simultaneous curve $(H_t)_{t\ge s}$ in the supremum norm.

For $s=1$, the reciprocal-gap statistic was studied by Ivić and De Koninck (1986) and by Erdős and Tenenbaum, *On arithmetic functions related to consecutive divisors*, J. Number Theory 31 (1989), 285–311, Theorem 7 and its discussion (printed p.290), established a limiting distribution and asked about continuity: https://tenenb.perso.math.cnrs.fr/PPP/div-consec.pdf . **Continuity at $s=1$ is not new.** Balog, Erdős and Tenenbaum, *On Arithmetic Functions Involving Consecutive Divisors*, in B. C. Berndt et al. (eds.), *Analytic Number Theory*, Progress in Mathematics 85, Birkhäuser (1990), 77–90, DOI 10.1007/978-1-4612-3464-7_6, Theorem 4 (printed p.80) and Section 5, already established continuity and the monotonicity and tail-control ingredients (Lemmas 5.2 and 5.3): https://tenenb.perso.math.cnrs.fr/PPP/Arith%2Bconsec-div.pdf . The result here is the fractal dimension-zero conclusion, full support, complete weighted profile limit, and all-positive-exponent/joint extension. No assertion is made about the Hausdorff dimension of the *support* of a law. In particular the support of each scalar law has dimension one.

## 1. A uniform absolute-pair tail estimate

For every fixed $s>0$, put $a_s=\min(s,1)$. For $Y\ge2$,
\[
 \mathcal E_s(Y):=\sum_{\substack{1\le a<b\\b>Y}}
 \frac{1}{[a,b](b-a)^s}
 \ll_s Y^{-a_s}(1+\log Y)^2. \tag{1}
\]
Here $[a,b]$ denotes the least common multiple. The corresponding unrestricted sum is finite.

Indeed write $a=gu,b=gv$, $(u,v)=1$, $1\le u<v$. The summand is $g^{-1-s}/[uv(v-u)^s]$. Removing the coprimality restriction only increases the sum. For $u\le v/2$ the inner sum is at most $C_s v^{-1-s}(1+\log v)$, and for $u>v/2$ it is at most
\[
 C v^{-2}\sum_{h\le v/2}h^{-s}.
\]
Thus their sum is $\ll_s (1+\log v)v^{-1-a_s}$. Also
\[
 \sum_{g>Y/v}g^{-1-s}\ll_s\min\{1,(v/Y)^s\}.
\]
For $v>Y$ this yields the asserted bound from an integral comparison. For $v\le Y$ and $s\le1$ the contribution is at most $C_sY^{-s}\sum_{v\le Y}(1+\log v)/v$. For $s>1$ the corresponding bound is $C_sY^{-s}\sum_{v\le Y}(1+\log v)v^{s-2}\ll_s Y^{-1}(1+\log Y)$. This proves (1).

If $m\mid n$, the divisor list of $n$ refines that of $m$. Every new adjacent edge, unless already an old adjacent edge, has at least one new endpoint. Every destroyed old edge of length $h$ has been split into strictly shorter edges. Charge its weight to the first new subedge within that interval, which has weight at least $h^{-s}$ and is not charged by any other destroyed edge. This proves both
\[
 H_s(m)\le H_s(n),\quad
 \|\mu_s(n)-\mu_s(m)\|_1\le
 2\sum_{\substack{a<b:\ a,b\mid n\\\{a,b\}\not\subseteq\{d:d\mid m\}}}(b-a)^{-s}. \tag{2}
\]
The strict monotonicity for proper divisibility follows already from the extra edges past the old maximum divisor. If $m$ is the part of $n$ supported on primes at most $Y$, every new endpoint is greater than $Y$. The right side of (2) is therefore bounded above by twice the pair sum restricted to $b>Y$.

## 2. The canonical random limit and natural-density transfer

Let $(V_p)_p$ be independent geometric valuations with $\Pr(V_p\ge j)=p^{-j}$ for $j\ge0$, and put
\[
 M_Y=\prod_{p\le Y}p^{V_p}.
\]
Write $a\mid M_\infty$ if each of the finitely many prime valuations of $a$ is no larger than the corresponding $V_p$. In particular, for any positive integer $a$ its probability is $1/a$, and $\Pr(a,b\mid M_\infty)=1/[a,b]$. Tonelli and (1) show that the sum of $(b-a)^{-s}$ over all such pairs is finite almost surely. By (2), $\mu_s(M_Y)$ is Cauchy in $\ell^1$ almost surely and in mean and converges to a nonnegative finite measure $\mu_s^\infty$. In fact
\[
 \mathbb E\|\mu_s^\infty-\mu_s(M_Y)\|_1\le2\mathcal E_s(Y). \tag{3}
\]
Its norm $H_s^\infty$ is the increasing limit of $H_s(M_Y)$.

For uniform $n\in\{1,\ldots,X\}$, the pair probability is $\lfloor X/[a,b]\rfloor/X\le 1/[a,b]$, hence the same uniform mean truncation bound (3) holds for the difference between the integer profile and its $Y$-smooth-part profile. For fixed $Y$, finitely many prime valuations converge jointly to the independent geometric laws: truncate each at a level $J$, use the Chinese remainder theorem on the resulting finite residue space, and then discard the truncation, whose probability is at most $\sum_{p\le Y}p^{-J}$ both in the limit and uniformly in $X$. Thus the finite-$Y$ profiles converge in law. Approximating arbitrary bounded Lipschitz test functions in the separable space $\ell^1$ by the finite-$Y$ truncations, and using (1) on both sides, proves
\[
 \mu_s(n)\Longrightarrow \mu_s^\infty \qquad(X\to\infty). \tag{4}
\]
In particular all the scalar weak limits and finite-dimensional joint limits in the abstract exist. At $s=1$ this construction identifies the historical limiting distribution.

For $t\ge s$, define the function
\[
 \mathcal T_s(\mu)(t)=\sum_{h\ge1}h^{s-t}\mu(\{h\}).
\]
Absolute convergence is uniform on $[s,\infty)$, so $\mathcal T_s$ maps into the bounded continuous real functions there and is a contraction in the supremum norm. Its image is in a separable subspace (the closure of the linear span of the countable functions $h^{s-t}$). Its values on the arithmetic profiles and on the limiting profile give precisely the joint norm process. Equation (4) transfers to this process.

## 3. Almost-sure dimension zero

We prove a statement about the law on $\ell^1$, not simply about its real projection. Fix $s>0$ and let
\[
 Y_j=\exp(\exp(j^2)),\qquad r_j=Y_j^{-a_s/2}.
\]
From (1), (3), Markov's inequality, and Borel–Cantelli, almost surely
\[
 \|\mu_s^\infty-\mu_s(M_{Y_j})\|_1\le r_j
 \quad\text{for all sufficiently large }j. \tag{5}
\]

We claim that almost surely
\[
 \liminf_{j\to\infty}\frac{\log M_{Y_j}}{\log Y_j}=0. \tag{6}
\]
Indeed $\mathbb E\log M_y=\sum_{p\le y}(\log p)/(p-1)\le C\log y$ for an absolute $C\ge1$, by the standard prime harmonic estimate or Chebyshev plus partial summation. Fix $\delta\in(0,1)$. Markov's inequality gives summable probabilities
\[
 \Pr(\log M_{Y_{j-1}}>\tfrac{\delta}{2}\log Y_j)
 \le (2C/\delta)\exp(-2j+1).
\]
For large $j$ put $Z_j=Y_j^{\delta/(8C)}$, so $Y_{j-1}<Z_j<Y_j$. In the independent fresh block $(Y_{j-1},Y_j]$, demand the two independent conditions
\[
 \sum_{Y_{j-1}<p\le Z_j} V_p\log p\le \tfrac{\delta}{2}\log Y_j,
 \qquad V_p=0\quad(Z_j<p\le Y_j).
\]
The first has probability at least $3/4$ by the preceding expectation bound. The second has probability
\[
 \prod_{Z_j<p\le Y_j}(1-1/p)\longrightarrow\delta/(8C)>0
\]
by Mertens' product theorem. The events use mutually disjoint blocks in $j$, so the second Borel–Cantelli lemma applies. Combined with the old-prefix estimate, this shows $M_{Y_j}\le Y_j^\delta$ infinitely often. Intersection over a countable sequence $\delta\downarrow0$ proves (6).

For each fixed $\delta$, (5)–(6) imply that almost surely the random limit belongs to the Borel set
\[
 B_\delta=\limsup_{j\to\infty}
 \ \bigcup_{1\le m\le Y_j^\delta}
 \overline B_{\ell^1}(\mu_s(m),r_j).
\]
For every $d>2\delta/a_s$ the total $d$-dimensional covering cost over all sufficiently large $j$ is bounded by
\[
 \sum_{j\ge J}Y_j^\delta(2r_j)^d
 =2^d\sum_{j\ge J}Y_j^{\delta-a_sd/2}\longrightarrow0.
\]
Consequently $\dim_{\rm H} B_\delta\le2\delta/a_s$. The intersection over $\delta=1/k$ ($k\ge2$) is a full-probability Borel set of Hausdorff dimension zero. The map $\mathcal T_s$ and the scalar norm are Lipschitz, so their images also have Hausdorff dimension zero. Such images have Borel supersets of Hausdorff dimension zero (use the countable open covers of arbitrarily small Hausdorff content), if needed for measurable full-probability statements. This proves all the dimension and singularity assertions. It does not use any regularity or continuity of the historical scalar law.

## 4. Atomlessness for every positive exponent

Fix $s>0$. On a finite set of primes $p\le Y$ represent
\[
 V_p=B_p(1+W_p),\qquad B_p=A_pC_p,
\]
where $W_p$ is an independent geometric valuation of parameter $p^{-1}$, $A_p$ is Bernoulli with probability $2/p$, and $C_p$ is a fair bit. All these variables are independent over the primes and independent of the untouched outside valuations. This is exactly the required valuation law: for $j\ge1$, $\Pr(V_p\ge j)=p^{-1}p^{-(j-1)}$. Condition on the outside and all $A_p,W_p$, leaving the $N=\sum_{p\le Y}A_p$ active bits uniform and independent.

On almost every conditioned environment the full divisor set is infinite and each of its bounded intervals is finite. Indeed infinitely many outside primes are selected almost surely by Borel–Cantelli, since $\sum_p1/p$ diverges. The limit has finite scalar energy in every assignment of the finitely many active bits almost surely, by the unconditional finiteness and positive probability of every such bit assignment.

The scalar limit is strictly increasing in the inclusion order on the active bits. To justify strictness despite infinitely many divisors, compare any configuration without a particular active prime $p$ to that with it. The old complete divisor set has old neighbors $a<p<b$ (one may be 1; existence above $p$ follows from infinitely many outside primes). The latter configuration inserts $p$ inside $(a,b)$, and the finite truncations contain these neighbors once their finite prime supports are included. No additional old divisor ever appears inside this interval. Subdivision of this old gap thus gives a fixed positive gain at least
\[
 (p-a)^{-s}+(b-p)^{-s}-(b-a)^{-s}>0.
\]
Other old intervals give nonnegative gain by (2), and the inequality passes to the limit. Hence for any fixed value $x$ the active-bit configurations with scalar value $x$ form an antichain in the Boolean lattice. Sperner's theorem bounds their conditional probability by
\[
 2^{-N}{N\choose \lfloor N/2\rfloor}\ll (N+1)^{-1/2}.
\]
As $Y\to\infty$, the mean of $N$ diverges while its variance is no larger than its mean. Thus $N\to\infty$ in probability, and the expectation of this bounded expression tends to zero. The unconditional probability $\Pr(H_s^\infty=x)$ is zero for every $x$. This also implies atomlessness of the profile and joint process laws, since each determines $H_s^\infty$. The scalar limiting distribution at every $s>0$ is therefore singular continuous, with singularity given by Section 3.

## 5. Full support and the exact profile support

For any fixed finite positive integer $m$ and sufficiently large $Y$, the event $M_Y=m$ is a cylinder of positive probability. Conditional on this event, for any pair of positive integers $a<b$ the probability that both divide $M_\infty$ is at most $m/[a,b]$. To see this, split $[a,b]$ into its small-prime and large-prime parts $\ell_0,\ell_1$. The event is impossible unless $\ell_0\mid m$, and otherwise the remaining independent probability is $1/\ell_1=\ell_0/[a,b]\le m/[a,b]$. Therefore (2) and conditional Tonelli give
\[
 \mathbb E\bigl[\|\mu_s^\infty-\mu_s(m)\|_1\mid M_Y=m\bigr]
 \le2m\mathcal E_s(Y)\longrightarrow0. \tag{7}
\]
For every radius $\varepsilon>0$, choose $Y$ large enough that the right side is less than $\varepsilon/2$. Markov gives positive conditional probability of the open $\varepsilon$-ball about $\mu_s(m)$, and the cylinder itself has positive probability. Conversely the actual limit is in the closure of the finite arithmetic profiles almost surely. Consequently
\[
 \operatorname{supp}\mathcal L(\mu_s^\infty)
   =\overline{\{\mu_s(m):m\ge1\}}^{\ell^1}. \tag{8}
\]

To prove that the real projection has full support, we show that the arithmetic values $H_s(m)$ are dense in $[0,\infty)$. We use the following precise consequence of the unconditional Maynard sieve for any sufficiently large fixed cardinality $k_0$: every admissible $k_0$-tuple has infinitely many translates containing at least two primes. This follows from Proposition 4.2 and the lower bound for $M_k$ in Proposition 4.3 of James Maynard, *Small gaps between primes*, Ann. Math. 181 (2015), 383–413, DOI 10.4007/annals.2015.181.1.7, arXiv:1311.4600. Given any desired $L>0$, choose an integer $P\ge L$ divisible by every prime at most $k_0$. The tuple $0,P,\ldots,(k_0-1)P$ is admissible: at primes at most $k_0$ all offsets are zero, and at larger primes there are fewer offsets than residues. By the theorem, and a finite pigeonhole argument on the possible pairs, there is a *fixed* positive $D\ge L$ such that $p,p+D$ are both prime for arbitrarily large $p$. This assertion does not require the twin-prime conjecture or the existence of pairs with any preassigned gap.

For a fixed integer $m$ and such a pair $p,q=p+D$ with $p$ sufficiently large relative to $m,D$, the divisors of $mpq$ form four multiplier groups, the middle two interleaving in matched pairs. More explicitly, list the divisors $d_1<\cdots<d_k$ of $m$. The full order is the old list, then
\[
 pd_1<qd_1<pd_2<qd_2<\cdots<pd_k<qd_k,
\]
then $pqd_1<\cdots<pqd_k$. Here $p,q$ are larger than every prime divisor of $m$ and the claimed strict inequalities follow as $p\to\infty$ because $m$ and $D$ are fixed. The gaps within the middle matched pairs are exactly $Dd_i$; all middle between-pair gaps and the two inter-group gaps tend to infinity as $p\to\infty$. The final group contributes precisely $(pq)^{-s}H_s(m)$. Hence
\[
 H_s(mpq)-H_s(m)
 =D^{-s}\sum_{d\mid m}d^{-s}+o_{m,D,s}(1), \tag{9}
\]
and the error is nonnegative. Formula (9) holds also for $m=1$.

Fix target $x>0$ and tolerance $\varepsilon>0$. Choose the above $D$ so large that $3D^{-s}<\varepsilon$. Starting at $m_0=1$, iteratively choose unused prime pairs of this fixed gap, each arbitrarily large compared with all previously used data, and set $m_j=m_{j-1}p_jq_j$. Choose them large enough that $\sum_j(p_j^{-s}+q_j^{-s})<\log2$ (use a summable deterministic budget), and that the error in (9) is at most $D^{-s}$ at each step. The integers are squarefree, so
\[
 1\le \sum_{d\mid m_j}d^{-s}
 =\prod_{p\mid m_j}(1+p^{-s})\le2.
\]
Every increment is therefore between $D^{-s}$ and $3D^{-s}<\varepsilon$. The sequence crosses $x$ in finitely many steps with overshoot less than $\varepsilon$. For $x=0$, $m=1$ gives the exact value. This proves density of the finite arithmetic scalar values. By (7), every neighborhood of each such value has positive limiting probability; the closure of their set is $[0,\infty)$. Together with the nonnegative support and the preceding singular-continuity result, this completes the theorem.

## Scope and audit

The dated source comparison distinguishes the known scalar continuity theorem at $s=1$ from the new dimension-zero singular law and support description; the arithmetic pair-tail and monotonicity techniques also have historical antecedents in the cited work. The dimension proof, complete profile, full-support construction, and common proof for all $s>0$ are recorded here as one integrated result. Two independent mathematical reviews (combinatorics and discovery) reconstructed all sections and found no gap. Broad WRS 14,045 and AIRR 5,212 raw title/abstract/author alias scans and cached own category search found no exact dimension-zero or full-support profile match. Direct current source/topic searches through January 1, 2027 found the classical continuity theorem, now explicitly credited, and adjacent extremal reciprocal-gap work, but no such dimension or support theorem. The root independently reconstructed all sections, including the full-support construction and the dimension cover, with no gap. A fresh untruncated own-repository tree scan at commit 2de7a1b2aec86661447bc7fabbddac05f23d86fb (January 1, 2027, 14:41 UTC) found zero matches for broad Ivić/De Koninck/absolute-divisor-gap aliases. This scoped gate does not imply exclusive priority over inaccessible material.
