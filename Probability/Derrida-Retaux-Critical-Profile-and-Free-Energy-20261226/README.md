# Survival and free energy in the Derrida–Retaux model

**Proposed proofs for specialist evaluation, 26 December 2026.** Internal audits and finite formal checks are available. External validation and the search for overlapping results remain open.

[Manuscript](paper.pdf) · [Editable master](paper.tex) · [Sources](references.tex) · [Research landscape](LANDSCAPE.md) · [Handoff](HANDOFF.md)

**Sharp rates for Laplace inversion and Poisson mixing laws.** [Separate paper, sources and reviews](Laplace/README.md). The inverse question also leads to a statistical estimation problem with unbounded latent rates. The proposed bounds cover every positive power in any fixed dimension. A [further paper on local sparsity](Laplace/Local/README.md) gives sharper rates even with unknown and arbitrarily close sites. [Application to continuous cost recovery](Laplace/critical-costs.md).

**Identical moments and different amplitudes.** [Paper](Control/paper.pdf) · [Proof guide and verification](Control/README.md). At a selected transition, two laws can agree in all nonnegative integer moments, the threshold, the leading rate and the average amplitude. For one the amplitude is constant. For the other the positive frequencies that vanish can be any prescribed finite set. Conversely, knowing the upper endpoint and rates on a sequence of active means tending to it determines the entire cost law. Sharp logarithmic stability estimates now cover interval and sampled data. The matching-moment examples use the extension of the constant-amplitude construction to a single law with all moments finite.

**Can the oscillation vanish?** [A short independent paper](Constant/paper.pdf) constructs strictly positive costs with a constant leading amplitude at every interior transition for any prescribed geometric offspring mean and power-law tail exponent. [Construction, certificates and reviews](Constant/README.md).

**Focused companion paper.** [Oscillatory free energy and sharp Gevrey regularity at a Derrida–Retaux transition](Multiplier/paper.pdf) is self-contained. [Reader’s guide, editable source and verification](Multiplier/README.md). For geometric offspring and exponential or lattice-geometric active inputs, independent positive deductions with finite logarithmic moment give a full asymptotic expansion with analytic periodic coefficients and exponentially accurate truncation. For every finitely supported deduction law, at every mean with an interior transition, the leading multiplier has infinitely many nonzero Fourier coefficients. The paper determines the Taylor radius above criticality and the exact growth constant at Gevrey order four from that multiplier. A generic result gives every harmonic and sharp order four simultaneously for all such means. The results on derivatives, analytic continuation and genericity are in the companion alone. The large-mean analysis identifies a second oscillation in the lattice case and classifies limits at the Gaussian scale for exponential inputs. For meromorphic cost transforms and a class with natural boundaries, the maximal continuation domains in the activation variable converge after rescaling. In a two-cost family the closest singularity changes infinitely often as the weight varies, with a limiting Fourier distribution of nonintegral dimension at some means. These claims await outside review.

**Correction to the early checkpoints.** The finite-third-moment results below substantially overlap [Hexagon 2612.02330v2](https://hexagonmath.org/2612.02330v2) and [the earlier working paper and notes H10–H71](https://github.com/jackelinemontalvo221-cyber/derrida-retaux-criticality/tree/78276a4f774d9b5bccebddac46a4ede821e31cb3). These cover even the two transition constants, open counts, limiting measures and the factor of two in (34). A [concurrent project](../../Breakthrough-Mission/2026-12-26-stable-DR) also gives the power-law critical asymptotic, broader weak convergence and examples of irregular survival. This supersedes preliminary search assessments in earlier reviews. We retain these derivations with credit and make no priority claim for the overlapping results. See [scope and comparison](priority.tex).

**Further comparison on 26 December.** The [later concurrent study](../../Breakthrough-Mission/2026-12-26-survival-limits) of arbitrary subsequential survival measures led us to three more primary sources. [Ding, He, Liang, Wang and Zheng](https://github.com/iyalice/DR_Yaglom_lean/blob/e1432b127851396b7b449823fdbffdf0ccd35247/DR_Yaglom.tex) use a string argument for fixed integer arity, integer inputs and a finite third tilted moment. For binary integer power tails, [Zhang and Cui](https://github.com/DelicateNorman/pc-open-questions-20261216/tree/1660232fb00ecf60ff0440f4e38b41d6294800f8/resample) already use two-frequency entrance data and inverse spectral identification. [Bo Chen, sections 3–4](https://github.com/bochencs/pc90217-derrida-retaux-resampling-crossover/blob/ab5a842698f7d7a1a56f9a8c1f87859109c5c98f/PROOF.md) gives a related proof including the endpoint and local law. We make no priority claim for these methods or overlapping statements. These drafts are related sources, so agreement among them cannot be counted as independent validation.

## When does the inverse square root law hold?

Start with a positive real resource $X^*$ with probability $p$ and zero otherwise. Pool independent copies in groups of size $D$, independently at each node, deducting one and keeping the positive part. Assume $E X^*<\infty$, $m=E D>1$, and the generating function $\phi$ of $D$ has radius $\rho>1$. Define $F_\infty(p)=\lim_n m^{-n} E X_n$ and $p_c=\sup\{p:F_\infty(p)=0\}$.

Suppose $0<p_c<1$ and $g_i^c=E_{p_c}m^{X_i}<\rho$ at each finite generation. This last condition holds automatically for bounded arity. The proposed [sharp threshold](necessary.tex) gives

$$
 \lim_{p\downarrow p_c}\sqrt{p-p_c}\log(1/F_\infty(p))=
 \begin{cases}
 \pi\log m/\sqrt{\kappa L}, & E[(X^*)^3 m^{X^*}]<\infty,\\
 +\infty, & E[(X^*)^3 m^{X^*}]=\infty .
 \end{cases}
$$

Here $P_n^c=\prod_{i<n}\phi'(g_i^c)/m$, $A=\phi''(1)/m$, and $M_{1,n}=E[X_n m^{X_n}]$. In the finite case $L=\lim P_n^c/n^2$ and $\kappa=\lim A\,\partial_p M_{1,n}(p_c)/P_n^c$ are finite and strictly positive. See [critical dynamics](orbit.tex), [profile](orbitprofile.tex) and [perturbation and proof of the rate](transverse.tex). This specifies the condition for [Hu and Shi, Conjecture 1.3](https://arxiv.org/abs/1705.03792) in the binary case with interior critical point. Heavy power tails already showed why a restriction was needed. No regularity of the input tail is required for the dichotomy.

* [Critical point tests](pc-real.tex) give finite witnesses on either side of the transition. For fixed arity the [fractional-part test](pc-periodic.tex) uses two elementary functions of the iterated law. These provide convergent brackets, leaving a general closed form open. [The contact example](orbit.tex) shows why the radius condition matters.
* [The local limit](phase.tex) distinguishes the closed subgroup $G$ generated by $1$ and the input support. In the critical finite-third-moment case $A n^2 P(X_n>0)\to4c_G$. For dense phases $c_G=1/\log m$ and the positive conditional law converges to an exponential distribution of rate $\log m$. On $G=d\mathbb Z$, $c_G=d/(m^d-1)$ and the conditional limit is geometric on positive multiples of $d$.
* [The universal estimate](realstable.tex) is $P_n^c\asymp n^2/(1+E_{p_c}[X_0m^{X_0}\min(X_0^2,n^2)])$. With $Q$ below interpreted as a critical real integral diverging with index $2-r$, $0<r\le2$, the [two-sided window and exact rate](transverse-general.tex) extend to random arity. For $b(N)(p-p_c)\to1$ the equivalent is $-\log F_\infty(p)\sim C_r(\kappa L_r)^{-1/r}N\log m$, $L_r=\lim P_n^c/b(n)$. For $r>1$ the survival coefficient $4c_G$ above becomes $r(r+2)c_G/2$.

Internal checks cover [critical point](pc-real-review.md), [orbit](orbit-review.md), [transversality](transverse-review.md), [phase](phase-review.md), [rounded test](periodic-review.md), [necessity](necessary-review.md), [product estimate including an alternative proof](realstable-review.md) and [stable extension](general-review.md). Reproduce the exact calculation with arity four and input $1/2$ using `python3 check-periodic.py | diff -u periodic-checks.txt -`.

## Criterion for all offspring distributions in the model

The [full theorem](allarity.tex) removes the strict radius condition above. Let $J$ be the generation after the last $i$ with $g_i^c=\rho$, or zero if there are no such indices. At **every interior transition** under the stated assumptions, the inverse square root coefficient is finite and positive exactly when both

$$
 \sum_i(g_i^c-1)=\infty,\qquad E_{p_c}[X_J^3 m^{X_J}]<\infty.
$$

The coefficient is still $\pi\log m/\sqrt{\kappa L}$, with $\kappa$ computed using left derivatives. In all other cases the limit is $+\infty$. If there is a contact, the second condition requires both the original third tilted moment and $E[D^3\rho^D]$ to be finite. The [independent review](allarity-review.md) includes a second coupling proof. Restricting the effect of the change in $p$ to arities below a growing cutoff keeps the critical process intact. Ordinary expectations control the error even when the perturbed generating function is infinite.

When the sum is finite, $(p-p_c)\log(1/F_\infty(p))\to\infty$. For [a concrete example](contact.tex) with bounded unit input and offspring probabilities proportional in the tail to $\rho^{-k}k^{-\alpha}$, $\alpha>2$, the result takes a different form. With $\theta=\log(mp/(\rho-1+p))$ and $L_\theta=\log(1/\theta)$,

$$-\log F_\infty(p)=\frac{\log m}{\theta}\left((\alpha-2)L_\theta+\alpha\log L_\theta+T+o(1)\right).$$

See the [constant](contactlimit.tex), [review](contact-review.md), [one-contact extension](generalcontact.tex) including index two and slowly varying factors, and [its audit](generalcontact-review.md).

The [multiple-contact theorem](multicontact.tex) removes both the single-contact assumption and the extra exponential moment of the active input. The rate now has an explicit bounded correction depending on all the contacts. A [two-contact example](contactoscillation.tex) shows that the correction can oscillate even for a pure fifth-power tilted offspring tail. See [the multiple-contact audit](multicontact-review.md) and [the example audit](oscillation-review.md).

## Classification and fluctuations for real inputs

The [positive-index converse](realconverse.tex) recovers the initial regular variation class from a positive limit of $N\sum_{j\ge N} P(X_j>0)$. [Dyadic averages](realcriterion-average.tex) converge even when [spikes](realcorrection.tex) prevent pointwise convergence. The [unit-interval criterion](realcriterion.tex) determines exactly when the pointwise limit holds. [Index zero](realzero.tex) has its own test and [absolute correction](realzero-addendum.tex). These criteria are applied after the last contact. At a nonsummable restart, the positive mass fraction is itself an interior critical parameter by the strict tests, since there is a positive atom at zero. At a summable restart the tail estimate in the zero-index proof excludes a positive survival coefficient. In all cases divergence of $n^2 P(X_n>0)$ to positive infinity is impossible. See [criterion audit](realcriterion-review.md), [converse audit](realconverse-review.md), [correction audit](realcorrection-review.md), [zero-index audit](realzero-review.md) and [Lean proof of the final differential equation step](formal/analytic/README.md).

The [fluctuation theorem](fluctuations.tex) identifies the free-energy scale as the onset of a Gaussian mixture. For the population $Z_n$ at depth $n$, let $v=\lim m^{-n}\operatorname{Var}(X_n-F_\infty Z_n)$ and $K=\log_m(1/F_\infty)$. Then $\log v\sim\log F_\infty$ approaching an interior transition from above. For $n\ge(1+\delta)K$ with fixed $\delta>0$, $(X_n-F_\infty Z_n)/\sqrt{m^n v}$ tends to a standard normal times $\sqrt W$ independently mixed using $W=\lim Z_n/m^n$. For $n\le(1-\delta)K$ it tends to zero in probability as $n\to\infty$.

The [stronger bounds](fluctuations-strong.tex) give $c F_\infty\le v\le C K^B F_\infty$. The upper regime includes $n\ge K+C'\log K$, and extinction in probability holds whenever $K-n\to\infty$ and $n\to\infty$. See [the initial theorem review and alternative bound](fluctuations-review.md) and [five reproducible variance enclosures](fluctuation-checks.md).

## The multiplier of the leading exponential

Take a geometric number of children on the positive integers with mean $m>1$. The active input can be exponential, or geometric on positive multiples of $d=1/b$ for an integer $b\ge1$. Assume an interior critical parameter. Put $B=\pi/\sqrt{\kappa L(p-p_c)}$. The proposed [prefactor theorem](prefactor.tex) gives a positive continuous one-periodic function $\mathcal H$ such that

$$F_\infty(p)=m^{-B}(\mathcal H(B)+o(1)).$$

For **all sufficiently large means** the multiplier is nonconstant in every such family. Thus even with exponentially decaying inputs and no contact, dividing by the leading exponential need not give a limit. The earlier [Alsmeyer, Hu and Mallein](https://arxiv.org/abs/2502.02991v2) theorem gives the leading logarithmic asymptotic. [Hu, Mallein and Pain, Theorem 1.10](https://arxiv.org/abs/1811.08749) give a constant prefactor in a solvable continuous-time model.

The argument matches the trajectory entering the almost stationary region to a unique trajectory leaving it. The logarithmic corrections cancel across the passage. The time measured on the outgoing trajectory and the time inferred from the logarithm of the free energy both advance by one per generation. Their difference repeats. A comparison of the rates of change proves that difference can vary. See the [outgoing laws](geometricwindow.tex), [passage calculation](transit.tex), [derivative proof](nonconstant.tex), [independent three-point proof](geometric-nonconstant-independent.tex), [passage audit](phase-extension-review.md) and [nonconstancy audit](nonconstant-review.md). The proof for large $m$ gives no numerical threshold.

For **geometric offspring of mean two and unit lattice spacing**, a [rational certificate](transit-certificate.tex) proves a gap greater than $2.23\cdot 10^{-16}$ in $\tau_{\rm out}(f)-\log_2 f$. This proves nonconstancy here as well. In this example the number of children is random. The formulas do not imply such an oscillation for the fixed binary recursion.

~~~sh
python3 check-transit.py | diff -u transit-checks.txt -
python3 check-certificate-independent.py | diff -u certificate-independent.txt -
~~~

The first computation uses the Python standard library. The second uses SymPy and independently checks the polynomial signs in a Bernstein basis, iterates dyadic intervals and changes the logarithm series. See the [certificate audit](certificate-review.md). The code verifies inequalities used in the proof. The analytical reduction is essential. The [Lean development](formal/transit/README.md) checks propagation of both barriers assuming the local inequalities. [All orders](allorders.tex) and [the related audit](allorders-review.md) give the unit deduction expansion in the longer paper.

## A bounded fluctuation window

The [sharp theorem](fluctuations-sharp.tex) gives $cF_\infty\le v\le CF_\infty$. As $p\downarrow p_c$ and $n\to\infty$, the normalized departure from $F_\infty Z_n$ converges to the normal mixture exactly when $n-K\to+\infty$, and to zero in probability exactly when $n-K\to-\infty$. The bounded intervening range has [uniform exponential moments](fluctuations-exp.tex) for the resource and [subsequential laws](boundedwindow.tex) parametrized by $m^n F_\infty$. See the [sharp proof audit](sharp-review.md). These bounds allow arbitrary input tails within the model, including contacts.

[Holding the tree fixed](thermal.tex) separates variation from the input marks and variation from the tree itself. Each source present contributes on the order of $F_\infty$ to $v$ after removing the population term. See the [review and corrected population factor](thermal-review.md). The conditional characteristic functions converge in mean square.

In the geometric families above, the bounded-window laws converge at fixed phase and the ratio $v/F_\infty$ has a continuous multiplicatively periodic leading term, nonconstant for sufficiently large $m$. At $m^nF_\infty=f$ the first correction to that ratio is strictly negative and of order $n^{-2}$. See the [marginal correction](geometricrate.tex), [variance correction](variancerate.tex), [geometric window review](geometricwindow-review.md), [extension review](geometric-full-review.md), [rate review](geometricrate-review.md), [variance review](variancerate-review.md) and [sign audit](phase-extension-review.md). In review reports “geometricwindow-full” and “variancerate-full” refer to the extensions now in the canonical files. Earlier variants are described in the reviews.


The [exponential moment boundary](analyticstrip.tex) is sharp. For each limiting orbit the $m$-moment is infinite at every offset. The convergence radius tends to $m$ into the past. It equals $m$ at every finite offset for entire offspring generating functions and is strictly smaller than $m$ for finite offspring radius. For finite radius it decays toward one on the forward orbit with leading constant determined by the population martingale. See the [first correction](striprate.tex) and [review of both results](strip-review.md).

## Further results on spectra and random trees

The [marginal window](logwindow.tex) has a unique entrance law, including its spatial profile. See the [review](logwindow-review.md). An [exact rational enclosure](log-check.md) gives $3.11685032187\le T_0\le3.11685032624$. Reproduce it with `python3 log-check.py | diff -u log-check.txt -`. The [continued trace](logtrace.tex) and [odd](logsum.tex) and [full](logfull.tex) spectral sums give, for all eigenvalues $\tau_n$ of the zero-exterior multiplier $\log|\xi|$ on $(-1,1)$,

$$\sum_{n\ge1}\left(\tau_n-\log((n-1/2)\pi/2)\right)=1/4-(\log 2)/2$$

with absolute convergence. See [trace review](logtrace-review.md) and [sum review](logsum-review.md). For positive orders see [population](stablepopulation.tex), [boundary Hausdorff measure](stablegauge.tex), [further trace term](smallcount.tex), [reflected paths](reflected.tex) and the [bridge connection](bridge.tex). A [separate paper on the times of the two extrema](../Symmetric-Levy-Flight-Extrema-and-Stable-Bridge-Decomposition-20261226/README.md) gives direct probability proofs.

## Why rare initial values matter

Each generation pools resources in groups of $m$ and deducts one unit, stopping at zero. At the transition a single exceptionally well supplied site can keep its line of descent alive for a long time. A few widely separated possible resource levels can change survival at particular times even when their effect on the averaged distribution vanishes. We give a test on the initial probabilities that detects precisely this effect. The long-run yield just above the transition is much less sensitive. Its leading logarithmic rate comes from a linear eigenvalue problem. The same operator describes the statistics of the whole population of paths reaching the root.

## Main results under review

Write $a=m-1$, $f_n(k)=m^k P(X_n=k)$ and $g_n=E[m^{X_n}]$. Assume criticality $a E[X_0m^{X_0}]=g_0<\infty$. Let $Q(x)=1+\sum_{k\le x} k^3 f_0(k)$ tend to infinity with $Q(tx)/Q(x)\to t^{2-r}$ for every $t>0$ and some $0<r\le2$. Set $b(x)=x^2/Q(x)$. This includes tilted power laws of index $-2-r$ and logarithmic corrections.

* The [weak profile](stable.tex) $V_r$ has $V_r(0)=r(r+2)/2$. The [exact lattice correction](irregular.tex) gives $a n^2 f_n(K-n)=V_r(K/n-1)+a(n/K)^2 C(K)+o(1)$ uniformly for $K>n$, even when $C(K)$ is unbounded. The full local prediction, its survival consequence $a^2 n^2 P(X_n>0)\to V_r(0)$ and the following initial-data test are equivalent.

$$\lim_{\epsilon\downarrow0}\limsup_{K\to\infty}K^2\sum_{0\le h\le\epsilon K}\frac{b(h+1)}{h+1}f_0(K-h)=0.$$

* The test is automatic for $r>1$. For all $r$ in the stated range the [transition profiles](stablewindow.tex) and [free energy with irregular inputs](irregularwindow.tex) give $-\log F_\infty\sim C_r L_r^{-1/r}N_\Delta\log m$ where $b(N_\Delta)\Delta\to1$ as the relative excess $\Delta=p/p_c-1$ decreases to zero. Here $\prod_{i<n}g_i^a\sim L_r b(n)$ at criticality. The [spectral formula](spectral.tex) gives $C_r=(d_r\Lambda_r)^{1/r}$ for $d_r=\pi 2^{-r}/\Gamma((1+r)/2)^2$ and the first odd eigenvalue $\Lambda_r$ of the multiplier $|\xi|^r$ on $[-1,1]$ with zero exterior values. See also the [profile of the singularity](blowup.tex).
* For laws passing the test the [open count](stablemarks.tex) divided by $b(n)L_r m g_0$, conditioned on a positive root, has a limit $W$. See also the [measured tree](stableghp.tex). If $Z(w)$ is the heat trace for the same odd operator scaled by $d_r$, then the [full spectral law](heattrace.tex) gives

$$Z(w)=\frac{r+2}{8}\, E\big[((W/w)^{1/r}-1)_+\big],\qquad w>0.$$

In particular $z Z(z^r)$ is strictly decreasing and strictly convex. The proof also identifies the sign and monotonicity of the remainder in the two-term heat trace expansion for every positive time.

## Complete classification proposed for critical lattice survival

For any nonconstant critical integer law of finite first tilted moment, write $q_n=P(X_n>0)$ and $B_0(x)=\sum_{k>x}k f_0(k)$. The [product converse](converse.tex), [zero index](slow.tex) and [zero-index lattice correction](zerolocal.tex) give a test for the existence and value of $\lim a^2n^2q_n$.

| Candidate limit | Necessary and sufficient conditions |
| --- | --- |
| $0<c\le4$ | For $r=\sqrt{1+2c}-1$, $Q$ varies regularly with index $2-r$. If $Q$ diverges, the small-range test above must also hold. |
| $0$ | $B_0$ is positive and slowly varying, and $J(K)\to0$ with $J$ defined in the [endpoint theorem](zerolocal.tex). This uses finite initial data through each $K$. |
| $c>4$ or $+\infty$ | Impossible. |

Whenever the limit exists, the corresponding uniform absolute local limit follows. The [window converse](windownecessity.tex) treats necessity in the perturbed systems.

For $f_0(k)\sim c k^{-2}(\log k)^{-\beta}$ with $\beta>1$, the [relative theorem](slowmarks.tex) gives $q_n\sim(\beta-1)/(a^2n^2\log n)$. This differs from the heuristic after (73) in [Chen et al.](https://arxiv.org/abs/2001.00853) if the expression there denotes survival. A single line remains on the ordinary height scale. The [normalized open count](slowcount.tex) has an exponential limit. Giving each edge length proportional to the increment of the critical product reveals a [Yule tree](slowtree.tex) with independent marks at each split.

## The marginal free energy

For the positive input $X_0^*$ let $f^*(k)=m^k P(X_0^*=k)$ and $H(y)=\sum_{1\le k\le y}(ak-1+m^{-k})f^*(k)$. If $\sum_{y<k\le ty} k f^*(k)\sim\ell(y)\log t$ for every $t>1$ with $\ell$ positive slowly varying, set $N=\min\{n:pH(n)\ge1\}$. The [marginal theorem](lograte.tex) gives

$$-\log F_\infty(p)\sim 2 \exp(\gamma-1+\Lambda_{\log}) N \log m,\qquad p\downarrow p_c.$$

Here $\gamma$ is Euler's constant and $\Lambda_{\log}$ is the least Rayleigh value of the multiplier $\log|\xi|$ on odd functions supported in $[-1,1]$. This covers both zero and positive critical probabilities. For an eventually exact inverse-square tilt the result determines the factor in front of the exponential in $-\log F_\infty$. [Chen et al., Theorem 1.3](https://arxiv.org/abs/1907.01601) give the leading scale in $\log\log(1/F_\infty)$. The coefficient here agrees with [limits from both sides](logcompat.tex) after matching the normalization.

The [uniform escape bound](defescape.tex) gives [weaker location estimates](slowrate.tex) for general slowly varying tails. A [separate theorem](zero.tex) gives a sharp rate at zero critical probability for real inputs and random arity when the truncated first tilted moment has positive index. The [random arity comparison](randomdef.tex) characterizes whether the critical probability is positive under the stated exponential moment assumption on the arity.

[Converse review](converse-review.md) · [Zero-index lattice review and second proof](zero-review.md) · [Count and logarithmic-rate audit](slow-review.md) · [Independent reconstruction and audit](log-independent.md) · [Zero critical probability and escape audit](zero-window-review.md)

The estimate flagged in the count audit is corrected in the manuscript by taking the expectation of the sibling sum. The reviews cover specified snapshots. The analytic classification and rates have no complete Lean certification.

### Checks for the heavy-tail results

[Stable profile audit](stable-review.md) · [Lattice correction audit](irregular-review.md) · [Window and tree audit](stable-window-review.md) · [Wave and spectral audit](spectral-review.md) · [Independent derivation and trace audit](law-independent.md)

The [exact sibling checks](stable-checks.txt) enumerate 99,684 finite arrays. The [spectral computation](spectral-check.md) uses rational arithmetic and an infinite tail bound to give $4.32715863029193\le C_1\le4.32715863029249$. Run the following commands in this directory with Python 3.10+.

~~~sh
python3 check-stable.py | diff -u stable-checks.txt -
python3 spectral-check.py | diff -u spectral-check.txt -
~~~

## Finite third moment and prior predictions

At the critical balance with a finite third tilted moment, the chance that anything remains after $n$ rounds decays like $4/n^2$ for two sites per group. Increasing the initial chance of having resources by a small amount leaves a positive limiting amount per original site. That amount is exceptionally small. Its logarithm is of order minus the reciprocal square root of the change. Decreasing the initial chance instead leads to a decay rate on the reciprocal time scale for light tails.

The manuscript gives the leading constants and a single profile for the transition between the two regimes. It also identifies the random tree of paths that stay open and the limiting distribution of their count. The main ideas are to recover the unknown profile from a family of boundary slopes, as in an inverse problem for a vibrating string, and to sum over the different times at which two resources could have met. The time sum can detect oscillations between adjacent lattice positions that averaging over positions alone would miss.

### Critical law
Let $X_{n+1}$ have the distribution of the sum of $m\ge2$ independent copies of $X_n$, minus one, with any negative result replaced by zero. Write $a=m-1$. For nonconstant nonnegative integer initial data satisfying $aE[X_0m^{X_0}]=E[m^{X_0}]$ and $E[X_0^3m^{X_0}]<\infty$, the proposed theorem gives

$$\sup_{k\ge1}\left|n^2m^k P(X_n=k)-\frac4a e^{-2k/n}\right|\longrightarrow0.$$

In particular $P(X_n>0)\sim 4/(a^2n^2)$. The conditional law given positivity tends to $P(Y=k)=a m^{-k}$. The uniform error is absolute after the indicated rescaling.

The prediction for binary survival goes back to 1984. [Aïdékon, Chen, Hu and Shi](https://arxiv.org/abs/2612.25036v1) obtain bounds up to constants under stronger tail assumptions and pose the precise equivalent as Conjecture 1.2. The proof here addresses that conjecture, the binary scaling prediction in [Derrida and Shi](https://arxiv.org/abs/2005.10208), and the formulas of [Chen et al.](https://arxiv.org/abs/1705.04787v2), Conjectures 1–4, with the stated third moment restriction. The predictions and the continuum exponential profile have substantial prior history.

### Both sides of criticality

Take an initial value equal to a positive integer random variable $X_0^*$ with probability $p$ and zero otherwise. Assume $P(X_0^*\ge2)>0$ and a finite third tilted moment. Write $p_c$ for the critical choice above, $\Delta=p/p_c-1$, $g=E_{p_c}m^{X_0}$, $M_j=E_{p_c}X_0^jm^{X_0}$ and

$$L=\frac{3}{2a(M_3+(m-2)M_2/a-g/a^2)}.$$

The [scaling limit](window.tex) for $N^2\Delta\to\sigma\ne0$ controls $a N^2 m^k P(X_{\lfloor Nt\rfloor}=k)$ for bounded $k/N$ up to the first singularity of the local profile. It selects the continuum solutions from [Chen et al.](https://arxiv.org/abs/2001.00853). Three consequences follow.

* For $F_\infty=\lim m^{-n} E_p X_n$, the [escape lemma](escape.tex) and [free energy theorem](free.tex) give $-\sqrt{\Delta}\log F_\infty\to\pi\log(m)/\sqrt L$ from above. [Chen et al.](https://arxiv.org/abs/1907.01601) prove the exponent $1/2$ with a vanishing correction in the exponent. Our claim gives the constant in the logarithm, leaving the multiplicative prefactor of $F_\infty$ open.
* The [dual theorem](dual.tex) addresses [Chen, Hu and Shi](https://arxiv.org/abs/2306.12717), including Problems 4.1 and 4.2. For $0<p<p_c$ the rate $\gamma=\lim -n^{-1}\log E_p X_n$ exists even with only a first tilted moment. It is positive exactly when an exponential moment exists beyond $m$. Under this last hypothesis $\gamma/\sqrt{-\Delta}\to2\sqrt L$ from below.
* Evaluating $-\log F_\infty$ and $\gamma$ at equal distances on opposite sides and multiplying gives the universal limit $2\pi\log m$ when the latter hypothesis holds.

### Open paths and a correction to a printed prediction

A path is open if the sum of child values is positive at every step. Conditionally on root value $k_n\ge1$ with $k_n/n\to x\ge0$, the [tree](tree.tex) converges after division of lengths by $n$ to the growth and splitting process of [Derrida and Shi](https://arxiv.org/abs/2005.10208v1), §7.1. At criticality [leaf counts and marks](marks.tex) and a [boundary measure](ghp.tex) give convergence with mass $1/n^2$ per open leaf. At height $s$ a mass $y$ grows at speed one and splits uniformly at rate $2y/(1-s)^2$. The count transform agrees after scaling with the continuum law in [Duquesne and Shi](https://arxiv.org/abs/2609.11435).

**The proposed second moment differs by a factor of two from (34) as printed in that arXiv version of Derrida and Shi.** With $m=2$ and $A=\lim E N_n$, we obtain $E[N_n^2]/n^2\to3A^2/20$. The printed transform gives $3A^2/10$ by expansion. Paths can end at a zero root. The full probability of at least one open path is asymptotic to $8/n^2$. The [comparison](tree-review.md) records the convention and both formulas. We make no claim about intended wording or any subsequent revision.

### Verification

[Critical transform](transform.tex) · [Lattice argument](local.tex) · [Critical review](critical-review.md) · [Transition review](window-review.md) · [Tree review](tree-review.md) · [Second independent audit](independent-dr.md) · [Lean scope and axiom audit](formal/README.md)

The reviews refer to snapshots. Subsequent edits clarify assumptions and one-sided masses at splits, spell out the normalization discrepancy and add the subcritical threshold time suggested by the second audit. The proofs of convergence are analytic. Lean verifies finite inequalities for the time sum, survival seeds and clipped recursion. The formal files use Lean 4.37.1 with Std.

~~~sh
python3 check_critical.py
python3 window-identities.py
python3 window_check.py
python3 check-tree-count.py
(cd formal && bash replay.sh)
latexmk -pdf -halt-on-error paper.tex
~~~

Python 3.10+ suffices. The two identity scripts check 552 critical and 1,016 perturbed lattice identities exactly. The [window calculations](window_check.txt) and [open-path counts](counts.txt) use integer enclosures for finite values. The limiting columns in the first table are floating-point evaluations. With $P(X_0=2)=1/5$ in the binary example the second moment ratio at 256 is 1.026727554, versus candidate limits $16/15$ and $32/15$. These computations check the predictions at finite scales and cannot decide a limit theorem.
