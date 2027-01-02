# Sharp high-multiplicity divisor tails in arbitrary translated windows

Blake Stone and Fathom Research, 2 January 2027. Research manuscript.

## Abstract

Erdős's divisor-window question #450 for arbitrary translates has recently been treated sharply in the one-witness case, by Cinna Davis (November 2026) and Adam Henriksson (December 2026), with later refinements near the period density. In a different direction Ford–Gabdullin–Pratt (arXiv:2611.15534v2) determined the sharp upper and lower orders of the number of integers in an **initial** interval carrying at least \(r\) divisors in a fixed dyadic divisor band. We combine and extend these results: the full Ford–Gabdullin–Pratt order holds for the maximum over **all** translates, uniformly throughout their subcritical multiplicity regime. The new input is a truncated divisor-count weight, which is subadditive under factor splitting and whose integral is a layer average of their multiplicity contour. A logarithmic grid enlargement treats arbitrarily small contour components without a loss in the logarithmic powers; an increasing smooth-prime cutoff and a separate small-cutoff bound complete the arbitrary-translate estimate. The maximum is comparable to the count at the origin, even with strict endpoints. No first-claim is made for the already known \(r=1\) theorem, or the initial-interval theorem for any \(r\).

## 1. Main statement, source scope and dependencies

For \(n\ge 3\) an integer and \(y>0\) real, let
\[
 T_r(x;y,n)=\#\{m\in\mathbb N:x<m\le x+y,\ \#\{d\mid m:n<d\le 2n\}\ge r\}.
\]
Write
\[
 H=\min(n,y/n),\quad L=\log H,\quad B=\log 4-1,\quad
 E(\theta)=\frac{1+\theta}{\log 2}\log\frac{e\log 2}{1+\theta}.
\]
For \(H\) large and \(r\ge1\) integral set
\[
 \theta=\frac{\log r}{\log\log H},\qquad
 F_r(H)=\frac{(\log H)^{E(\theta)-1}\log(2r)}{(\log\log H)^{3/2}} .
\]
Our result is the following.

**Theorem.** For each fixed \(0<\Delta<B\) there are constants \(H_0(\Delta)\) and \(0<c_\Delta<C_\Delta<\infty\) such that, for every integer \(n\ge3\), every real \(y>0\) with \(H\ge H_0(\Delta)\), and every integer
\[
 1\le r\le(\log H)^{B-\Delta},
 \tag{1}
\]
one has
\[
 c_\Delta y F_r(H)\le T_r(0;y,n)\le
  \sup_{x\ge0}T_r(x;y,n)\le C_\Delta yF_r(H).
 \tag{2}
\]
The same two-sided estimates hold when both the window and divisor-band endpoints are strict, i.e. for \(x<m<x+y\) and \(n<d<2n\). The upper bound in (2) is uniform over arbitrary real \(x\ge0\), no upper bound on \(x\) in terms of \(n,y\). The constants depend on \(\Delta\) only.

In particular, this extends the sharp every-translate \(r=1\) order to every fixed \(r\) and simultaneously the entire logarithmically increasing range (1). For \(1\le r\le\exp(C\sqrt{\log\log H})\), (2) becomes
\[
 \sup_{x\ge0}T_r(x;y,n)\asymp_C
  \frac{y\,r^{\eta}\log(2r)}{(\log H)^\delta(\log\log H)^{3/2}},
 \quad
 \delta=1-\frac{1+\log\log2}{\log2},\quad
 \eta=\frac{\log\log 2}{\log2}.
\]
Here \(C\) is fixed, and \(H\) is sufficiently large in terms of \(C\). We do not assert any order in the transition \(r\approx(\log H)^B\) or above it.

For the historical background, the statement of Erdős–Graham (1980), *Old and New Problems and Results in Combinatorial Number Theory*, p.89, https://mathweb.ucsd.edu/~ronspubs/80_11_number_theory.pdf#page=85, now Erdős #450, asks how long a window must be before only a prescribed fraction has a divisor in the dyadic band. Erdős's 1982 follow-up pp.70–71, https://old.renyi.hu/~p_erdos/1982-32.pdf#page=21, additionally asks about translates strictly inside \((n^2,n^3)\). The modern every-translate interpretation is explicit in the live record https://erdosproblems.ai/wiki/problems/divisors/E0450 and https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/450.lean. Colin Snyder's July 2026 solution for fixed tolerance gives \(y(\epsilon,n)=\Theta_\epsilon(n)\), with a large explicit constant, and supplied a Lean proof. Cinna Davis and OpenAI Codex's sharp uniform window order, original November 24 proof at https://github.com/1337isnot1337/solved-conjectures/blob/46a625aa44b6d4afdff19c81899b7ff4656d5171/research/erdos-450/UNIFORM-WINDOW-ORDER.md, readable actual proof https://itsdavis.com/solved-conjectures/results/erdos-450-divisor-windows/uniform-window-order/, resolves the exact order (2) when \(r=1\), uniformly for real translates and with both logarithmic powers. Its increasing-prime stopping device is credited and adapted below, not rediscovered as a priority claim. Adam Henriksson's December 8 *Worst intervals for divisors between n and 2n*, https://zenodo.org/records/24964119/files/Erdos-450-divisor-windows.pdf, Theorem 1, independently establishes the same order for \(r=1\); the December 16 mrigankswork draft extends the threshold inversion toward the exact period density, https://github.com/mrigankswork/erdos-450-divisor-windows/blob/9417bb6149711d6f189ef5883a974e6443716334/paper/erdos-450.pdf. These near-density questions are not addressed here. The December 26 source review at https://itsdavis.com/solved-conjectures/results/erdos-450-divisor-windows/review/ explicitly distinguishes the FGP initial-interval theorem from the arbitrary-translate question.

Our analytical inputs are exactly:

[F] Kevin Ford, *The distribution of integers with a divisor in a given interval*, Ann. Math. 168 (2008), 367–433, https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf, Lemma 2.3, printed p.381: the number of \(z\)-rough positive integers in \((u,u+M]\), for arbitrary \(u\ge0\) and \(M\ge z\ge2\), is \(O(M/\log z)\). It is sufficient to use this for \(M\ge z^{100}\).

[FGP] Kevin Ford, Mikhail R. Gabdullin, Kyle Pratt, *Integers with many divisors in a dyadic interval*, actual revised arXiv:2611.15534v2 (18 December 2026), https://arxiv.org/html/2611.15534v2. For real \(t>0\) let
\[
  \mathcal L_t(a)=\{u\in\mathbb R:\tau(a;e^u,2e^u)\ge t\},\qquad
  L_t(a)=|\mathcal L_t(a)|,
\]
with \(\tau(a;A,B)=\#\{d\mid a:A<d\le B\}\), and \(\mathscr P(z)=\{a:\mu^2(a)=1,P^+(a)\le z\}\).
Their Proposition 1(a) states, for each fixed \(b<B\), uniformly for \(z\ge3\) and \(1\le t\le(\log z)^b\),
\[
 \sum_{a\in\mathscr P(z)}\frac{L_t(a)}a
 \ll_b\frac{(\log z)^{1+E(\log t/\log\log z)}\log(2t)}
 {(\log\log z)^{3/2}}. 
 \tag{3}
\]
Their Theorem 1.1 states the two-sided order for \(m\le X\), with divisor parameter \(n\), \(Y=\min(n,X/(2n))\), \(100\le n\le X/100\), \(Y\) sufficiently large, and \(r\le(\log Y)^{B-\delta'}\) with fixed \(\delta'>0\), in exactly the formula \(XF_r(Y)\). We use only the lower half of this theorem, and (3) for the upper half of (2). These are results in the present literature, not new estimates of the same contour sums. Mertens's theorem, the elementary Euler products below and the convergence of \(\sum p^{-2}\) are also used.

## 2. Averaged truncated contour sum

Define the weight
\[
 w_r(a;u)=\min\left(1,\frac{\tau(a;e^u,2e^u)}r\right),\quad
 J_r(a)=\int_{\mathbb R}w_r(a;u)\,du,\quad
 S_r(z)=\sum_{P^+(a)\le z}\frac{J_r(a)}a .
\]
The convention is \(P^+(1)=1\). All sums and integrals are nonnegative. For each finite \(z\), convergence follows directly from the bounds below.

For any positive integers \(a,b\), every divisor of \(ab\) is a product of a divisor of \(a\) and one of \(b\). The mapping from all such pairs to divisors is surjective even when \(a,b\) are not coprime, and can overcount. Therefore
\[
 \tau(ab;e^u,2e^u)\le\sum_{d\mid a}\tau(b;e^u/d,2e^u/d).
\]
The function \(v\mapsto\min(1,v/r)\) is increasing and subadditive for nonnegative \(v\), so
\[
 w_r(ab;u)\le\sum_{d\mid a}w_r(b;u-\log d),\qquad J_r(ab)\le\tau(a)J_r(b).
 \tag{4}
\]
Notice that no rescaling of \(r\) is incurred.

The layer-cake identity is
\[
 J_r(a)=\frac1r\int_0^r L_t(a)\,dt .
 \tag{5}
\]
Indeed a divisor count \(q\) satisfies \(\int_0^r{\bf1}_{q\ge t}dt=\min(r,q)\). The value at \(t=0\) in (5) is immaterial.

For all fixed \(b<B\) and \(1\le r\le(\log z)^b\), \(z\) large, set \(s=\log z\) and \(\vartheta=\log r/\log s\). We claim
\[
 S_r(z)\ll_b
 G_r(s):=\frac{s^{1+E(\vartheta)}\log(2r)}{(\log s)^{3/2}}.
 \tag{6}
\]
First restrict to squarefree \(a\). The bound (3), integrated using (5), proves (6) in this restriction: for \(1\le t\le r\),
\[
 \frac{d}{d\log t}\log(s^{E(\log t/\log s)})
 =E'(\log t/\log s)
 =-\frac{\log((1+\log t/\log s)/\log2)}{\log2}.
\]
On \(0\le\log t/\log s\le b<B\) this derivative is bounded below by \(-1+c_b\), where \(c_b>0\). This uses \((1+B)/\log2=2\). Hence
\[
 s^{E(\log t/\log s)}\le
 s^{E(\vartheta)}(r/t)^{1-c_b}.
\]
Also \(\log(2t)\le\log(2r)\). The integral average from 1 to \(r\) of the last power is at most \(1/c_b\). The integral from 0 to 1 in (5) equals \(L_1(a)\), because the divisor count is integral. Its summed contribution divided by \(r\) is bounded in the same way by (3) at \(t=1\) and the displayed comparison; this includes \(r=1\). Thus the squarefree sum obeys (6).

For general smooth \(a\), uniquely write \(a=uv\) where \(u\) is the product of its full prime powers with exponent at least two, and \(v\) comprises all prime factors of exponent one. Formula (4) gives \(J_r(a)\le\tau(u)J_r(v)\). Enlarging the nonnegative sum by dropping coprimality and the prime bound on \(u\), the cost is at most
\[
 \sum_{u\ {\rm powerful}}\tau(u)/u
 =\prod_p\left(1+\sum_{j\ge2}(j+1)p^{-j}\right)<\infty .
\]
This proves (6) as stated.

Two additional bounds, uniform for all \(r\ge1,z\ge2\), will be used:
\[
 S_r(z)\ll \frac{(\log z)^2}{r},\qquad
 \sum_{P^+(a)\le z}\frac{J_r(a)\log a}{a}\ll S_r(z)\log z.
 \tag{7}
\]
For the first, \(w_r\le\tau(a;e^u,2e^u)/r\) and the integral of the latter divisor count is \(\tau(a)\log2\). Mertens's product therefore gives
\(\sum_{P^+(a)\le z}\tau(a)/a=\prod_{p\le z}(1-1/p)^{-2}\ll(\log z)^2\).
For the second expand \(\log a=\sum_{p^j\mid a,\ j\ge1}\log p\), put \(a=p^j c\), and use (4). This gives an upper bound
\[
 S_r(z)\sum_{p\le z}\log p\sum_{j\ge1}\frac{j+1}{p^j}
 \ll S_r(z)\log z.
\]
All constants in (7) are absolute; the prime sum uses Mertens's weighted estimate \(\sum_{p\le z}\log p/p\ll\log z\).

## 3. Uniform short-window bound for a fixed smooth part

Let \(a\) be the **complete** part of \(m\) supported on primes at most \(z\), i.e. \(m=ab\) with \(P^+(a)\le z<P^-(b)\), including the full exponent of each prime up to \(z\). Fix \(a\le H^{3/8}\) and \(2\le z\le H^{1/1000}\). We prove, uniformly in all these parameters and \(x\ge0\),
\[
 \#\{m\in(x,x+y]:\text{complete smooth part}=a,\
                      \tau(m;n,2n)\ge r\}
 \ll \frac{y}{a(\log z)^2}J_r(a).
 \tag{8}
\]
Every divisor of \(m\) is uniquely a product \(sD\) with \(s\mid a,D\mid b\), since \(a,b\) are coprime. Thus the indicator \(\tau(m;n,2n)\ge r\) is bounded by
\[
 \sum_{D\mid b}w_r(a;\log(n/D)).
\]
If a term has positive weight then \(n/a<D\le2n\). Every such \(D\) is \(z\)-rough and so is \(K=b/D\); their product gives \(m=aDK\). Count all such pairs, with weights, even if multiple pairs correspond to the same \(m\). For fixed \(D\), the allowed \(K\) belong to \((x/(aD),(x+y)/(aD)]\), an interval of length at least \(H/(2a)\), since \(y/n\ge H\). By \(a\le H^{3/8}\) and \(z\le H^{1/1000}\), this length is at least \(z^{100}\) for sufficiently large \(H\). [F] therefore bounds the number of \(K\) by \(O(y/(aD\log z))\), independent of the translate. It remains to prove
\[
 \sum_{\substack{D>0,\ P^-(D)>z\\ n/a<D\le2n}}
 \frac{w_r(a;\log(n/D))}{D}
 \ll \frac{J_r(a)}{\log z}.
 \tag{9}
\]

For \(h=(\log 2)/2\), partition the real line of the variable \(u=\log(n/D)\) into half-open cells \([jh,(j+1)h)\), \(j\in\mathbb Z\). Only cells intersecting the possible nonzero range \([-\log2,\log a)\) need be used. All integers \(D\) in such a cell lie in an interval of ratio \(e^h\), hence length comparable to its lowest endpoint, which is at least \(e^{-h}n/a\). This length exceeds \(z^{100}\), for large \(H\), as \(n\ge H\). Apply [F] to the whole cell's interval of \(D\), harmlessly adding an endpoint of weight at most the reciprocal of its lowest endpoint to pass between conventions. The reciprocal sum of all rough \(D\) in this cell is \(O(1/\log z)\), with absolute implied constant. Consequently the left side of (9) is at most a constant times \((\log z)^{-1}\sum_j\sup_{u\in[jh,(j+1)h)}w_r(a;u)\).

For every \(v\in[(j-1)h,jh)\) and every \(u\in[jh,(j+1)h)\), the divisor-log interval \((u,u+2h]\) lies in \((v,v+4h]\). It is covered by the two adjacent intervals \((v,v+2h]\) and \((v+2h,v+4h]\). Therefore, by monotonicity and subadditivity of the truncation,
\[
 \sup_{u\in[jh,(j+1)h)}w_r(a;u)
 \le w_r(a;v)+w_r(a;v+2h)
 \quad\text{for every }v\in[(j-1)h,jh).
\]
Integrate in \(v\) and sum in \(j\): the total supremum sum is at most \(2J_r(a)/h\). This proves (9), then (8). The grid enlargement is essential: \(L_t(a)\) for \(t>1\) can have arbitrarily short components, and counting each directly using a rough sieve would be unjustified.

## 4. Increasing-prime cutoff for arbitrary translates

Set \(P=H^{1/1000}\). For every \(p\le P\), let \(p^{e_p}\) be its least power at least \(H^{1/8}\). Temporarily discard all multiples of these powers from the window. The number discarded is at most
\[
 \sum_{p\le P}(y/p^{e_p}+1)\le P(yH^{-1/8}+1)
 =O(yH^{-1/9})
 \tag{10}
\]
for all large \(H\), since \(y\ge H^2\). This estimate holds for every nonnegative real translate; it is negligible compared with \(yF_r(H)\) uniformly in (1), since \(F_r(H)\) decreases at most polynomially in \(\log H\). For example on \(0\le\theta\le B\), \(E(\theta)>0\) and \(F_r(H)\ge(\log H)^{-1}(\log\log H)^{-3/2}\log2\).

For each surviving integer \(m\), multiply its full \(p\)-powers with \(p\le P\) in increasing prime order, skipping zero exponents. Each included power is strictly below \(H^{1/8}\). If the complete smooth part through \(P\) is at most \(H^{1/4}\), take \(z=P\) in (8) and sum over parts. The resulting count is at most
\[
 \frac{Cy}{(\log P)^2}S_r(P).
 \tag{11}
\]
Otherwise stop at the first prime \(p\le P\) for which the accumulating product exceeds \(H^{1/4}\). Write this product as \(a=bp^e\); then \(e\ge1\), \(P^+(b)<p\), \(H^{1/8}<b\le H^{1/4}\), and \(H^{1/4}<a<H^{3/8}\). In particular \(a\) is the complete smooth part of \(m\) through prime \(p\), not merely a divisor. Apply (8) with \(z=p\) to each stopping part, before enlarging the nonnegative sum. By (4) and \(\sum_{e\ge1}(e+1)p^{-e}\ll1/p\), the number in this case is
\[
 \ll y\sum_{p\le P}\frac{1}{p(\log p)^2}
             \sum_{\substack{P^+(b)<p\\ b>H^{1/8}}}\frac{J_r(b)}{b}.
\]
Insert \(1\le 8\log b/\log H\) in the inner tail, enlarge the sum to all \(P^+(b)\le p\), and use the second estimate in (7). The bound becomes
\[
 \frac{Cy}{\log H}\sum_{p\le P}\frac{S_r(p)}{p\log p}.
 \tag{12}
\]
Thus (10)–(12) reduce the theorem to bounding (11) and (12).

This stopping argument is the increasing-prime framework of the cited Davis proof for \(r=1\); the new weighted versions of the fixed-part estimate and the contour moment interpolation above permit its extension to growing \(r\), with the important small-prime seam handled next.

## 5. Exact range analysis and small-cutoff seam

Put
\[
 \lambda=\log H,\quad \theta=\frac{\log r}{\log\lambda},\quad
 I(v)=1-v+v\log v,\quad v=(1+\theta)/\log2.
\]
Then \(E(\theta)=1-I(v)\). We seek a bound \(\ll_\Delta y\lambda^{-I(v)}\log(2r)/(\log\lambda)^{3/2}\).

Choose a fixed \(b=B-\Delta'\) with \(0<\Delta'<\Delta\), sufficiently close to \(B\) as specified below. For all sufficiently large \(H\), (1) implies \(r\le(\log P)^b\); indeed \(\log P=\lambda/1000\) differs from \(\lambda\) by a fixed factor. We record the following uniform comparison for any fixed \(c>0\):
\[
 \frac{G_r(c\lambda)}{(c\lambda)^2}\asymp_{\Delta,c}
 F_r(H)
 \quad\text{provided }0\le\theta\le B-\Delta,\ H\text{ sufficiently large}.
 \tag{13}
\]
The exponent parameter at \(c\lambda\) differs from \(\theta\) by \(O_\Delta(1/\log\lambda)\); \(E\) and \(E'\) are bounded on a fixed compact subinterval of \([0,B)\) containing these parameters. Taking logarithms proves (13), including the \(r=1\) case. Apply (6) with \(z=P\) and (13) to (11), obtaining the desired bound.

For (12), divide the primes by \(s=\log p\) into two ranges. Write \(s_0=\max(2,r^{1/b})\). For \(s<s_0\) use the first bound in (7). Mertens's weighted sum gives
\[
 \frac{1}{\lambda}\sum_{\log p<s_0}\frac{S_r(p)}{p\log p}
 \ll\frac{s_0}{\lambda r}
 \ll \lambda^{\theta/b-1-\theta}.
 \tag{14}
\]
(The factor 2 in the definition of \(s_0\) accounts for bounded primes uniformly.) This is strictly smaller than the target by a fixed power of \(\lambda\), uniformly in (1), once \(b\) has been chosen sufficiently close to \(B\). To verify it, define on \([0,B]\)
\[
 g(\theta)=1+\theta-\theta/B-I((1+\theta)/\log2).
\]
Since \(I(2)=2\log2-1=B\), \(g(B)=0\); also \(g(0)=1-\delta>0\). Its derivative
\[
 g'(\theta)=1-1/B-\frac{\log((1+\theta)/\log2)}{\log2}<0
\]
throughout this interval, as \(B<1\) and \((1+\theta)/\log2>1\). Hence \(g(\theta)\ge g(B-\Delta)>0\) for all the allowed \(\theta\). Choose \(\Delta'\) small enough that \(B(1/b-1/B)<g(B-\Delta)/2\). Then
\[
 1+\theta-\theta/b-I(v)\ge g(B-\Delta)/2>0.
\]
This proves (14) is negligible relative to the target; any powers of \(\log\lambda\) are absorbed by this uniform positive power saving.

For \(s\ge s_0\), we have \(r\le s^b\). Apply (6). It remains to bound the sum of \(G_r(s)/(p s)\). On \(s\ge s_0\) with \(\vartheta=\log r/\log s\in[0,b]\), define
\[
 Q_r(s)=\frac{G_r(s)}s
     =\frac{s^{E(\vartheta)}\log(2r)}{(\log s)^{3/2}}.
\]
Its logarithmic growth rate is
\[
 \frac{d\log Q_r(s)}{d\log s}
 =E(\vartheta)-\vartheta E'(\vartheta)-\frac{3}{2\log s}.
\]
The first two terms combine as
\[
 E(\vartheta)-\vartheta E'(\vartheta)
 =\frac{1+\vartheta}{\log2}-\frac{\log((1+\vartheta)/\log2)}{\log2}.
\]
They are positive and bounded below uniformly on \([0,b]\): setting \(w=(1+\vartheta)/\log2\), this is \(w-\log(w)/\log2\), whose derivative in \(w\) is \(1-1/(w\log2)\ge0\) for \(w\ge1/\log2\). Its value at that endpoint is \(E(0)>0\). Thus, on \(s\) above an absolute large bound and \(\vartheta\in[0,b]\), the logarithmic derivative lies between two positive absolute constants. In particular \(Q_r(s)\ll (s/S)^c Q_r(S)\) for any such \(s\le S\), with \(c>0\) absolute. Bounded \(s\) not covered by this statement are included in the small range (14) after replacing \(s_0\) by a fixed larger minimum, which changes only the absolute constant in (14).

Partition \(\log p\le S=\log P\) into dyadic intervals \((S2^{-j-1},S2^{-j}]\). Mertens's theorem bounds the reciprocal-prime mass in each interval by an absolute constant, uniformly even for the final partial intervals. The logarithmic derivative bound makes each relevant \(Q_r(s)\) at most \(C2^{-cj}Q_r(S)\). Summing the geometric series gives
\[
 \frac{1}{\lambda}\sum_{\substack{p\le P\\\log p\ge s_0}}
       \frac{S_r(p)}{p\log p}
 \ll_\Delta \frac{Q_r(\log P)}{\lambda}
 \asymp_\Delta F_r(H)
 \tag{15}
\]
by (13), as \(\log P=\lambda/1000\). Equations (14)–(15) establish the bound on (12), completing the upper part of (2).

## 6. Matching lower bound, strict endpoints, and small multiplicities

For \(x=0\), the count \(T_r(0;y,n)\) is exactly the initial-interval count in [FGP, Theorem 1.1] with endpoint \(X=y\) and divisor parameter \(n\). Its scale is \(Y=\min(n,y/(2n))\), so \(H/2\le Y\le H\). Since \(H\to\infty\), the conditions \(100\le n\le y/100\) follow. Also, by the fixed exponent margin in (1), \(r\le (\log Y)^{B-\Delta/2}\) eventually uniformly. The comparison \(F_r(Y)\asymp_\Delta F_r(H)\) follows exactly as in (13), or directly by the bounded difference in \(\log Y\) and \(\log H\). Thus [FGP] yields the desired lower estimate.

For the version with strictly open window and divisor band, count first the integers \(m\le y\) having at least \(r+1\) divisors in \((n,2n]\). Removing \(2n\) eliminates at most one divisor of any given \(m\). Removing \(m=y\), if \(y\) is integral, eliminates at most one integer from the total count. Since \(r+1\le2r\), the fixed exponent margin ensures \(r+1\le(\log Y)^{B-\Delta/2}\) for large \(H\). Moreover \(F_{r+1}(H)\asymp_\Delta F_r(H)\) because \(\log((r+1)/r)\le\log2\) and \(E'\) is bounded on the same compact exponent interval; the \(\log(2r)\) factor is comparable as well. We have \(yF_r(H)\to\infty\) uniformly by \(y\ge H^2\) and the lower bound used after (10), so the single endpoint is negligible. This proves the strict lower estimate. The strict upper estimate follows from (2) by inclusion, for every real translate.

Finally, for \(r\le\exp(C\sqrt{\log\log H})\), Taylor's theorem gives
\(E(\theta)=E(0)+\eta\theta+O_C((\log\log H)^{-1})\), with \(E(0)=1-\delta\), \(\eta=(\log\log2)/\log2\). This proves the stated smaller-multiplicity asymptotic order, exactly as in the initial-interval source, now uniformly for the largest translated-window count.

## 7. Scope of the extension

The theorem is a full transfer of the sharp FGP tail order to arbitrary positive translated windows, not a new derivation of their contour estimates. The prior \(r=1\) case of Davis and Henriksson is explicitly credited. In particular, the increasing-prime stopping decomposition is Davis's device, and the new ingredients are the truncated weighted local grid bound, the contour layer averaging with no multiplicity rescaling in powerful-part removal, and the precise small-cutoff seam required when \(r\) grows. We do not claim that the initial-interval FGP estimate or the single-witness Erdős threshold was open. Nor do we claim the exact leading constant, period-density transition, typical-start distribution, unrestricted large-\(r\) phase, or full answer to alternative readings of #450.


## 8. Uniform complete fractional-moment phase below the first moment

The tail theorem implies a sharp transition for every fixed fractional power of the local divisor count, including the critical power itself. Let \(N_n(m)=\tau(m;n,2n)\) and
\[
 M_q(x;y,n)=\frac1y\sum_{x<m\le x+y,\ m\in\mathbb N}N_n(m)^q,\qquad
 q_0=-\frac{\log\log2}{\log2}.
\]
In the regime \(H=\min(n,y/n)\to\infty\), for every fixed \(0<q<1\) we have
\[
 M_q(0;y,n)\asymp_q\sup_{x\ge0}M_q(x;y,n)\asymp_q
 \begin{cases}
 \displaystyle\frac{(\log H)^{-\delta}}{(\log\log H)^{3/2}},
       &0<q<q_0,\\[6pt]
 \displaystyle\frac{(\log H)^{-\delta}}{(\log\log H)^{1/2}},
       &q=q_0,\\[6pt]
 \displaystyle(\log H)^{2^q-1-q},&q_0<q<1.
 \end{cases}
 \tag{16}
\]
At \(q=1\), the mean is asymptotically independent of the translate:
\[
 \sup_{x\ge0}|M_1(x;y,n)-\log2|=O(1/n+n/y).
 \tag{17}
\]
For strict divisor and window endpoints, all estimates (16)–(17) hold as well. In particular the logarithmically improved critical fractional moment is attained already at the origin and bounds every translate; it is not merely a bound on a typical window.

To prove these statements, first (17) follows by summing multiples of \(d\) over \(n<d\le2n\): the number in the window is \(y/d+O(1)\), uniformly over all real \(x\ge0\). The sum of \(1/d\) is \(\log 2+O(1/n)\). The same argument gives (17) for strict endpoints, with the two possible boundary errors included in the \(O(1)\) per divisor.

For \(0<q<1\), write \(\lambda=\log H\) and \(T=\log\lambda\). Choose a fixed \(0<\Delta<B\) temporarily small, and put \(R=\frac12\lambda^{B-\Delta}\). By layer cake and integrality of the count,
\[
 M_q(x;y,n)=q\int_0^\infty t^{q-1}\frac{T_{\lceil t\rceil}(x;y,n)}y\,dt.
\]
The part from \(0\) to 1 is exactly \(T_1(x;y,n)/y\). For \(1\le t\le R\), \(\lceil t\rceil\le\lambda^{B-\Delta}\) eventually, and replacing \(\lceil t\rceil\) by \(t\) inside the formula \(F_{\lceil t\rceil}(H)\) changes it only by a fixed bounded factor, since their ratio is at most two, \(\log(2\lceil t\rceil)\asymp\log(2t)\) and \(E'\) is bounded in this range. Apply (2) uniformly to the layer integral, using the lower bound for \(x=0\), and set \(u=\log t\). The contribution of \(t\le R\) has upper order for every translate and matching lower order at the origin
\[
 \frac1{T^{3/2}}\left[
    e^{-\delta T}
   +\int_0^{\log R}(1+u)e^{T[E(u/T)-1]+qu}\,du
 \right] .
 \tag{18}
\]
For \(t>R\), \(t^{q-1}\le R^{q-1}\). Bounding its layer integral by \(q R^{q-1}M_1(x;y,n)\) and using (17), the remainder is \(O_q(\lambda^{(B-\Delta)(q-1)})\), uniform in the translate.

We evaluate (18) by elementary concavity. Put \(f_q(\theta)=E(\theta)-1+q\theta\). Its derivative is \(E'(\theta)+q\), and \(f_q''(\theta)=-(\log2)^{-1}(1+\theta)^{-1}\), bounded above and below by strictly negative constants on \([0,B]\).

If \(q<q_0\), the derivative at zero is strictly negative; strict concavity gives \(T f_q(u/T)\le -\delta T-(q_0-q)u\). The integral in (18) is at most a constant times \(e^{-\delta T}\); its lower bound already follows from the first term. If \(q=q_0\), the derivative at zero is zero. The second derivative bounds imply
\[
 -\delta T-Cu^2/T\le T f_q(u/T)\le-\delta T-cu^2/T .
\]
The upper integral of \((1+u)e^{-cu^2/T}\) over \(u\ge0\) is \(O(T)\); the lower integral restricted to \(u\in[\sqrt T,2\sqrt T]\) is \(\gg T\), and this interval lies below \(\log R\) for large \(T\). Hence (18) has order \(e^{-\delta T}/\sqrt T\).

If \(q_0<q<1\), the maximum is at the unique interior point \(\theta_q=2^q\log2-1\in(0,B)\). Choose \(\Delta<B-\theta_q\) so that \(\theta_q T\) lies a positive linear distance from the endpoints. Direct substitution gives \(f_q(\theta_q)=2^q-1-q\). The second derivative bounds around the maximum imply
\[
 T f_q(\theta_q)-C(u-\theta_q T)^2/T
 \le T f_q(u/T)
 \le T f_q(\theta_q)-c(u-\theta_q T)^2/T .
\]
For the upper integral in (18), \(1+u=O(T)\) throughout its range and the Gaussian integration costs \(O(\sqrt T)\); for the lower, use \(|u-\theta_q T|\le\sqrt T\) where \(1+u\gg_q T\). Hence the factor \(T^{3/2}\) cancels exactly, leaving order \(\exp(T(2^q-1-q))\). The initial term in (18) is smaller because the interior maximum exceeds \(f_q(0)\).

Finally the discarded tail is negligible in all three cases. Strict convexity of \(\psi(q)=2^q-1-q\), its value \(\psi(1)=0\), and derivative \(\psi'(1)=B\) give \(\psi(q)>B(q-1)\) for \(q<1\). For \(q>q_0\), choose \(\Delta>0\) still smaller if necessary so \((B-\Delta)(q-1)<\psi(q)\). For \(q\le q_0\) we use \(\psi(q_0)=-\delta\), and the strict tangent inequality at \(q_0\) gives \(B(q-1)\le B(q_0-1)<-\delta\); again choose \(\Delta\) small. This proves the required fixed power saving in \(\lambda\), which absorbs all factors of \(T\) in (16).

The same layer analysis uses the strict-endpoint form of (2) and (17), so it proves those variants without any additional approximation. The initial-interval fractional-moment estimate (16) is already a consequence of the FGP tail theorem and the elementary first moment, and we explicitly credit it as such. The extension here is its sharp uniform upper order for arbitrary translates, including the exact critical logarithmic power. We make no assertion for \(q>1\), which can involve the range of multiplicities beyond (1), or an exact asymptotic constant for \(q<1\).


## 9. Source-gate and independent audit receipts

The actual revised FGP html source was read directly at https://arxiv.org/html/2611.15534v2, especially lines 63–79 (Theorem 1.1), lines 94–125 (real (t>0) contour definition and Proposition 1(a)). The precise initial-interval lower scope and squarefree sum upper scope (3) agree with the imported statements. The actual Ford 2008 PDF printed p.381, Lemma 2.3, lines 1106–1111, was reopened; it gives an even wider upper-sieve range than needed, and all applications here use length at least (z^{100}). The Davis November 24 written proof and December 26 review were directly inspected: the former treats exact single-witness uniform order; the latter records Henriksson and the December 16 near-period-density refinement and explicitly distinguishes the FGP initial-interval theorem. The text above credits each as antecedent.

Current broad literature queries on 2 January 2027 (Ford/Gabdullin/Pratt, divisor interval multiplicity and arbitrary/translated windows in both word orders) returned the FGP source and Davis's single-witness result, but no exact all-translate high-multiplicity extension. At 10:32 UTC the live WRS index (14,045 records) and AIRR catalog (5,372 records), both HTTP 200, were screened with word-bounded author names and divisor-window/multiplicity/arbitrary-translate/short-interval aliases in both word orders, WRS titles and AIRR titles/abstracts: no matching record. The nearest returned records were unrelated Ford-tree geometry, spectral divisor multiplicity, and imaginary-quadratic arithmetic. The Director independently searched the complete canonical tree at 3b26f625 for FordGabdullinPratt/Erdos450/DivisorWindow/MultiplicityTail/TranslatedWindow, with no matching path. These are scoped negative searches, not claims of exhaustive novelty.

The Director independently reconstructed and passed the entire 21,863-byte tail proof, including the actual FGP source range, grid enlargement, small-cutoff seam, high-cutoff sum and strict endpoints. The combinatorics reviewer independently reconstructed and passed that proof, with special attention to the layer interpolation and rough sieve lengths. The discovery reviewer independently reconstructed and passed the full integrated 27,239-byte proof, including the fractional saddle and first-moment remainder. Further delta audit receipt follows. No Lean verification or external peer review is claimed.

The Director separately checked and passed all of §8, including integrality of layer thresholds, exact uniform first moment, the three concave saddle regimes and strict convex tangent remainder. The integrated mathematical proof therefore has independent HARD checks by the Director and discovery reviewer in addition to the combinatorics review of its core. Frozen after those checks.
