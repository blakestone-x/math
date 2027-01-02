# The sharp scale of the maximizing interval in Erdős Problem 692

Blake Stone — January 2, 2027

## Abstract

In 1979 Erdős asked where the natural density of integers having exactly one divisor in \((n,m)\) is maximized as \(m\) varies. Cambie disproved his separate unimodality suggestion in 2025. We give a direct consequence of Ford's 2008 divisor-density estimates answering the *scale* of the remaining maximizing-interval question: every maximizing \(m\) lies between two fixed multiples of \(n\), bounded strictly away from \(n\), and the maximum density has order \((\log n)^{-\delta}(\log\log n)^{-3/2}\), where \(\delta=1-(1+\log\log2)/\log2\). In fact the density normalized by this sharp scale tends uniformly to zero along both escaping regimes \(m/n\to1\) and \(m/n\to\infty\). The result also applies to every sequence of approximate maximizers of a fixed positive relative accuracy. It does not determine an exact maximizing ratio, a limiting profile, or the full finite-\(n\) argmax. The underlying estimates are entirely Ford's; the short extremal deduction and its uniform endpoint control are supplied here.

## 1. The exact problem

For positive integers \(n\) and \(m\ge n+2\), write
\[
 d_1(n,m)=\operatorname{dens}\{a\in\mathbb N:\#\{d\mid a:n<d<m\}=1\}.
\]
This density exists because the condition is periodic with period \(\operatorname{lcm}(n+1,\ldots,m-1)\). Let
\[
 D(n)=\sup_{m\ge n+2}d_1(n,m),\qquad
 L=\log n,\quad l=\log L,\quad
 \delta=1-\frac{1+\log\log 2}{\log2}\in(0,1/2),\quad
 M(n)=L^{-\delta}l^{-3/2}.
\]

**Theorem.** For all sufficiently large \(n\), the supremum is attained, \(D(n)\asymp M(n)\), and there exist absolute constants \(c>0,C>1\) such that
\[
                 (1+c)n\le m\le Cn
\]
for every exact maximizing \(m\). More precisely, if \(n_j\to\infty\) and \(m_j\ge n_j+2\) with either \(m_j/n_j\to1\) or \(m_j/n_j\to\infty\), then
\[
                 d_1(n_j,m_j)/M(n_j)\to0.                       \tag{1}
\]
For each fixed \(\kappa>0\), the same compact multiplicative localization holds for all \(m\) with \(d_1(n,m)\ge\kappa D(n)\), with constants allowed to depend on \(\kappa\). Conversely, for every fixed \(1<a<b<\infty\),
\[
                d_1(n,m)\asymp_{a,b} M(n)
          \quad\text{uniformly for }an\le m\le bn.              \tag{2}
\]
This establishes the optimal order and the bounded-ratio phase for the original maximizing question. It does not say that all fixed ratios give the same leading constant, or that there is a unique maximizing ratio.

## 2. Imported Ford bounds with exact endpoint convention

Use Ford [F], *The distribution of integers with a divisor in a given interval*, Annals of Mathematics 168 (2008), 367–433; actual primary arXiv:math/0401223, §1 equations (1.2),(1.3), Theorem 1(v) and Theorem 4. Let \(H(X,y,z)\) count positive integers at most \(X\) with a divisor in \((y,z]\), and \(H_1\) those having exactly one. For fixed integers \(y=n,z=m-1\) and \(X\to\infty\), their normalized counts converge to the corresponding periodic densities \(\epsilon(y,z)\), \(\epsilon_1(y,z)\) and \(d_1(n,m)=\epsilon_1(n,m-1)\). This limiting passage is made for each fixed \(n,m\), with constants uniform in both parameters; no uniform finite-\(X\) limiting assertion is needed.

Put
\[
 \eta=\log(z/y),\quad u=\eta/\log y,\quad b_0=\log4-1,\quad
 z_0(y)=y\exp((\log y)^{-b_0}).
\]
Theorem 1(v) gives, for large \(y\) and \(z\ge y+1\), the following exact order:
\[
 \epsilon(y,z)\asymp
 \begin{cases}
  \eta,&y+1\le z\le z_0(y),\\
  \dfrac{\beta}{\max(1,-\xi)(\log y)^{G(\beta)}},
                       &z_0(y)\le z\le2y,\\
  u^\delta(\log(2/u))^{-3/2},&2y\le z\le y^2,\\
  1,&z\ge y^2,
 \end{cases}                                                   \tag{3}
\]
where in the second branch
\[
 \beta=-\log\eta/\log\log y,\quad
 \xi=(\beta-b_0)\sqrt{\log\log y},\quad
 G(\beta)=1+\frac{1+\beta}{\log2}
                 \log\left(\frac{1+\beta}{e\log2}\right).
\]
We use this branch only for \(0\le\beta\le b_0\), which follows from the specified endpoints. Notice the numerator \(\beta\) in the source's second branch, important in obtaining the \((\log\log y)^{-3/2}\) factor at bounded ratios below two.

Theorem 4 with fixed \(c=1/2\) yields
\[
 \frac{\epsilon_1(y,z)}{\epsilon(y,z)}
       \asymp \frac{\log\log(z/y+10)}{\log(z/y+10)}.             \tag{4}
\]
Indeed for any fixed \(y,z\) we can choose \(X\) arbitrarily large so that all of \(z\le X^{5/8}\) and \(yz\le X^{1-c}\), as well as \(y\le\sqrt X\) in (3), hold. Both constants then depend at most on the fixed \(c\), not on \(z\) or \(y\ge y_0(c)\). This is why the apparently finite-\(X\) hypotheses do not restrict the application to periodic densities, even for \(z\) arbitrarily large. In particular the upper estimate \(\epsilon_1\ll\epsilon\log\log(z/y+10)/\log(z/y+10)\) remains available beyond the \(y^2\) boundary. The ratio in (4) is bounded above and below by positive constants on every fixed bounded interval of \(z/y\ge1\).

## 3. Narrow windows cannot maximize

Hereafter set \(y=n\) and use \(L,l,M(n)\) from §1. If \(1\le z-y\) and \(z\le z_0(y)\), then by (3),
\[
 \epsilon_1(y,z)/M(n)\ll L^{\delta-b_0}l^{3/2}\to0,
\]
since \(0<\delta<b_0\). The case of an empty interval, should one allow smaller \(m\), gives zero. For the intermediate branch \(z_0(y)\le z\le2y\), put \(t=-\log\eta=\beta l\). The smooth function \(G\) satisfies
\[
 G(0)=\delta,\qquad
 G'(\beta)=\frac{\log((1+\beta)/\log2)}{\log2}\ge c_0>0
       \quad(0\le\beta\le b_0),
\]
where \(c_0=\log(1/\log2)/\log2\). Thus \(G(\beta)\ge\delta+c_0\beta\).

If \(\beta\le b_0/2\), then \(\max(1,-\xi)\ge b_0\sqrt l/2\), so (3) and \(\epsilon_1\le\epsilon\) give
\[
              \epsilon_1(y,z)/M(n)\ll t e^{-c_0t}.             \tag{5}
\]
In this branch \(t\ge-\log\log2>0\), so the bound is uniform. If \(b_0/2<\beta\le b_0\), use \(\max(1,-\xi)\ge1\) to get instead
\[
           \epsilon_1(y,z)/M(n)
               \ll l^{3/2}L^{-c_0 b_0/2}\to0.                 \tag{6}
\]
These bounds prove uniform \(O(M(n))\) for all \(z\le2y\), and give a vanishing normalized density along every sequence \(z/y\to1\): in (5) it means \(t\to\infty\), and in the other branches the displayed bounds already vanish.

For a ratio bounded above by two and bounded below by \(1+\varepsilon>1\), \(t\) lies in a compact positive interval (with lower endpoint \(-\log\log2\)); hence \(\beta=t/l\to0\), \(\max(1,-\xi)\asymp\sqrt l\), and the mean-value theorem gives \(0\le(G(\beta)-\delta)l\le C t\), uniformly. Both upper and lower estimates in (3),(4) then imply \(\epsilon_1\asymp_\varepsilon M(n)\). This establishes the lower-ratio part of (2), not just a one-sided bound.

## 4. Wide windows cannot maximize

For \(z\ge2y\), \(\eta\ge\log2\). Uniformly on that half-line, the expression in (4) is bounded by
\[
          C\,\frac{\log(2+\eta)}{1+\eta};
\]
this follows by comparing \(\log(e^\eta+10)\) with \(1+\eta\). First suppose \(\log2\le\eta\le\sqrt L\). For large \(n\) this implies \(z\le y^2\), and (3),(4) give
\[
 \frac{\epsilon_1(y,z)}{M(n)}
 \ll
 \eta^\delta\left(\frac{l}{\log(2L/\eta)}\right)^{3/2}
          \frac{\log(2+\eta)}{1+\eta}
 \ll \frac{\eta^\delta\log(2+\eta)}{1+\eta}.                    \tag{7}
\]
The second inequality uses \(\log(2L/\eta)\ge l/2\). Its right side is bounded for \(\eta\ge\log2\) and tends to zero as \(\eta\to\infty\), because \(\delta<1\).

For \(\eta>\sqrt L\), simply use \(\epsilon(y,z)\le1\) and (4). Since \(\log(2+\eta)/(1+\eta)\) is decreasing for \(\eta\ge1\),
\[
        \epsilon_1(y,z)/M(n)
               \ll L^{\delta-1/2}l^{5/2}\to0.                \tag{8}
\]
Here \(\delta<1/2\) is immediate from its explicit definition (for example \(0.69<\log2<0.70\) gives the inequality directly), and (8) covers \(\eta\) beyond \(L\) as well.

For any fixed compact interval of ratios \(2\le z/y\le b<\infty\), (3) with \(\eta\) bounded above and below gives \(\epsilon\asymp_b M(n)\), and (4) gives the same for \(\epsilon_1\). Together with §3 this proves (2) on converting \(z=m-1\); ratios on a compact interval away from one remain there after the endpoint change. Likewise \(m/n\to1\) or infinity is equivalent to the corresponding statement for \(z/y\), since \(|m/n-z/y|=1/n\).

## 5. Exact extremal consequences

Equations (5)–(8) and the first narrow branch show \(D(n)\ll M(n)\) uniformly over every integer \(m\ge n+2\). Taking \(m=2n+1\), so \(z=2n\), gives the matching positive lower bound \(D(n)\gg M(n)\) by (3),(4). For each sufficiently large fixed \(n\), (4) and \(\epsilon\le1\) also imply \(d_1(n,m)\to0\) as \(m\to\infty\). The positive supremum is therefore attained in a finite set (discard the tail below half the value at \(m=2n+1\)).

If compact multiplicative localization failed for some fixed positive relative accuracy \(\kappa\), there would be a sequence \(n_j\to\infty\) of such approximate maximizers with ratios tending to 1 or unbounded (extract a subsequence tending to infinity in the latter case). But the normalized density would stay bounded below by a positive constant depending on \(\kappa\), contrary to (1), which was proved in §§3–4. This proves the theorem. The argument is genuinely uniform over all integer upper endpoints, including endpoints much larger than any polynomial in \(n\).

The proof does not yield an exact value of \(\lim m/n\), even if such a limit exists: Ford's input consists of order-of-magnitude estimates, not asymptotic constants as a function of fixed \(\eta\). Neither uniqueness nor a limiting maximizer can be inferred from them. A sharpening would require an actual normalized density shape or additional structural monotonicity in a bounded ratio range.

## 6. Historical scope

[E] P. Erdős, *Some unconventional problems in number theory*, Astérisque 61 (1979), 73–82, actual printed p.78 lines corresponding to the density discussion: https://www.numdam.org/item/AST_1979__61__73_0.pdf#page=7 . Erdős separately asks about unimodality, the location of the maximum, and the transition of the exactly-one to at-least-one ratio. The precise open interval \((n,m)\) is his. Our paper treats only the maximizer scale and its uniform endpoints; the uniform single-divisor upper bound and density-order tools precede this note.

[F] K. Ford, *The distribution of integers with a divisor in a given interval*, Ann. Math. 168 (2008), 367–433, DOI10.4007/annals.2008.168.367, actual primary https://arxiv.org/pdf/math/0401223 . Equations (1.2),(1.3), Theorem 1(v), Theorem 4, printed pp.369,371,375, were directly read and are used verbatim in mathematical content. All deep divisor-density estimates are those of Ford. This note does not claim to re-prove or sharpen those estimates, and in particular does not claim a first transition law.

[C] S. Cambie, *Resolution of Erdős' problems about unimodularity*, arXiv:2501.10333v1, J. Number Theory 280 (2026), 271–277, DOI10.1016/j.jnt.2025.08.014. The disproof of unimodality and many local maxima are prior and distinct from the global maximum. The finite algorithmic existence observation in the current formal catalog does not determine a scale of the maximizing endpoint. No claim is made for an exact finite argmax.

G. Tenenbaum, *Some of Erdős’ unconventional problems in number theory, thirty-four years later*, author version arXiv:1908.00488, printed pp.17–18, [actual PDF](https://arxiv.org/pdf/1908.00488). That survey reprises the maximum-location question and credits Ford’s estimates for the exactly-one/at-least-one ratio; its discussion expressly treats that ratio and the then-open unimodality issue, not the bounded-ratio localization of every global maximizer. The underlying analytic estimates remain fully credited to Ford.

Modern catalog https://www.erdosproblems.com/692 and the exact primary historical question distinguish both subproblems. The present result is a short sharp-scale consequence of Ford, not a claimed first resolution of the entire Erdős problem. Current exact searches for a bounded-ratio argmax consequence found no matching statement; live WRS14,045 and AIRR5,303 returned no exact #692/one-divisor maximizing match. Current own canonical tree 434035abaabe2cc76296c68d09f09d356f347363 checked recursively under #692, SingleDivisor, OneDivisor, and Argmax aliases; only unrelated entries appeared. Independent discovery and combinatorics cold reviews reconstructed all the uniform narrow and wide estimates and the endpoint passage, with no gap. Director cold review pending.

Final independent director receipt (02:04 UTC): root cold HARD exact 12,556-byte version, all escaping interval regimes, periodic density transfer and Ford uniform estimates independently reconstructed. Final scope frozen: direct consequence of Ford, not an exact maximizer or first interval-density theorem.