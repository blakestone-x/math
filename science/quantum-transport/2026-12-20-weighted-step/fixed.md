---
title: "Sharp constants for a single weighted step at fixed pole count"
date: "20 December 2026"
geometry: margin=0.78in
fontsize: 11pt
---

## 1. Statement

Fix $k\ge1$ and $\nu>0$. Use real rational probabilities $0\le w\le1$ on the full line with at most $k$ distinct upper poles, counting upper multiplicities for the degree $d$. Equivalently use the exchange probability of a two-port rational inner matrix counting lower determinant poles, by the factorization in [weighted.md](weighted.md). Let $d_k$ be the minimum degree for
$$
   \int_{-1}^1 |x|^{\nu-1}|w(x)-\mathbf1_{x>0}|\,dx\le\varepsilon .
$$
Set $L=\log(1/\varepsilon)$, $\sigma=e^{-L/\nu}$,
$R=(1/(L\sigma))^{1/(2k)}$. Define
$$
 \mathcal E_\nu=\inf_F\int_{\mathbb R}|t|^{\nu-1}
                  |F(t)-\mathbf1_{t>0}|\,dt,\qquad
 b_\nu=\pi\mathcal E_\nu^{1/\nu}.
$$
Use continuous $0\le F\le1$ of distributional Fourier support in $[-1,1]$, with convention $e^{-2\pi i t\xi}$. The [Bessel argument](bessel.md) gives $\mathcal E_\nu=(2/\pi^{\nu+1})\int_0^\infty u^{\nu-1}K_{(\nu-1)/2}(u)/I_{(\nu-1)/2}(u)\,du$. For $\nu=2$, Sections 2–3 of [the one-location theorem](../2026-12-19-single-site/constant.md) give $\mathcal E_2=1/12$ using the classical Beurling function.

**Proposed theorem.** For every fixed $k,\nu$,
$$
 \boxed{\displaystyle
 d_k\sim k LR\left[
       \frac{b_\nu}{2\cdot16^{k-1}}
             \left(\frac{(k-1)!}{k^{k-1}}\right)^2
                         \right]^{1/(2k)}.}                       \tag{1}
$$
The bracketed factor to the power $1/(2k)$ tends to $1/(4e)$ as $k\to\infty$. The proof here keeps $k$ fixed. With a linear weight and a single location the constant multiplying $\sqrt L\,\varepsilon^{-1/4}$ is $(\pi^2/48)^{1/4}$. The degree asymptotic is attainable with peak proper delay at most $(2b_\nu+o(1))/\sigma$.

The ingredients are a local bandlimited limit at the step, an exponential bound between adjacent pole scales, and another such bound at the unobserved return to the opposite probability. Folding the interval by $x=2t/(1+t^2)$ turns the last change into a gap between reciprocal pole scales.

## 2. Rough localization of all poles

For the lower bound take sequences with $d\le C D$, $D=LR$. Let the upper poles be $\zeta_j=a_j+i\gamma_j$ in order of increasing height with multiplicities $m_j$. We claim all $k$ are used for small losses, and
$$
 \gamma_j\asymp R^{2j-1-2k},\qquad
                 |a_j|=O(\gamma_j),\qquad m_j\asymp D .          \tag{2}
$$
Constants may depend on $k,\nu,C$.

For $C_0\sigma\le r\le1/3$ use $B_j(z)=(z-\zeta_j)/(z-\bar\zeta_j)$. The analytic functions $w\prod B_j^{m_j}$ and $(1-w)\prod B_j^{m_j}$ are contractive above the line by boundedness of their real boundary values and regularity at infinity. Jensen on the two bands $r\le |x|\le2r$ in Poisson measure at $ir$ gives
$$
 \sum_j m_j H_j(r)\ge c\log(r/\sigma),\qquad
 H_j(r)=-\log|B_j(ir)|
   =\tfrac12\log\left(1+\frac{4r\gamma_j}{a_j^2+(r-\gamma_j)^2}\right).
                                                                    \tag{3}
$$
Indeed each analytic function has mean modulus on its own band $O(\varepsilon/r^\nu)$, both bands have fixed positive measure, and adding the two functions gives the pole product. Take $C_0$ sufficiently large. When $r,\gamma_j$ differ by at least a factor two, $H_j\le8\min(r/\gamma_j,\gamma_j/r)$.

As in the [scale counting argument](../2026-12-19-locations/locations.md), test the $k$ radii
$$
             r_0=C_0\sigma,\qquad
             r_j=K^j R^{2j-2k}\quad(1\le j<k).
$$
For large $L$ and fixed large $K$, (3) requires some pole height in $[r_0/(C_1D),C_1Dr_0]$ and one in each $[r_j/(C_1R),C_1Rr_j]$ for $j>0$, since $\log(r_j/\sigma)\gtrsim L$ for $j>0$. The constant $C_1$ is independent of $K\ge1$ for sufficiently large $L$. As $D\sigma=R^{1-2k}$, choosing $K$ large makes these intervals disjoint. This gives exactly $k$ poles and the upper bounds on heights in (2).

At $r=1/3$, (3) implies $\gamma_k\gtrsim 1/R$. Descend from $j=k-1$ to $1$. Once the lower bound on $\gamma_{j+1}$ holds, take $r=\delta R^{2j-2k}$ for a sufficiently small fixed $\delta>0$. Higher poles pay $O(\delta L)$ while the required floor is at least a fixed positive multiple of $L$ for large $L$. Poles through $j$ have heights $o(r)$ and pay at most $C_2 D\gamma_j/r$, proving the lower bound on $\gamma_j$.

For $j\ge2$ take $r=M R^{2j-2-2k}$ with fixed large $M$. Earlier poles pay $O(L/M)$ and later ones $o(L)$ by the height estimates. Thus $m_j H_j(r)\gtrsim L$. Since $r=o(\gamma_j)$, we have $H_j(r)\le C_3 r\gamma_j/|\zeta_j|^2$. This forces the stated bounds on $a_j,m_j$. For the first pole use $r=C_0\sigma$ with floor a positive constant and later charges $o(1)$. This completes (2).

## 3. The innermost scale

Set $\tau=m_1\gamma_1/(\pi|\zeta_1|^2)\asymp1/\sigma$. The rational probabilities $w(t/\tau)$ have no poles on fixed compact sets for large $L$. On such sets they obey
$$
             |w(t/\tau)|\le \exp(2\pi|\Im t|+o(1)).
$$
Indeed for $\Im t\ge0$ use the contractive pole-cleared function and expand the log attenuations about zero. Their sum is
$$
     \frac{2\Im t}{\tau}\sum_j m_j\gamma_j/|\zeta_j|^2+o(1),
$$
the remainder bounded by $O(D/(\tau\gamma_1)^2)=o(1)$ and the first pole dominating the sum. Reflect for $\Im t<0$. A subsequence converges locally uniformly to an entire function of exponential type at most $2\pi$, bounded between zero and one on the line. Its Fourier support is in $[-1,1]$ by the Paley–Wiener theorem for compactly supported distributions. Equivalently, test against inverse Fourier transforms of smooth functions supported strictly to either side and shift the integral vertically, using their rapid horizontal decay and faster vertical exponential decay in the chosen direction.

Scaling the error integral and exhausting bounded intervals gives $\liminf\varepsilon\tau^\nu\ge\mathcal E_\nu$. The constant is positive since all bandlimited competitors have uniformly bounded derivative, for example by convolving with a Schwartz function whose Fourier transform is one near $[-1,1]$. Finiteness follows from Section 6. We obtain
$$
        \frac{|\zeta_1|^2}{\gamma_1}
                \le(1+o(1))\frac{\sigma m_1}{b_\nu}.             \tag{4}
$$

## 4. A contour test between separated pole scales

Set $W(t)=w(2t/(1+t^2))$. This has the same step orientation on the whole real line. Its weighted error with density
$$
       \Omega(t)=\frac{2^\nu|t|^{\nu-1}|1-t^2|}{(1+t^2)^{\nu+1}}
$$
is at most $2\varepsilon$ by the two real preimages. The upper poles come in pairs $\eta_j,1/\bar\eta_j$, both of multiplicity $m_j$, where
$$
 \eta_j=\frac{\zeta_j}{1+\sqrt{1-\zeta_j^2}}
        =\tfrac12\zeta_j+O(|\zeta_j|^3).
$$
Use the square root near one. The apparent coordinate poles are removable since $w$ is bounded at infinity. Write $\mathcal B$ for the product of upper pole factors including multiplicities for $W$.

For $1\le j\le k$, split this list into the first $j$ small poles $\eta_l$, denoted $I$, and all remaining poles, denoted $O$. With $p$ denoting a pole of this list and $m(p)$ its multiplicity put
$$
   A=\sum_{p\in I} m(p)\Im p,\qquad
   B=\sum_{p\in O} \frac{m(p)\Im p}{|p|^2},\qquad
   r=\sqrt{A/B}.
$$
For $j=k$ we have $A=B$ and $r=1$. In all cases by (2),
$$
 \begin{aligned}
 r&\asymp R^{2j-2k},&\qquad \sqrt{AB}&\asymp L,\\
 \max_{p\in I}|p|/r&=O(1/R),&
           \max_{p\in O} r/|p|&=O(1/R).
 \end{aligned}                                                    \tag{5}
$$

We prove the sharp attenuation test
$$
                    L+\nu\log r\le4\sqrt{AB}+O(\log L).           \tag{6}
$$
Fix a small $\delta>0$ such that $D R^{-2} e^{2\delta L}=o(1)$ and choose an integer $n>\nu+1$ so large that $n\delta>2$. Use
$$
     G(t)=\frac1r\frac{(-it/r)^n}{(1-it/r)^{2n+6}}(1-t^2)^2 .
$$
It has no upper poles, is integrable at infinity and is positive along the positive imaginary axis. On the real line $|G|\le C r^{-\nu}\Omega$. Indeed for $y=|t|/r$ the ratio after extracting $r^{-\nu}$ is at most a constant times $y^{n+1-\nu}(1+y^2)^{\nu-n-1}$ since $r$ is bounded. The last polynomial in $G$ cancels the effect of the two Jacobian zeros.

Closing the contour above gives $\int_{\mathbb R} W\mathcal B G=0$ because $W\mathcal B$ is analytic contractive. Hence by the error estimate and rotation through the first quadrant,
$$
    C\varepsilon r^{-\nu}\ \ge\
       \left|\int_0^\infty\mathcal B(t)G(t)\,dt\right|
       =\left|\int_0^\infty\mathcal B(iry)G(iry)r\,dy\right|.      \tag{7}
$$
For $e^{-\delta L}\le y\le e^{\delta L}$ a uniform expansion gives, with a constant unit phase $\chi$ independent of $y$,
$$
    \mathcal B(iry)=
        \chi\exp\left(-2\sqrt{AB}(1/y+y)+o(1)\right).
$$
In fact an inner factor contributes $-2\Im p/(ry)$ to the logarithm and an outer one contributes $-2ry\,\Im p/|p|^2$ after removing its phase $p/\bar p$. The sum of absolute quadratic remainders is $O(D R^{-2}e^{2\delta L})=o(1)$ by (5). Thus after removing $\chi$ the real part is positive across this range, including the interval $|y-1|\le L^{-1/2}$ whose contribution is at least $c L^{-1/2}\exp(-4\sqrt{AB})$. On both remaining tails the integral is $O(e^{-n\delta L})$ using $|\mathcal B|\le1$ and
$$
             r G(iry)=\frac{y^n(1+r^2y^2)^2}{(1+y)^{2n+6}}.
$$
This last error can be added to the left of (7), which is at least a constant times $e^{-L}$. This proves (6) without assuming that the original pole centers vanish.

## 5. Combining the necessary inequalities

For $j<k$ the last small pole dominates $A$, and the first omitted small pole dominates $B$. For $j=k$ both sums are asymptotic to $m_k\gamma_k/2$. Since $L+\nu\log r=(j/k)L+O(\log L)$, (6) gives
$$
  4\sqrt{\frac{m_j\gamma_j m_{j+1}\gamma_{j+1}}{|\zeta_{j+1}|^2}}
       \ge(1-o(1))\frac jk L\quad(j<k),\qquad
                 2m_k\gamma_k\ge(1-o(1))L .                        \tag{8}
$$
Use $\gamma_j^2\le|\zeta_j|^2$ in (4) and (8), then multiply the resulting height bounds. This yields
$$
 \left(\prod_j m_j\right)^2\ge(1-o(1))\,
   \frac{b_\nu}{2\cdot16^{k-1}}
      \left(\frac{(k-1)!}{k^{k-1}}\right)^2 \frac{L^{2k-1}}{\sigma}.
$$
The arithmetic-geometric mean inequality proves the lower half of (1). It also shows that an attaining sequence must have $m_j\sim d/k$, $a_j=o(\gamma_j)$, and asymptotic equality in (4) and all of (8), since any fixed slack worsens the product.

## 6. Choosing the pole scales and the inner profile

Let $m_*$ denote the right side of (1) divided by $k$. Use imaginary poles with
$$
 \gamma_1=\sigma m_*/b_\nu,\qquad
 \gamma_{j+1}=\gamma_j\frac{16m_*^2}{(jL/k)^2}.
$$
Then $2m_*\gamma_k=L$ and the scales satisfy (2). Take a fixed small $\delta>0$ and a common multiplicity $m=(1+\delta)m_*+O(1)$ rounded upward to a multiple of $2\max(1,\lfloor(\nu+1)/2\rfloor)$. Extra multiplicities of $O(L)$ will suffice.

We describe a trigonometric polynomial giving the optimal leading cost near zero. The infimum defining $\mathcal E_\nu$ can be approached by bandlimited probabilities whose errors decay as $O((1+|t|)^{-s})$ for arbitrarily large fixed $s$. To see this first take a reference profile $F_0$, the normalized cumulative integral of a high even power of $\operatorname{sinc}(ct)=\sin(\pi c t)/(\pi c t)$ with $c$ small enough to give bandwidth at most $1/2$. It has the required tails and establishes finiteness. For any finite-cost $F$ and small $\alpha>0$, take
$$
       F_\alpha(t)=M(t) F((1-\alpha)t)+(1-M(t))F_0(t),\qquad
       M(t)=\operatorname{sinc}^{2p}(\alpha t/p)
$$
with $2p>s$. The bandwidth is at most one by convolution of compact Fourier supports. The first weighted error is at most $(1-\alpha)^{-\nu}$ times that of $F$, and the second tends to zero by dominated convergence. This proves the approximation assertion.

Fix such a profile $F$ with $s>\nu+2$ and error less than $(1+\delta)^{\nu/2}\mathcal E_\nu$. Put
$$
       V_m(t)=\sum_{l\in\mathbb Z}
                     [F(t-lm)-F(t-m/2-lm)] .
$$
The periodized summand is integrable, with Fourier support in $[-1,1]$. Thus the locally uniformly convergent sum has only frequencies $j/m$ with $|j|\le m$. For $|t|\le m/4$, $V_m(t)=F(t)+O(m^{-s})$ by the tail bound. Also $V_m(t)+V_m(t-m/2)=1$ by telescoping. Consequently an affine rescaling $(V_m+C m^{-s})/(1+2C m^{-s})$ lies in $[0,1]$ globally for a sufficiently large fixed $C$.

Use this rescaled polynomial at $t=m\theta_1/(2\pi)$, $\theta_i=2\arctan(x/\gamma_i)$, to obtain $w_{\rm in}$. This has denominator $(x^2+\gamma_1^2)^m$. On $|x|\le\gamma_1/2$ its integrated error is at most
$$
 (1+o(1))\left(\frac{\pi\gamma_1}{m}\right)^\nu
       \int_{\mathbb R}|t|^{\nu-1}|F(t)-\mathbf1_{t>0}|\,dt
   \le \big((1+\delta)^{-\nu/2}+o(1)\big)\varepsilon.               \tag{9}
$$
Indeed use $x=\gamma_1\tan(\pi t/m)$, dominated convergence with the tail bound, and $m^\nu m^{-s}=o(1)$ for the uniform perturbation.

## 7. The outer profile at the same degree

Set $h=2\arctan\gamma_k$, so $mh=(1+\delta+o(1))L$. On the last pole circle with angle $\theta_k$, convolve the indicator of $0<\theta_k<\pi$ with the probability kernel proportional to
$$
    T_n\!\left(\frac{\cos(t/2)}{\cos(h/2)}\right)^2
            \left|\frac1M\sum_{l=0}^{M-1}e^{ilt}\right|^2 ,
 \qquad M=\lceil 1/h\rceil,\qquad n=m-M .
$$
Here $T_n$ is the Chebyshev polynomial of the first kind. The square is a trigonometric polynomial of degree at most $n$ by parity, so this bounded convolution $w_{\rm out}$ uses denominator $(x^2+\gamma_k^2)^m$.

For circular distance $|t|\ge h$ the first factor is at most one, and the integral of the second over a period is $2\pi/M=O(h)$. For $|t|\le h/\sqrt L$ the second factor stays bounded below by a positive constant. Uniformly there
$$
   \operatorname{arcosh}(\cos(t/2)/\cos(h/2))
                    =h/2+O(h/L+h^3).
$$
Hence the normalizing integral is at least $c h e^{nh-O(1)}/\sqrt L$ using $nh=O(L)$ and $L h^2=o(1)$. The normalized kernel has mass $o(\varepsilon)$ outside distance $h$, since $nh=(1+\delta+o(1))L$. Throughout $\gamma_k/8\le|x|\le1$ the angular distance to both jumps is at least $h$ for large $L$. This proves uniform error $o(\varepsilon)$ in that region.

## 8. Filling every intermediate scale

For $k\ge2$ we need a middle probability as well. Use the compensated integral of [weighted.md](weighted.md), Section 2, with widths $\gamma_j$, multiplicities $m$, working length $a=C_0\sigma$ and upper integration end $W=\gamma_k$. Here $C_0$ will be a sufficiently large fixed constant independent of $L$. With $v_j=\log(\gamma_j/a)$ we check
$$
       \sum_j m f(v-v_j)\ge \nu v+14\log(2+v)+B,\qquad
             0\le v\le v_k,\qquad f(t)=\log\coth(|t|/2).        \tag{10}
$$
On $[0,v_1]$ the first site alone pays $2m e^{-v_1}e^v$ or more, since $f(t)\ge2e^{-|t|}$. Here $m e^{-v_1}=(1+\delta+o(1))C_0 b_\nu$, so one may take $C_0=C_\nu(1+B)$ with $C_\nu$ sufficiently large. The sum of $m e^{-v_j}$ is then comparable to $1+B$ with constants depending only on $\nu$ for small fixed $\delta$. This is exactly the reciprocal width condition needed to choose $B$ sufficiently large in that construction.

Between $v_j,v_{j+1}$ put $v_*=(v_j+v_{j+1})/2$. The adjacent sites pay at least
$$
     4m\sqrt{\gamma_j/\gamma_{j+1}}\cosh(v-v_*)
          \ge(1+\delta)\frac{jL}{k}\cosh(v-v_*).
$$
Since $\nu v_*=(j/k)L+O(\log L)$, this dominates the right side of (10) for large $L$. Indeed $\cosh s\ge1+s^2/2$ absorbs the linear term $\nu s$ up to $O(1/L)$ here. Thus (10) holds.

The rational integral and compensation estimates of [weighted.md](weighted.md) use only $W/a\to\infty$, the reciprocal width condition and (10), all just checked. We get a middle probability $w_{\rm mid}$ with denominator dividing
$$
               (x^2+\gamma_k^2)^{O(L)}
                       \prod_{j=1}^k(x^2+\gamma_j^2)^m.
$$
For $\gamma_1/4\le|x|\le\gamma_k/4$ its pointwise error is bounded by
$$
         C(a/|x|)^\nu(2+\log(|x|/a))^{-12}+O(\varepsilon^2).
$$
This contributes $o(\varepsilon)$ in the weighted integral since $a^\nu=O(\varepsilon)$ and $\gamma_1/a\to\infty$.

For the blend use masks at the first and last widths. For any fixed $0<c_1<c_2$ and width $\gamma$ there is a rational $0\le M\le1$ with denominator $(x^2+\gamma^2)^{O(L)}$ such that $1-M=O(\varepsilon^2)$ for $|x|\le c_1\gamma$ and $M=O(\varepsilon^2)$ for $|x|\ge c_2\gamma$. In angle $2\arctan(x/\gamma)$ convolve the symmetric interval with endpoints at angles strictly between those radii in absolute value with normalized $\cos^{2n}(t/2)$ for $n=\lceil C L\rceil$. Both angular buffers are fixed and positive, so the claim follows by exponential decay of the kernel outside either buffer, increasing $C$ as needed.

For $k\ge2$ take $M_1$ with $(c_1,c_2)=(1/4,1/2)$ at $\gamma_1$, and $M_k$ with $(1/8,1/4)$ at $\gamma_k$. Use
$$
      w=M_1w_{\rm in}+(1-M_1)
                    [M_k w_{\rm mid}+(1-M_k) w_{\rm out}].
$$
For $k=1$ take the same $M_1$ and simply use $M_1w_{\rm in}+(1-M_1)w_{\rm out}$. These convex combinations are probabilities globally. Each term contributes only its error in the range proved above plus $O(\varepsilon^2)$ in the integral. Thus (9) gives feasibility. The three probabilities share the same denominator up to $O(L)$ extra powers at the final location. Taking their linear combination uses the maximum powers of each factor, with only $O(L)$ additional order from the masks. This is essential even when $k=1$.

The total degree is at most $km+O(L)$ and the two-port factorization uses the same locations. Its peak proper delay is bounded by the determinant phase derivative, at most $2\sum_j(m+O(L))/\gamma_j=(2(1+\delta)b_\nu+o(1))/\sigma$. Let $\delta\downarrow0$ diagonally. This proves (1) and the delay assertion.

## 9. Unequal endpoint distances

Translate a finite observation interval so the jump is at zero and the interval is $[-a,b]$, $a,b>0$. Take any nonnegative integrable weight $\omega$ satisfying
$$
              \omega(x)\sim\lambda |x|^{\nu-1}\quad(x\to0),
                 \qquad \lambda>0,
$$
and bounded below by a positive constant on each compact subinterval avoiding the jump and the two endpoints. All weight comparisons can be interpreted almost everywhere. Then the answer (1) is multiplied by
$$
                    \left(\lambda^{1/\nu}\frac{2ab}{a+b}\right)^{1/(2k)} .
$$
In particular no rate of decay of the weight at the endpoints enters this coefficient.

Indeed set $c=2ab/(a+b)$, $h=(a-b)/(a+b)$ and use
$$
                  x=\frac{c y}{1+h y},\qquad -1\le y\le1 .
$$
This real fractional linear map preserves half-planes, sends endpoints to endpoints and keeps the step orientation on the observation interval. It preserves the pole budget and degree globally, with no extra pole at its own singularity because the composed probability is bounded at infinity. The transformed weight is asymptotic to $\lambda c^\nu |y|^{\nu-1}$ at zero. In the upper construction, (9) accounts for all the leading loss on a shrinking interval. The intermediate part remains in a shrinking interval and the outer error is uniformly $o(\varepsilon)$ against any fixed integrable weight. Hence using working loss $\varepsilon/(\lambda c^\nu)$ with the strict margin in (9) gives the upper coefficient. The transformed widths after returning to $x$ are asymptotic to $c$ times their old values since all the widths tend to zero. Thus the upper delay constant becomes $2b_\nu\lambda^{1/\nu}$.

For the lower bound first restrict to $[-a',b']$ with $0<a'<a$ and $0<b'<b$. Use the same substitution with these shorter endpoints. The new weight is bounded below by a positive multiple of $|y|^{\nu-1}$ everywhere on the shorter normalized interval, so (2), (3) and (7) still hold up to fixed multiplicative constants. The precise ratio at zero enters (4) by local convergence in the rescaled variable. Thus (1) holds from below with the asserted multiplier for $a',b'$. Let these endpoints approach $a,b$.

## 10. One formula uniform in the location budget

For the original problem of Section 1 let
$$
 \begin{aligned}
  F_{\nu,k}&=\left[
       \frac{b_\nu}{2\cdot16^{k-1}}
          \left(\frac{(k-1)!}{k^{k-1}}\right)^2\right]^{1/(2k)},\\
  D(L,k)&=4e F_{\nu,k} L^{-1/(2k)}
   \max\left\{\frac{L^2}{2\nu\pi^2},
         \frac{L^2}{6\nu} C\!\left(\frac{6\nu k}{L}\right)-k\right\}.
 \end{aligned}
$$
Here $C$ is the [twelve-transition density curve](../2026-12-19-polarization/transition.md). Then
$$
              \sup_{k\ge1}\left|\frac{d_k}{D(L,k)}-1\right|
                     \longrightarrow0 .
$$
For the weights and intervals of Section 9 multiply $D$ by the same factor as in that section.

Indeed otherwise take a sequence violating convergence, and pass to a subsequence with $k/L$ converging in $[0,\infty]$. In the positive finite or infinite cases $4e F_{\nu,k}L^{-1/(2k)}\to1$ by Stirling's formula. The result follows respectively from [weighted.md](weighted.md) or [regimes.md](regimes.md), since $C(\lambda)>6/\pi^2$ for positive finite $\lambda$ and tends to $6/\pi^2$ at infinity. In the zero case the [small-ratio equivalent](../2026-12-19-polarization/endpoints.md) gives
$$
 C(\lambda)\sim\lambda e^{3/\lambda}/(4e),\qquad
                   D(L,k)\sim k LR F_{\nu,k}.
$$
Extract again so that $k$ is fixed or tends to infinity. Apply (1) here or the single-jump formula of [allocation.md](allocation.md), respectively. The general weight has the same hypotheses near the sole jump for all diverging budgets and compact support when extended by zero. This proves the uniform equivalent without providing a convergence rate.

## 11. Numerical checks

Run [fixed_check.py](fixed_check.py) under Python 3 with NumPy, SciPy and mpmath. The [saved run](fixed_check.txt) reports the [Bessel constant](bessel.md), the coefficient of $kLR$ in (1) for $k=1,2,3$, and a check of the Bessel quadrature formula with test $\operatorname{sinc}^{16}(t/11)$ against direct integration. It also evaluates the complex asymptotic used in (7) for linearly weighted steps, using all interior gaps and the folded outer gap, shifting the pole centers by alternating fractions $\pm0.17$ of their widths. The comparison samples five values of $\log y$ between $-1$ and $1$. These are floating-point diagnostics. The analytic estimates give no numerical threshold on the loss.

This is an AI-assisted mathematical derivation for independent review.
