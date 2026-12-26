# Identical moments and different critical amplitudes in the Derrida–Retaux model

**Research draft, 26 December 2026.** [Paper](paper.pdf) · [Editable master](paper.tex) · [Construction used in Theorem 1](../Constant/README.md) · [Related oscillation results](../Multiplier/README.md) · [Handoff](../HANDOFF.md)

## What can measurements tell us?

Consider a tree on which each group pools resources, pays a cost and passes on the surplus. Every group has a geometric number of children. Near a critical fraction of active leaves, the retained share is exponentially small. Suppose two cost laws agree in **every nonnegative integer moment**. Suppose also that the threshold and the leading exponential are identical. Can the share divided by that exponential still distinguish the laws?

Our proposed answer is yes. In one system the ratio tends to a positive number. In the other it keeps oscillating, with the same average over a period. Even an arbitrarily small relative change of the cost probabilities can produce this difference. The cost laws here have all moments finite and no positive exponential moment.

There is also a way to recover the cost law. Vary the mean resource of an active leaf. Given the upper endpoint of input means allowing an interior transition, the leading exponential rates on any sequence of means approaching that endpoint from below determine the entire law. This is exact identifiability with unlimited precision. We provide no stability bound for noisy data.

## Precise scope

Take independent geometric offspring of mean $m>1$ on the positive integers. Start with a resource active with probability $p$, otherwise zero, and use an exponential active law or a geometric law on positive multiples of $d>0$. Its conditional mean is $s_0$. The independent cost $Z>0$ is on the same lattice in the geometric case. The update and the normalization at an interior transition are

$$X_{j+1}=\left(\sum_{i=1}^D X_{j,i}-Z\right)_+,\qquad F(p)=\lim_{j\to\infty}m^{-j}\mathbb E X_j,$$

$$F(p)=m^{-B}\big(\mathcal H(B)+o(1)\big),\qquad B=C/\sqrt{p-p_c}.$$

The multiplier is positive, real analytic and one-periodic. The normalization fixes the origin of its phase. The deterministic binary recursion is outside the scope of this paper.

* **Theorem 1.** For any $m,d$ (write $d=0$ for exponential input) take the constant-amplitude law from [the companion construction](../Constant/smooth-tail.tex). Fix one of its interior input means. The second law can match all the stated data and any finite list of derivatives of $Q(r)=\mathbb E e^{-rZ}$ at $Q(r^*)=1/m$. Its positive frequencies at that mean can have **exactly any prescribed finite zero set**, including the empty set. For that same second law every positive harmonic can be present simultaneously at every other offspring mean with an interior transition. The matching of the two thresholds, rates and averages is at the selected input and offspring means.
* **Theorem 2.** Local, independent control of finitely many physical Fourier coefficients, thresholds and rates holds at finitely many distinct offspring means. Under the support assumption in Theorem 5 we can preserve any finite list of existing nonnegative integer moments and keep the law unchanged outside a compact set. Under a lower bound on the count probabilities we can preserve the whole moment sequence by a change of infinite support. We can also fix finitely many derivatives of the thresholds and rates in the input mean. The theorem gives local openness and dense first variations. It does not prescribe an arbitrary entire waveform exactly.
* **Theorem 6.** If $L(s)=(m-1)s C(s)^2/\pi^2$, then $L(\sigma^-)=1/\alpha$ with $\alpha=\omega'(\sigma)/2$. For two laws with common endpoint $\sigma$ and $\alpha$, the first difference $b x^j$ of their update functions $\omega(\sigma+x)$ at $x=0$ produces the first difference $b x^j/(2\alpha)$ of $L(\sigma+x)$. Here $j\ge2$. The update is analytic at this point even when positive moments of the cost diverge. This proves the reconstruction claim under only a finite logarithmic moment.

## Proof and verification

1. [Time coordinates](charts.tex), [analytic construction](trial.tex) and [passage estimates](passage.tex) derive the leading asymptotic. The exact reversed recursion has the same local form as the forward recursion. Preservation of $ds\wedge dh/h$ gives $C^2=\pi^2 p_c v_0'(s_0)/\alpha$, where $v_0$ is the incoming time. Thus the rate and this derivative cannot be prescribed independently.
2. The [outgoing response](constrained.tex) is an exact weighted sum over all integer translates of time. For distinct means the accessible transform arguments form nested intervals. This allows changes on successive intervals to prescribe smooth first variations, before approximation by transforms of signed measures. The [incoming response](incoming.tex) uses two consecutive arguments above each critical root. Their two vectors are independent after one backward step.
3. [Changes preserving all moments](moments.tex) use a generating function flat at one, multiplied by polynomials. Its coefficients decay sufficiently quickly for the positive count envelope in the companion construction. [The final argument](generic.tex) handles the exact constraints along with a continuum of other means by a finite-dimensional rank argument and Baire category.
4. [Reconstruction](inverse.tex) uses the reverse chart to all finite orders. The diagonal coefficient survives in the product of displacement and clock derivative. The calculation uses asymptotic series without assuming their convergence.

Build with `latexmk -pdf -halt-on-error paper.tex`. Theorem 1 uses the separately proved existence theorem from [the constant-amplitude paper](../Constant/paper.pdf). The other results are derived here. [Lean verification](formal/README.md) covers the determinant, the transverse limit under explicit hypotheses and the independence of two impulses. It leaves the analytic construction and the main theorems outside the formalization.

**Internal audits.** [Blind assessment](controls-blind.md) · [Response checks](constrained-review.md) · [Analytic review](control-analysis.md) · [Approximation and rank review](control-comb.md) · [Probability review](control-prob.md). The first reports concern a 15-page version before the inverse result. Their qualifications about the selected transition, prefix length, support and nonnegative moments were incorporated. These are reviews by members of the research team. Neither external review nor worldwide priority has been established.

**Inverse theorem checks.** [Analytic audit](control-inverse.md) and [symbolic review](control-series.md). Run `bash verify.sh` with a standard Python 3 installation, with assertions enabled. The [rational example](series.py) checks degrees 2 through 8 using the reversed equation. The [formal polynomial calculation](jet_check.py) uses independent indeterminates over the rationals through degree 12. It compares the forward logarithm of substitution to the reversed clock equation, checks both compositions with the triangular inverse and specializes to the exactly soluble quadratic flow. [Output with reconstruction formulas](jet_check.txt) and [rational example output](series.txt) are supplied. These checks are finite. The all-orders proof is in the manuscript.

## Relation to earlier work

* [Alsmeyer, Hu and Mallein](https://arxiv.org/abs/2502.02991v2) obtain leading logarithms in geometric models. [Hu, Mallein and Pain](https://arxiv.org/abs/1811.08749v2) obtain a constant equivalent in continuous time. The [constant-amplitude study](../Constant/README.md) gives additional references for embedding and oscillations in branching processes.
* Moment-preserving changes are classical. See [Stoyanov](https://doi.org/10.1239/jap/1082552205) and [Ostrovska and Turan](https://arxiv.org/abs/1808.03086v2), in particular Theorem 2.1 for support on a geometric progression. In this argument the count is on all positive integers. The proposed contribution is simultaneous control of the critical data and Fourier spectrum under exact moment constraints and recovery of the law from a sequence of rates.
* [Earlier draft in this project](../Multiplier/README.md) gives the periodic asymptotic and generic nonvanishing without these constraints. The analytic trial orbit and parts of the real passage proof are reused here. The longer study contains the results on Gevrey order and complex domains. The pairs above carry no assertion of differing Gevrey orders.
