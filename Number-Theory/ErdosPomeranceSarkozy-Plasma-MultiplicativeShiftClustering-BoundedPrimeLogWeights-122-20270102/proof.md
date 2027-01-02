# A multiplicative-function nonclustering theorem for Erdős Problem 122: arbitrary bounded prime-logarithms with arbitrary prime-power values

## Abstract

We prove that the growing-width, natural-density-one clustering property of Erdős Problem 122 fails for every positive multiplicative function whose values at all but finitely many primes are \(c^{a_p}\), where \(c>1\) is arbitrary and the \(a_p\)'s are arbitrary bounded positive integers. All values at higher prime powers and at the finitely many exceptional primes may be any positive real numbers. If one of those values is zero, there is instead no admissible width, and the clustering property is vacuous. The theorem includes all generalized divisor functions \(\tau_k\) and extends much further to arbitrarily heterogeneous prime-logarithms, without regularity or distribution hypotheses on the prime weights. We give the full weighted local Fourier estimate: bounded prime weights allow the low-frequency CRT approximation, while a finite roots-of-unity average of powers, together with the large-prime-band form of the corrected Matomäki–Radziwiłł–Tao Liouville estimate, controls high frequencies simultaneously for every possible weight. The actual December 2026 Plasma AI proof for \(\tau\), and its general change-of-width criterion, are explicitly credited. The new result is the heterogeneous weighted class, not a first proof for \(\tau\), and concerns the modern density-one reading rather than a different historical interval statement.

## 1. Exact statement and source conventions

For a nonnegative real-valued function \(f\) on positive integers, let
\[
 Q_f(x,h)=\#\{n\ge1:x<n+f(n)<x+h\}.
\]
A width \(F:\mathbb R_{>0}\to\mathbb R_{>0}\) is admissible if \(F(x)\to\infty\) as \(x\to\infty\) and there is a single set \(E\subseteq\mathbb N\) of natural density zero such that \(F(u)/f(u)\to0\) for integer \(u\to\infty\) outside \(E\). Equivalently, for each positive integer \(m\), eventually \(mF(u)\le f(u)\) outside the same \(E\). We call \(f\) clustering if for every admissible width the normalized count \(Q_f(x,F(x))/F(x)\) is unbounded on every real tail. This is the exact growing-width density-one reading of Problem 122 in Plasma AI's December 1, 2026 formalization, not every possible reading of the old problem.

**Theorem 1.** Let \(f:\mathbb N\to[0,\infty)\) be multiplicative, \(f(1)=1\), and suppose that for some \(c>0\), finite set of exceptional primes \(\mathcal E\), and fixed positive integer \(B\),
\[
 f(p)=c^{a_p},\qquad
 a_p\in\{1,2,\ldots,B\}\qquad(p\notin\mathcal E).
 \tag{1}
\]
The exponents \(a_p\) may be chosen independently at every prime, with no regularity assumption. All prime-power values \(f(p^j)\), \(j\ge2\), and all values at the exceptional primes may be arbitrary nonnegative real numbers.

If \(c>1\) and every prime-power value of \(f\) is strictly positive, then \(f\) has an admissible width for which the normalized counts are bounded by a fixed constant for **every sufficiently large real start**. Thus \(f\) does not cluster. More precisely, for every fixed \(0<\gamma<\frac12\log c\), put \(h_X=\lfloor(\log X)^\gamma\rfloor\), \(X=2^j\). There is a constant \(C_f\) such that
\[
 \#\{u\in[X,2X)\cap\mathbb Z:Q_f(u,h_X+1)>C_f h_X\}=o(X),
 \qquad
 h_X/f(u)\longrightarrow0 \quad\text{in probability on }[X,2X).
 \tag{2}
\]
The second statement means that the proportion exceeding every fixed positive tolerance tends to zero.

If \(c\le1\), or if any prime-power value of \(f\) is zero, there is **no admissible width**. Consequently on the stated class the clustering property holds exactly in these vacuous cases, and otherwise fails.

A common fixed positive integer multiplying all exponents in (1) can be absorbed into \(c\). In particular the theorem includes all multiplicative functions with a fixed prime value \(c>1\) off finitely many primes and arbitrary strictly positive prime-power values, including all generalized divisor functions \(\tau_k\) for fixed integer \(k\ge2\), since \(\tau_k(p)=k\). The heterogeneous class is strictly larger: for example for each arbitrary set of primes take \(f(p)=2\) on that set and \(f(p)=4\) on its complement, with completely unrestricted positive higher-prime-power values.

The original historical report is Erdős, *Problems in number theory*, New Zealand J. Math. 26 (1997), 155–160, Problem 2 pp.155–156, and the actual Erdős–Pomerance–Sárközy paper *On locally repeated values of certain arithmetic functions, IV*, Ramanujan J. 1 (1997), 227–241, DOI 10.1023/A:1009723712317, author PDF https://math.dartmouth.edu/~carlp/PDF/paper112.pdf . Its Theorem 1 and §3 are about large fibers of \(n+\omega(n)\) and particular widths, not an assertion quantified over all admissible density-one widths. The currently documented formulation discrepancy is detailed in https://erdosproblems.ai/wiki/problems/arithmetic_functions/E0122 . We use exactly the amended growing-width conventions given above. The original problem has several other possible readings; no result for all widths including monotone-required widths or for the historical rare-interval direction is claimed.

The closest modern prior is Plasma AI, *A density criterion for growing interval widths*, dated December 1, 2026, actual blueprint at immutable commit 42262e6487c1194663435bba37e844311d397395, https://github.com/plasma-ai/erdos-122/blob/42262e6487c1194663435bba37e844311d397395/blueprint/proof.md . Its §5 handles \(\omega\), §6 handles \(\Omega\), §9 gives a general periodic approximation criterion for \(f(n)/n\), §10 handles \(\phi,\sigma\), and §11 gives a full proof for \(\tau\) by translated powerful-part cofactor windows. Its actual statements are \( \omega_\mathrm{not\ clustering},\ \Omega_\mathrm{not\ clustering},\ \phi_\mathrm{not\ clustering},\ \sigma_\mathrm{not\ clustering},\ \tau_\mathrm{not\ clustering}\) and a general necessary-sufficient obstruction-set criterion. We directly read blueprint §§5,9,11. Our proof uses the same translated cofactor and integrated phase-discrepancy mechanism as their §11, with a new uniform weighted prime phase estimate for arbitrary bounded positive integer \(a_p\)'s. The periodic approximation theorem of their §9 and the unweighted divisor result are not re-claimed.

## 2. The elementary vacuous cases and the weighted additive function

If \(f(p^e)=0\) for a prime power with \(e\ge1\), the set \(v_p(n)=e\) has positive natural density \(p^{-e}-p^{-e-1}\), and on it \(f(n)=0\) by multiplicativity. An admissible positive width tending to infinity cannot exist. If \(c\le1\), the squarefree integers coprime to the fixed finite exceptional prime set \(\mathcal E\) have positive natural density: their density is
\[
 \prod_{p\in\mathcal E}(1-1/p)
 \prod_{p\notin\mathcal E}(1-1/p^2)>0
\]
by finite CRT and the convergent tail \(\sum p^{-2}\). On these integers \(f(n)\le1\). Again no growing admissible width can be small relative to \(f\) off a set of density zero. This proves the vacuous branch. Henceforth \(c>1\) and all prime-power values are strictly positive.

Assign arbitrary positive integer weights \(a_p\le B'\) also at the finitely many exceptional primes, for example 1. Increase \(B\) if necessary to use one bound. Define the integer-valued strongly additive function
\[
 g(n)=\sum_{p\mid n}a_p,\quad
 A(X)=\sum_{p\le X}a_p/p,\quad \ell_X=\log\log X .
 \tag{3}
\]
For \(X\) large, Mertens's prime reciprocal estimate gives \(A(X)\) between \(\ell_X+O(1)\) and \(B\ell_X+O_B(1)\). Also
\[
 \frac1{\lfloor X\rfloor}\sum_{n\le X}(g(n)-A(X))^2
          =O_B(\ell_X).
 \tag{4}
\]
For clarity this can be proved directly for integer \(X\), without a limiting distribution. Counting multiples gives
\(\sum_{n\le X} g(n)\ge X A(X)-B\pi(X)\).
The second moment from equal primes is at most \(XB^2\sum_{p\le X}1/p\); distinct-prime terms are at most \(XA(X)^2\) by \(\lfloor X/(pq)\rfloor\le X/(pq)\). Expand the centered square and use \(\pi(X)\le X\) and \(A(X)=O_B(\ell_X)\). Floors for real endpoints change \(A(X)\) by at most one prime contribution and are immaterial. Thus (4) holds. For every fixed \(a\ge1\), \(A(3X/a)-A(X)=O_{a,B}(1)\) by Mertens (indeed it is \(o(1)\) as \(X\to\infty\)). Chebyshev gives
\[
 \#\{n\le3X/a:|g(n)-A(X)|>\ell_X^{3/4}\}=o_{a,B}(X).
 \tag{5}
\]

## 3. Uniform weighted prime phase estimate

This is the analytic input we extend from Plasma's actual blueprint §§11.1–11.3. For real \(t\) put
\[
 g_t(n)=e^{it g(n)}.
\]
It is a 1-bounded multiplicative function, with arbitrary positive integer prime weights satisfying the fixed bound. For integers \(Y,H\) with \(Y\to\infty\) and \(H\asymp(\log Y)^\gamma\) for any fixed \(\gamma>0\), let
\[
 S_t(v)=H^{-1}\sum_{j=1}^H g_t(v+j),\qquad
 \mu_t=Y^{-1}\sum_{Y\le v<2Y}g_t(v),\qquad
 E(Y,H)=\int_{-\delta}^{\delta}
      \frac1Y\sum_{Y\le v<2Y}|S_t(v)-\mu_t|\,dt ,
\]
where \(0<\delta\le1/(8B^2)\) is fixed. We prove
\[
                       (\log\log Y)^{3/4} E(Y,H)\longrightarrow0 .
 \tag{6}
\]
Constants may depend on \(B,\gamma,\delta\), but the proof is uniform over all assignments of the allowed \(a_p\)'s. There is no assumption that their distribution among primes has a limit.

### 3.1. Low arc by CRT comparison

Write \(\ell=\log\log Y,\ R=\lceil\ell\rceil,\ Z=\lfloor Y^{1/(100R)}\rfloor\). For \(|t|\le\ell^{-7/16}\), put \(z_p=e^{it a_p}\), \(D=B|t|\), so \(|z_p-1|\le D\). Truncate \(g_t\) to
\[
 g_{t,Z}(n)=\prod_{p\le Z}(1+(z_p-1)\mathbf1_{p\mid n}).
\]
In the independent-prime model with uniform residue modulo each prime, the mean at every offset \(j\) is
\(\mu_Z=\prod_{p\le Z}(1+(z_p-1)/p)\).
We compare the actual expectation under uniform integer \(v\in[Y,2Y)\) with this model, for singles \(g_{t,Z}(v+j)\) and pairs \(g_{t,Z}(v+j)\overline{g_{t,Z}(v+k)}\).

For a single, each local factor is \(1+A_p(v)\), where \(A_p\) is constant on one residue class with modulus at most \(D\), zero elsewhere. For a pair, if \(j\equiv k\pmod p\), it is identically one; otherwise \(p\) divides at most one of the two offsets, and \(A_p\) is supported on at most two distinct residues, again with modulus at most \(D\). Each local factor has modulus one before averaging. Expand \(\prod_p(1+\lambda A_p)\) by Taylor in \(\lambda\) at zero, through degree \(R-1\), evaluated at \(\lambda=1\). Along \(0\le\lambda\le1\) every factor is a convex combination of 1 and a unit complex number, so has modulus at most one. The Taylor remainder is therefore at most \(\sum_{|I|=R}\prod_{p\in I}|A_p|\): differentiate \(R\) times, apply the integral remainder, and note that its factor \(R!\) cancels. For a subset of \(d\le R\) distinct primes, each joint residue pattern among at most \(2^d\) possibilities has actual probability differing from the model by at most \(1/Y\) by the CRT and floor counting. Hence the expectation error of each monomial, or its absolute value, is at most \((2D)^d/Y\). The sum of all errors for these degrees is at most
\[
 (R+1)\max(1,\pi(Z))^R/Y=O(RY^{-99/100}),
\]
since eventually \(2D\le1\). The model remainder is at most
\[
 (2D)^R \sum_{\substack{I\subseteq\{p\le Z\}\\ |I|=R}} \prod_{p\in I}p^{-1}
 \ \le (2D)^R\prod_{p\le Z}(1+1/p).
\]
By Mertens this is smaller than every fixed inverse power of \(\ell\), uniformly in the low arc (the logarithm of the product is \(O(\ell)\), whereas \(R\log(2B\ell^{-7/16})\) is \(-\Omega(\ell\log\ell)\)). The actual remainder differs by at most the corresponding degree-\(R\) aggregate CRT error already bounded. Thus the actual single and pair expectations differ from their independent-prime analogues by \(O_{B,K}(\ell^{-K})\) for every fixed \(K>0\), uniformly in \(j,k\) and the weights.

At a model prime \(p\) the pair mean minus the product of marginals is exactly
\[
 |z_p-1|^2\left(\frac{\mathbf1_{j\equiv k\pmod p}}p-\frac1{p^2}\right).
\]
Indeed if the offsets coincide modulo \(p\), the pair factor is one; otherwise the only nontrivial terms are the two disjoint residues. The marginal product equals \(1-|z_p-1|^2/p+|z_p-1|^2/p^2\), giving the identity. Telescope the product of model factors, all of modulus at most one. For each fixed \(j\) there are at most \(H/p+1\) offsets \(k\in[1,H]\) with the same residue. Averaging over the \(H^2\) pairs, the independent-prime second moment of the short mean centered at \(\mu_Z\) is bounded by
\[
 D^2\sum_{p\le Z}(2/p^2+1/(pH))=O_B(t^2),
\]
because \(\sum p^{-2}<\infty\) and \(H\gg\ell\). Adding the uniform CRT expectation errors and taking the square root gives the actual truncated mean absolute discrepancy \(O_{B,K}(|t|+\ell^{-K})\), increasing \(K\) in the preceding estimates as needed.

It remains to remove the truncation. By telescoping the unit factors,
\[
 |g_t(n)-g_{t,Z}(n)|
 \le B|t|\sum_{\substack{Z<p\le3Y\\p\mid n}}1
 \qquad(n\le3Y).
\]
Averaging over \(v\) and offsets \(j\) gives at most
\[
 B|t|\left(\sum_{Z<p\le3Y}1/p+\pi(3Y)/Y\right)
     =O_B(|t|(1+\log\ell))
\]
by Mertens and \(Z=Y^{1/(100R)}+O(1)\). This is valid for any fixed positive \(\gamma\), not just the original \(\tau\) scale \(\gamma=1/4\).

For any 1-bounded sequence the start-average short mean differs from its empirical mean on \([Y,2Y)\) by at most \(2H/Y\), because shifting the length-\(Y\) empirical interval by offset \(j\le H\) alters at most \(2H\) terms. Thus centering at the actual empirical \(\mu_t\), rather than \(\mu_Z\), adds at most another copy of the obtained discrepancy plus \(2H/Y\). Integrating the low arc gives
\[
 \int_{|t|\le\ell^{-7/16}}
    Y^{-1}\sum_v|S_t(v)-\mu_t|\,dt
       \ll_B \ell^{-7/8}(1+\log\ell)+O(\ell^{-2})
       =o(\ell^{-3/4}).
 \tag{7}
\]
The exponent here follows directly from integrating \(|t|\); no rate for the distribution of the weights across primes is assumed.

### 3.2. High arc: average a finite set of powered twists on a common large-prime band

We use exactly the corrected Matomäki–Radziwiłł–Tao result, arXiv:1503.05121v3, printed p.6 equation (1.12) and Theorem 1.7, actual PDF https://arxiv.org/pdf/1503.05121v3#page=6 . Define the squared pretentious distance
\[
 \mathbb D_N^2(g,\chi n^{iu})
 =\sum_{p\le N}(1-\Re(g(p)\overline{\chi(p)p^{iu}}))/p .
\]
The **truncated expression** in their equation (1.12) is important here, not only the resulting full-distance lower bound. More precisely, for \(\eta>0\) the equation gives
\[
 \sum_{\exp((\log V)^{2/3+\eta})\le p\le V}
           \frac{1+\Re(\chi(p)p^{iu})}{p}
 \ \ge\ (1/3-\eta)\log\log V-O_\eta(1)
 \tag{8a}
\]
uniformly for \(q\le(\log V)^{1/125}\), characters modulo \(q\), and \(|u|\le V\). By Mertens the reciprocal mass of this same prime band is exactly \((1/3-\eta)\log\log V+O_\eta(1)\). Subtracting that mass gives the lower bound \(-O_\eta(1)\) on the sum of the real parts of the twist alone on this band. This band-specific consequence is directly from the displayed middle expression of the source's (1.12), which is stronger than using only a full-range positive Liouville distance.

Theorem 1.7 of the same source states for a 1-bounded multiplicative function that the mean normalized absolute short exponential sum is
\[
 \ll \exp(-\mathsf M(g;N,Q)/20)
       +\frac{\log\log H}{\log H}+(\log N)^{-1/700},
 \quad Q=\min((\log N)^{1/125},(\log H)^5),
 \tag{8}
\]
where the pretentious obstruction \(\mathsf M\) is the infimum squared distance to the indicated character and \(n^{iu}\) twists with \(|u|\le N\). We only use additive frequency zero. Both source statements concern the ordinary short-interval average, not logarithmic density.

Take \(N=2Y\), and let \(\ell^{-7/16}<|t|\le\delta\). For a permitted twist \(v_p=\chi(p)p^{iu}\), put \(u_p=e^{it a_p}\). Define the fixed \(B\) positive integer powers
\[
             R_j=\left\lfloor\frac{2\pi j}{(B+1)|t|}\right\rfloor,
                     \qquad j=1,\ldots,B .
\]
All are at least one because \(\delta\le1/(8B^2)\); all are at most \(2\pi/|t|\le N\) for large \(Y\). For each integer \(a\in[1,B]\) the roots-of-unity identity is exact:
\[
              \sum_{j=1}^B\exp\left(\frac{2\pi i j a}{B+1}\right)=-1 .
\]
Rounding \(R_j\) changes the corresponding angle \(a_p t R_j\) from \(\operatorname{sgn}(t)2\pi j a_p/(B+1)\) by at most \(B|t|\). Taking real parts and summing gives uniformly for every prime,
\[
                    \sum_{j=1}^B\Re(u_p^{R_j})
                     \le -1+B^2|t|\le -7/8 .
 \tag{9}
\]
This is the new heterogeneous phase step: unlike a single power near the Liouville sign, a finite common list of powers works for **all** bounded positive integer weights, with no parity assumption.

Apply (8a) for each powered twist \(\chi^{R_j}n^{iR_j u}\) with \(V=N^2\) and \(\eta=1/12\). The character can be taken with the same modulus \(q\le(\log V)^{1/125}\) and the height bound is \(|R_j u|\le N^2\). Use the same prime band
\[
                \mathcal P_N=\{p:\exp((\log(N^2))^{3/4})\le p\le N\}.
\]
Removing primes \(N<p\le N^2\) from the real-part estimate loses only \(\sum_{N<p\le N^2}1/p=O(1)\) by Mertens. Thus
\[
          \sum_{p\in\mathcal P_N}\Re(v_p^{R_j})/p\ge -C
                           \qquad(j=1,\ldots,B)
 \tag{10a}
\]
with the same absolute constant \(C\), independently of the twist and \(Y,t\). The mass of \(\mathcal P_N\) is \(\frac14\log\log N+O(1)\) by Mertens, since its lower logarithmic cutoff is \((2\log N)^{3/4}\). Combining (9) and (10a) yields
\[
 \sum_{j=1}^B\sum_{p\in\mathcal P_N}
        \frac{\Re(v_p^{R_j})-\Re(u_p^{R_j})}{p}
                         \gg_B \log\log N
 \tag{10b}
\]
for sufficiently large \(N\).

For complex numbers \(u,v\) of modulus at most one, \(|u^r-v^r|\le r|u-v|\) by factoring the difference of powers. This holds also for \(v=0\), as occurs at primes dividing the character modulus. In our setting \(|u_p|=1,\ |v_p|\le1\), whence
\[
 |u_p-v_p|^2\le2(1-\Re(u_p\overline{v_p})).
\]
Cauchy–Schwarz with the nonnegative weights \(1/p\) and the bound \(\sum_jR_j\le2\pi B/|t|\) show that the left side in (10b) is at most
\[
 \frac{2\pi B}{|t|}\sum_{p\in\mathcal P_N}\frac{|u_p-v_p|}{p}
 \le \frac{2\pi B}{|t|}
       \left(2\,\mathbb D_N^2(g_t,\chi n^{iu})
                    \sum_{p\in\mathcal P_N}p^{-1}\right)^{1/2}.
\]
Together with (10b) this proves
\[
             \mathbb D_N^2(g_t,\chi n^{iu})
                     \gg_B t^2\log\log N
 \tag{10}
\]
uniformly in all twists in (8) and high-arc \(t\), for arbitrary assignments \(a_p\in\{1,\ldots,B\}\). In particular the high-arc estimate is genuinely stronger than the original constant-prime-weight one-power argument in [Plasma, §11.3], while importing exactly their corrected MRT input.

Use (8) and (10). For our logarithmic-power \(H\), the mean absolute short sum normalized by \(H\) on \([Y,2Y)\) is bounded by
\[
 O_B\left(e^{-c_B t^2\log\log N}
            +\frac{\log\ell}{\ell}+(\log N)^{-1/700}\right).
\]
Restriction to this half of the source interval changes the absolute bound by at most a factor two; equivalence between sum over integer starts and integral over unit start cells changes at most endpoint terms \(O(1/H)\), which are negligible. More explicitly, for almost every start \(x\in(v,v+1)\) the integers in \([x,x+H]\) are exactly \(v+1,\ldots,v+H\) when \(H\) is integer. Centering at \(\mu_t\) costs at most another copy of the mean absolute plus \(2H/Y\), as above. Since \(t^2\ell\ge\ell^{1/8}\) in the high arc, the integral here is \(O_B(\log\ell/\ell)=o(\ell^{-3/4})\). Together with (7) this proves (6).

## 4. Cofactor decomposition and fixed-width hit bound

Let \(\mathcal U\) be the set of integers \(a\) whose prime exponents outside \(\mathcal E\) are either zero or at least two, with arbitrary exponents at primes in \(\mathcal E\). Every \(n\) factors uniquely as \(n=ab\) with \(a\in\mathcal U\), \(b\) squarefree, coprime to \(\mathcal E\), and \(\gcd(a,b)=1\), by placing all prime-power factors of exponent at least two outside \(\mathcal E\) and all exceptional prime factors into \(a\). Multiplicativity and (1), (3) give
\[
                     f(n)=f(a)c^{g(b)}.
 \tag{11}
\]
Write \(k=g(b)\) for its additive level. The reciprocal mass
\[
 S_{\mathcal U}:=\sum_{a\in\mathcal U}a^{-1}
 =\prod_{p\in\mathcal E}(1-1/p)^{-1}
   \prod_{p\notin\mathcal E}\left(1+\sum_{j\ge2}p^{-j}\right)<\infty
 \tag{12}
\]
is finite, by \(\sum p^{-2}<\infty\). The finite exceptional primes enter only this constant and finitely many cofactor shifts.

Fix \(0<\gamma<\frac12\log c\), set \(h=h_X=\lfloor(\log X)^\gamma\rfloor\), and consider integer starts \(u\in[X,2X)\) for large dyadic \(X\). Every input contributing to \(Q_f(u,h+1)\) is at most \(3X\) because \(f(n)\ge0\) and \(h=o(X)\). Initially fix a cutoff \(A_0\), retain only \(a\le A_0\) in the unique decomposition and only integral levels \(k\) with
\[
                      |k-A(X)|\le\ell_X^{3/4}.
 \tag{13}
\]
By (5), for each fixed \(A_0\), the off-band cofactors from these finitely many \(a\)'s contribute \(o_{A_0}(X)\) discarded inputs \(n\le3X\). The total number of inputs having \(a>A_0\) is at most \(3X\sum_{a>A_0,\ a\in\mathcal U}a^{-1}\), by counting multiples. These bounds concern inputs, not independence of hits.

For a fixed retained \(a,k\), let \(d=f(a)c^k\), a positive real number independent of the start. A retained hit is a cofactor satisfying
\[
                (u-d)/a < b < (u+h+1-d)/a.
\]
Set \(v=\lfloor(u-d)/a\rfloor,\ Y=\lfloor X/a\rfloor,\ H_a=\lceil(h+1)/a\rceil+1\). All such positive cofactors lie among \(v+1,\ldots,v+H_a\). For fixed \(a,k\) each \(v\) has at most \(a\) integer preimages \(u\), since the floors correspond to half-open intervals of integral length \(a\). Those cofactors actually have \(g(b)=k\); dropping their squarefree and coprimality restrictions only increases the count.

By (3), (13), all retained shifts \(d\) are bounded by \(O_{A_0,f}((\log X)^{B\log c+1})\) for large \(X\), since \(f(a)\) is fixed for each retained \(a\). Enlarging the exponent by a constant if needed also controls \(h\) (both are polynomial logarithmic). Remove the \(O_{A_0,f}((\log X)^C)\) starts within this distance of either endpoint \(X,2X\), with a common sufficiently large \(C\). Then every such \(v\) lies in \([Y,2Y)\), allowing use of (6), with \(H_a\asymp_a(\log Y)^\gamma\), and the discarded starts have zero relative density.

To bound the level counts uniformly, fix the same \(\delta\) as in Section 3 and triangular kernel \(K_\delta(t)=(1-|t|/\delta)/\delta\) on \([-\,\delta,\delta]\). Its normalized Fourier integral
\[
 W(j)=\int_{-\delta}^{\delta}K_\delta(t)e^{itj}\,dt
\]
has \(W(0)=1\), \(W(j)=2(1-\cos(\delta j))/(\delta j)^2\) otherwise. So \(1_{\{j=0\}}\le W(j)\le1\), and \(M_\delta=\sum_{j\in\mathbb Z}W(j)<\infty\). This is precisely the nonnegative summable Fourier majorant used in [Plasma, §11.1]. The short mean majorizing the level \(k\) is \(H_a^{-1}\sum_{j\le H_a}W(g(v+j)-k)\). Its difference from the nonnegative empirical level mean
\[
 \nu_Y(k)=Y^{-1}\sum_{Y\le n<2Y} W(g(n)-k)
\]
is at most
\(\delta^{-1}\int_{-\delta}^{\delta}|S_t(v)-\mu_t|\,dt\)
by Fourier integration. The empirical means obey \(\sum_{k\in\mathbb Z}\nu_Y(k)=M_\delta\) by nonnegativity and summability. The mean majorant error over \(Y\le v<2Y\) is \(O_\delta(E(Y,H_a))\). Hence for each fixed \(a\), summing over the \(O(\ell_X^{3/4})\) levels (13) and translated starts \(u\), the mean error per start tends to zero by (6) and the preimage bound \(aY/X\le1\).

Divide retained hit counts by \(h\). Since \(H_a/h\le1/a+O(1/h)\), the deterministic empirical contribution summed over retained \(a\)'s is at most
\[
       M_\delta\sum_{\substack{a\in\mathcal U\\a\le A_0}}
                (1/a+O(1/h))
           \le M_\delta S_{\mathcal U}+o_{A_0}(1).
 \tag{14}
\]
The nonnegative summed error has normalized start mean \(o_{A_0,f}(1)\), because \(H_a/h\) is bounded for each fixed \(a\), and there are only finitely many such \(a\) at this stage.

Each discarded input \(n\le3X\) can contribute to at most \(h+2\) integer starts whose window is \((u,u+h+1)\), even if \(n+f(n)\) is not an integer: the possible \(u\)'s lie in an interval of length \(h+1\). Hence the number of starts with more than \(h+2\) discarded hits is at most the number of discarded inputs. By the bounds above and Markov for the retained errors, choose one fixed \(C_f> M_\delta S_{\mathcal U}+4\). The upper limit of the proportion of starts where \(Q_f(u,h+1)>C_f h\) is at most
\[
                 3\sum_{\substack{a>A_0\\a\in\mathcal U}}1/a
\]
for every fixed \(A_0\): retained errors above one produce \(o(X)\) exceptions, endpoint starts are \(o(X)\), off-band discarded inputs are \(o_{A_0}(X)\), and \((h+2)/h\to1\). Finally let \(A_0\to\infty\) using (12). This proves the first part of (2).

There is no assumption about the size of \(f(p^j)\) as \(p,j\) vary. The cutoff \(a\le A_0\) is held fixed first while \(X\to\infty\), so even very large or very small positive values of \(f(a)\) cause only fixed constants; the tail of (12) is then removed.

## 5. Smallness of the width and exact all-real counterexample

For each fixed \(A_0\), outside \(o_{A_0}(X)\) inputs in \([X,2X)\) with \(a\le A_0\), one has \(g(b)\ge A(X)-\ell_X^{3/4}\ge(3/4)\ell_X\) for all large \(X\) by (3)–(5). Then (11) yields
\[
 f(u)\ge \left(\min_{\substack{a\in\mathcal U\\a\le A_0}}f(a)\right)
                  (\log X)^{(3/4)\log c}.
\]
The minimum is strictly positive by hypothesis and there are only finitely many such \(a\). Since \(\gamma<\frac12\log c\), \(h_X/f(u)\to0\) uniformly on these retained ordinary inputs. Inputs with \(a>A_0\) have relative count at most \(2\sum_{a>A_0}1/a\). Taking first \(X\to\infty\) and then \(A_0\to\infty\) gives the second assertion in (2).

To get a single density-zero exceptional set, choose a deterministic sequence \(\epsilon_j\downarrow0\) slowly enough that on the dyadic block \(X=2^j\) the fraction where \(h_X/f(u)>\epsilon_j\) tends to zero; existence follows by diagonalizing the just-proved convergence in probability for tolerances \(1/m\), \(m=1,2,\ldots\). Let \(E\) consist of all such starts together with the overloaded starts from the first part of (2), and a finite initial segment. Then \(E\) has natural density zero: the per-block proportion tends to zero, their sizes form a geometric sequence, and even a partial final block contributes at most its whole exceptional size.

At a real start \(x>0\), set \(u=\lfloor x\rfloor\), taking an arbitrary positive width for the finitely initial \(u\)'s. For \(u\) in the dyadic block \([X,2X)\), let
\[
 F(x)=
 \begin{cases}
 h_X,&u\notin E,\\
 \max\{h_X,\,2(u+1)\},&u\in E .
 \end{cases}
\]
The width tends to infinity along all real starts. At every integer ordinary start \(u\notin E\), \(F(u)/f(u)\le\epsilon_j\to0\). Thus \(F\) is admissible with this single set \(E\). If \(u\notin E\), the real window \((x,x+F(x))\) is contained in \((u,u+h_X+1)\), so \(Q_f(x,F(x))/F(x)\le C_f\). If \(u\in E\), nonnegativity of \(f\) yields \(Q_f(x,F(x))\le x+F(x)\le u+1+F(x)\le(3/2)F(x)\). Hence the normalized count is bounded for every sufficiently large real start, as asserted. This completes Theorem 1.

## Scope and sources

* P. Erdős, *Problems in number theory*, New Zealand J. Math. 26 (1997), 155–160, Problem 2 pp.155–156; and actual EPS author PDF https://math.dartmouth.edu/~carlp/PDF/paper112.pdf Theorem 1 and §3. Historical rare-window statement not reinterpreted as our theorem.
* Plasma AI, snapshot 42262e6487c1194663435bba37e844311d397395, actual blueprint https://github.com/plasma-ai/erdos-122/blob/42262e6487c1194663435bba37e844311d397395/blueprint/proof.md §§5–6,9–11. The fixed criterion and the entire \(\tau\) unweighted special case, translated powerful-part windows, triangular majorant, single-prime-phase and CRT comparison method are explicitly prior. Our new weighted heterogeneous estimate preserves the analytic input rather than silently assuming it.
* K. Matomäki, M. Radziwiłł, T. Tao, corrected arXiv:1503.05121v3 (actual statement p.6), equation (1.12) and Theorem 1.7, https://arxiv.org/pdf/1503.05121v3#page=6. The only deep analytic imported result, with exact pretentious parameters and additive frequency zero.
* Standard Mertens prime reciprocal estimate and elementary integer CRT/floor counts.

The new theorem requires bounded positive integer prime-logarithms (or a common positive multiplier absorbed in \(c\)) for the Liouville-phase power argument; it does not assert arbitrary prime-logarithm sequences, unbounded weights, arbitrary monotone widths, or every possible interpretation of Erdős Problem 122. Fresh January 2, 2027, current-prior search and direct primary-source check: Plasma's exact prior §§5–6, 9–11 on the unweighted special case and criterion are explicitly credited; no matching arbitrary bounded positive integer prime-logarithm theorem was located. Full raw WRS (14,045 records) and AIRR (5,302 records) broad #122/multiplicative clustering searches at 00:45 UTC found no matching theorem. Repository complete tree dc57fd010c6b799f433e891d342599ca8e333725 broad MultiplicativeShiftClustering, ErdosPomeranceSarkozy, ShiftClustering and Erdos-122 aliases returned no matching packet. Independent mathematical cold audits of the full 28,734-byte draft by both comb and discovery reviewers reconstructed the cofactor and real-width transfers, the uniform CRT and Fourier estimates, and independently checked corrected MRT equation (1.12) and Theorem 1.7 against the actual source. No gap was identified.
