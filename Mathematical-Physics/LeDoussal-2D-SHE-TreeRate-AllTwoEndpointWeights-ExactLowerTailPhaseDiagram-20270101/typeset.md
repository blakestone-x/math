# The complete two-endpoint lower-tail phase diagram for the two-dimensional deterministic SHE tree action

Blake Stone — January 1, 2027

## Abstract

We determine the exact leading deep lower-tail cost of the two-dimensional deterministic heat-control action, when both its initial and final weights are independently chosen to be flat, stretched exponential, or bounded and compactly supported (excluding the pair of two flat weights). The result is a full spatial-tail phase diagram for two endpoints. If the largest stretched-exponential power is below two, the stronger endpoint tail determines the power and the two coefficients add when tied. At the Gaussian boundary there is an explicit two-Robin-endpoint coefficient. When at least one endpoint is super-Gaussian or compactly supported, both hard endpoints contribute additively to the logarithmic width of an optimal entropy trial, giving the sharp coefficient
\[
 \frac{4\pi}{3(\kappa_{\mathrm i}+\kappa_{\mathrm f})^2}
 \quad\text{in the scale }h^3/(\log h)^2,\qquad
 \kappa_j=(1-2/p_j)_+
\]
with \(\kappa_j=1\) for compact support and zero for a flat weight. In particular two arbitrary bounded nontrivial compactly supported weights have coefficient \(\pi/3\), a factor four below the flat-to-compact coefficient \(4\pi/3\).

The proof uses a weighted Brownian-bridge entropy comparison allowing simultaneous endpoint shifts, and a matching decomposition of admissible controls into two spatial-endpoint layers separated by a free heat interval. The slow-tail and Gaussian regimes have their own matching explicit potentials. This extends the prior one-ended deterministic phase diagram; it makes no stochastic weak-noise probability or large-deviation claim.

## 1. Definition and exact theorem

For \(T>0\), let \(Z_\rho[f_{\mathrm i}]\) denote the deterministic solution of
\[
 \partial_tZ_\rho=\tfrac12\Delta Z_\rho+\rho Z_\rho,\qquad
 Z_\rho(0,x)=f_{\mathrm i}(x),\quad x\in\mathbb R^2,
 \tag{1}
\]
with real \(L^2([0,T]\times\mathbb R^2)\) control, interpreted as in Le Doussal [1, Appendix B]. Write
\[
 F_\rho=\int f_{\mathrm f}(x) Z_\rho[f_{\mathrm i}](T,x)\,dx,\qquad
 Z_0=F_0>0,\quad
 \Phi(h)=\inf\left\{\tfrac12\|\rho\|_2^2:F_\rho=Z_0e^{-h}\right\}.
 \tag{2}
\]
The fixed deterministic normalization \(Z_0\) simply shifts the source height \(H=\log F_\rho\) by \(H_c=\log Z_0\); it does not change any asserted leading asymptotic.

Each of \(f_{\mathrm i},f_{\mathrm f}\) is independently of one of the following types:
* a positive flat constant, written \(p=0\);
* an exact stretched-exponential weight \(C\exp(-a|x|^p)\), \(C,a,p>0\);
* a bounded nonnegative measurable compactly supported weight of positive integral, written \(p=\infty\).

At least one is non-flat. All weights are bounded; every non-flat weight is integrable and square-integrable. The free heat value \(Z_0\) is positive and finite by heat kernel positivity and integrability of at least one weight.

Use \(p_*=\max(p_{\mathrm i},p_{\mathrm f})\). For a stretched-exponential endpoint let its coefficient be \(a_j\).

**Theorem 1.** For every fixed pair in this class,
\[
 \Phi(h)\sim
 \begin{cases}
 \displaystyle\frac{\pi p_*^2}{2T(p_*+1)(p_*+2)}
 a_*^{-2/p_*}h^{\,2+2/p_*},
                         &0<p_*<2,\\[1.3ex]
 \displaystyle\frac{\pi}{3\mathcal L^2}\,h^3,
                         &p_*=2,\\[1.3ex]
 \displaystyle\frac{4\pi}{3(\kappa_{\mathrm i}+\kappa_{\mathrm f})^2}
             \frac{h^3}{(\log h)^2},
                         &2<p_*\le\infty ,
 \end{cases}
 \qquad h\to\infty ,
 \tag{3}
\]
with the following conventions.
* In the first line \(a_*=\sum_{j:p_j=p_*}a_j\).
* In the second line \(a_j^{(2)}=a_j\) for Gaussian endpoints \(p_j=2\) and zero otherwise,
\[
 \mathcal L=\operatorname{arcosh}
      \sqrt{(1+2a_{\mathrm i}^{(2)}T)(1+2a_{\mathrm f}^{(2)}T)}>0 .
 \tag{4}
\]
* In the last line \(\kappa_j=1-2/p_j\) for finite \(p_j>2\), \(\kappa_j=1\) for compact support, and \(\kappa_j=0\) for flat, slow or Gaussian weights.

In particular two compactly supported weights, with arbitrary measurable supports and no overlap assumption, satisfy
\[
 \Phi(h)\sim\frac{\pi}{3}\frac{h^3}{(\log h)^2}.
 \tag{5}
\]
An equal pair with super-Gaussian exponent \(p>2\) has one fourth of the leading flat-to-that-endpoint cost. A hard endpoint paired with a flat, slow or Gaussian endpoint has the same leading logarithmic-branch constant as that hard endpoint paired with a flat one.

The flat-to-stretched and flat-to-compact cases were previously established in [2a,b] and are used as antecedents. The source [1, equation (2.104)] concerns a flat initial condition and a compact final test. The exact Appell invariant for two Gaussian weights is already in [1, equations (2.38)–(2.40)]. The new theorem addresses two independently non-flat endpoints and their mixed tail classes, including the exact coefficient in (5). The Gaussian–Gaussian formula is consistent with the source's symmetry and the previous one-ended Gaussian result; we derive it again as part of the unified two-Robin calculation that also covers a Gaussian paired with a slower endpoint. No first-priority claim for the one-ended or Gaussian-symmetry cases is made.

All parameters \(a_j,p_j,T,C_j\) and the compact weights are fixed as \(h\to\infty\). In particular no simultaneous \(p\to2\), compact-support limit, shrinking-test limit, or stochastic LDP is asserted.

## 2. Brownian reference, entropy bound, and endpoint mixtures

Write \(p_t\) for the two-dimensional heat kernel with generator \(\frac12\Delta\). The reference path law \(P\) is the probability law which has joint endpoint density
\[
 \frac{1}{Z_0}f_{\mathrm f}(u)\,p_T(v-u)\,f_{\mathrm i}(v)\,du\,dv
 \tag{6}
\]
and, conditionally on \(X_0=u,X_T=v\), is a standard Brownian bridge from \(u\) to \(v\) of length \(T\). The reversal of initial and final weights is intentional. For bounded control the reverse Feynman–Kac formula gives exactly
\[
 F_\rho/Z_0=E_P\exp\left(\int_0^T\rho(T-s,X_s)\,ds\right).
 \tag{7}
\]
These formulas remain valid in the source's \(L^2\) approximation sense. Indeed the \(P\)-marginal at time \(s\) has density
\[
 Z_0^{-1}(p_s*f_{\mathrm f})(x)(p_{T-s}*f_{\mathrm i})(x).
\]
It is uniformly bounded in \(L^2\), since one endpoint function is in \(L^2\), the other bounded, and the heat semigroup is contractive on both spaces. Hence the expected path integral of the absolute value of any reversed \(L^2\) control is finite by spacetime Cauchy–Schwarz. The source's Appendix B gives the integrable upper envelope for clipped signed controls and identifies the limit of the tested heat values. Thus no path integral ambiguity or infinite tested value enters the argument.

If \(Q\ll P\) has finite relative entropy \(K(Q|P)\) and time marginals \(m_s\) with \(B_Q=\int_0^T\|m_s\|_2^2ds<\infty\), Jensen's entropy inequality applied to (7) gives for an exact depth \(h\)
\[
 -\langle\rho(T-\cdot),m\rangle
       \ge h-K(Q|P).
\]
Cauchy–Schwarz therefore implies, when \(K(Q|P)<h\),
\[
 \frac12\|\rho\|_2^2\ge
       \frac{(h-K(Q|P))^2}{2B_Q}.
 \tag{8}
\]
For unbounded controls one may first apply this argument to the bounded clips and then pass to the limit by the preceding Feynman–Kac approximation and the \(L^2\) pairing. In particular (8) is valid for the full source action, not merely for smooth trials.

We record a common entropy construction. For each endpoint choose a fixed bounded measurable set of finite positive area and let \(A\) (reverse-time initial endpoint) and \(B\) (reverse-time terminal endpoint) be independent uniform points on the respective sets. For a compact endpoint choose that set inside a positive superlevel set of its weight, which exists by its positive integral. For a flat or stretched-exponential endpoint take any fixed bounded set of positive area. The notation \(A,B\) in this section denotes random points, not the interpolation constants of other papers.

Let \(Y\) be an independent random label and \(r:[0,T]\to\mathbb R\) an absolutely continuous scalar radius. Define the trial path
\[
 X_s=(1-s/T)A+(s/T)B+W_s^{\rm br}+r(s)Y ,
 \tag{9}
\]
where \(W^{\rm br}\) is an independent centered standard Brownian bridge of length \(T\). Write \(r_0=r(0),r_T=r(T)\). At a compact endpoint we will always have \(r_j=0\), so its shifted point remains inside its chosen positive set. Condition on a fixed label \(Y=y\). The endpoint distribution has product density given by the two bounded uniform densities translated by \(r_0y,r_Ty\). Given the shifted endpoints, the bridge law in (9) differs from the reference bridge exactly by the Cameron–Martin shift
\[
 g(s)y,\qquad g(s)=r(s)-(1-s/T)r_0-(s/T)r_T,\qquad
 g(0)=g(T)=0.
\]
Thus its conditional relative entropy is \(\tfrac12|y|^2\int_0^T g'(s)^2ds\), by the Cameron–Martin theorem for the centered Brownian bridge (its Cameron–Martin space is the absolutely continuous zero-endpoint paths with square-integrable derivative). The conditional joint endpoint entropy relative to (6) equals
\[
 C+\mathbb E_{A,B}\left[
  -\log f_{\mathrm f}(A+r_0y)-\log f_{\mathrm i}(B+r_Ty)
     +\frac{|B-A+(r_T-r_0)y|^2}{2T}\right],
\]
where \(C\) collects the two finite uniform-density entropy constants, \(\log Z_0\) and the heat-kernel constant. Convexity of entropy when mixing labels, and the identity
\[
 \int_0^T g'^2=\int_0^T r'^2-(r_T-r_0)^2/T
\]
show
\[
 \begin{split}
 K(Q|P)\le C
 &+\mathbb E[-\log f_{\mathrm f}(A+r_0Y)
                -\log f_{\mathrm i}(B+r_TY)]\\
 &+\tfrac12\mathbb E|Y|^2\int_0^T r'(s)^2ds
       +\frac{r_T-r_0}{T}\mathbb E[(B-A)\cdot Y].
 \end{split}
 \tag{10}
\]
The bounded \(\mathbb E|B-A|^2/(2T)\) was absorbed in \(C\). The last cross term is zero for our centered labels, by independence. The exact cancellation of \((r_T-r_0)^2\) between the endpoint Gaussian factor and the bridge Cameron–Martin norm is important. It is why the variance-control energy in the two-ended problem has the simple full path form with no extra cross penalty.

The path law in (9) has marginals given by the convolution of the law of the base interpolation-plus-bridge and that of \(r(s)Y\). The base density has a uniformly bounded \(L^2\) norm over \(0\le s\le T\): for \(s\le T/2\), convolution with \((1-s/T)A\) provides an \(L^2\) bound at most twice the density norm of \(A\) in dimension two; for \(s\ge T/2\) use \((s/T)B\). This argument includes the endpoints by omitting the zero-scaled factor. If \(Y\) has density \(\eta\), Young's inequality consequently gives
\[
 \|m_s\|_2^2\le
       \min(C,\|\eta\|_2^2/r(s)^2)
       \quad(r(s)>0),
 \tag{11}
\]
and the constant bound when \(r(s)=0\). No regularity of the chosen compact positive sets is needed.

For every regime it suffices, for the upper bound, to construct bounded nonpositive controls with \(F_\rho/Z_0\le e^{-h}\) and the stated asymptotic cost. For such a control, the continuous map \(\theta\mapsto F_{\theta\rho}\), \(0\le\theta\le1\), interpolates between \(Z_0\) and its value under the trial and gives the exact depth at some \(\theta\). The cost cannot increase. If a credited one-ended control is signed, replacing it by its negative part with the original negative sign decreases the heat value without increasing its cost; the same exact-level adjustment is available. Boundedness gives immediate continuity by Feynman–Kac dominated convergence.

## 3. At least one super-Gaussian or compact endpoint

Assume \(\kappa=\kappa_{\mathrm i}+\kappa_{\mathrm f}>0\). We prove the last line of (3) first.

### 3.1. Matching lower bound by a two-ended dilation

Use the probability density
\[
 \eta(y)=\frac2\pi(1-|y|^2)_+,\qquad
 M:=\mathbb E_\eta|Y|^2=\frac13,\quad
 J:=\|\eta\|_2^2=\frac4{3\pi}
 \tag{12}
\]
as a centered label in (9). These constants follow by direct polar integration.

Choose reverse-time endpoint radii \(r_0,r_T\), associated respectively with \(f_{\mathrm f},f_{\mathrm i}\), as follows:
\[
 r_j=
 \begin{cases}
 0,& \text{compact endpoint},\\
 (h/\log h)^{1/p_j},&p_j>2,\ p_j<\infty,\\
 \sqrt h/\log h,&0\le p_j\le2 .
 \end{cases}
 \tag{13}
\]
For \(p_j=0\) the endpoint weight is flat and its log cost is constant. For all other noncompact cases, uniformly in the bounded label and endpoint jitter, its log penalty under (13) is \(o(h)\): for finite \(p_j>2\) it is \(O(h/\log h)\), for \(p_j=2\) it is \(O(h/\log^2 h)\), and for \(p_j<2\) it is smaller still. At a compact endpoint the radius is zero and the chosen positive set gives a fixed upper bound for the log penalty.

Set
\[
 \alpha_h=\frac{8h}{\kappa\log h},\qquad
 q_0=(1+r_0)^2,\quad q_T=(1+r_T)^2,\quad
 q_*=\frac{q_0+q_T+\alpha_hT}{2}.
\]
Since both endpoint squared radii are \(o(\alpha_h)\), for all large \(h\) the peak \(q_*\) exceeds both endpoints. Let \(q(s)\) increase with slope \(\alpha_h\) from \(q_0\) to \(q_*\), then decrease with slope \(-\alpha_h\) to \(q_T\); by the definition of \(q_*\) the two durations sum exactly to \(T\). Define \(r(s)=\sqrt{q(s)}-1\), matching (13). This continuous piecewise smooth radius is absolutely continuous with square-integrable derivative. On its two monotone pieces,
\[
 \int_0^T r'(s)^2ds
 =\frac{\alpha_h}{4}L_h,\qquad
 L_h:=\log(q_*/q_0)+\log(q_*/q_T).
 \tag{14}
\]
Indeed \(r'^2=\alpha_h^2/(4q)\) and \(dq/ds=\pm\alpha_h\). Since \(q_*\asymp h/\log h\), the logarithmic ratio at an endpoint contributes:
* \(1\) times \(\log h\) at compact support where \(q_j=1\);
* \((1-2/p_j)\log h\) at finite \(p_j>2\);
* only \(O(\log\log h)\) at \(p_j\le2\), because \(q_j\asymp h/\log^2 h\).

Thus \(L_h\sim\kappa\log h\). In (10) the endpoint log penalties are \(o(h)\) as explained after (13). Equations (12),(14) yield
\[
 K(Q|P)\le o(h)+\frac{M\alpha_h L_h}{8}
            =\frac h3+o(h).
 \tag{15}
\]
There is no hidden independent cost for the shifted pair of endpoints, since the heat-kernel endpoint kinetic term and the bridge's pinned CAM term canceled in (10).

We now evaluate the occupation bound in (11), which is the other logarithmic factor. On a monotone piece, \(ds=2(1+r)\,|dr|/\alpha_h\). For \(r\le1\), the constant bound in (11) contributes \(O(\alpha_h^{-1})\). For \(r\ge1\),
\[
 \int \frac{J}{r^2}\frac{2(1+r)}{\alpha_h}\,dr
 =\frac{2J}{\alpha_h}\left(\log r-\frac1r\right)
\]
between its endpoints. If its lower radius is at least one, the leading log ratio differs from \((1/2)\log(q_*/q_j)\) by at most a fixed constant, since \(\log(1+1/r)\) is bounded on \(r\ge1\). If the lower radius is smaller than one, starting this integral at one and using the omitted bounded-density cost changes the same logarithmic expression by at most \(O(\alpha_h^{-1})\). Therefore the two pieces together give
\[
 B_Q\le\frac{J}{\alpha_h}L_h+O(\alpha_h^{-1})
      =\left(\frac{J\kappa^2}{8}+o(1)\right)
                  \frac{(\log h)^2}{h}.
 \tag{16}
\]
Inserting (15)–(16) into (8), we conclude
\[
 \Phi(h)\ge\left(\frac{4\pi}{3\kappa^2}+o(1)\right)
                 \frac{h^3}{(\log h)^2}.
 \tag{17}
\]
The coefficient follows from
\((1-\frac13)^2/(2J\kappa^2/8)=16/(9J\kappa^2)=4\pi/(3\kappa^2)\).

### 3.2. Matching upper bound by exact heat-layer gluing

We use the known one-ended deterministic lower-tail results [2a,b] for a hard endpoint. For any fixed interval length \(T_*>0\), a flat initial state and a hard final weight of index \(\kappa_j>0\), those theorems furnish controls decreasing the tested heat value to \(e^{-d_j}\) (normalizing the weight only changes \(d_j\) by a constant), with cost
\[
 \left(\frac{4\pi}{3\kappa_j^2}+o(1)\right)
                  \frac{d_j^3}{(\log d_j)^2}.
 \tag{18}
\]
The prior trial constructions use bounded controls for each finite depth, including the compact case. Replacing by their nonpositive parts cannot increase cost or heat value, so one can use bounded nonpositive trials with tested value at most \(e^{-d_j}\). This is all that we require. We do not claim newly the one-ended asymptotics (18).

If exactly one endpoint is hard, apply (18) to that endpoint, using time reversal if it is the initial rather than final weight. The other weight is bounded, so positivity of the heat propagator bounds the resulting tested value by its supremum times the one-ended tested value. Choose \(d_j=h+C\) with fixed sufficiently large \(C\) to make \(F_\rho\le Z_0e^{-h}\). This gives the desired upper coefficient \(4\pi/(3\kappa_j^2)\).

Now suppose both endpoints are hard; they are then both integrable. Split the time horizon into three fixed positive intervals of length \(T/3\). On the first interval use the time reversal of a one-ended control tested against \(f_{\mathrm i}\). Write \(g_{\mathrm i}\) for the resulting nonnegative evolution of \(f_{\mathrm i}\) at the end of this interval. Adjointness of the heat propagator with time-reversed potential gives
\[
 \int_{\mathbb R^2}g_{\mathrm i}(x)\,dx\le e^{-d_{\mathrm i}} .
\]
For bounded potentials this follows directly from the two-endpoint Feynman–Kac kernel: reversing a Brownian bridge swaps its two endpoints and reverses the potential's time order. The same identity is the duality of the corresponding positive integral operators. All integrals here are finite by nonpositive potentials and integrable endpoint weights.

On the last interval use a one-ended control of depth \(d_{\mathrm f}\) tested against \(f_{\mathrm f}\). Propagating \(f_{\mathrm f}\) backward through this last interval gives a nonnegative \(g_{\mathrm f}\) with \(\|g_{\mathrm f}\|_1\le e^{-d_{\mathrm f}}\) by the same identity. Leave the middle interval exactly free, with potential zero. The total tested heat value is then, by propagator composition and the same duality,
\[
 F_\rho=\int g_{\mathrm f}(x)(p_{T/3}*g_{\mathrm i})(x)\,dx
    \le \|p_{T/3}\|_\infty e^{-d_{\mathrm i}-d_{\mathrm f}} .
 \tag{19}
\]
The free middle interval is what converts the product of endpoint masses into a valid global bound; simply multiplying two tested heat values without it would not be justified.

Choose a fixed \(C\) such that \(\|p_{T/3}\|_\infty e^{-C}\le Z_0\), and partition the desired depth as
\[
 d_{\mathrm i}=\frac{\kappa_{\mathrm i}}{\kappa}(h+C),\qquad
 d_{\mathrm f}=\frac{\kappa_{\mathrm f}}{\kappa}(h+C).
\]
The action is the sum of the actions in the first and last disjoint time intervals. Using (18) and \(\log d_j\sim\log h\) gives
\[
 S(\rho)\le
 \left[
  \frac{4\pi}{3}\left(
        \frac{\kappa_{\mathrm i}^3}{\kappa^3\kappa_{\mathrm i}^2}
       +\frac{\kappa_{\mathrm f}^3}{\kappa^3\kappa_{\mathrm f}^2}
                         \right)+o(1)\right]\frac{h^3}{(\log h)^2}
 =\left(\frac{4\pi}{3\kappa^2}+o(1)\right)\frac{h^3}{(\log h)^2}.
\]
Equation (19) makes this a valid upper trial for (2), and the scalar adjustment of Section 2 attains the exact level without increasing its cost. This matches (17). In particular the two-compact coefficient is \(\pi/3\), as asserted.

The upper construction also identifies the leading allocation of rare-event depths in the two-endpoint trial: each hard layer carries a fraction proportional to its logarithmic width parameter. No assertion of unique minimizing control or exact finite-depth allocation is made.

## 4. Both endpoint powers strictly below two

Now \(p=p_*\in(0,2)\), with no compact or Gaussian endpoint. Let \(a_*=\sum_{p_j=p}a_j\). Define
\[
 w_h(y)=(h-a_*|y|^p)_+,\quad R_h=(h/a_*)^{1/p},
 \qquad I_1=\int w_h,\quad I_2=\int w_h^2 .
\]

### 4.1. Lower bound

In (9) take \(r(s)=1\) for all times and the centered, radial label density \(w_h/I_1\). All endpoints are flat or strictly positive stretched exponential, so the uniform bounded jitter sets may be any fixed positive-area bounded sets. The conditional bridge CAM shift then vanishes, and the heat-kernel penalty in (10) is bounded independently of \(h\). Since the label lies in \(|Y|\le R_h\), uniformly over the bounded jitters the sum of the two log penalties equals
\(a_*|Y|^p+o(h)\), with the error bounded uniformly in \(Y\). To verify this at a dominant endpoint, scale by \(R_h\) and use uniform continuity of \(|x|^p\) on a fixed compact ball, since the jitter displacement divided by \(R_h\) tends to zero. At a nondominant endpoint \(p_j<p\), its entire penalty is \(O(R_h^{p_j})=o(h)\), and a flat weight's penalty is constant.

Consequently (10) gives
\[
 K(Q|P)\le a_*\int |y|^p(w_h/I_1)(y)dy+o(h),\qquad
 h-K(Q|P)\ge I_2/I_1-o(h).
\]
The quotient \(I_2/I_1\) is a fixed positive multiple of \(h\) by dilation. Each occupation density is the convolution of the label density with an independent probability law, so \(B_Q\le T I_2/I_1^2\). Formula (8) yields
\[
 \Phi(h)\ge(1-o(1)) I_2/(2T).
 \tag{20}
\]

### 4.2. Matching upper bound

By time-reversal symmetry of the two-endpoint controlled heat kernel, swap the endpoints if necessary so the reverse-time initial weight \(f_{\mathrm f}\) is integrable. This is possible because at least one is non-flat. Under unconditioned Brownian motion \(X_s=X_0+W_s\) with normalized start density \(f_{\mathrm f}/\|f_{\mathrm f}\|_1\), the tested value for the static control
\(\rho=-w_{h'}/T\), \(h'=(1+\epsilon)h\), \(\epsilon>0\), is
\[
 F_\rho=\|f_{\mathrm f}\|_1 E\left[
          f_{\mathrm i}(X_T)\exp\left(-\frac1T\int_0^T w_{h'}(X_s)ds\right)
                            \right].
\]
Write \(R=(h'/a_*)^{1/p}\). On the event
\(\sup_{0\le s\le T}|W_s|\le \delta R\), with fixed sufficiently small \(\delta>0\), uniform continuity of \(G(z)=(1-|z|^p)_+\) gives
\[
 w_{h'}(X_s)\ge w_{h'}(X_0)-h'\omega(\delta),
\]
where \(\omega(\delta)\to0\) is a deterministic modulus. If \(f_{\mathrm i}\) is stretched exponential, the terminal weight is bounded above by its prefactor times \(\exp[-a_{\mathrm i}(|X_0|-\delta R)_+^{p_{\mathrm i}}]\); if flat omit this exponent. If \(f_{\mathrm f}\) is the starting stretched-exponential weight its exponent is \(-a_{\mathrm f}|X_0|^{p_{\mathrm f}}\). Consequently, writing an exponent involving a flat weight as zero,
\[
 \begin{split}
 F_\rho\le C e^{h'\omega(\delta)}
  \int_{\mathbb R^2}
  \exp\{-a_{\mathrm f}|x|^{p_{\mathrm f}}
          -a_{\mathrm i}(|x|-\delta R)_+^{p_{\mathrm i}}-w_{h'}(x)\}\,dx
       + C e^{-c_T\delta^2 R^2}.
 \end{split}
 \tag{21}
\]
The last term is the standard Brownian coordinate-reflection bound on the bad event, using boundedness of the terminal weight and the nonpositive control. It has logarithm divided by \(h'\) tending to \(-\infty\), since \(p<2\).

On \(|x|\le2R\), the sum of dominant endpoint penalties in (21) is at least \(a_*|x|^p-h'\epsilon_\delta\), where \(\epsilon_\delta\to0\), by uniform continuity of the scaled dominant power on \([0,2]\); nondominant nonnegative penalties can be dropped. Adding \(w_{h'}\) gives at least \(h'(1-\epsilon_\delta)\). This part of the integral is bounded by its area \(O(R^2)\) times \(e^{-h'(1-\epsilon_\delta)}\). On \(|x|>2R\), each dominant endpoint term has lower bound at least its coefficient times \((1-\delta/2)^p |x|^p\). Their sum is at least \(a_*(1-\delta/2)^p |x|^p\). Choose \(\delta\) sufficiently small that \(2^p(1-\delta/2)^p>1\). Radial integration of this stretched-exponential tail (by the substitution \(s=a_*(1-\delta/2)^p |x|^p\)) shows the second region contributes at most a polynomial in \(h'\) times \(e^{-c_\delta h'}\) with \(c_\delta>1\). We have proved the integral in (21) is at most \(\exp[-h'(1-\epsilon_\delta)+O(\log h')]\).

Fix \(\epsilon>0\) and take \(\delta\) sufficiently small that \((1+\epsilon)(1-\epsilon_\delta-\omega(\delta))>1\). Then \(F_\rho<Z_0e^{-h}\) for all sufficiently large \(h\). Scalar tuning gives an exact-level control with cost at most \(I_2(h')/(2T)\). Sending \(\epsilon\downarrow0\) and using (20) gives \(\Phi(h)\sim I_2(h)/(2T)\). Finally polar integration yields
\[
 I_2(h)=\frac{\pi p^2}{(p+1)(p+2)}
                    a_*^{-2/p}h^{2+2/p}.
\]
This is precisely the first line of (3).

## 5. The Gaussian boundary with two Robin endpoints

Now \(p_*=2\), with at least one Gaussian endpoint and all others flat or slower. Put \(a_f=a_{\mathrm f}^{(2)}\), \(a_i=a_{\mathrm i}^{(2)}\), nonnegative and not both zero. The following calculation gives the correct mixed Gaussian/slow coefficient as well as reproducing the source Gaussian–Gaussian invariant.

### 5.1. Explicit positive concave width square

Choose a smooth positive radius \(r(s)\) satisfying
\[
 r''=-K/r^3,\qquad
 r'(0)=2a_f r(0),\qquad r'(T)=-2a_i r(T),\quad K>0 .
 \tag{22}
\]
We normalize it by
\[
 A:=a_f r(0)^2+a_i r(T)^2+\tfrac12\int_0^T r'^2=1.
 \tag{23}
\]
Here is an explicit construction and evaluation of its parameters. Take
\[
 q(s)=r(s)^2=\alpha+\beta s-\gamma s^2,\qquad
 \beta=4a_f\alpha,\qquad
 \gamma=\frac{2\alpha(a_f+a_i+4a_fa_iT)}{T(1+2a_iT)}
\]
with \(\alpha>0\). Then \(\gamma>0\), \(q(T)=\alpha(1+2a_fT)/(1+2a_iT)>0\), and concavity makes \(q\) positive on the interval. Direct differentiation shows (22) with \(K=\alpha\gamma+\beta^2/4>0\); the boundary conditions follow from \(q'(0)=4a_f q(0)\), \(q'(T)=-4a_i q(T)\). Let \(I=\int_0^T r^{-2}\). Integrating \((rr')'=r'^2-K/r^2\) over the interval and using the two Robin conditions gives
\[
 A=KI/2.
 \tag{24}
\]
Scaling \(\alpha\) scales \(A\) by the same factor, so choose its unique positive value making (23) hold. Then \(KI=2\).

Evaluate the logarithmic parameter \(\sqrt K I\) using
\(q(s)=[K-(\gamma s-\beta/2)^2]/\gamma\):
\[
 \sqrt K I
 =\operatorname{artanh}\!\left(\frac{\gamma T-\beta/2}{\sqrt K}\right)
   +\operatorname{artanh}\!\left(\frac{\beta}{2\sqrt K}\right).
\]
Both arguments are nonnegative and less than one, by the Robin conditions and positivity of \(q\). For an explicit evaluation of its hyperbolic cosine, put \(u=2a_f\alpha/\sqrt K\), \(v=2a_i q(T)/\sqrt K\), so that the two arguments are \(v,u\). Then
\[
 \cosh(\sqrt K I)
 =\frac{1+uv}{\sqrt{(1-u^2)(1-v^2)}}
 =\frac{K+4a_fa_i\alpha q(T)}{\gamma\sqrt{\alpha q(T)}}.
\]
The identity \(\gamma T=2a_f\alpha+2a_iq(T)\) follows by subtracting the two endpoint derivatives of \(q\). Therefore the numerator is
\(\alpha\gamma+4a_f^2\alpha^2+4a_fa_i\alpha q(T)
 =\alpha\gamma(1+2a_fT)\).
Using the ratio \(q(T)/\alpha=(1+2a_fT)/(1+2a_iT)\) proves
\[
 \sqrt K I=\mathcal L\ \text{of (4)},\qquad
 I=\mathcal L^2/2.
 \tag{25}
\]
This matches the source's Appell invariant when both endpoints are Gaussian and the one-ended Gaussian value when one \(a_j=0\).

### 5.2. Lower bound

Use the centered parabolic label (12) and the scaled radius \(\sqrt h\,r(s)\) in the common trial (9). The Gaussian endpoint penalties in (10), after adding the bounded endpoint jitters, contribute
\[
 hM(a_f r(0)^2+a_i r(T)^2)+o(h).
\]
At a slower endpoint \(0<p_j<2\), its penalty is \(O(h^{p_j/2})=o(h)\); a flat endpoint contributes only a constant. The bridge and heat-kernel kinetic terms in (10) again combine to the full integral of the radius derivative squared. Thus by (23),
\[
 K(Q|P)\le h M A+o(h)=h/3+o(h).
\]
By convolution with the label, the marginal norms obey \(B_Q\le JI/h\). Formula (8) now proves
\[
 \Phi(h)\ge(1+o(1))\frac{2}{9JI}h^3
        =(1+o(1))\frac{\pi}{3\mathcal L^2}h^3 ,
 \tag{26}
\]
using (12),(25).

### 5.3. Matching upper trial and its exact path action

Set
\[
 q(s,x)=r(s)^{-2}\eta(x/r(s))
       =\frac{2}{\pi r(s)^2}(1-|x|^2/r(s)^2)_+,\qquad
 \lambda=\pi K/4 .
\]
For large \(h\) take the bounded nonpositive control in reverse time
\[
 \rho_h(T-s,x)=-h\lambda q(s,x/\sqrt h).
 \tag{27}
\]
Its cost is exactly
\[
 S(\rho_h)=\frac12 h^3\lambda^2 JI
          =\frac{\pi}{3\mathcal L^2}h^3 .
 \tag{28}
\]
Here the spatial dilation \(x\mapsto x/\sqrt h\) contributes \(h\) to the two-dimensional volume; the constant follows from \(KI=2\), \(I=\mathcal L^2/2\).

We verify the corresponding height by the ordinary Brownian path Laplace principle. If only the original initial endpoint is Gaussian, reverse time and swap endpoints, which preserves the action under the corresponding time-reversal of controls. Thus the reverse-time starting endpoint in the following argument may always be taken Gaussian. With its normalized Gaussian initial law, reference Brownian paths scaled by \(1/\sqrt h\) obey the standard product large-deviation principle combining the Gaussian-start density and Brownian Schilder theorem; under the continuous addition map this has speed \(h\) and rate \(a_f|\gamma(0)|^2+\frac12\int|\dot\gamma|^2\) on absolutely continuous paths, infinite otherwise. If the terminal endpoint is Gaussian, its weight contributes \(\exp(-h a_i|\gamma(T)|^2)\) to the tested value, up to its fixed prefactor. If slower or flat, it is no larger than a fixed constant and on every bounded path neighborhood its logarithm divided by \(h\) tends uniformly to zero. Its effective Gaussian coefficient is then \(a_i=0\).

Since \(r(s)\) is smooth bounded away from zero, the spacetime penalty \(\lambda q\) is bounded continuous, and its path integral is continuous for the uniform path topology. Ordinary Varadhan upper and lower bounds thus give
\[
 \lim_{h\to\infty}h^{-1}\log F_{\rho_h}
 =-\inf_{\gamma}
 \left\{a_f|\gamma(0)|^2+a_i|\gamma(T)|^2+
           \int_0^T
             \left(\tfrac12|\dot\gamma|^2+\lambda q(s,\gamma(s))\right)ds
 \right\}.
 \tag{29}
\]
For precision, a terminal Gaussian adds a continuous nonnegative penalty which is unbounded above; the negative exponent functional is continuous bounded above. Its upper Laplace bound follows by replacing it with its truncation below at \(-M\) (bounded continuous) and taking \(M\) larger than the finite competing rate, or by the standard bounded-above form of Varadhan's lemma. The lower bound on an open neighborhood of any finite-action path follows directly from continuity. For the slower terminal endpoint the same lower bound holds because its extra exponent is \(o(h)\) uniformly on such a bounded neighborhood, and the upper bound discards it. Thus (29) is rigorously the usual Brownian path principle, not a conjectural stochastic SHE LDP.

The value of the infimum in (29) is exactly one. Indeed
\[
 \lambda q(s,x)=\frac{K}{2r(s)^2}(1-|x|^2/r(s)^2)_+
 \ge\frac K{2r(s)^2}-\frac K{2r(s)^4}|x|^2.
\]
The two Robin conditions (22) give the exact completion of squares, valid on every absolutely continuous finite-action path,
\[
 a_f|\gamma(0)|^2+a_i|\gamma(T)|^2+
  \frac12\int_0^T (|\dot\gamma|^2-K r^{-4}|\gamma|^2)\,ds
 =\frac12\int_0^T\left|\dot\gamma-\frac{r'}r\gamma\right|^2 ds
 \ge0 .
 \tag{30}
\]
To verify the boundary signs, expand the square and integrate
\(-\frac12\int(r'/r)(|\gamma|^2)'\); its boundary term is \(a_f|\gamma(0)|^2+a_i|\gamma(T)|^2\) and its interior sum with \((r'/r)^2|\gamma|^2/2\) equals \(r''|\gamma|^2/(2r)=-Kr^{-4}|\gamma|^2/2\). Thus no endpoint term is lost. Adding the constant integral \(KI/2=1\) proves the lower value for (29). Equality is attained by paths \(\gamma(s)=r(s)y\) for any \(|y|\le1\), for which the square vanishes and the truncated-quadratic inequality is exact. This proves the infimum assertion.

We conclude \(\log F_{\rho_h}/h\to-1\). Taking \(h'=(1+\epsilon)h\) in the trial and using the exact-level adjustment gives
\[
 \limsup_{h\to\infty}\Phi(h)/h^3
        \le\frac{\pi}{3\mathcal L^2}(1+\epsilon)^3.
\]
Send \(\epsilon\downarrow0\) and compare with (26); the Gaussian-boundary line of (3) follows. This completes all cases.

## 6. Consequences and scope

The two-endpoint phase diagram is symmetric in the initial and final functions, as required by time reversal of the deterministic controlled heat kernel and its action. The sharp hard-tail coefficient depends only on the sum of the positive logarithmic width indices, not on the finite coefficients \(a_j\), the exact compact-support geometry, or the fixed duration \(T\); these enter lower-order terms. In the slow-tail regime, the leading coefficient instead depends on \(T\), the strongest spatial power and its coefficient (which adds on ties). The Gaussian boundary retains both nonzero Gaussian penalties through the Robin invariant (4). These are three genuinely different asymptotic mechanisms.

The case of two nontrivial compact supports (5) has no need for radial symmetry, common center, common support, smooth densities, or a lower bound on an entire ball. It requires only the fixed boundedness and positive integral assumptions used in the one-ended antecedent. The Gaussian and slow branches cover the stated exact stretched-exponential weights; we do not claim automatic extension to arbitrary comparable or oscillatory tails. We make no claim about subleading corrections, joint parameter limits or minimizer profiles. All asymptotics refer to the deterministic functional (2), not to actual stochastic probability tails in marginal dimension two.

## 7. References

[1] Pierre Le Doussal, *Weak noise large deviations of the 2d stochastic heat equation*, arXiv:2612.36338v1, December 22, 2026, https://arxiv.org/html/2612.36338v1 . The deterministic definitions (2.34)–(2.37), Appendix B, the Appell Gaussian invariant (2.38)–(2.40), and the flat-to-compact conjectural sharp scale (2.104) are the exact source antecedents. The source's two-Gaussian symmetry is credited, not claimed as new.

[2a] Blake Stone, *Le Doussal 2D SHE tree-rate sharp lower tail*, December 28, 2026, immutable prior proof package https://github.com/blakestone-x/math/tree/bb6c51d8d2d41d3e70a0d38bf1f1b51159ad1474/Mathematical-Physics/LeDoussal-2D-SHE-TreeRate-Sharp-LowerTail-20261228 . Establishes the one-ended compact test lower-tail coefficient \(4\pi/3\) under the flat initial condition. Its exact-level trial constructions are used only as credited prior results in Section 3.2.

[2b] Blake Stone, *Two-dimensional deterministic tree rate with stretched-exponential test tails: exact full phase diagram*, December 28, 2026, immutable companion https://github.com/blakestone-x/math/blob/bb6c51d8d2d41d3e70a0d38bf1f1b51159ad1474/Mathematical-Physics/LeDoussal-2D-SHE-TreeRate-Sharp-LowerTail-20261228/All-Stretched-Exponential-Tests.md . Its Sections 3–5 establish the one-ended slow, Gaussian, and hard branches. The present work extends them to two independently chosen endpoint weights, with the one-ended hard upper trials explicitly invoked in Section 3.2.

[3] Yier Lin and Li-Cheng Tsai, *Short time large deviations of the KPZ equation*, arXiv:2009.10787v2, particularly Section 4.2.3. The Brownian bridge Cameron–Martin averaged-shift entropy mechanism in one-dimensional weak-noise analysis is a direct methodological antecedent, as already credited in [2a,b]. The present two-dimensional endpoint mixture calculation, exact factor-four compact effect, and full two-endpoint phase diagram address a different deterministic rate problem.

Standard Brownian Cameron–Martin, entropy chain rule and convexity, Young inequalities, Gaussian/Schilder path large deviations, and Varadhan's Laplace principle are used as explicitly described. None is claimed new. In particular Section 5.3 uses only large deviations for ordinary reference Brownian paths, not weak-noise stochastic heat solutions.
