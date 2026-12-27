# Full Gaussian-mixture projected convex-order dichotomy, already in the plane with three equal weights

AI-assisted research manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed. Priority provisional.

## 1. Exact source and prior

Olivier Guéant, *Convex Order Beyond Dimension One: Projection Tests, Counterexamples and Gaussian Mixtures*, arXiv:2610.07404v1, 5 Oct 2026, https://arxiv.org/pdf/2610.07404. Theorem 4 establishes that for a centered Gaussian compared with a mixture of two centered Gaussian components, the projected one-dimensional convex order is equivalent to full multivariate convex order in every finite dimension, including singular covariance matrices. His concluding §4 printed p27 explicitly asks whether the equivalence persists with n≥3 components and how the answer depends on dimension, without proposing a conjecture. This is the exact question answered here. The earlier general symmetric non-Gaussian counterexamples and failure of gauge functions are prior and do not answer this special Gaussian-mixture question.

Jourdain–Pagès, *Convex comparison of Gaussian mixtures*, arXiv:2410.07958, https://arxiv.org/pdf/2410.07958, J. Multivariate Anal.209 (2025),105448, DOI10.1016/j.jmva.2025.105448, Theorem1.1 and Remark1.8 supply the necessary directional covariance inequality (1.7) equivalent to scalar convex comparison, even under scalar translations preserving mean, and sufficient multivariate Gaussian block condition (1.5). Both are prior. A genuine failure of centered multivariate convex comparison despite (1.7) therefore also separates (1.7) from the sufficient block condition, which is not the sole new claim.

Important close prior: Eren Ercan, *Translation-robust Gaussian convex order without Gaussian block realization*, Hexagon 2612.05368v1 (21 Dec 2026), https://hexagonmath.org/pdf/2612.05368v1, primary abstract and Proposition3.1, demonstrates centered and all-translations comparisons for a symmetric planar equal-weight configuration of three directions, while block realization fails below a different threshold. In that equiangular configuration the centered comparison actually holds at the projected threshold √3. We do not claim a new separation of all-translations multivariate comparison from the block condition. Instead our planar geometry uses three non-equally separated directions and a nonhomogeneous convex test, yielding actual centered failure even with equal weights. This is distinct from Ercan's result. The author's separate three-dimensional candidate Gueant-Jourdain-Pages-Gaussian-Mixture-Projected-ConvexOrder-Open-MultipleComponents-Sharp-ThreeComponents-AllDimensionsGE3-PositiveDefinite-Counterexamples-Review-20261227.md used a homogeneous infinity-norm test and left d=2 open; current planar result closes the remaining dimensional case and does not count a second named solution.

Current exact arXiv ID repo search against blakestone-x/math returned zero before freeze; direct LeftToSolve GitHub issues and PR searches exact 2610.07404 likewise zero. Conventional current author/planar/three-component queries and indexed Hexagon/AIProofWatch searches found the source and the above distinct Ercan work, no exact counterexample. Direct WRS/full archive coverage unavailable; this is a provisional priority screen, not proof of novelty.

## 2. Theorem

For every d≥2, every integer n≥3, and every prescribed strictly positive probability weight vector (p_i)_{i=1}^n, there are positive definite distinct covariance matrices A_i on R^d such that N(0,I_d) is below Y=Σ_i p_i N(0,A_i) in convex order after every scalar linear projection, but not in multivariate convex order. Already d=2,n=3 and equal component weights suffice. In fact an even finite convex piecewise-linear function explicitly separates the centered distributions.

Consequently the universal implication from all projected convex comparisons to full convex comparison for a Gaussian and a mixture of n centered Gaussians holds precisely when d=1 or n≤2. For d=1 this is tautological. For n=1 it is the standard Gaussian covariance-order criterion (projection test implies Loewner order and add independent Gaussian noise); n=2 is Guéant's prior Theorem4. We prove failure for every remaining pair, including arbitrary prescribed positive weights.

## 3. Planar construction with three arbitrary weights

Use independent standard normal coordinates X=(Z_x,Z_y). Write c₀=E|Z|=√(2/π)<1. Let p₀,p_+,p_->0 sum to 1. Put

t=p₀/2 ∈ (0,1/2),  θ=2 arctan t ∈ (0,π/2),  a=tan θ=2t/(1−t²).

Define unit vectors

v₀=(1,0), v_+=(cos θ,sin θ), v_-=(cos θ,−sin θ),

and positive weighted scales

w₀=t,  w_+=w_-=1/(2 sin θ).

The starting singular covariance matrices for the three components are

A_j⁰=(w_j/p_j)² v_j v_j^T, j∈{0,+,−}.

Thus component j is distributed as (w_j/p_j)Zv_j. Note w_j, not the individual mixture variance, is the coefficient entering projected comparison.

### All linear projections are ordered

For any unit direction u, the weighted sum of component projected standard deviations is

h(u)= t|u·v₀| + (|u·v_+|+|u·v_-|)/(2 sin θ).

We prove h(u)≥1 on the unit circle. At each direction perpendicular to one of the v_j the value equals 1. At u perpendicular to v₀, this gives 2 sin θ/(2 sin θ)=1. At u perpendicular to v_+ or v_-, the value equals t sin θ + |sin(2θ)|/(2 sin θ)=t sin θ+cos θ=1, using t=tan(θ/2) and 0<θ<π/2. The negative directions are identical by absolute values.

Between successive perpendicular directions, parameterize u=(cos φ,sin φ). Each dot product has fixed sign throughout that interval, so h(φ) is a fixed linear combination of sin φ and cos φ and satisfies h''=−h. Because h≥0, it is concave throughout the interval, extending continuously to endpoints; hence h≥the smaller endpoint value 1. The perpendicular directions are distinct because 0<θ<π/2; this also covers all wrap intervals. By homogeneity h(u)≥||u|| for every u∈R².

For completeness, a centered scalar Gaussian of standard deviation σ is below a finite centered Gaussian scale mixture with scales s_j and weights p_j in convex order iff σ≤Σp_j s_j. Necessity uses absolute value. Sufficiency follows by convexity and monotonicity on [0,∞) of H_f(s)=E f(sZ) for each scalar finite convex test: convexity pointwise then expectation, symmetry of Z implies evenness and hence monotonicity. Jensen over component scales finishes. For general integrable extended expectations use finite maxima of affine minorants and monotone convergence after subtracting an affine lower bound. Thus h(u)≥||u|| establishes every projected convex order in this planar construction.

### The nonhomogeneous convex test

Define f(x,y)=max(|y|, a|x|−1). This is finite even convex, nonnegative, Lipschitz with Euclidean constant L=max(1,a), and deliberately nonhomogeneous. A homogeneous even planar convex test cannot accomplish this (every centrally symmetric planar compact convex body is a zonoid and the associated support functions are representable as nonnegative integrals of absolute linear functionals); we do not use this classical fact in the proof.

Define the standard half-normal hinge H(b)=E[(|Z|−b)_+], strictly positive for every finite b≥0 and decreasing in b.

On v_±, a|cos θ|=sin θ, so for every scalar r,

f(rv_±)=sin θ |r|.

Their combined weighted expectation is (w_++w_-) sin θ c₀=c₀, independently of either weight. On v₀, f(rv₀)=(a|r|−1)_+. Its weighted expectation is

p₀ E[(a t |Z|/p₀−1)_+]=a t H(p₀/(a t))=a t H(2/a).

Thus the starting mixture expectation is exactly

E f(Y⁰)=c₀+a t H(2/a).                   (1)

For the source, since max(A,B)=A+(B−A)_+,

E f(X)=c₀+E[(a|Z_x|−1−|Z_y|)_+].

Conditional on Z_x, the function of |Z_y| here is convex, so Jensen over its independent value gives

E f(X) ≥ c₀+E[(a|Z_x|−1−c₀)_+]
        =c₀+a H((1+c₀)/a)
        ≥c₀+a H(2/a).                    (2)

We used c₀<1 and H decreasing. Comparing (1) and (2) gives the strictly positive finite gap

E f(X)−E f(Y⁰) ≥ a(1−t) H(2/a)>0.        (3)

This is an exact analytic witness for every p₀∈(0,1), not a numerical optimization or asymptotic regime.

## 4. Positive definite covariances and explicit equal-weight rational margin

Replace A_j⁰ by A_j=A_j⁰+εI₂ for any ε>0 sufficiently small. Projected standard deviations all increase, so every scalar comparison persists. Couple by adding independent √ε G to each singular component, with G standard planar Gaussian. Since f is L-Lipschitz and E||G||₂≤E(|G₁|+|G₂|)=2c₀,

E f(Y^ε)≤E f(Y⁰)+2Lc₀√ε.

Choose 0<√ε<a(1−t)H(2/a)/(4Lc₀). The perturbation uses less than half the strict gap (3). All matrices then positive definite and pairwise distinct since their original rank-one directions differ and common εI₂ does not change that distinction. The exact bound supplies an existence choice in general weights without requiring numerical precision.

**Explicit equal-weight example.** With p₀=p_+=p_-=1/3, t=1/6, a=12/35, cos θ=35/37 and sin θ=12/37. All directions and covariance entries are rational, since w₀=1/6 and w_+=w_-=37/24. The singular covariance matrices are

A₀⁰=(1/4) diag(1,0),
A_±⁰=(1/64) [[1225, ±420],[±420,144]].

Check w_±/p_±=37/8, multiplying v_±v_±^T cancels 37²; correct positive definite perturbation is εI₂ with ε=10^−30. The separating test is f(x,y)=max(|y|,(12/35)|x|−1). Its Lipschitz constant is 1.

Here a(1−t)=2/7 and 2/a=35/6. From the half-normal density c₀ e^(−z²/2), integrating over 6≤z≤7 gives

H(35/6)≥(c₀/6)e^(−49/2)>c₀/(6·3^25),

using |z|−35/6≥1/6 and e<3. Thus unperturbed gap >c₀/(21·3^25). Added noise cost ≤2c₀·10^−15. Since 42·3^25=35,586,121,596,606<10^15, the gap stays strictly positive. This supplies an explicit strictly positive rational covariance perturbation with a rigorous rational margin; all parameters and proof inequalities are exact, despite the intentionally conservative bound.

For a much less extreme perturbation with unequal weights, one may also take p₀=9/10, p_±=1/20, θ=π/3, w_j=1/√3, f=max(|y|,√3|x|−2). Then exact mixture c₀+H(9/5), source Jensen lower c₀+√3H((2+c₀)/√3)>c₀+√3H(9/5). Since √3>5/3, this threshold inequality follows from c₀<1. From integrating over [2,5/2], H(9/5)≥(c₀/10)e^−25/8>c₀/810; hence source gap >c₀/1215. Noise ε=10^−8 gives cost ≤2√3·10^−4 c₀<0.0004c₀ < gap. This optional robust numerical margin is not needed for equal-weight validity.

## 5. Every component count and dimension, arbitrary weights

For n≥3 partition labels into three nonempty groups and define p₀,p_+,p_- as their combined weights. Assign every label in a given group its base covariance A_j⁰, obtaining exactly the three-component mixture law. Then use distinct positive ε_i bounded above by a common sufficiently small ε as in Section4. The weighted expectation increase is at most Σ_i p_i 2Lc₀√ε_i≤2Lc₀√ε, hence the strict gap remains, and the projected order only strengthens. The resulting covariance matrices can all be made distinct: within groups choose different scalar perturbations; between groups any possible matrix equality excludes at most one pairwise scalar difference, so finitely many forbidden choices can be avoided. In particular the theorem genuinely covers n equal weights without any repeated covariance requirement.

For d>2 append an independent standard Gaussian in the extra d−2 coordinates to both source and every mixture component. A scalar projection is now the original planar projection plus independent centered Gaussian noise with the same law on both sides; scalar convex order is preserved by such convolution. The convex test depending only on first two coordinates still separates strict expectations. All covariance matrices remain positive definite and distinct in every dimension. Source covariance is exactly I_d, and no whitening step is required.

These proofs classify all dimensions and component counts, with prior Guéant theorem supplying the positive two-component branch. The negative result also holds under every prescribed positive weight vector, and already for three exactly equal weights and rational positive definite matrices in dimension two. It does not assert that every choice of covariances violates convex order, that multivariate translated tests pass, or that the exact strength of failure is optimal. No external contact or public edits.