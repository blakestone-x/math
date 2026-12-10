# The odd signed first-depth obstruction: a Gaussian and a lattice limit

Fix \(\eta,\epsilon>0\). For all sufficiently large primes \(p\), uniformly over odd multipliers \(3\le a<p\) such that \(p\ge a^{17/13+\eta}\), a depth-one integer root \(m\ge2\) of the [full-row Franel transfer](all-full-row-prime-isolation-775.md) on a **signed** branch (\(e-m\) odd) necessarily satisfies
\[
                           p<(\log 2+\epsilon)am .                   \tag{1}
\]
In particular, for every \(\epsilon>0\) there are **no** such roots at sufficiently large \(p\) anywhere in
\[
                           p\ge ((\log2)/2+\epsilon)a^2.
\]
This is for *all* higher integral exponents, not just squares and cubes or special families of multipliers. It does not exclude unsigned depth-one roots, even multipliers at depth one, or primes below the stated asymptotic region. The large-prime threshold is not made numerical. No real-phase restriction is assumed.

## Both widths would vanish, and their rates must match in the child

Argue by contradiction with a sequence of roots, \(p\to\infty,\ p\ge a^{17/13+\eta},\ p\ge(\log2+\epsilon)am\). Bounded \(a\) is already excluded by [the eventual theorem](general-large-prime-rational-799.md); pass to a subsequence with \(a\to\infty\). By [808](linear-integer-ceiling.md), \(2\le m<a/2\). The [edge prime-product argument](quadratic-prime-region.md) applies to arbitrary cyclotomic interior phases: at signed parity each prime in \(((a-1)p,ap)\) divides the child numerator, so their product \(D\) divides the parent numerator at a transfer root. Here \(\log D\ge(1-o_\eta(1))p\) by [Guth–Maynard, Cor. 1.3](https://arxiv.org/html/2405.20552v2), as in the [depth-one square/cube proof](edge-derivatives.md): split at a fixed length exponent between \(17/30\) and \((17/13+\eta)/(1+17/13+\eta)\), less than 0.98. Thus \(D>2^{m(a-1)}\). The norm bound forces the parent and child to vanish separately, as algebraic numbers.

In one complex embedding normalize the central phase to 1. Write \(u_i\) for the resulting symmetric block phases, \(1\le i\le a=2b+1\); these belong to \(\mu_{p-1}\). The globally alternating reference has \(i\)-th local phase \(\sigma_i=(-1)^{b+i-1}\), for both odd widths 1 and \(p\). If it agrees everywhere, the ordinary positive \(m\)-fold circle convolution at \(\pi\) precludes a zero at either width. Otherwise let \(j\le b\) be the last index with \(u_j\ne\sigma_j\), and put
\[
 t=(a-2j)/a,\quad R=e^{-D(t)},\quad
 D(t)=\tfrac12((1+t)\log(1+t)+(1-t)\log(1-t)),\quad
 G=\cos(\pi/(2m)).
\]
For any odd width \(T\), set \(N_T=aT-1\), normalized row probabilities \(b_T(k)=2^{-N_T}\binom{N_T}k\), peak \(x_T\), and tip \(c_{T,i}=b_T(iT-1)\). Let \(J_T\) be the absolute ordinary global alternating \(m\)-th moment, the \(m\)-fold circle convolution at \(\pi\) of \(\cos(\theta/2)^{N_T}\), using normalized Haar measure.

For the child \(N=ap-1,\ c=c_{p,j}\), a zero implies
\[
                     c^m/p<J_p<5c^m                                \tag{2}
\]
along our sequence for all sufficiently large terms. Indeed the absolute leading correction coefficient, after reflection, is \(2|u_j-\sigma_j|\ge4\sin(\pi/(p-1))\ge8/(p-1)\). The local alternating sum of powers of increasing convex probabilities is between \(c^m/2\) and \(c^m\), by the [single-width outer-block proof](large-prime-first-depth.md) (convexity holds at \(p>a\), independent of the real-phase argument there). Each earlier tip-to-tip ratio is \(\le(j/(a-j))^p\le e^{-2p/a}\) by the \(p\) backward steps. The total earlier correction is at most \(4c^m/(e^{2mp/a}-1)=o(c^m/p)\), uniformly since \(p/a\ge p^\delta\) for some \(\delta>0\) depending only on \(\eta\). Each coefficient is at most 4, giving also the upper bound in (2). The mismatch phases need not be signs.

Use the [single-width tilt and angular cube bounds](first-depth-prime-height.md)
\[
  \frac{R^{N+1}}{a(N+1)}\le c\le R^{N+1},\qquad
  \frac{e^{-m}G^{mN}}{(\pi mN)^{m-1}}\le J_p\le G^{mN}.
\]
Their constants do not presuppose which of \(R,G\) is larger. Comparing with (2), when \(G>R\) one gets \(N\log(G/R)<1+\log(\pi mN)+(\log5)/m\); when \(R>G\), \(N\log(R/G)<\log(a(N+1)/R)+(\log p)/m\). Since \(a,m<p,\ R\ge1/2\), uniformly
\[
 |\log(R/G)|=O(\log p/(ap)),\qquad
 am|\log(R/G)|=o(1),\qquad m^2|\log(R/G)|=o(1).                   \tag{3}
\]
The last two follow from \(m<a\le p^{1/(17/13+\eta)}\).

The quantity \(mt\) stays bounded away from 0 on any such sequence. If \(m\) stays bounded, pass to fixed \(m\): (3) forces \(D(t)\to-\log G>0\). If \(m\to\infty\), \(m^2(-\log G)\to\pi^2/8\), hence \(t\to0\) and \(D(t)=t^2/2+O(t^4)\) gives \(mt\to\pi/2\). On the parent of width one the single-entry outer blocks have successive tip ratios \(c_{1,i-1}/c_{1,i}=(i-1)/(a-i+1)\le(1-t)/(1+t)\le e^{-2t}\) for \(i\le j\). A zero therefore requires
\[
                  \frac{J_1}{c_{1,j}^m}\le\frac{4}{1-e^{-2mt}}.    \tag{4}
\]
The right side stays bounded. We now show (4) is impossible by taking a convergent subsequence of \(m/a\in[0,1/2]\).

## Limit one: \(m/a\to0\)

Write \(n=a-1,\ x=x_1,\ c_1=c_{1,j}\) and \(\theta_0=\pi/m\). On \(|y|\le1/4\), Taylor's theorem for \(\phi(\theta)=\log\cos(\theta/2)\) gives, with an absolute \(C\),
\[
 \phi(\theta_0+y)\ge\log G+\phi'(\theta_0)y-y^2/(8G^2)
                     -C(\theta_0 |y|^3+|y|^4).
\]
Indeed \(\phi''(\theta_0)=-1/(4G^2)\), and \(|\phi'''(\theta)|\le C'|\theta|\) on \([-2,2]\); \(\theta_0+1/4<2\). Use the lift of the convolution with \(\theta_i=\theta_0+y_i,\ \sum y_i=0\). The linear terms cancel. Integrate in the first \(m-1\) coordinates; the final coordinate is minus their sum after translation. The Gaussian quadratic weight of variance \(v=4G^2/n\) on the hyperplane has integral \((2\pi v)^{m/2}/\sqrt{2\pi mv}\) in these coordinates (independent Gaussian sum density at zero). Its normalized law is the independent Gaussian vector conditioned on sum zero, with every marginal variance \(v(1-1/m)\le4/n\).

The complement of \(\max|y_i|\le1/4\) has conditional probability \(O(me^{-c n})=o(1)\). The expected extra cost
\[
  \mathbb E\!\left[Cn\sum_i(\theta_0 |y_i|^3+|y_i|^4)\right]
             =O(m\theta_0/\sqrt n+m/n)=o(1).
\]
As \(e^{-z}\ge1-z\) for \(z\ge0\), the restricted and penalized Gaussian weight retains at least \(1-o(1)\) of the full integral. This averaged remainder avoids a spurious \(m\log a/a\) error from bounding curvature uniformly over the largest coordinate. Restoring \((2\pi)^{1-m}\) gives
\[
 J_1\ge(1-o(1))G^{mn}
  \left(\sqrt{2/(\pi n)}\right)^m\sqrt{\pi n/(2m)}\,G^{m-1}.
\]
The [Wallis and tip bounds](resonance-third-depth.md) give \(x\le\sqrt{2/(\pi n)}\) (also immediate from the even cosine integral and \(\cos s\le e^{-s^2/2}\)) and \(c_1/x\le R^a\) also at \(T=1\), by the exact binomial ratio sum. Hence
\[
 J_1/c_1^m\ge(1-o(1))\sqrt{\pi n/(2m)}\,G^{-1}
                         \exp[-am\log(R/G)]\longrightarrow\infty
\]
by (3). This contradicts (4).

## Limit two: \(m/a\to v>0\)

Now \(m\to\infty,\ mt\to\pi/2\). Consequently the positive odd integers \(k=a-2j=(mt)/(m/a)\) converge and are eventually a fixed odd integer, and \(v=\pi/(2k)\). At each fixed offset \(r\) from the center of the parent,
\[
 \left(\frac{b_1(b+r)}x\right)^m\longrightarrow e^{-2v r^2}.
\]
Indeed the negative log ratio before raising to \(m\) is \(2\sum_{h=1}^{|r|}\operatorname{atanh}((2h-1)/a)=2r^2/a+O_r(a^{-3})\). For all admissible offsets this is at least \(2r^2/a\); extend by zero off the row for a summable uniform majorant \(e^{-v r^2}\). Dominated convergence (including the centered alternating signs) gives \(J_1/x^m\to\sum_{r\in\mathbb Z}(-1)^r e^{-2v r^2}>0\). The last positivity and the needed quantitative bound follow from Gaussian Poisson summation:
\[
 \sum_{r\in\mathbb Z}(-1)^r e^{-2v r^2}
   =\sqrt{\pi/(2v)}\sum_{s\in\mathbb Z}e^{-\pi^2(s+1/2)^2/(2v)}
   \ge 2\sqrt k\, e^{-\pi k/4}.
\]
The tip is at offset \(-(k+1)/2\), hence \(c_1^m/x^m\to e^{-\pi(k+1)^2/(4k)}\). The lower limit of \(J_1/c_1^m\) is at least
\[
                       2\sqrt{k}\,e^{\pi/2+\pi/(4k)}>8 .
\]
But the upper bound (4) tends to \(4/(1-e^{-\pi})<5\). This is the second contradiction and proves (1). For the quadratic corollary use \(m<a/2\), take an arbitrarily smaller tolerance in (1), and observe that \(p\gg a^2\) implies the first hypothesis with, for instance, \(\eta=1/10\) for all sufficiently large \(p\).

[Exact finite checks of the two core parent estimates](verify-first-depth-signed-gaussian.cjs) / [replay](first-depth-signed-gaussian.out). These checks do not replace the asymptotic proof.