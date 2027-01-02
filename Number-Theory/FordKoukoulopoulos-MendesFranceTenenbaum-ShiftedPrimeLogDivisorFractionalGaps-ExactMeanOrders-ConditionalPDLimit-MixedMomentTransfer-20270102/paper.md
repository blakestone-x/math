# Fractional logarithmic divisor-gap means of shifted primes: exact divergent orders, a critical boundedness threshold, and conditional finite limit laws

January 2, 2027. The preceding arithmetic phase theorem identifies the exact mean growth of the normalized Mendès-France–Tenenbaum fractional logarithmic divisor-gap statistic on ordinary integers, and its finite limiting mean at the threshold \(1-D\). We prove that all three divergent mean orders, and boundedness at the critical endpoint and above, hold also on every fixed nonzero shift of the primes. This part is unconditional: Ford's upper bound and Koukoulopoulos's matching lower bound on divisors of shifted primes transfer the precise saddle analysis; an integrated Brun–Titchmarsh estimate handles intervals too narrow for their main estimates. For prime predecessors \(p-1\), conditional on the reported prime-predecessor Poisson–Dirichlet theorem of OpenAI family 011, the critical finite means and all means above the threshold converge to the same Poisson–Dirichlet constants as on integers. We also give a concise higher-moment endpoint consequence of the ordinary integer result, and a conditional mixed-moment limit for consecutive integers using the reported OpenAI family 012 independence theorem. No new prime-factor equidistribution or divisor-in-interval theorem is asserted.

## 1. Exact scope

Use the normalized gap energy
\[
 F_\alpha(n)=\sum_{i<\tau(n)}
          \left(\frac{\log(d_{i+1}/d_i)}{\log n}\right)^\alpha
 \quad(n\ge2,\ \alpha>0),\qquad F_\alpha(1)=0 ,
\]
with ordered positive divisors \(d_i\). Define \(b=\log2,\ D=1-(1+\log b)/b,\ \kappa=\log(1/b)/b,\ \alpha_0=1-D,\ \alpha_b=1-\kappa\). For fixed nonzero integer \(s\), let
\[
 {\cal P}_s(X)=\{p+s: p\ {\rm prime},\ 2\le p+s\le X\},
 \qquad \mathbb E_{s,X}f=
   \frac{1}{|{\cal P}_s(X)|}\sum_{n\in{\cal P}_s(X)}f(n).
\]
The finite exclusions \(p\mid s\) can be made without changing any conclusion, because they affect only finitely many fixed integers and the denominator tends to infinity. By the prime number theorem, \(|{\cal P}_s(X)|\asymp X/\log X\) for every fixed \(s\).

**Theorem 1 (unconditional shifted-prime arithmetic mean phase).** For fixed \(s\ne0\), set \(L=\log X\). The mean is bounded uniformly as \(X\to\infty\) for every \(\alpha\ge\alpha_0\). For \(0<\alpha<\alpha_0\) its exact divergent orders are
\[
 \mathbb E_{s,X}F_\alpha\asymp_{s,\alpha}
 \begin{cases}
 L^{2^{1-\alpha}-1},&0<\alpha<\alpha_b,\\
 L^{1-\alpha-D}(\log L)^{-1/2},&\alpha=\alpha_b,\\
 L^{1-\alpha-D}(\log L)^{-3/2},&\alpha_b<\alpha<\alpha_0.
 \end{cases} \tag{1}
\]
At and above the threshold, a finite limiting constant is **not** claimed unconditionally. For \(\alpha=1\) the statistic is identically 1; for \(\alpha>1\) it is bounded by 1. The substantive boundedness range is \([\alpha_0,1)\).

**Theorem 2 (conditional exact limiting means on prime predecessors).** Assume the reported actual theorem of OpenAI family 011: the decreasing logarithms of prime factors, counted with multiplicity, of a uniformly random prime predecessor \(p-1\), normalized by \(\log(p-1)\), converge in every finite joint distribution to \(\operatorname{PD}(1)\). Then for every \(\alpha\ge\alpha_0\),
\[
 \lim_{X\to\infty}\mathbb E_{-1,X} F_\alpha=
 c_\alpha=\mathbb E\sum_i G_i^\alpha, \tag{2}
\]
where \(G_i\) are the ranked complementary gaps of the PD(1) normalized subsum set. The constant is finite, including at \(\alpha_0\), by [S]. This theorem invokes the reported prime-factor result and is conditional on it; we do not independently prove that arithmetic equidistribution or claim an error rate from its qualitative statement. For fixed \(s\ne-1\), (1) and boundedness remain unconditional, and no PD limit is assumed for those other shifts.

A further corollary in §5 identifies a domain of exact higher-moment convergence on integers, also on prime predecessors conditional on Theorem 2, and a conditional two-site mixed-moment limit at an explicit inclusive endpoint.

## 2. Source divisor-in-interval estimates on shifted primes

Write \(H(x,y,z)\) for Ford's ordinary count of integers \(n\le x\) with some divisor \(d\in(y,z]\), and \(H(x,y,z;{\cal P}_s)\) for the same count restricted to shifted primes \(p+s\).

The exact upper input is Ford [F, Theorem 6, printed p.378], for fixed nonzero \(s\), \(1\le y\le\sqrt x,\ y+1\le z\le x\):
\[
 H(x,y,z;{\cal P}_s)\ll_s
 \begin{cases}
 H(x,y,z)/\log x,&z-y\ge(\log y)^{2/3},\\
 (x/\log x)\displaystyle\sum_{y<d\le z}1/\varphi(d),
           &z-y\le(\log y)^{2/3}.
 \end{cases} \tag{3}
\]
We use only its first branch; the seam of arbitrarily tiny intervals, including \(z-y<1\), is handled directly below without extrapolating (3). The second branch is consistent with the elementary integrated estimate we need. In addition, Koukoulopoulos [K, Theorem 1.7, actual printed p.5 of author's PDF] proves the matching two-sided order: for each fixed \(s\ne0\), \(B\ge2\), sufficiently large \(x\), \(3\le y+1\le z\le x\), at least one integer \(d\in(y,z]\) coprime to \(s\), and \(z\ge y+y/(\log y)^B\),
\[
 H(x,y,z;{\cal P}_s)\asymp_{s,B} H(x,y,z)/\log x . \tag{4}
\]
We will use \(B=2\), inside a region where the coprime condition is automatic. In particular this theorem, stronger than Ford's original fixed-power-window lower theorem, is essential for the unconditional divergent lower bounds in all short-interval saddle regimes. Neither (3) nor (4) is claimed as new.

For ordinary \(H(x,y,z)\), use Ford's full Theorem 1(v) and its explicit short-interval prefactor, already transcribed in [A, (6)–(7)]. We use all the scalar integration calculations of [A, §§3–5] unchanged once the shifted-prime analogues of its macroscale estimate and microscopic bounds are proved.

## 3. Integrated neighborhood estimates and exact divergence orders

Normalize by the fixed \(\log X=L\) initially. For each integer \(n\le X\) let \(K_n^{(X)}=\{\log d/L:d\mid n\}\), \(V_n(r)=|(K_n^{(X)})_r|\). The normalized gaps sum to \(s_n=\log n/L\). As in [A, (4)], for \(0<\alpha<1\),
\[
 \int_0^{1/2}r^{\alpha-2}(V_n(r)-2r)\,dr
 =2^{1-\alpha}
       \left(\frac{s_n^\alpha F_\alpha(n)}{\alpha(1-\alpha)}
                         -\frac{s_n}{1-\alpha}\right). \tag{5}
\]
The proof is just \(V_n(r)=2r+\sum_g\min(2r,g)\) and termwise integration. The \(2r\) term reflects the two exterior intervals and will always be subtracted when discussing microscopic integral asymptotics.

Normalization by \(\log n\) instead of \(L\) is handled exactly as in [A] with a slightly larger negligible bound. On \(n\ge X e^{-\sqrt L}\), \(s_n=1+O(L^{-1/2})\); on the complement \(F_\alpha(n)\le\tau(n)\), giving a negligible omitted mean
\[
 \frac1{|{\cal P}_s(X)|}\sum_{n\le Xe^{-\sqrt L}}\tau(n)
      \ll L^2 e^{-\sqrt L}.
\]
Thus (1) is unaffected by this normalization, and bounded means in (2) differ by \(o(1)\). Also \(s_n\to1\) in probability under the shifted-prime distribution and \(\mathbb E_{s,X}s_n\to1\). We may ignore the finitely many primes dividing \(s\) as specified above.

Put \(\overline V_{s,X}(r)=\mathbb E_{s,X}V_n(r)\) and \(\rho=rL\). Divisor reflection about \(s_n/2\) gives the same integrated lower-half upper bound as [A, (8)]:
\[
 \overline V_{s,X}(r)\le
    2r+\frac2L\int_0^{L/2}
        \frac{H(X,e^{u-\rho},e^{u+\rho};{\cal P}_s)}
             {|{\cal P}_s(X)|}\,du . \tag{6}
\]
At endpoints \(y<1\), this is interpreted as the actual event in the integral. Whether divisor interval endpoints are open or closed is irrelevant to this integral over \(u\) because only finitely many angular positions are affected for each \(n\). Any integral over positions \(u\in[0,L]\) with coefficient \(1/L\) gives a lower bound for the average neighborhood volume, regardless of any midpoint restriction. In changes of variables below put \(\ell=u-\rho=\log y\), \(\eta=2\rho=\log(z/y)\), so \(z=e^\eta y\).

### 3.1. Upper estimates, including the integrated Brun–Titchmarsh seam

For \(r\in[1/L,1/16]\), \(\eta=2rL\ge2\). The portion of (6) with \(\ell<\max(\log100,\eta)\) contributes \(O(r)\) simply by its length and probability at most one. On the rest \(100\le y\le\sqrt X,\ z\le X,\ z-y\ge1\) and \(z-y\ge(\log y)^{2/3}\). Thus (3) first branch, after division by \(|{\cal P}_s(X)|\asymp X/\log X\), bounds the integrand by \(C_s H(X,y,z)/X\). Ordinary Ford (7) in [A] and its macroscopic integration therefore give exactly
\[
 \overline V_{s,X}(r)\ll_s r^D[\log(1/r)]^{-3/2}
 \qquad(1/L\le r\le1/16). \tag{7}
\]

For \(r<1/L\), \(\eta\in(0,2)\). In the region \(y\ge100,\ z-y\ge \max(1,(\log y)^{2/3})\), the same (3) applies, and the full ordinary short-interval comparison functions \(Q_\ell(\eta)\) of [A, §3.2] bound the shifted-prime count ratio. The excluded positions where \(y<100\) or \(z-y<\max(1,(\log y)^{2/3})\) require a separate argument. In either case any divisor in that interval is bounded by
\[
 d\le C(1+\eta^{-2}) .
\]
Indeed \(y<100\) gives \(z<100e^2\). Otherwise \(y\eta\le y(e^\eta-1)=z-y\le C\sqrt y\), using \(1+(\log y)^{2/3}\ll\sqrt y\), so \(y\ll\eta^{-2}\) and \(z\le e^2y\). Also \(d\le2\sqrt X\) for all large \(X\): here \(y\le\sqrt X\) and the interval length in the excluded region is at most \(O(1+(\log X)^{2/3})\) (or \(z<100e^2\) for \(y<100\)).

For such a divisor \(d\), if \((d,s)>1\) then \(p+s\equiv0\bmod d\) forces \(p\mid s\), already excluded. Otherwise Brun–Titchmarsh for modulus \(d\le2\sqrt X<X+|s|\) gives
\[
 \frac{\#\{p\le X+|s|:p+s\equiv0\bmod d\}}{|{\cal P}_s(X)|}
 \ll_s \frac1{\varphi(d)}
\]
uniformly in \(d\): the logarithmic denominator \(\log((X+|s|)/d)\gg\log X\). The trivial \(d=1\) case obeys the same bound. For each \(d\), the condition \(y<d\le e^\eta y\) restricts \(\ell\) to an interval of length \(\eta\). Integrating these bounds and summing over \(d\le C(1+\eta^{-2})\) gives the seam contribution to (6)
\[
 \ll_s \frac{\eta}{L}\sum_{d\le C(1+\eta^{-2})}\frac1{\varphi(d)}
 \ll_s\frac{\eta}{L}(1+\log^+(1/\eta)). \tag{8}
\]
For completeness \(\sum_{d\le Y}1/\varphi(d)\ll\log(2Y)\) follows from
\(d/\varphi(d)=\sum_{k\mid d}\mu(k)^2/\varphi(k)\), summing \(1/d\) and using absolute convergence of \(\sum_k\mu(k)^2/[k\varphi(k)]\) (its Euler product has factors \(1+1/[p(p-1)]\)). This proves the estimate even for very small \(\eta\) without a false pointwise extension of (3).

Thus the exact same integrated microscopic upper estimate as [A, (11)] follows:
\[
 \int_0^{1/L}r^{\alpha-2}(\overline V_{s,X}(r)-2r)\,dr
 \ll_{s,\alpha} L^{-\alpha}+
  L^{1-\alpha}\frac1L\int_{\ell_0}^{L/2} J_\alpha(\ell)\,d\ell, \tag{9}
\]
where \(J_\alpha(\ell)=\int_0^2\eta^{\alpha-2}Q_\ell(\eta)d\eta\). Constants absorb the fixed factor from \(r=\eta/(2L)\). The seam integration is legitimate for all \(\alpha>0\), since \(\int_0^2\eta^{\alpha-1}(1+\log^+(1/\eta))d\eta<\infty\).

### 3.2. Matching divergent lower orders using Koukoulopoulos

In [A, §4] the exact saddle windows for the short branch \(\eta=\ell^{-\beta}\), \(w=\log\ell,\ B_0=\log4-1\), are as follows:
\[
 \begin{array}{ll}
 \alpha>\alpha_b:&1/w\le\beta\le2/w,\\
 \alpha=\alpha_b:&1/\sqrt w\le\beta\le2/\sqrt w,\\
 \alpha<\alpha_b:&|\beta-(b\,2^{1-\alpha}-1)|\le1/\sqrt w .
 \end{array}
\]
For each fixed \(\alpha>0\) and all sufficiently large \(\ell\) these lie inside the middle short branch \(0<\beta<B_0<2\), with \(\eta\ge\ell^{-B_0}\). Restrict the log positions to \(\ell\in[L/5,L/4]\). Then \(y=e^\ell\), \(z=e^\eta y\le X\) for sufficiently large \(X\), and
\[
 z-y=y(e^\eta-1)\ge y\eta\ge y/(\log y)^{B_0}
                              \ge y/(\log y)^2 .
\]
In particular \(z-y\to\infty\) uniformly through these windows. For fixed nonzero \(s\), a real interval of length \(>|s|+1\) contains an integer congruent to 1 modulo \(|s|\) and so coprime to \(s\) (if \(|s|=1\) all integers are coprime). Thus every hypothesis of (4) with its fixed exponent \(B=2\) is satisfied. It gives the matching lower comparison by the ordinary \(H(X,y,z)/X\) after normalization by \(|{\cal P}_s(X)|\).

Consequently the lower bound from the ordinary saddle proof [A, (12)] transfers in its entirety, with constant depending only on \(s,\alpha\). Together with (9), the exact ordinary saddle evaluation [A, (15)] now gives
\[
 \int_0^{1/L}r^{\alpha-2}(\overline V_{s,X}(r)-2r)\,dr
 \asymp_{s,\alpha}
 \begin{cases}
 L^{1-\alpha-D}(\log L)^{-3/2},&\alpha>\alpha_b,\\
 L^{1-\alpha-D}(\log L)^{-1/2},&\alpha=\alpha_b,\\
 L^{2^{1-\alpha}-1},&0<\alpha<\alpha_b .
 \end{cases} \tag{10}
\]
The subtraction of the exterior \(2r\) over this small range costs only \(O_\alpha(L^{-\alpha})\), negligible even when the first expression tends to zero, since its ratio to \(L^{-\alpha}\) is \(L^{1-D}(\log L)^{-3/2}\to\infty\). No lower estimate for extremely small \(\eta\) or exceptional residue classes is used in this argument.

Finally (7) gives the same macroscopic upper estimate [A, (17)] for every \(\alpha<\alpha_0\):
\(\int_{1/L}^{1/16}r^{\alpha-2}\overline V_{s,X}(r)dr
\ll_{s,\alpha}L^{1-\alpha-D}(\log L)^{-3/2}\).
The larger radii contribute a bounded amount. Hence (5),(10) give exactly the three divergent mean orders in (1), as in [A, §5]. For \(\alpha_0\le\alpha<1\), (10) tends to zero, even at equality, and the integral of the majorant (7) over \(r\in(0,1/16]\) has finite value since it becomes \(r^{-1}(\log(1/r))^{-3/2}\) at \(\alpha=\alpha_0\). Thus (5) gives bounded mean in this whole range. This proves Theorem 1 unconditionally for every fixed nonzero shift \(s\).

An additional useful consequence of (7),(10) is the uniform small-radius energy bound
\[
 \lim_{\delta\downarrow0}\limsup_{X\to\infty}
     \int_0^\delta r^{\alpha-2}\overline V_{s,X}(r)\,dr=0
       \quad(\alpha_0\le\alpha<1). \tag{11}
\]
Split at \(1/L\) and use the vanishing microscopic estimate and integrable macroscopic bound; exterior \(2r\) is harmless. This is precisely the uniform integrability needed for a finite limiting expectation.

## 4. Conditional prime-predecessor limit

The actual reported OpenAI family 011, *The Poisson–Dirichlet law for prime predecessors* (September 24, 2026), Theorem 1.1, printed p.3, states convergence in every finite joint distribution of decreasing logarithms of the prime factors of a uniformly selected prime predecessor (normalized by its own log) to PD(1). We do not independently verify its analytic proof. As shown in the conditional prime predecessor corollary of [R], exact mass one upgrades finite-prefix convergence to \(\ell^1\) weak convergence: truncate after \(k\) positions, and expected \(\ell^1\) tails converge to the corresponding expected PD tails by bounded finite-coordinate convergence. Those tend to zero. The subsum compact set is \(1\)-Lipschitz from the mass sequences in \(\ell^1\) to Hausdorff distance; its arithmetic counterpart is exactly the logarithmic divisor set. Its fixed-\(L\) normalization differs by a factor \(s_n\to1\) in probability from individual log normalization. Thus \(K_n^{(X)}\) converges weakly in Hausdorff distance to the same random \(K\), **conditional on that actual reported prime-factor theorem**.

For each fixed \(r>0\), neighborhood volume is continuous for bounded compact sets in Hausdorff distance (or directly by [A, (19)]); it is bounded above by \(1+2r\) here. Therefore \(\overline V_{-1,X}(r)\to\mathbb E V_K(r)\). For \(\alpha_0\le\alpha<1\), integrate this convergence on \([\delta,1/2]\) by dominated convergence; (11) handles the upper omitted arithmetic portion uniformly, and [S] gives the integrable PD bound \(\mathbb E V_K(r)\ll r^D(\log(1/r))^{-3/2}\) down to zero. Sending \(\delta\downarrow0\), equation (5) and its PD version, together with \(\mathbb E s_n\to1\), give (2). The normalization transfer at the start of §3 was unconditional and unchanged. For \(\alpha\ge1\), the ranked gap \(\ell^1\) limit obtained in [R] gives the mean limit directly since power sums in this range are bounded and continuous on mass-one partitions. There is no quantitative PD convergence input in this conditional prime result and no rate is asserted.

The same argument gives conditional weak convergence of the full gap-power statistic for every \(\alpha\ge\alpha_0\), not only its mean. For \(0<\alpha<1\), use the exact energy identity (5) and truncate its radius integral at \(\delta>0\); the truncated integral of neighborhood volume is a bounded continuous functional of a compact set in \([0,1]\). The omitted nonnegative internal contribution has expectation tending to zero uniformly as \(\delta\downarrow0\) by (11) and Markov; the PD omitted contribution does so by its integrable bound. Thus the converging-together argument yields the full weak limit. For \(\alpha\ge1\), the ranked law again suffices directly. We do not conclude the full distributional phase on shifted primes for the intermediate range \(\log2<\alpha<\alpha_0\), because the separate tightness input from MFT for ordinary integers need not transfer to primes.

## 5. A higher-moment endpoint and conditional adjacent-integer mixed moments

For a mass-one gap partition \(g\) with positive entries \(g_i\), set \(F_\alpha(g)=\sum_i g_i^\alpha\) (zero entries contribute zero for positive \(\alpha\)). For \(0<\alpha<1,\ q\ge1\), Jensen with probabilities \(g_i\) gives
\[
 F_\alpha(g)^q
 =\left(\sum_i g_i g_i^{\alpha-1}\right)^q
 \le\sum_i g_i[g_i^{\alpha-1}]^q
 =F_{1-q(1-\alpha)}(g), \tag{12}
\]
whenever the right exponent is positive; for an infinite sequence this follows by the countable Jensen inequality, or truncation of the nonnegative random variable \(g_i^{\alpha-1}\). If \(q(1-\alpha)\le D\), the last exponent is at least \(\alpha_0=1-D\), so the right side is bounded by \(F_{\alpha_0}(g)\), since each \(g_i\le1\). For \(\alpha\ge1\) all powers \(F_\alpha^q\) are bounded by one.

On ordinary integers, our parent [A] proves both weak convergence of \(F_{\alpha_0}(N)\) to its PD counterpart and convergence of its expectation to the finite \(c_{\alpha_0}\). Nonnegative weak convergence and convergence of first moments imply uniform integrability: for any \(M>0\), \(\mathbb E\min(Y_N,M)\to\mathbb E\min(Y,M)\) and \(\mathbb EY_N\to\mathbb EY\) give \(\limsup_N\mathbb E(Y_N-M)_+=\mathbb E(Y-M)_+\); bounding \(Y_N\mathbf1_{Y_N>2M}\le2(Y_N-M)_+\) and letting \(M\to\infty\) proves the criterion. Thus \(F_{\alpha_0}(N)\) is uniformly integrable. By (12), so is \(F_\alpha(N)^q\) when \(q(1-\alpha)\le D\), including equality. Its weak convergence follows from [A] (these parameters have \(\alpha\ge\alpha_0>\log2\)). The continuous mapping theorem and UI give
\[
 \mathbb EF_\alpha(N)^q\longrightarrow
    \mathbb E\left(\sum_i G_i^\alpha\right)^q
 \quad(q\ge1,\ \alpha>0,\ q(1-\alpha)_+\le D). \tag{13}
\]
For \(\alpha\ge1\) the same conclusion follows directly from bounded moments. On prime predecessors the identical conclusion is conditional on actual OAI family 011, since §4 proves both weak and mean convergence at \(\alpha_0\) under that input, and weak convergence for the stated \(\alpha\). This is a sufficient inclusive higher-moment domain, not a claimed necessary condition or full optimal higher-moment phase.

For two consecutive positive integers, take \(\alpha_1,\alpha_2>0,\ q_1,q_2\ge1\) with
\[
 q_1(1-\alpha_1)_++q_2(1-\alpha_2)_+\le D.
\]
Put \(w_i=q_i(1-\alpha_i)_+/D\), so the nonnegative weights sum to at most 1. For each \(\alpha_i<1\), Jensen as in (12), now with power \(D/(1-\alpha_i)\ge1\), gives \(F_{\alpha_i}(g)^{q_i}\le F_{\alpha_0}(g)^{w_i}\). For \(\alpha_i\ge1\) that factor is at most one, matching \(w_i=0\). Weighted AM–GM (adding the remaining weight on 1) gives the deterministic domination
\[
 F_{\alpha_1}(N)^{q_1}F_{\alpha_2}(N+1)^{q_2}
 \le w_1F_{\alpha_0}(N)+w_2F_{\alpha_0}(N+1)+(1-w_1-w_2). \tag{14}
\]
There is no problematic zero-power convention for \(N=1\): its positive power is zero, and (14) still holds, or it may be omitted in the asymptotic distribution. Both right-hand random variables are uniformly integrable by [A]; for \(N+1\), averaging over \(\{2,\ldots,X+1\}\) changes the uniform integer distribution by a negligible endpoint, or simply bounds its tails by \((X+1)/X\) times the corresponding tails on \(\{1,\ldots,X+1\}\). Finite nonnegative sums of UI random variables are UI (by elementary truncation), so the left-hand mixed product is uniformly integrable even at the equality of the weight budget.

Conditional now on the reported joint prime-factor bin-count independence in OpenAI family 012, *The joint Dickman law for consecutive integers* (September 24, 2026), actual §11.1 printed p.78, the conditional theorem in [R] proves joint ranked divisor-gap convergence of \(N,N+1\) to independent copies of \(G\). The fractional power functions are jointly weakly convergent in this range: each \(\alpha_i\ge\alpha_0\), and the cutoff argument of [A, §7], using marginal MFT tightness at any \(\alpha'\in(\log2,\min(\alpha_i,1))\), applies to both by a union bound on the two errors. Thus the truncated Lipschitz functionals of the pair converge jointly and the truncation disappears in probability. Combining the resulting independent law of the limiting pair with UI (14) gives the factorization
\[
 \begin{split}
 &\mathbb E\left[F_{\alpha_1}(N)^{q_1}
                     F_{\alpha_2}(N+1)^{q_2}\right]\\
 &\qquad\longrightarrow
 \mathbb E\left[\left(\sum_iG_i^{\alpha_1}\right)^{q_1}\right]\,
 \mathbb E\left[\left(\sum_iG_i^{\alpha_2}\right)^{q_2}\right].
 \end{split} \tag{15}
\]
This assertion is conditional on the precise reported two-site bin-count result, not a new proof of consecutive-factor independence, does not claim a quantitative decorrelation rate, and makes no assertion of such independence for more than two neighboring integers. The UI domination and its inclusive budget are unconditional consequences of the proved arithmetic mean theorem.

## Sources and exact distinction

[A] *Exact arithmetic mean phase of fractional logarithmic divisor gaps*, January 2, 2027. Immutable dfc75b5917fea3a9be22cd54e5d3872189d77d55, Number-Theory/MendesFranceTenenbaum-Ford-ArratiaHaddadKoukoulopoulos-LogDivisorFractionalGapMoments-ExactArithmeticMeanPhase-CriticalFiniteLimit-20270102/proof.md. Its exact scalar Ford saddle integration, fixed normalization, threshold and critical expectation, distribution proof and arithmetic UI are imported. We are not reasserting the ordinary-integer result as new here.

[F] K. Ford, *The distribution of integers with a divisor in a given interval*, Ann. Math. 168 (2008), 367–433, actual Theorem 6 printed p.378 and ordinary Theorem 1(v) printed p.371, https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf . Both upper divisor-interval bounds credited.

[K] D. Koukoulopoulos, *Divisors of shifted primes*, International Mathematics Research Notices 2010, no. 24, 4585–4627, DOI 10.1093/imrn/rnq045 (author PDF printed p.5, actual Theorem 1.7), https://dms.umontreal.ca/~koukoulo/documents/publications/hxyzps.pdf . Two-sided divisor-in-interval comparison (4) in the full fixed logarithmic-width range is his established result. It supplies the exact divergent lower saddle ranges without a new distribution theorem for shifted prime factors.

[MFT] M. Mendès France and G. Tenenbaum, *Systèmes de points, diviseurs et structure fractale*, Bull. Soc. Math. France 121 (1993), 197–225, actual statistic (3.6),(6.1), tightness (6.2), and arithmetic mean strict-threshold Remark p.224, https://www.numdam.org/item/BSMF_1993__121_2_197_0.pdf . All ordinary-integer antecedents credited.

[R] The published quantitative ranked logarithmic divisor-gap partition law at immutable 52ad5959d2eb67935d6d6858612e15cedf180c55, with conditional OAI011 prime-predecessor and OAI012 consecutive-gap laws. The finite-prefix-to-mass-one \(\ell^1\) upgrade and subsum-to-gap continuity for these conditional laws are already proved there; present additions are integrated energy bounds and uniform-integrability mean transfers.

[S] The exact PD logarithmic saturation and critical gap energy paper at immutable 78438ca5fdf4b2370c32d6e7c5b08c27d85b33f0, Probability/ArratiaPeresSimonSolomyak-Ford-AddarioBerryReed-PoissonDirichletSubsumSets-LogarithmicBallotRefinement-CriticalGapEnergy-20270102/proof.md. Critical finite PD mean credited.

[011] OpenAI, *The Poisson-Dirichlet Law for Prime Predecessors*, September 24, 2026, actual Theorem 1.1, printed p.3, https://github.com/openai/math/blob/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026/paper.pdf . The conditional theorem assumes precisely its reported finite-joint prime-factor convergence.

[012] OpenAI, *The joint Dickman law for consecutive integers*, September 24, 2026, actual §11.1, printed p.78 fixed-function joint bin-count factorization, https://github.com/openai/math/blob/main/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/paper.pdf . The conditional mixed limit assumes precisely this reported independence input, not merely independence of the largest prime factor.

Direct current targeted search identified the actual Ford and Koukoulopoulos shifted-prime counts and OpenAI prime-predecessor source; neither the new shifted-prime fractional arithmetic gap mean orders nor its finite critical conditional moment limit surfaced as an exact prior. These statements are integrated consequences of sharp existing interval estimates and the previous effective PD coupling/energy results, not priority claims for those analytic inputs. Live broad WRS (14,045 entries) and AIRR (5,368 entries), checked at 08:57 UTC on January 2, 2027, with topic-only and reversed aliases shifted primes, prime predecessors, divisor gaps, consecutive divisors and Poisson–Dirichlet, gave no matching manuscript; unrelated gcd-of-consecutive-divisor results were excluded. The canonical own-tree screen identified the pinned ordinary-integer parent, not this shifted-prime companion. No exhaustive priority claim is made.

Independent cold mathematical reviews: the Director, comb and discovery lanes each reconstructed the full shifted-prime theorem, including the exact Ford upper and Koukoulopoulos lower hypotheses, integrated Brun–Titchmarsh seam, normalization, conditional mass-one convergence and uniform-integrability moment transfers. All three reviews passed. Exact primary author PDFs were independently reopened by the Director and comb reviewer, confirming printed Ford p.378 Theorem 6 and Koukoulopoulos p.5 Theorem 1.7. The latter's fixed nonzero shift, coprime divisor and logarithmic-width requirements are satisfied uniformly in the lower saddle windows. No new shifted-prime divisor-interval estimate or unconditional prime-predecessor Poisson–Dirichlet law is asserted.