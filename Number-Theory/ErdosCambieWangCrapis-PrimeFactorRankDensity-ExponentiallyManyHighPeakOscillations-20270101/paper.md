# Exponentially many local extrema in a single high-level window of the ordinal prime-factor density

## Abstract

For a positive integer \(k\), let \(d_k(p)\) denote the natural density of integers for which \(p\) is the \(k\)-th smallest distinct prime divisor. Cambie (2025) and Wang–Crapis (2026) established nonunimodality, the latter for every \(k\ge4\). We quantify this phenomenon at the actual peak rather than in an uncontrolled far tail. Let \(w_k\sim k/\log k\) be the explicit saddle center of our earlier Gaussian peak theorem. For every fixed \(0<a<1\), in the single multiplicative prime window
\[
 [X_k,2X_k],\qquad X_k=\exp(w_k-a\sqrt{w_k}),
\]
both the number of strict local maxima and the number of strict local minima of \(d_k\) have logarithm asymptotic to \(w_k\). Every value in this window is asymptotic to \(e^{-a^2/2}\) times the global maximum, uniformly. In particular for every fixed \(\rho<1\), there are \(\exp((1+o(1))k/\log k)\) strict local maxima and just as many strict local minima whose density exceeds \(\rho\) times the global maximum, even inside one multiplicative window. The argument combines the tilted-coefficient comparison at the saddle with periodic Erdős–Rankin prime-gap coverings and the prime number theorem. A further unconditional theorem, using the bounded-gap result of Alweiss–Luo, places the same multiplicative-window exponential counts at densities asymptotic to the global maximum itself: every additive window of length \(h\) between \(x^{0.525}\) and \(x/2\), with \(x\) a fixed positive multiple of the multiplicative mode center, has logarithmic count \(\log h+o(w_k)\) of each strict type. The older nonunimodality classification and saddle estimates are credited; the new result is the quantitative proliferation at high density.

## 1. Statement and background

Order the primes \(p_1=2<p_2<\cdots\). Local extrema in this paper are **strict** comparisons with both immediately neighboring primes in this ordered sequence; they are not merely turning points in an interpolant. Write \(r=k-1\), and, for \(k\) large, let
\[
 \begin{split}
 h(w)&=\sum_{q\le e^w,\ q\ {\rm prime}}\frac{w}{q-1+w},\\
 w=w_k&=\inf\{w\ge1:h(w)\ge r\},\qquad
 D_k=\max_{p\ {\rm prime}}d_k(p).
 \end{split} \tag{1}
\]
In the companion [P, Theorem and §6] we proved the explicit multiplicative localization \(\log p_k^*=w_k-1+o(1)\) for every maximizing prime, and the Gaussian ratio
\[
 \frac{d_k(p)}{D_k}
 =\exp\left(-\frac{(\log p-w_k)^2}{2w_k}\right)+o(1)
 \tag{2}
\]
uniformly for bounded \(|\log p-w_k|/\sqrt{w_k}\). Also \(w_k\sim k/\log k\). The classical saddle formula and substantially earlier correction of Erdős's proposed logarithmic scale are due to Erdős and Tenenbaum [ET, Theorem 1, Corollary 5], credited in [P]. We use only the proved Gaussian profile and elementary local coefficient estimates and make no first claim for the saddle formula.

Fix \(0<a<1\), and put \(X=\exp(w-a\sqrt w)\). Let \(N_k^+(a),N_k^-(a)\) count the strict local maxima and minima, respectively, whose underlying prime belongs to \([X,2X]\).

**Theorem.** For every fixed \(0<a<1\), as \(k\to\infty\),
\[
 \boxed{\quad
 w-O_a\left(\frac{w\log_2 w}{\log w\,\log_3 w}\right)
 \le\log N_k^\pm(a)\le w+O(1).
 \quad} \tag{3}
\]
Here \(\log_j\) denotes the \(j\)-fold iterated logarithm, and the statement applies once these logs are positive. In particular both logarithms are \((1+o(1))w\). Moreover,
\[
 \sup_{X\le p\le2X,\ p\ {\rm prime}}
 \left|\frac{d_k(p)}{D_k}-e^{-a^2/2}\right|\longrightarrow0.
 \tag{4}
\]
The strict extrema counted in the lower bound can be chosen with both neighboring primes in \([X,2X]\).

**Corollary.** For every \(\rho\in(0,1)\), there is a fixed \(a\in(0,1)\) for which each of the two types occurs at least \(\exp((1-o(1))k/\log k)\) times at densities greater than \(\rho D_k\), already in the single window in the theorem.

The corollary follows by choosing \(a>0\) so small that \(e^{-a^2/2}>\rho\). We do not claim a global upper bound on the number of extrema across all primes, since the far tail is not analyzed.

Erdős's original unimodality question, under the distinct-prime interpretation, is Problem 690 [E]. Cambie [C, Theorem 5] proved the cases \(k=1,2,3\) unimodal and \(4\le k\le20\) nonunimodal. Wang and Crapis [WC, Theorem 1.1, Corollary 1.2] give the full classification \(k\ge4\) nonunimodal, by an exact prime-gap comparison and a long composite block followed by a smaller prime gap. Their source also explicitly establishes the first-difference criterion we now recall. Our result concerns the number and location of strict extrema and is not a first answer to nonunimodality.

## 2. A uniform exact adjacent-ratio estimate

For a prime \(p\), finite CRT independence gives
\[
 F_p(z)=\prod_{q<p,\ q\ {\rm prime}}(1+(z-1)/q),\qquad
 d_k(p)=p^{-1}[z^r]F_p(z).
 \tag{5}
\]
For \(p=p_i\) with at least \(r\) smaller primes write
\[
 R_k(p)=\frac{[z^{r-1}]F_p(z)}{[z^r]F_p(z)}.
\]
The exact sign comparison of [WC, Lemma 3.1] follows directly by adjoining the next Bernoulli factor:
\[
 \frac{d_k(p_{i+1})}{d_k(p_i)}
 =\frac{p_i-1+R_k(p_i)}{p_{i+1}}.
 \tag{6}
\]
In particular there is a strict ascent iff \(g_i=p_{i+1}-p_i<R_k(p_i)-1\), and a strict descent iff \(g_i>R_k(p_i)-1\).

We need the actual discrete function \(R_k(p)\), not the smooth proxy in [P, §6]. Uniformly for \(y=\log p\) in \(|y-w|\le\sqrt w\),
\[
 R_k(p)=w+O\left(\frac{1+|y-w|}{\log w}\right).
 \tag{7}
\]
For completeness, this is obtained directly from the same tilted Bernoulli estimates as [P]. Tilt the independent Bernoulli variables in (5) by \(w\), so that their success probabilities become \(w/(q-1+w)\). Write \(Z\) for their sum, \(\mu\) for its mean, and \(V\) for its variance. Formula (1) and the jump bound \(O(we^{-w})\) at the first crossing give \(\mu=r+w\log(y/w)+o(1)\) uniformly in this window: indeed the change in the sum of probabilities beyond the lesser of \(e^w,e^y\) equals \(w\sum 1/q+O(w^2\sum q^{-2})\); the reciprocal prime sum is \(\log\log x+B_1+O((\log x)^{-4})\) by the effective PNT and partial summation. Also \(V=\mu-\sum_{q<p}(w/(q-1+w))^2\sim k\), since the sum of squares is \(O(w)\), by bounding the terms \(q\le2w\) by one and the remaining terms by \(O(w^2/q^2)\). We have \(|r-\mu|\ll 1+|y-w|=O(\sqrt w)=o(\sqrt k)\).

The local Fourier lemma for Bernoulli sums gives \(\Pr(Z=r)\sim(2\pi V)^{-1/2}\) uniformly. We give the adjacent-mass precision needed here as well. For the centered characteristic function \(\phi(t)\), \(|\phi(t)|\le e^{-cVt^2}\) on \([-\pi,\pi]\), from the product formula and \(|\sin(t/2)|\ge |t|/\pi\). On a fixed small interval around zero, its log has imaginary part \(O(V|t|^3)\), by Taylor expansion of each centered Bernoulli factor. Hence \(|\operatorname{Im}\phi(t)|\le C V|t|^3 e^{-cVt^2}\). Fourier inversion expresses the adjacent difference through \(\phi(t)e^{-i(r-\mu)t}(e^{it}-1)\). Taking its real part and using \(1-\cos t=O(t^2)\), \(|\sin t|\le |t|\), gives absolute integrand at most
\[
 C e^{-cV t^2}\big(t^2+Vt^4+|r-\mu|t^2\big)
\]
on that interval. Outside it the integrand is exponentially small. Integration yields
\[
 |\Pr(Z=r-1)-\Pr(Z=r)|\ll(1+|r-\mu|)V^{-3/2}.
\]
The usual Gaussian local limit follows from the same characteristic expansion under the change of variable \(u=t\sqrt V\), because \((r-\mu)/\sqrt V=o(1)\); bounded convergence with the displayed Gaussian bound justifies uniformity. Since
\[
 R_k(p)=w\frac{\Pr(Z=r-1)}{\Pr(Z=r)}
\]
exactly, the adjacent bound and \(w/V\asymp1/\log w\) give (7).

In particular uniformly over \([X,2X]\), for all sufficiently large \(k\),
\[
 T:=w-\tfrac12a\sqrt w<R_k(p)-1<\tfrac32 w.
 \tag{8}
\]
The threshold is slightly larger than the average prime gap \(\log X=w-a\sqrt w\) on this window. The relative surplus of order \(w^{-1/2}\) is essential below.

One more elementary fact removes flat steps. The ratio \(R_k(p_i)\) is strictly decreasing in \(i\) on the positive-coefficient range. Indeed the common factor \(\prod_{q<p}(1-1/q)\) cancels in the ratio; writing \(E_j\) for the elementary symmetric sum of the positive weights \(1/(q-1)\) gives \(R=E_{r-1}/E_r\). Adjoining weight \(b>0\) changes it into
\[
 \frac{E_{r-1}+bE_{r-2}}{E_r+bE_{r-1}}<\frac{E_{r-1}}{E_r}
\]
by the strict inequality \(E_{r-1}^2>E_{r-2}E_r\) from Newton's inequalities (and the case \(r=1\) is immediate with \(E_{-1}=0\)). Both \(E_r\) and \(E_{r-1}\) are nonzero in the window, by PNT and \(r=O(w\log w)\). Thus equality in (6) can occur at most once for any fixed integral value of \(R_k(p_i)-1\). By its \(O(w)\) range in (8), there are at most \(O(w)\) flat steps whose left prime is in \([X,2X]\).

## 3. Periodic long gaps with short periods

Use the covering theorem of Ford, Green, Konyagin, Maynard and Tao [FGKMT, Definition 1 and Eq. (1.2), pp. 3–4]. If \(Y(z)\) is the largest length for which one residue class modulo each prime \(q\le z\) together cover the interval \(1,\ldots,Y(z)\), then with an absolute constant \(c>0\) for every sufficiently large \(z\),
\[
 Y(z)\ge c z\frac{\log z\,\log_3 z}{\log_2 z}.
 \tag{9}
\]
Choose an absolute constant \(A\) sufficiently large relative to \(c^{-1}\), and define
\[
 z=\left\lceil A\frac{w\log_2 w}{\log w\,\log_3 w}\right\rceil,\qquad
 M=\prod_{q\le z,\ q\ {\rm prime}}q,\qquad H=\lceil 2w\rceil.
\]
Then \(z\to\infty\), \(z=o(w)\), and the logarithms of \(z\) in (9) have asymptotically the same ratios as those of \(w\). Hence \(Y(z)\ge H\) for all sufficiently large \(w\) by choosing, for example, \(A>10/c\). By PNT,
\[
 \log M=(1+o(1))z=O\left(\frac{w\log_2 w}{\log w\,\log_3 w}\right),
 \qquad w\ll M=X^{o(1)} .
 \tag{10}
\]
The first relation also gives \(\log M/\log w\to\infty\), hence the second assertion \(w\ll M\).

Choose residue classes in (9) covering the first \(H\) integers, and take their simultaneous negatives by CRT to obtain one residue \(b\pmod M\). Every integer \(b+jM+t>z\), \(1\le t\le H\), is composite, for all integers \(j\) for which it lies above \(z\). Thus there is a periodically forced prime-free interval of length \(H\) once every \(M\) integers. This is precisely the periodic form of the construction, not merely a statement that large prime gaps sometimes occur.

## 4. Counting good blocks and extracting strict extrema

Let \(J=[5X/4,7X/4]\). Consider the disjoint consecutive full half-open blocks \((b+jM,b+(j+1)M]\) whose closures lie in \(J\). Let \(B\) be their number. They cover \(J\) except for at most \(2M+O(1)\) integers at the endpoints, and \(BM=|J|+O(M)\). The first \(H\) integers in every full block are composite. For sufficiently large \(k\) all primes in these blocks, and their nearest primes before and after the block, lie in \([X,2X]\): PNT guarantees a prime in \([X,5X/4)\) and one in \((7X/4,2X]\).

Call a block good if it contains two consecutive primes (in the full prime sequence) whose gap is strictly less than \(T\). If a block is not good, the consecutive primes it contains have mutual successive distances at least \(T\). Since it has length \(M\), its total number of primes is at most \(M/T+1\). In particular this bound includes blocks with zero or one prime. A good block trivially contains at most \(M+1\) primes. One could use Brun–Titchmarsh, but this simpler bound is enough since its only effect on our logarithmic count is a polynomial factor.

Let \(G\) be the number of good blocks. The effective PNT \(\vartheta(x)=x+O(x/(\log x)^4)\), followed by partial summation or integrating on this fixed proportional window, gives the prime count in \(J\) as \(|J|/\log X+O(X/(\log X)^2)\). The error is \(o(X/w^{3/2})\); note that \(\log X=w-a\sqrt w\). Discarding incomplete endpoint blocks loses at most \(2M+O(1)=o(X/w^{3/2})\) primes. Summing the two block caps therefore gives
\[
 \begin{split}
 G(M+1)&\ge \frac{|J|}{\log X}
       -B(M/T+1)-o(X/w^{3/2})\\
 &=|J|\left(\frac1{\log X}-\frac1T\right)-O(X/M)-o(X/w^{3/2})\\
 &\gg_a X/w^{3/2}.
 \end{split} \tag{11}
\]
Here \(B=O(X/M)\), (10) implies \(M/w^{3/2}\to\infty\), and
\[
 \frac1{\log X}-\frac1T
 =\frac{a\sqrt w/2}{(w-a\sqrt w)(w-a\sqrt w/2)}
 \sim \frac{a}{2w^{3/2}}.
\]
The estimate of the total prime count is sufficiently precise to retain that difference, rather than just using a qualitative PNT error.

Every good block contains a strict ascent of \(d_k\) by (6),(8). The adjacent gap entering its first prime is longer than \(H\) (the \(H\) consecutive initial integers are composite and the previous prime is at most the block start). The adjacent gap leaving its last prime is also longer than \(H\), by the forced composite interval at the start of the next block, even when that next block is not one of the selected full blocks. The bracketing primes exist in the outer window by the margin already explained. So both boundary steps are strict descents by (8).

Remove every good block containing any internal flat step. At most \(O(w)\) blocks are lost, by §2 and disjointness of the blocks. In each remaining good block all steps from the entering descent through the internal ascent to the leaving descent are strict. Consequently some prime in the block is a strict local minimum (at the first internal ascent after a descent), and a later prime there is a strict local maximum (at the first subsequent descent after an ascent). They are distinct, and the neighboring primes all lie in \([X,2X]\). This conclusion does not assume every block is nonempty or that the boundary gaps associated to empty blocks are different. For every counted good nonempty block the two extrema lie in that block, so extrema extracted from separate blocks are distinct.

Equations (10)–(11) show
\[
 N_k^\pm(a)\ge G-O(w)\gg_a \frac{X}{M w^{3/2}}.
\]
The right-hand side tends to infinity faster than any power of \(w\). Taking logarithms, \(\log X=w-a\sqrt w\), (10), and \(\sqrt w=o(w\log_2w/(\log w\log_3w))\) give the lower bound of (3). The upper bound is simply the number of integers in \([X,2X]\), at most \(X+1\). Finally every \(p\in[X,2X]\) satisfies \((\log p-w)/\sqrt w=-a+O(w^{-1/2})\) so that (2) proves (4). This completes the theorem.

## 5. Extrema approaching the global maximum itself in short additive windows

The preceding elementary counting argument uses a small but fixed Gaussian displacement below the mode. A stronger result at the **multiplicative mode scale itself** follows by importing the bounded-gap theorem of Alweiss and Luo [AL, Corollary 1.2]. It gives fixed positive integers \(K,d\) and constant \(C>0\) such that for all sufficiently large real \(x\) (or integer endpoints, which suffice here) and every \(h\) satisfying \(x^{0.525}\le h\le x\), there are at least \(C h/(\log x)^K\) pairs of consecutive primes in \([x-h,x]\) with gap at most \(d\). This is an unconditional theorem; neither \(K\) nor \(d\) depends on the ordinal rank \(k\).

**Theorem 2.** Fix any \(c>0\), set \(x=\lfloor c e^{w-1}\rfloor\), and let \(h\) be any real number with
\[
 x^{0.525}\le h\le x/2.
\]
Let \(L_k^+(x,h),L_k^-(x,h)\) count strict local maxima and minima, respectively, at primes in \([x-h,x]\) with both neighboring primes also in that interval. Uniformly in this range of \(h\),
\[
 \boxed{\quad
 \log h-O_c\left(\frac{w\log_2 w}{\log w\,\log_3 w}\right)
 \le\log L_k^\pm(x,h)\le\log(h+1).
 \quad} \tag{12}
\]
In addition
\[
 \sup_{x-h\le p\le x,\ p\ {\rm prime}}
 \left|\frac{d_k(p)}{D_k}-1\right|\longrightarrow0
 \tag{13}
\]
uniformly in \(h\). Thus any fixed positive multiplicative neighborhood of \(e^{w-1}\), however small its fixed relative length, contains \(\exp((1+o(1))w)\) strict extrema of each type with densities asymptotic to the global maximum. At shorter additive lengths \(h=x^\theta\), for every fixed \(\theta\in[0.525,1)\), the logarithmic count is \((\theta+o(1))w\); at \(\theta=1\) take any fixed positive proportion \(h\le x/2\). In particular abundance of near-maximal local extrema holds on either side of the actual maximizing prime, and in windows centered at it. We do not assert an exact number of global maximizers.

**Proof.** Every prime in the interval has \(\log p=w+O_c(1)\), uniformly in \(h\), because \(p\in[x/2,x]\). Thus (7) gives \(R_k(p)=w+O_c(1/\log w)\) and (2) gives (13). In particular \(d<R_k(p)-1<3w/2\) for all sufficiently large \(k\), so every bounded-gap pair counted by [AL] gives a strict ascent. The exact same \(z,M,H,b\) of §3 furnish the repeated long gaps in this interval. Complete blocks \((b+jM,b+(j+1)M]\) with closures inside \([x-h,x]\) leave at most \(2M+O(1)\) integers outside. Every bounded-gap pair with both primes in complete blocks is in **one** block: any pair crossing a block boundary has gap at least \(H+1>d\), because the next \(H\) consecutive integers after that boundary are composite. The total number of bounded-gap pairs with an endpoint in either leftover part is at most \(4M+O(1)\), as each prime belongs to at most two consecutive-prime pairs. Since \(h\ge x^{0.525}\) and \(M=x^{o(1)}\), this loss is \(o(h/(\log x)^K)\), uniformly.

A good complete block now means one with at least one of the retained bounded-gap pairs; it has at most \(M+1\) such pairs. Hence there are at least
\[
 G'\gg \frac{h}{M(\log x)^K}
\]
good blocks, uniformly in \(h\). This tends to infinity faster than any power of \(w\). As before remove the blocks with internal flat steps, of which there are at most \(O(w)\): the strict monotone ratio proof in §2 and \(R_k(p)=O(w)\) apply unchanged. Also remove the first and last good block (in order before any extraction). Every remaining good block is bracketed by primes in earlier and later good blocks within the target interval, whether or not those bracketing blocks were discarded for flat internal steps. Consequently the adjacent prime gaps entering the first and leaving the last primes of each remaining block are both greater than \(H\), as in §4, and their endpoints are all in the target interval. They give strict descents. An internal strict ascent and no internal equality again give a strict minimum followed by a strict maximum in each such block. These extrema are distinct across disjoint blocks. We obtain
\[
 L_k^\pm(x,h)\ge G'-O(w)-2\gg \frac{h}{M(\log x)^K}.
\]
Taking logarithms and (10) proves the lower bound of (12), with constants uniform in the allowed \(h\). The upper bound is the number of integers in the interval, at most \(h+1\). This proves the result.

For the claimed arbitrary fixed multiplicative neighborhoods, choose \(c>0\) and a fixed fraction \(h/x\in(0,1/2]\) so that \([x-h,x]\) lies in the desired neighborhood, by scaling it relative to \(e^{w-1}\); its logarithmic length is \(w+O(1)\). For windows entirely to the left or right choose the constants accordingly. The actual maximizer obeys \(\log p_k^*=w-1+o(1)\) by [P], so any fixed interval on either side of that center separated from it by a positive relative fraction is eventually on the corresponding side of every maximizing prime.

## References and exact scope

[E] P. Erdős, *Some unconventional problems in number theory*, Astérisque **61** (1979), 73–82, printed p. 75. Original Problem 690 context. https://www.erdosproblems.com/690 .

[ET] P. Erdős and G. Tenenbaum, *Sur les densités de certaines suites d'entiers*, Proc. London Math. Soc. (3) **59** (1989), 417–438, DOI 10.1112/plms/s3-59.3.417. Actual author PDF https://combinatorica.hu/~p_erdos/1989-36.pdf . Theorem 1 and Corollary 5 are the classic full multiplicative saddle formula and corrected logarithmic mode scale, explicitly credited.

[C] S. Cambie, *Resolution of Erdős' problems about unimodularity*, J. Number Theory **280** (2026), 271–277, DOI 10.1016/j.jnt.2025.08.014. Preprint arXiv:2501.10333. Theorem 5 addresses 690; Theorem 3 quantifies many extrema for the **different** exact-one-divisor question 692, not the ordinal prime-factor density. We do not claim to introduce the idea of counting local extrema.

[WC] S. Wang and D. Crapis, *A Complete Answer to Erdős Problem 690*, arXiv:2605.08542v1, 8 May 2026, actual full HTML https://arxiv.org/html/2605.08542v1 . Theorem 1.1, Corollary 1.2, Lemma 3.1 and §§6.1–6.4 were directly checked. Their classification, exact first difference criterion, and construction of an earlier long gap plus later shorter gap are expressly prior. Their theorem does not give the count or location of high-density strict extrema in (3)–(4).

[P] Companion, *Prime-factor rank density: exact multiplicative mode localization and Gaussian peak profile*, Number-Theory/ErdosCambieWangCrapis-PrimeFactorRankDensity-ExactMaximizingPrimeScale-GaussianPeakProfile-20270101/paper.md, theorem (2),(4),(6) and §6, including Fourier adjacent-difference lemma (27). Immutable parent https://github.com/blakestone-x/math/blob/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Number-Theory/ErdosCambieWangCrapis-PrimeFactorRankDensity-ExactMaximizingPrimeScale-GaussianPeakProfile-20270101/paper.md (direct commits-by-path check). The Gaussian peak profile is the main imported new input here.

[FGKMT] K. Ford, B. Green, S. Konyagin, J. Maynard and T. Tao, *Long gaps between primes*, J. Amer. Math. Soc. **31** (2018), 65–105, arXiv:1412.5029v3, https://arxiv.org/pdf/1412.5029 . Primary actual p. 3, Definition 1, Lemma 1.1, Eq. (1.2) read directly. The covering bound for every sufficiently large sieve threshold (not merely an unlocalized large gap) is explicit.

[AL] R. Alweiss and S. Luo, *Bounded gaps between primes in short intervals*, arXiv:1707.05437v1, https://arxiv.org/pdf/1707.05437 . Primary actual Corollary 1.2, printed p. 4, directly read: every interval of length \(x^\delta\le h\le x\), fixed \(\delta\in[0.525,1]\), contains \(\gg h/(\log x)^K\) bounded consecutive-prime pairs for fixed \(K,d\). We use \(\delta=0.525\); this bounded-gap theorem and its short-interval uniformity are entirely prior.

[D] P. Dusart, *Estimates of Some Functions Over Primes without R.H.*, arXiv:1002.0442v1, https://arxiv.org/abs/1002.0442 . Theorem 5.2 provides the effective prime number theorem error used here; the usual classical exponential-error PNT also suffices.

Current exact searches for Erdős 690 and number of local maxima/oscillations returned the known [C,WC] classifications, the many-extrema result for distinct problem 692, and our companion's previously credited saddle sources, not an exact high-level multiplicity theorem. The fresh raw-screen and peer receipts are pending. No absolute priority guarantee, new nonunimodality classification, far-tail global extremum count, or prime-gap distribution theorem is claimed.

## Final audit receipt (1 January 2027)

The complete integrated manuscript (22,668 UTF-8 bytes before this receipt) was independently cold-reconstructed by the root and both peer reviewers, including the exact tilted Fourier ratio, strict Newton inequality and flat-step bound, the effective-PNT excess count, periodic FGKMT covering, strict bracketing at block boundaries, and the uniform Alweiss–Luo short-interval extension. The actual FGKMT Definition 1 / Eq. (1.2), Wang–Crapis Theorem 1.1 / Lemma 3.1, and Alweiss–Luo Corollary 1.2 were directly checked, and the immutable Gaussian parent at commit 694616f30fe7daa67ebfdb1335bc465a38ed5cc0 was confirmed by direct raw retrieval. All mathematical checks passed. Fresh raw WRS 14,045 and live AIRR 5,252 whole-record screening found no matching high-peak local-extremum count (one unrelated Cambie coloring result); the 17:56 own full tree (87,505 paths) returned only the credited Gaussian parent and unrelated separable-integer files. The prior-art claim is scoped to the new quantitative number and location of strict extrema, not nonunimodality itself. No mathematical content was changed in adding this receipt.
