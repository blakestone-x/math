# Gaussian nonlocal heat: literal threshold factor-two correction and true finite-time critical class

Two independent cold mathematical/source audits passed on the frozen proof, with the indicated bibliographic correction and explicit prior attribution. Companion to the separately frozen compact-support critical conjecture disproof; not an extra conjecture resolution count.

## 1. Exact source and prior

Brändle, Chasseigne, Ferreira, *Unbounded solutions of the nonlocal heat equation*, CPAA 10 (2011) 1663–1686, DOI 10.3934/cpaa.2011.10.1663, https://www.aimsciences.org/article/doi/10.3934/cpaa.2011.10.1663; exact accessible arXiv primary https://arxiv.org/pdf/1001.2541v2 (v2, 25 February 2010; pp19–20 for the Proposition and Theorem). Version 1 does not contain these numbered Gaussian statements. Eq. (5.5) fixes normalized Gaussian J_γ(y)=(γ²/π)^(d/2) exp(−γ²|y|²), i.e. coordinate variance 1/(2γ²). Proposition 5.10 claims regular kernel logarithmic leading constant γ in r√log r with O(r) error at each t. Theorem 5.11 gives γ as growth threshold; (ii) asserts immediate nonexistence for β>γ, (iii) asserts finite-time blowup at data exp[γr√log r+O(r)]. Introduction Theorem 1.2 is γ=1. Proposition 5.10 and Theorem 5.11(ii), (iii) as printed in this accessible preprint are false; clause (i) is true but nonsharp. Source proof of Proposition5.10 prints an extra power of c(γ) in the normalized n-fold Gaussian formula and, more decisively, invokes Lemma5.9 (lower bound for |x|<n) at n≈γr/√log r<r, outside its range. Journal landing metadata confirmed, exact typeset PDF unavailable, author's ResearchGate upload prints the same Gaussian Proposition and normalization; do not claim independently checked journal typeset edition.

Mandatory prior: A. Grigor'yan, Yu. Kondratiev, A. Piatnitski, E. Zhizhina, *Pointwise estimates for heat kernels of convolution-type operators*, Proc. LMS 117 (2018) 849–880, DOI10.1112/plms.12144, https://arxiv.org/pdf/1707.06709 (latest v2), Theorem2.1(4), Eq.(2.5), fixed γ=1/2 normalization, already establishes correct leading coefficient in joint large-time superlarge-space range. Their §2.3 Eq.(2.29)–(2.31) explicitly uses the identical scalar saddle equation and correct leading factor. Their §2.2 Eq.(2.24)–(2.25) contains exact Cramér-like rate at |x|/t fixed. Credit both prior scalar mechanism and leading coefficient; neither is asserted new. Their stated main asymptotics are t→∞; the theorem below gives exact fixed-positive-time asymptotic including prefactor, resolves the 2011 source initial-growth claims and gives the true finite-time critical growth scale and horizon.

Additional mandatory direct priority (hypercube lane located; independently confirmed primary PDF): W. Wang, E. Barkai and S. Burov, *Large Deviations for Continuous Time Random Walks*, Entropy 22 (2020), 697, DOI10.3390/e22060697, https://arxiv.org/pdf/2005.13174, Eqs.(7)–(11) derive the identical one-dimensional fixed-time Gaussian Lambert-W rate and prefactor for standard normal jumps, and Eq.(15) writes the discrete saddle. Scaling x to √2 γ x reproduces exactly our d=1 formula (1), including prefactor. Their Eq.(10) describes the earlier expression, so our d=1 fixed-time formula and leading constant are prior, not a first claim. The present proof supplies direct positive-series lattice Laplace rigor, all-dimensional prefactor, and a source-specific initial-growth classification from higher-order expansion. The same formula implies the displayed rate expansion in d=1, so it too is prior-derived; novelty scope is corrected PDE growth/radius and all-d extension, not the saddle.

Search exact source 1001.2541 live repository returned no existing path before this research program. Current exact source/P5.10 and title search found original, plus the above prior; no direct fixed-time high-order growth classification found. Special archive exact identifier searches as parent. Priority provisional; no external verification.

## 2. Exact fixed-time Gaussian kernel

Let r=|x|→∞. Fix t>0 and define w>0 and m>0 by

w+(1/2)log w=log(γr/t),      m=γr/√w=t e^w,

equivalently w=(1/2)W(2γ²r²/t²). Set F*=m(2w−1)=2γr√w−γr/√w. Then the regular kernel satisfies

ω(x,t) = e^(−t) (γ²/π)^(d/2) m^(−d/2) (1+2w)^(−1/2) exp(−F*) (1+o(1)).          (1)

The error is uniform on t in compact subintervals of (0,∞).

Proof. Normal Gaussian convolution gives exactly J_γ^{*n}(x)=(γ²/(nπ))^(d/2)exp(−γ²r²/n). Insert source Eq.(2.2):

ω=e^(−t)(γ²/π)^(d/2)sum_{n≥1} n^(−d/2) t^n/n! exp(−γ²r²/n).

Let F(z)=z log(z/t)−z+γ²r²/z. It is strictly convex since F''(z)=1/z+2γ²r²/z³. F'(m)=0 precisely at the stated m, γ²r²/m²=w. F(m)=F*. By Stirling each summand equals [1+O(1/n)](2π)^(-1/2)n^(-(d+1)/2)e^(−F(n)), uniformly n→∞ (and absolute comparability for all n≥1).

The central normal width is s=(F''(m))^(-1/2)=sqrt(m/(1+2w))→∞. On |n−m|≤s log m, Taylor F(n)=F*+(n−m)²/(2s²)+o(1) uniformly: throughout m/2≤z≤2m, |F'''(z)|≤Cw/m², and (w/m²)(s log m)^3=O(log³m/sqrt(wm))→0. Also n/m=1+o(1) uniformly. The lattice Gaussian sum over that window is s√(2π)(1+o(1)) by Riemann sums even for fractional m. This gives precisely prefactor in (1).

On m/2≤n≤2m outside window, F''≥cw/m, so F(n)−F*≥c'(n−m)²/s²; its sum is bounded by O(m)e^(−c'log²m) times e^(−F*), negligible relative to the central polynomial prefactor. On n<m/2 strict convexity and the same second-derivative bound from m/2 to m give F(n)−F*≥cwm; there are O(m) terms. For n>2m, F(2m)−F*≥cwm and F'(2m)=log(2m/t)−w/4=3w/4+log2. Convexity bounds all farther terms by a decaying geometric sequence, again negligible. Constants may be chosen uniformly on compact t-sets since m→∞, w~log r uniformly. This proves (1). In particular, logω=−F*+O(log r), uniformly on such t-sets.

## 3. Correct high-order logarithmic kernel

Put L=log r, l=log L, c=log(γ/t), D=c−l/2. The saddle equation gives w=L+D−D/(2L)+O(l²/L²), by direct substitution and derivative 1+1/(2w)≥1. Expanding square roots gives, uniformly for t in compact positive intervals,

F*(r,t)
= 2γr√L − (γ/2)r l/√L + γ(c−1)r/√L
  − (γ/4) r D²/L^(3/2) + O(r l³/L^(5/2)).              (2)

To verify the cancellation: 2γr√w contributes γr D/√L and at next order −γr(D/2+D²/4)/L^(3/2), while −γr/√w contributes −γr/√L +γr D/(2L^(3/2)), leaving −γr D²/(4L^(3/2)). Remainders follow from Taylor on w/L→1. O(log r) kernel log prefactor is negligible even relative to r/L^(5/2) for large r. In particular the leading coefficient is 2γ (consistent with GK PZ 2018 γ=1/2 large-time leading 1 after scaling), contrary to the 2011 printed γ.

## 4. Exact growth classes and true corrected blowup horizon

Let f≥0 locally bounded measurable. All spatial asymptotics below are uniform in direction and f=e^{h(r)} for large r when 'exact' is specified; bounded modifications near zero do not matter. For continuous f solution is classical. The convolution series u=e^(−t)f+ω_t*f is minimal, all nonnegative solutions coincide at strict interior times by the positive Duhamel argument; in unbounded-support case use Tonelli pointwise or source Prop2.5 strong nonnegative weak solutions with all iterated terms locally integrable from repeated positivity. Root existence can equivalently be checked from ω_t*f.

(a) If f(x)≤C exp[αr√L] for large r with α<2γ, there is global nonnegative solution. If f(x)≥c_0 exp[αr√L] with α>2γ there is no nonnegative solution at any positive time. This follows immediately from (1)–(2), with log kernel-tail shift by bounded x of order O(√L) (proved below). All original Theorem5.11(iii) data are strictly subcritical even with O(r) perturbation, hence global. Choose α=3γ/2 for a direct counterexample satisfying the original (ii) but giving global solution.

(b) At actual leading exponent 2γ, define

h_{a,b}(r)=2γr√L + a r l/√L + b r/√L.

If a<−γ/2, all finite t have solution; if a>−γ/2, no positive time has nonnegative solution. If a=−γ/2, the maximal open time horizon is

Tc=γ exp[−1−b/γ].                                      (3)

Indeed h−F* has leading sign (a+γ/2)r l/√L if nonzero, otherwise (b−γ(log(γ/t)−1))r/√L. Polynomial radial volume cannot change either integrability sign. An additional o(r/√L) in log f leaves open-interval horizon unchanged.

At the exact critical h=h_{−γ/2,b} (or log f=h+O(log r)), t=Tc is divergent and there is genuine pointwise blowup as t↑Tc. At equality, (2) gives h−F*=(γ/4)r D²/L^(3/2)+O(r l³/L^(5/2))~(γ/16)r l²/L^(3/2)>0, overwhelming the log kernel prefactor and polynomial volume. Positive monotone convergence of e^t u (the series has nonnegative terms) implies divergence from below. For general o(r/√L) perturbation the exact endpoint need not diverge; no claim. For example, an additional −a' r l²/L^(3/2) with a'>γ/16 reverses sign and yields convergence at Tc while preserving the open horizon; a'<γ/16 gives divergence. Hence the true finite-time critical class differs from source in both leading coefficient and second-order logarithmic correction.

(c) At actual 2γ threshold with added linear term b r, b<0 gives global existence, b>0 immediate nonexistence, and b=0 exact leading alone gives immediate nonexistence because the kernel has positive (γ/2)r l/√L residual in its logarithm. This further disproves any naive substitution of 2γ for γ in the original (iii) with arbitrary O(r) ambiguity.

Proof of analytic PDE assertion. At bounded spatial x, |x−y| differs from |y| by ≤M. The saddle value F*(r,t) has derivative 2γ²r/m=2γ√w at stationary m (differentiate F(m(r),r), F_z=0), hence difference O_M(√log r). The prefactor in (1) has log O(log r). Thus kernel integrability/divergence signs hold uniformly over bounded x. For existence on any t<Tc take a larger finite T still below Tc; by monotone Poisson coefficients all series at t≤T converge and are locally bounded uniformly because ω_T(x−y)f(y) is dominated outside a ball by an integrable radial function independent of x in compact sets. Continuous f yields each term continuous by dominated convergence (Gaussian translates, tails controlled by subquadratic f). For t in a strictly smaller compact interval, time derivative series including shifted indices converge locally uniformly using the larger T: n(t/T)^(n−1) bounded. Convolution J*u interchanges with the series by Tonelli for f≥0, and is exactly the index shift, finite by same derivative bound. Therefore u_t=J*u−u including t=0. For noncontinuous f initial data, strong local L1 follows similarly. Nonexistence for t>Tc or at a divergent endpoint follows from every nonnegative solution being at least its Picard partial sums at every t (or a.e. for weak solutions by Prop2.5). The positive uniqueness proof uses R_n(t)≤(t/T)^(n−1) v(T) exactly as in companion; unbounded support is no obstacle for nonnegative integral solutions because all terms are well-defined by Tonelli and bounded by v at positive future time. No unrestricted signed uniqueness assertion.

## 5. Priority and scope

This is a rigorous source-specific correction to accessible original preprint and an explicit initial-growth threshold theorem. The correct leading Gaussian saddle/rate mechanism is prior GK PZ 2018, and the exact d=1 fixed-time Lambert-W rate and prefactor are prior Wang–Barkai–Burov 2020. Do not claim first discovery of factor 2, one-dimensional saddle, or its implied expansion. Distinct all-dimensional prefactor and direct lattice proof, and actual source initial-data critical radius and endpoint classification. Both independent cold reviews and root direct source check confirmed the mathematical proof and precise versioned preprint statements. No physical implementation or experiment claim. The compact support theorem remains a separate literal source conjecture answer; the Gaussian assertions are a source-correction companion, not additional conjecture count.
