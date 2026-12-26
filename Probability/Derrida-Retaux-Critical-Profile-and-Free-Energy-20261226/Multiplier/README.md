# Oscillatory free energy and sharp Gevrey regularity at a Derrida–Retaux transition

**Research draft, 26 December 2026.** [Read the paper](paper.pdf) · [Editable source](paper.tex) · [Wider research record](../README.md) · [Handoff](../HANDOFF.md)

**Identical moments and different amplitudes.** [Paper](../Control/paper.pdf) · [Proof guide and verification](../Control/README.md). At a selected transition, two laws can agree in all nonnegative integer moments, the threshold, the leading rate and the average amplitude. For one the amplitude is constant. For the other the positive frequencies that vanish can be any prescribed finite set. Conversely, knowing the upper endpoint and rates on a sequence of active means tending to it determines the entire cost law. These results use the extension of the constant-amplitude construction to a single law with all moments finite.

**Can the oscillation vanish?** [A short independent paper](../Constant/paper.pdf) constructs strictly positive costs with a constant leading amplitude at every interior transition for any prescribed geometric offspring mean and power-law tail exponent. [Construction, certificates and reviews](../Constant/README.md).

## What is being measured?

Imagine a tree on which each group of children contributes its resources to its parent. The parent pays a cost and keeps any surplus. Near a critical fraction of active leaves, the retained share of the original resources is exponentially small. Previous work determined how fast its logarithm diverges. That still leaves room for a factor multiplying the share itself.

Our proposed answer is that this factor can keep changing no matter how close one gets to the critical point. Each round of pooling advances a whole generation. A smooth calculation accurately tracks how many rounds the system spends close to its critical state. Its fractional part matters. Two different ways to measure the progress of the system both count each whole round correctly, but they can disagree between rounds. Their disagreement produces the oscillation.

For a geometric number of children of mean two and a geometric active input in whole units, the proof detects an effect so small that standard floating-point iteration is unreliable. Two exact calculations enclose values of a time difference in disjoint intervals. Their separation exceeds $2.23\cdot10^{-16}$. This bound concerns the time correction, measured in generations. The variance and the free energy have distinct multipliers.

## The claim

Use independent geometric offspring on the positive integers of mean $m>1$. A leaf is active with probability $p$. Its positive law is exponential or geometric on multiples of $d=1/b$ for a positive integer $b$. Independently at each node subtract $Z>0$, with $\mathbb E\log(1+Z)<\infty$ and $Z/d$ integer in the lattice case. Denote the energy by $F(p)=\lim m^{-n}\mathbb E X_n$ and suppose the activation threshold is interior.

For $B=C/\sqrt{p-p_c}$ and every fixed integer $N\ge0$ the proposed expansion is

$$m^B F(p)=\sum_{j=0}^N B^{-j}\mathcal H_j(B)+O(B^{-N-1}).$$

The coefficients are real analytic functions of period one. The leading one is strictly positive. This is an asymptotic expansion, with no assertion of convergence of its infinite series.

* With a fixed deduction law bounded away from zero, the leading coefficient is nonconstant for all sufficiently large means, uniformly in admissible input families.
* With the additional assumption that $Z$ has an exponential moment, the possible exceptions for each fixed spacing, including the continuous case, form a bounded set with no accumulation in $(1,\infty)$. The possibility of exceptions for this general class remains open. The next result rules them out for finite support.
* For $Z=1$ and $d=1$ nonconstancy also holds at $m=2$. Geometric offspring of mean two allow arbitrarily many children. The fixed binary recursion remains a separate problem.

## What the oscillation changes

For any finitely supported deduction law, including a fixed unit cost, the leading multiplier has **infinitely many nonzero Fourier coefficients at every offspring mean**. This also holds when the growth factor $\omega(s)$ has a single-valued extension holomorphic on the sphere outside a finite set of singularities and regular at infinity. Examples include geometric deductions in lattice units and exponential deductions for the continuous family.

Although $F$ and all its derivatives vanish at the transition, some derivatives grow very large just above it. For the same laws the exact local Gevrey order is **four**. For suitable $A,a,J>0$,

$$
 |F^{(k)}(p)|\le A^{k+1}(k!)^4
$$

throughout a neighborhood, and for arbitrarily large $k$,

$$
 \max_{1/(Jk^2)\le p-p_c\le J/k^2}|F^{(k)}(p)|\ge a^k(k!)^4.
$$

The upper bound holds under the logarithmic moment alone. It comes from a disk of analyticity whose radius is comparable to the length of one oscillation. Under the extension condition the proof gives the asymptotic Taylor radius itself. It equals $2C^2 B^{-3}(R_g(B)+o(1))$, where $R_g$ is the positive periodic distance to the closure of certain complex times when the outgoing recursion first reaches a singularity or its ordinary mean vanishes. For all finitely supported costs $R_g$ varies in **every open interval**. The physical Taylor radius has intervals of increase and decrease within every sufficiently late period of $B$.

The generic result allows arbitrary logarithmically integrable deductions. Fix $d$ and use weak convergence with convergence of the log moment. For a dense countable intersection of open sets of laws, **every** Fourier coefficient is nonzero and the sharp derivative bounds hold for **all** offspring and input means with interior transitions. This is Baire genericity. It gives no probability under any chosen distribution on laws.

Under the original logarithmic moment assumption the expansion itself has an error bounded by $A^{N+2}(N+1)! B^{-N-1}$ after order $N$, uniformly for large $B$. Thus taking $N$ proportional to $B$ with a sufficiently small constant gives exponentially small relative error. The same argument gives estimates for differentiated remainders.


### A constant determined by the oscillation

The derivative statement gives an exact growth rate. Write $R_*$ for the minimum over a real period of the complex Taylor radius of $\mathcal H_0$. It is positive and finite under the extension condition. For each sufficiently small $\delta>0$,

$$
\limsup_{k\to\infty}\left(\frac{\sup_{p_c<p<p_c+\delta}|F^{(k)}(p)|}{(k!)^4}\right)^{1/k}
   =\frac{27}{2C^2 R_*(\log m)^3},
\qquad
\limsup_{|k|\to\infty}|\widehat{\mathcal H_0}(k)|^{1/|k|}=e^{-2\pi R_*}.
$$

The [growth constant proof](exacttype.tex) also gives a phase-dependent law on any fixed interval of positive length for the ratio between generation count and derivative order. The [strip result](exactstrip.tex) controls all the higher coefficients on the same open strip. These formulas measure a limsup. They impose no sharp lower bound at each order. [Further examples](transforms.tex) include continuous deductions with exponential moments of every order, and distributions with a meromorphic Laplace transform in the continuous case or meromorphic probability generating function in lattice units.

In plain terms, the oscillation left after dividing out the main exponential may be tiny. Its rate of decay at very high frequencies still fixes the rate at which the largest derivatives grow. The bridge between the two is an approximation of the discrete process at a generation where it is close to the critical state. The comparison can be made exponentially accurate before the process leaves this region. That accuracy allows one to recover features too small to detect in an expansion with any fixed number of terms.


## Where to check the proof

1. [The model and outgoing trajectory](paper.tex) reduce the problem to an exact two-variable map. Summability of the losses at large arguments uses only the logarithmic moment.
2. [Transit through the critical region](transit.tex) determines $C$ from the incoming parameter derivative and matches normalized times on both sides. The cancellation of logarithms between the two ends is needed for the equivalent.
3. [Nonconstancy](outgoing.tex) compares the time derivative on the outgoing curve with the energy there. The large-mean proof permits a random deduction, including laws without a finite mean. Another [three-point proof](../geometric-nonconstant-independent.tex) applies to a unit deduction.
4. [A mean-two witness](certificate.tex) propagates polynomial inequalities along the outgoing orbit. [The inversion](conclusion.tex) gives the leading multiplier.
5. [The calculation to all orders](allorders.tex) constructs successive approximate invariants and integrates rational functions on their levels. Parity excludes logarithmic terms from the symmetric part of the integral. [Complex parameter dependence](analytic.tex) gives analyticity and restricts the exceptional means.
6. [Derivatives](derivatives.tex) give the upper bound and a finite Fourier support condition for order three. [Complex escape](picard.tex) uses one common large generation along an entire path of complex times to show that an entire extension of the outgoing energy is impossible under the continuation hypothesis.
7. [Exponential interpolation](interpolation.tex) transfers very accurate polynomial approximation of $F$ to its limiting oscillation. The key is to match a discrete trajectory with an analytic flow in the middle while using exact iteration at both ends. Applying it twice on overlapping ranges of generations yields exponentially accurate extrapolation. [The remainder estimate](remainder.tex) uses the same interpolants. [Taylor radii](radius.tex) follow by normal families.
8. [Linear response](response.tex) varies the mass at large costs. [The simultaneous theorem](simultaneous.tex) uses the resulting Fourier coefficients and a second normal family argument. [An independent argument](sharp.tex) proves generic sharpness by inserting high frequencies through small perturbations of the cost distribution. It also gives common derivative orders for a family satisfying explicit endpoint tests.


## Prior results and uncertainty

[Alsmeyer, Hu and Mallein, Theorems 1.3, 2.6 and 2.12](https://arxiv.org/abs/2502.02991v2) already established the leading logarithmic asymptotic for the geometric model. We use their recurrence. [Li and Zhang](https://arxiv.org/abs/2411.13068v3) analyze higher orders on the critical trajectory. [Hu, Mallein and Pain, Theorem 1.10](https://arxiv.org/abs/1811.08749v2) prove a constant multiplier for their solvable continuous-time model. [Costin and Giacomin](https://arxiv.org/abs/1206.1468) and [Derrida and Giacomin](https://arxiv.org/abs/1303.5971) treat periodic amplitudes in other hierarchical models. See [the literature notes](../LANDSCAPE.md). [Chen](https://arxiv.org/abs/2405.09741) proves smoothness for the deterministic integer model. [Giacomin and Zamparo](https://arxiv.org/abs/2405.16991) give Gevrey estimates for a different pinning model inside the localized phase. The potential contributions here include an exponentially accurate expansion, a proof of genuine oscillations for every mean with a finite deduction law, the Taylor radii and the sharp Gevrey order at the transition. No worldwide priority or external verification is claimed.

The paper has a self-contained argument and can be assessed independently of the broader study. That study contains significant overlap with earlier fixed-arity work as [documented here](../priority.tex). The companion paper uses neither the inverse spectral construction nor the general inverse-square-root theorem from that study.

## Reproduction and reviews

Run these commands in this directory using TeX Live with latexmk, Python 3.10 or later and SymPy for the second calculation.

~~~sh
out="$(mktemp -d)"
latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$out" paper.tex
python3 ../check-transit.py | diff -u ../transit-checks.txt -
python3 ../check-certificate-independent.py | diff -u ../certificate-independent.txt -
~~~

The first checker uses rational coefficient bounds, directed decimal arithmetic and a logarithm series. The second uses Bernstein positivity, directed dyadic arithmetic, twenty more steps and a different logarithm series. Tested with Python 3.12.14 and SymPy 1.14.0. See the [certificate review](../certificate-review.md) and [Lean source and audit](../formal/transit/README.md). Lean verifies propagation of both barriers under specified hypotheses. The analytic reduction to the orbit, verification of the hypotheses by polynomial signs and rational numerical enclosures are outside Lean.

Internal mathematical audits include [the random deduction proof](multiplier-review.md), [a separate review including high-order matching](random-multiplier-review.md), [analyticity and exceptional means](analytic-review.md), [the unit cost sign and transit review](../phase-extension-review.md), [the unit cost expansion](../allorders-review.md) and [the derivative and three-point comparison](../nonconstant-review.md). The reviews record their scopes and include checks by contributors of other sections. They provide no external peer review.

### Further verification on 26 December 2026

* The path argument in the complex proof has a [Lean formalization](../formal/continuation/README.md) including the first threshold and analytic identity argument under the stated analytic and boundary hypotheses. Neither the complex escape estimates nor the full theorem have been formalized.
* [Derivative bounds](derivatives-review.md) and [the frequency test](bandwidth-review.md) were checked separately. For the extension in the time variable see [complex escape and Picard](picard-review.md), [a separate path check](picard-escape-review.md) and [the radii audit](radius-review.md).
* [Independent development of the interpolation method](interpolation-independent.md) preceded [a review of the modified equation](interpolation-review.md). See also the separate examinations of [the connection with the discrete passage](interpolation-connection-review.md) and [the extrapolation and derivative argument](interpolation-analysis-review.md).
* The response calculation has [a variation audit](response-review.md) and [a separate simultaneous-parameter audit](simultaneous-review.md). The [normal family review](normal-family-review.md) covers the generic obstruction to entire continuation and the physical Taylor radii. It includes work by the proposer of the short generic argument.
* Reviews of the second proof of generic sharpness cover [finite-stage response](sharp-response-review.md), [the probability bound](sharp-generic-review.md) and [the full argument](sharp-analysis-review.md). The second proof uses four independent parameters to control a two-dimensional continuum of physical parameters.

* The [factorial remainder estimate](remainder-review.md) was checked separately. Its reviewer then contributed the exact type and strip proofs. Two other reviewers checked the [transfer of high Taylor coefficients](type-analysis-review.md) and [the formula for short intervals of generation ratios](exact-type-review.md).

Several audits identify the exact source snapshot by checksum. The published versions of interpolation.tex, picard.tex, radius.tex, sharp.tex and simultaneous.tex omit the blank line at the end of the reviewed versions. To reproduce the reviewed checksum of one of these files, for example, use the command below.

~~~sh
(cat interpolation.tex; printf '\n') | sha256sum
~~~

### Location of complex singularities

* The [variation theorem](variation.tex) applies to rational growth factors and to exponential inputs with an atom in the deduction law and all positive exponential moments. It excludes any flat interval in the radius by using the growth of the outgoing orbit across a putative horizontal boundary. See the [review of the argument](variation-enhanced.md), [alternative finite-frequency proof](radius-variation-analysis.md) and [averaging proof and harmonic comparison](line-hits.md).
* The [extension to continuous deductions](line-general.tex) only requires, for the exponential input, all positive exponential moments and $\liminf_{y\to\infty}yQ(y)=0$. This includes laws with finite inverse first moment. See the [second derivation and review](line-general-review.md). The [earlier narrower proof](line-continuous.tex) is preserved separately, outside the master TeX file. A [research note on accumulation of poles](alternate-poles.md) proposes further extensions. The note has not received the same independent review and the paper does not rely on it.
* The [contact theorem](contacts.tex) identifies nearest complex singularities to accuracy $o(n^{-3})$ for centers $p_c+C^2 n^{-2}(1-2\theta/n)$ at all but countably many real phases, including every phase minimizing the radius. See the [separate review](contacts-review.md). It leaves their analytic type open.

## What happens when the groups get large?

The analysis takes the critical limit first. Fix the deduction law with positive essential infimum and fix the input family. Divide the positive multiplier by its integral on one period and think of it as the density of a random location on a circle. As the average number $m$ of children grows, this distribution concentrates around a moving point. Every fixed Fourier coefficient eventually becomes nonzero. With an exponential moment, all coefficients are nonzero together outside a countable set of means.

* In the [lattice case](large-density.tex) let $q$ be one plus the least deduction in lattice units. The width is of order $1/\log m$. The limiting shape, even after recentering and rescaling, depends periodically on $\log_q\log m$. The exponent $\log_m(\max\mathcal H/\min\mathcal H)$ has a [nonconstant periodic asymptotic](contrast.tex) in the same variable. This is a second oscillation, on top of the one in the distance to criticality. The [complex argument](lattice-upgrade.tex) rules out an exact exponential growth law for the limiting two-variable polynomial iteration by magnifying the boundary of its escape region.
* In the [exponential input case](gaussian.tex) the maximum-to-minimum ratio is $m^{1+o(1)}$. If there is an atom at the smallest deduction, magnifying around the maximum gives a Gaussian. More generally the width of a component is $w_m=(\log m)^{-1/2}(\log\log m)^{-1/2+o(1)}$ with the exact definition in the [mixture theorem](mixture.tex). At this width every weak probability limit after translation is the law of a standard Gaussian plus an independent random variable. Convergence is also in total variation.
* A [converse](universal.tex) gives a dense countable intersection of open sets of fixed laws on $[1,2]$, each of which yields **every** such Gaussian mixture along different sequences of means. This is a statement about Baire category. It allows any one unbounded set of available means fixed in advance. At strictly smaller scales no choice of centers gives tightness. At [intermediate scales](scales.tex), any probability distribution can arise as a weak limit. The residual set in that result can depend on the chosen scale function.

For the checks see [growth at large means](large-mean-review.md), [the Gaussian estimates](gaussian-review.md), [the two independent audits](universal-review.md) [of the converse](universal-check.md), [scale changes and the lattice density](scales-review.md), and the [first](lattice-rigidity-review.md) and [second](lattice-argument-review.md) reviews of analytic continuation for the limiting map. These are internal reviews. The source scales.tex uses $s_m$ in place of the reviewed $h_m$ for the observation scale to distinguish it from locations $h_i$.

## Where analytic continuation ends

For the following results assume the cost generating function in lattice units, or the Laplace transform for exponential inputs, is meromorphic on the finite plane. This includes every finite support. There is an open set of complex parameters where the iterates grow geometrically. Add the points where the iteration encounters an isolated pole. The [connected component containing the real supercritical interval](domain-physical.tex) is exactly the maximal domain of meromorphic continuation of the energy. Its boundary is compact, has no isolated points and contains $p_c$. Every neighborhood of every boundary point contains an open set of parameters with bounded trajectories. These prevent continuation even if poles are allowed. In the [proof](domain.tex), the same disk of conditional means forces boundedness at any generation, including for a transform with infinitely many poles.

Under the magnification $p=p_c+C^2 n^{-2}(1-2\theta/n)$ the domains converge in the sense of kernels to the corresponding domain for the outgoing energy $g(\theta)$. Every compact subset of the limiting domain eventually lies inside the rescaled domains. The energies $m^n F(p)$ converge there in the spherical metric, including convergence of local pole counts. Every limiting boundary point is approached by rescaled boundary points. These claims describe the continuation of the supercritical germ. They give no continuation through $p_c$.

### Two ways the Fourier decay can arise

* For lattice inputs put $A(z)=\mathbb E[(z/(d+z))^{Z/d}]$ by continuation. If $\vartheta$ is the least absolute angle among nonzero zeros and singularities of $A$, the [minimum radius](lattice-radius.tex) obeys $(\log m)R_*=\vartheta/\alpha_{\phi_m}+o(1)$. The positive periodic parameter $\alpha$ determines the limiting peak shape. [Counting](hit-density.tex) and [individual locations](lattice-resolution.tex) give the distribution and spacing of the first encounters. [Interchanging limits](two-limits.tex) can give a different rate because zeros of $A$ become regular points of the limiting density.
* For rational generating functions, among the points at the least upper angle the one of largest modulus determines the leading location to error $O(m^{-\eta}/\log m)$ for some $\eta>0$. If this point is a pole, the [pole theorem](nearest.tex) gives one closest conjugate pair modulo one and the individual Fourier coefficients have a polynomial times exponential leading term, with exponentially smaller error at fixed sufficiently large $m$. This covers every fixed lattice cost. A [second encounter](next-hit.tex) can give poles even when the first controlling point is a zero.
* With costs $d$ and $3d$ of fixed strictly positive weights, for all sufficiently large $m$ [the closest conjugate pair](alternating.tex) instead comes from an orbit tending to a cycle of period two. At those points the energy vanishes in a sector with a power law times a periodic function of log distance. Its [Fourier asymptotic](alternating-fourier.tex) has an oscillating factor in $\log k$. For some $\delta>0$ at most $O(N^{1-\delta})$ coefficients with $1\le k\le N$ can vanish.

### Exponential inputs

Fix $z_*=\operatorname{ess\,inf} Z>0$. Let $h_m$ be the derivative of the outgoing time with respect to log position at $\lambda$, as in the [continuous radius theorem](continuous-radius.tex). Then $h_m\sim w_m^2(\log m)/2$ with the exact mixture width $w_m$. With bounded costs the limit of $R_*/h_m$ is the infimum of the absolute arguments of the zeros of the Laplace transform, capped by $\pi$. For arbitrary meromorphic transforms [the formula](spectral-angle.tex) includes a test for the size of the transform in sectors. This gives [the lower limit](sector-order.tex) by growth orders. A [stationary phase example](interior-angle.tex) has a zero-free transform and limit $9\pi/11$, controlled by points with modulus $(\log m)^{1/3+o(1)}$. [Actual closest singularities](actual.tex) approach from a prescribed direction and scale.

The [classification](cluster.tex) concerns the set of limit points as the offspring mean varies continuously to infinity for one fixed law. Every possibility is either a singleton in $[0,\pi/2)$ or a closed nonempty interval in $[\pi/2,\pi]$, allowing a singleton. All possibilities occur. In the second case one can always use a cost with an atom at one, no values below one and a zero-free entire Laplace transform. The peak shapes are Gaussian for every one of those examples. The normalized strip widths can still have different sets of limits.

### Verification of these results

* [Lean source, reproduction and audit](../formal/contrast/README.md) give a different real-variable proof of the implication from constant contrast to exponential growth. The argument does not use periodicity. It assumes the smooth convex growth function and the maximizing property and does not verify the complex obstruction to exponential growth.
* [Continuation](continuation-analysis-review.md), [the physical domain](physical-domain-analysis-review.md) and [a separate domain audit](domain-review.md) address the extension across poles and the obstruction from bounded trajectories.
* The lattice arguments have [a full-period check](full-period-check.md), [a meromorphic extension and Fourier review](lattice-extensions-review.md), [a review of the pole theorem](nearest-review.md), [a separate check including location and cluster sets](nearest-lattice-review.md) and [a second-encounter check](next-hit-review.md).
* The alternating orbit has [an inverse-branch audit](alternating-review.md) and [another examination](alternating-analysis-review.md). The [local expansion and Fourier transfer](alternating-fourier-analysis-review.md) and [contour calculation](alternating-fourier-review.md) were checked separately.
* For exponential inputs see [the scaled radius](continuous-radius-review.md), [the tests and classification](cluster-analysis-review.md) and [sector orders and the stationary phase example](interior-angle-review.md). These reports include internal independent derivations and checks by contributors. The explicit frequency set in cluster.tex is written as eight times the positive integers. The copy of alternating.tex clarifies that the sector radius can depend on $m$, and fixes its coordinate disk before choosing $m$. Some checksums identify the prior wording.

### A change of singularity type within a single two-cost family

Give the lower cost $d$ probability $p$ and the higher cost $4d$ probability $1-p$. Here $p$ denotes a cost weight. For each fixed $0<p<1$ and every sufficiently large offspring mean, the [two closest singularities](lattice-switch.tex) are poles of order four if $p<1/2$. At $p\ge1/2$ they are boundary points where the complex recursion approaches a period-two orbit. The costs in the original random model are always independent draws. It is the complex orbit that alternates. Under weights $p_m=1/2-c/\log m$ the [second oscillation can switch the type infinitely often](switch-window.tex) for an open interval of constants $c$. See the audits of [the fixed weight transition](lattice-switch-analysis-review.md) and [the moving weight window](lattice-switch-review.md).

### Infinitely many transitions at fixed offspring mean

A further result on 26 December resolves the weight interval left open by the preceding comparison. Fix one sufficiently large $m$. As the lower cost weight increases in this interval, the closest upper singularity is reached at successive pole depths $1,3,5,\ldots$. This is the number of further iterations from the chart of the first competing zero. At each transition two poles have the same height. The [depth calculation](pole-depth.tex) keeps the first curvature term uniformly over arbitrarily many iterations. The [ordering theorem](cascade.tex) gives a unique transverse crossing for each neighboring pair. The limiting weight $p_\infty$ is strictly below $1/2$.

The minimum Taylor radius $R_*$ has infinitely many corners. At their accumulation point it has a second-order polynomial approximation with error smaller than the squared distance to that weight. It has no third-order approximation. Approaching from below, its difference from the analytic height of the limiting orbit has order $(p_\infty-p)^2/\log(1/(p_\infty-p))$, with an explicit periodic correction.

* At $p_\infty$ a [sum over approaching poles](tangent.tex) determines individual Fourier coefficients. After removing the exponential rate their sharp size on blocks of frequencies near $N$ is $N^3(N\log N)^{-(4+\gamma)/2}$ with $\gamma=\log m/\log(1/r)$ and $r$ the modulus of the inverse derivative on the limiting cycle.
* The [distribution on short intervals](spectrum.tex) is a sum of complex phases with exactly specified dependence. Its second moment has every harmonic in a phase asymptotic to a constant times $\log(N\log N)$. A [two-variable estimate](smallball.tex) bounds the number of vanishing positive frequencies through $N$ by $o_m(\sqrt{N/\log N})$.
* The [planar distribution](density.tex) has a smooth density for all but at most countably many sufficiently large means. At arbitrarily large means for which $r^2=1/q$ with $q$ integral, its support has Hausdorff and box dimensions exactly $1+1/(4+\gamma)$. Its modulus still has an absolutely continuous law. There is also [a sufficient condition](density-conjugate.tex) for absolute continuity at certain algebraic ratios.

Two reviewers independently recovered the coefficient $(7+10j)/(3\sqrt3)$ before seeing the [depth argument](pole-depth.tex). Their reports are [here](pole-depth-analysis-review.md) and [here](pole-depth-comb-review.md). The [contour](tangent-analysis-review.md) and [distributional calculation](spectrum-review.md) have additional checks. These are internal assessments. To repeat the [numerical diagnostic](check-depth.py) with Python and mpmath, run `python3 check-depth.py | diff -u check-depth.txt -` in this directory. It uses the limiting initial derivatives in a simplified system. It checks the coefficient by an independent finite boundary value calculation, without testing the actual outgoing clock. No result on arbitrarily large depths relies on this diagnostic.

### A transform with a natural boundary

The [natural-boundary theorem](natural.tex) gives infinite Fourier support, the sharp Gevrey constant and the phase-wise Taylor radii for two more classes at every mean with an interior transition. One is a cost generating function with finite convergence radius greater than one and no continuation through any arc on its convergence circle. The other is a Laplace transform with an analogous natural boundary on a vertical line strictly left of zero. Neither assumes boundary continuity. A series supported on powers of two gives explicit examples.

The [generalization](natural-domain.tex) allows poles in the regular region and a compact forbidden region in the conditional-mean plane with regular analytic boundary apart from a set of zero length. It identifies the maximal meromorphic domains and their scaling limit. In this setting every boundary neighborhood has open sets of trajectories entering the forbidden interior at a finite step.

**Why it needs another proof.** An uncountable set of forbidden values can separate a disk. On a putative continuation choose the latest first contact with the boundary in a finite stretch of a trajectory. Then the failure occurs on a regular arc. The next coordinate has a bounded holomorphic graph on one side. If a later contact occurs at every cluster, choose the latest index of the first subsequent contact. Locally this forces a real boundary condition on that graph. If a cluster instead escapes without more contacts, the post-contact energy gives a holomorphic equation. Either would continue the original transform across an arc. An induction for arbitrary complex starting coordinates is essential to exclude an equation that carries no information.

[Reflection](reflection.tex) here is a special case of classical results of Alexander and Becker. Becker and Shiffman also precede the quadratic projection and sheet argument. We include a second [subharmonic proof](reflection-short.tex). See the [source comparison](natural-analysis-review.md), [reflection audit](reflection-review.md), [finite induction and escape checks](natural-prob-review.md) and [domain review](general-natural-review.md). The last audit used countably many exceptional points. The final proof uses the same argument with one-dimensional Hausdorff measure and states the length estimates explicitly. This extension has no Lean verification.
