# All-order max-norm stability and convergence for the midpoint L1 compact fractional heat scheme

**Current verification status (26 December 2026):** two separate cold mathematical audits passed. Original exact audit source SHA256 `119d98a6a6a84d38706fd1ad42ce417fb852ca00fbbe577b9218863576fdd538`; only status and tiny editorial notation corrections, no proof change. External acceptance and priority provisional.

26 December 2026. Two independent cold mathematical audits have passed. Source Ahmed S. Hendy and Jorge E. Macías-Díaz, *A discrete Grönwall inequality and energy estimates in the analysis of a discrete model for a nonlinear time-fractional heat equation*, Mathematics 8 (2020) 1539, DOI 10.3390/math8091539, direct https://www.mdpi.com/2227-7390/8/9/1539 (Eqs7–9, 11, 17, 25–29, Theorem3 and §Conclusions). Source explicitly leaves 0<α<log(3/2)/log3≈.369 unresolved for its midpoint modified-L1 compact Crank–Nicolson scheme. Prior original linear method Karatay–Kale–Bayramoglu, Fract Calc Appl Anal16 (2013) 892–910 is credited; source 2020 is nonlinear explicit extrapolation, and restriction comes from newest weight no longer monotone. The result here is full max-norm stability and convergence under source smooth solution and Lipschitz reaction assumptions for every fixed 0<α<1, not just scalar or spatial L². Source Eq17 has an unspecified ghost value u^{-1} at k=0, and Eq7 needs the natural empty-history interpretation there; we use u^{-1}=u^0 and justify consistency under source smoothness. No changed method at later steps. Current live repository DOI token math8091539 search zero; conventional exact source/phrase searches found source, authors' 2021 multi-term followup still retaining alpha threshold, 2025 modified L1 Schrödinger work with a distinct quadrature/startup, and general discrete Grönwall work (also different schemes); no matching exact all-order result. Classical generating-function/completely monotone integral and Fourier multiplier estimates credited; priority provisional, no accepted correction claim.

## 1. Statement and exact scheme
Let h=L/M, τ=T/N, D_h=negative standard central second difference on interior Dirichlet nodes i=1,...,M−1, and B_h=I−(h²/12)D_h. On all nodes the source compact averaging is [1,10,1]/12; on homogeneous interior perturbations with zero boundary it is exactly B_h. Define
a_0=(1/2)^{1−α}, a_j=(j+1/2)^{1−α}−(j−1/2)^{1−α}, j≥1,
σ=τ^{−α}/Γ(2−α).
This is the exact Eq25–29 convention, including a_0 alone at k=0. At each step k≥0 the source scheme is
\[
B_h \sigma \sum_{j=0}^k a_{k-j}(u^{j+1}−u^j)
=−K D_h(u^{k+1}+u^k)/2
+B_h f_k(3u^k/2−u^{k−1}/2)
\]
written with homogeneous boundary or perturbations; general prescribed Dirichlet values enter as known endpoint terms in the untruncated averaging and difference matrices. Here f_k applies f(x_i,t_{k+1/2},.) componentwise, and u^{-1}=u^0 is the specified startup. K,L,T positive fixed. f uniformly Lipschitz in solution component with constant L_f, as source Theorem3. All statements can be read for global Lipschitz or Lipschitz on common solution bounds, with standard small-error bootstrap in local case. No h–τ coupling.

The theorem: for any two solutions with identical prescribed boundaries and respective initial data, max_{0≤k≤N}||u^k−v^k||∞≤C||u^0−v^0||∞; more generally an additive residual forcing of max norm R gives C(||initial difference||∞+R). Constant may depend on α,K,L,T,L_f, not on meshes. If exact C^{6,2} solution in source sense (mixed derivatives needed for consistency) and sufficiently smooth f with bounded time derivative on solution range, solution of scheme satisfies max pointwise error ≤C(h^4+τ^{2−α}). Thus open low-α range solved, including the source's requested norm. Matrices invert at each step: B_h is positive definite, D_h nonnegative, commute, so σ a_0 B_h+(K/2)D_h positive definite, with known RHS from previous levels and prescribed endpoints.

## 2. Temporal symbol: positive-real structure for every α

Define A(z)=∑_{j≥0}a_j z^j for |z|<1. Let \zeta=(1−z)/(1+z), mapping disk to right half-plane. We show F(\zeta)=2σ \zeta A((1−\zeta)/(1+\zeta)) is of the form
\[
F(\zeta)=c_0\sigma\zeta+\sigma\int_{0}^{1}\frac{\zeta}{\zeta+b}\,d\mu(b),\quad c_0>0,\quad \mu\ge0\text{ finite}.       (1)
\]
This is a positive complete-Bernstein representation; proof explicit. Write a_j=(1−α) times integral of t^{−α} over [j−1/2,j+1/2] for j≥1, and a_0 over [0,1/2]. Use t^{−α}=Γ(α)^−1∫_0∞v^{α−1}e^{−vt}dv. For each v>0 set q=e^{−v/2}∈(0,1). The generating function of exponential interval integrals (before common positive weight (1−α)v^{α−1}/Γ(α)) is
A_v(z)=(1−q)/v + (q^−1−q)q² z/[v(1−q²z)].
Algebra with z=(1−ζ)/(1+ζ) yields
A_v(z)=a(v)+ c(v)/(\zeta+b(v)),
a(v)=(1−q)²/[v(1+q²)]>0,
c(v)=2(q^−1−q)q²/[v(1+q²)²]>0,
b(v)=(1−q²)/(1+q²)∈(0,1).
Indeed first term at ζ=∞ is A_v(−1), and the remaining numerator is constant. Integrating by positive Laplace weight and multiplying 2σζ gives (1). Integrability: a(v)=O(v) near0 and O(v^−1) at∞, c(v)=O(1) near0 and O(e^−v/2/v) at∞; weighted integrals finite for 0<α<1. Exchange for |z|<1 justified by absolute power-series sum with positive integrable coefficient bounds; after Möbius substitution integrand also uniformly dominated on compact ζ in right half-plane. Push c(v) weighted measure under b(v), giving finite μ. In particular F nonzero with Re F>0 on right half-plane.

For any ζ with Re ζ>0, each term ζ/(\zeta+b) and ζ has argument between 0 and arg ζ (or between arg ζ and0 if negative). Their directions in sector width≤π/2 imply
\[
|F(\zeta)|\ge c F(|\zeta|),\qquad |\zeta F'(\zeta)|\le C F(|\zeta|)\le C' |F(\zeta)|.     (2)
\]
For first inequality rotate sector midpoint, each real part at least 1/√2 of modulus, and |ζ/(\zeta+b)|≥|ζ|/(|ζ|+b). For second, derivative ζ/(ζ+b) gives b/(ζ+b)^2, so |ζ|b/|ζ+b|²≤2 |ζ|/(|ζ|+b) by |ζ+b|≥(|ζ|+b)/√2. Linear term identity. Constants harmless.

For 0<s≤1 real, z=(1−s)/(1+s)∈[0,1), a_j≥c_α(j+1)^−α by mean value. Thus A(z)≥c(1−z)^{α−1}: for z≥1/2 sum terms j≤floor(1/(1−z)), use z^j≥constant (log z≥−2(1−z)), and sum powers ≥c (1−z)^{α−1}; for z≤1/2 use a0. Therefore F(s)≥cσ s^α for s≤1. For s≥1, F(s)≥c0σ s by positive linear term. Combining (2) and (1+z)/2 relation, define D(z)=σ(1−z)A(z)=(1+z)F(\zeta)/2. Then
\[
|D(z)|\ge c_\alpha\sigma |1−z|^\alpha,
\qquad \frac{|(F(\zeta(z)))'|}{|F(\zeta(z))|}
\le \frac{C}{|1−z||1+z|}.                           (3)
\]
For first inequality, if |\zeta|≤1, then |1+z|≥1 because |1−z|≤|1+z| and sum≥2; |D|≥cσ |1−z|^α|1+z|^{1−α}≥cσ |1−z|^α. If |\zeta|≥1 then |1−z|≥1 and |D|≥cσ |1−z|≥cσ |1−z|^α. Derivative follows (2) and \zeta' =−2/(1+z)^2. Also |A'/A|≤C/(|1−z||1+z|) by A(z)=F(\zeta)/(2σ\zeta). The quantity J(z)=1/|1−z|+1/|1+z| dominates reciprocal product up to factor1/2 because sum of distances≥2. Thus no monotonicity of newest L1 weight required.

## 3. Uniform max-norm spatial resolvent
Let P_h=K B_h^−1 D_h, positive compact Laplace operator. For every complex s with Re s≥0, s≠0, prove
\[
\|s(s+P_h)^{-1}\|_{\ell^\infty\to\ell^\infty}\le C, 
\quad \|P_h(s+P_h)^{-1}\|_\infty\le 1+C.           (4)
\]
Constant uniform h, s. This elementary spatial estimate is needed because scalar L² eigenmode estimates alone would not prove source max norm. Extend any homogeneous Dirichlet vector on grid (u0=uM=0) to odd 2M-periodic vector by reflection about zero and M, preserving sup norm. On periodic sequence central second difference is convolution and restricts to original odd subspace; compact B_h also preserves odd sector and invertible there. Let θ discrete Fourier angle, q(θ)=4sin²(θ/2), m(θ)=1−q(θ)/12≥2/3. The continuous periodic multiplier whose grid samples give s(s+P_h)^−1 is
R(θ)=u m(θ)/(u m(θ)+q(θ)), \quad u=s h²/K.
For Re u≥0, |u m+q|≥(|u|m+q)/√2≥c(|u|+q). For |u|≤1, q≍θ² on [−π,π] and |q'|≤C|θ|, so
|R|≤C |u|/(|u|+θ²), \quad |R'|≤C |u||θ|/(|u|+θ²)^2,
where derivative numerator exactly −u q' because m'q−mq'=−q'. Squaring and integrating with θ=|u|^{1/2}v gives ||R||_{L²}≤C |u|^{1/4}, ||R'||_{L²}≤C |u|^{−1/4} (the integrals of (1+v²)^−2 and v²/(1+v²)^4 finite). For |u|≥1 both L² norms bounded by same denominator (derivative actually decays). Parseval and Cauchy–Schwarz split Fourier coefficients into |j|≤J and >J:
\[
\sum_j |\widehat R_j|
\le C (\sqrt{J}\|R\|_2+J^{-1/2}\|R'\|_2).
\]
Take integer J≍|u|^−1/2 if |u|≤1, otherwise J=1. This is bounded C uniformly. Absolute Fourier series therefore defines on 2M-periodic grid a sum of shift operators with total ℓ∞ norm≤C, with sampled multiplier R and identical resolvent. Restrict odd subspace to original interior Dirichlet vectors. This proves first (4), second from identity P_h(s+P_h)^−1=I−s(s+P_h)^−1. In particular resolvent norm ≤C/|s| and its square ≤C²/|s|². No positivity of compact diffusion semigroup asserted; the max-norm bound handles complex parameter directly.

## 4. Causal generating operators and coefficient estimates in max norm
For linear equation with arbitrary time vector forcing b^k
σ∑ a_{k-j}(e^{j+1}−e^j)+P_h(e^{k+1}+e^k)/2=b^k,
define operator analytic functions on disk
\[
H(z)=[D(z)I+(1+z)P_h/2]^{-1}
=\frac{2}{1+z}[F(\zeta)+P_h]^{-1},
\quad
P(z)=H(z)[\sigma A(z)I+P_h/2].
\]
Invertibility inside disk follows Re F>0. Finite-grid matrices commute. Let H_n, P_n Taylor coefficients. Generating equation for E(z)=∑_{n≥0} e^n z^n, B(z)=∑_{k≥0} b^k z^k is E(z)=P(z)e^0+zH(z)B(z); true as formal power series from multiplying step equations by z^k and observing ∑(e^{j+1}−e^j)z^j=[(1−z)E−e0]/z. This gives exact convolution at index n, no infinite-data convergence assumption.

By (3),(4), uniformly in spatial grid,
\[
\|H(z)\|_\infty\le C\sigma^{-1}|1−z|^{−\alpha},
\quad
\|H'(z)\|_\infty\le C\sigma^{-1}|1−z|^{−\alpha}J(z).
\tag{5}
\]
For derivative differentiate 2/(1+z) times resolvent, use square bound (4) and F'/F relative bound (3). Also
\[
\|P(z)\|_\infty\le C J(z),\qquad \|P'(z)\|_\infty\le C J(z)^2.        (6)
\]
Indeed σ|A| ||H||≤C/|1−z| directly from resolvent; ||P_h H||≤C/|1+z| directly from (4). Differentiate P=σ A H+P_h H/2. For first term use |A'/A|≤CJ, σ|A| ||H'||≤C J/|1−z| (same derivative argument), and for second term use differentiated resolvent with P_h factor and product bound (4), giving C J/|1+z|. All constants independent h, τ, K.

For n≥1 apply Cauchy coefficient formula to analytic H' or P' on radius r=n/(n+1)≥1/2. Since r^{−(n−1)}≤e, and |1−r e^{iθ}|≍(1−r)+|θ| for θ∈[−π,π] (and analogous for plus near π), (5) yields
n||H_n||≤Cσ^−1∫_{−π}^\pi |1−r e^{iθ}|^{−α} J(r e^{iθ}) dθ
≤ Cασ^−1[(1−r)^−α + log(1/(1−r))+1]≤ Cασ^−1 n^α.
The first term from θ near0, second from θ nearπ where |1−z|≥constant, elsewhere bounded; log n≤Cα n^α. Likewise (6) gives n||P_n||≤C ∫J²≤C n. At n=0 use values H(0),P(0)=I from definitions (or bounds). Therefore
\[
\|H_n\|_{\infty\to\infty}\le C_\alpha\tau^\alpha(n+1)^{\alpha-1},\qquad
\|P_n\|_{\infty\to\infty}\le C_\alpha,\quad n\ge0.       (7)
\]
This is the full max-norm stability and causal forcing kernel control for the unusual midpoint quadrature, with all α. It also implies the corresponding ℓ² bound by identical argument with spectral resolvent, but not needed.

## 5. Nonlinear stability and convergence without discrete-weight positivity
For solutions with same Dirichlet boundary, homogeneous error e difference satisfies the above linear memory equation with forcing b^k=f_k(extrap of u)-f_k(- extrap of v) with the actual arguments 3u^k/2−u^{k−1}/2 and likewise v, plus any difference of residual after B_h^-1. Since endpoint error and endpoint reaction differences vanish (identical prescribed boundary history including startup), compact averaging cancels under B_h^-1 on interior. Uniform B_h^-1 max norm≤3/2 by row diagonal dominance (diag 10/12, off sum≤2/12). Thus
||b^k||∞≤L_f[(3/2)||e^k||∞+(1/2)||e^{k−1}||∞]+(3/2)R
where R is max norm of pre-inversion additive residual, and e^{-1}=e^0 from startup. Causal E formula and (7) give
||e^n||∞ ≤ C||e^0||∞+
C τ^α∑_{k=0}^{n−1}(n−k)^{α−1}[2L_f max(||e^k||∞,||e^{k−1}||∞)+(3/2)R].
Use exponentially weighted maximum M_N=max_{0≤n≤N} exp(−γ nτ)||e^n||∞. For k≥1 both past norms ≤M_N exp(γ kτ), similarly k=0 ghost initial equal. Estimate
τ^α∑_{j≥1} j^{α−1}e^{−γ jτ} = τ∑_{j≥1}(jτ)^{α−1}e^{−γ jτ} ≤ ∫_0∞ t^{α−1}e^{−γ t}dt =Γ(α)γ^{−α}
by monotone decreasing integrand and right Riemann sum. Choose fixed γ large so 2L_f CΓ(α)γ^−α<1/2. For residual forcing one may use same bound or unweighted partial sum O(T^α); initial term harmless. Then M_N≤C||e0||∞+CR+M_N/2, hence max time norm ≤C_T(||e0||∞+R). This proves source stability in full spatial max norm for all α and no temporal-step monotonic coefficient requirement. It does not claim original stated scalar Grönwall inequality valid as written: its positivity proof depends on a0≥a1, and this method instead controls actual scheme directly.

## 6. Consistency and startup
For exact C^{6,2} solution and smooth reaction, source Lemmas1–3 estimate |R_i^{k+1/2}|≤C(h^4+τ^{2−α}) for k≥1 using compact spatial Taylor, midpoint CN and second-order explicit extrapolation. For completeness temporal Caputo quadrature at t_{k+1/2} integrates slope of linear time interpolants on each past interval and over current half-interval; on current half slope error O(τ) and fractional kernel mass O(τ^{1−α}), giving O(τ^{2−α}). On past full intervals slope error has zero mean, so subtract a constant kernel value; bound by O(τ) times kernel variation times τ, sum variation telescopes/derivative integral ≤C τ^{−α}, giving same O(τ^{2−α}). This works all α. Spatial error compact h^4 and time midpoint diffusion/explicit extrapolation O(τ²) are source Taylor estimates, uniform when mixed derivatives bounded and f Lipschitz. Exact solution boundaries make homogeneous error, as above.

Literal Eq17 refers to u^{-1} at k=0 without defining it; using u^{-1}=u0 is legitimate second-order reaction startup under the stated smooth-data assumptions. Indeed for each x,
D_t^α u(x,t)=u_t(x,0)t^{1−α}/Γ(2−α)+O(t^{2−α})
by C² time Taylor inside Caputo integral. The source PDE RHS K u_xx+f(x,t,u) is C¹ in time with bounded derivative under stated mixed regularity and smooth f, and vanishes at t=0 by continuity of LHS, hence O(t). Dividing by t^{1−α} gives u_t(x,0)=0. Therefore u(x,τ/2)=u(x,0)+O(τ²), so constant ghost extrapolation at first step also gives reaction truncation O(τ²). The empty-history Caputo quadrature at k=0 is simply σ a0(u^1−u^0), and same time/spatial consistency estimates hold. Initial data exact; use max-norm residual stability with e0=0 to deduce requested O(h^4+τ^{2−α}) pointwise convergence. For merely nonsmooth solutions and singular initial derivative, no such convergence order asserted, though Lipschitz scheme stability remains. Other appropriately accurate startup methods may also be used, but unspecified ghost data cannot be silently arbitrary.

## Scope
The method directly resolves the source's explicitly left low-order regime for the same modified L1-Crank–Nicolson compact nonlinear scheme, under source smoothness/Lipschitz assumptions and natural specified startup, and simplifies the entire α range. Does not establish unrelated scalar fractional Grönwall inequalities or nonsmooth-solution rate; no claim for other spatial operators/meshes without proving suitable resolvent. Classical positive-real/CBF transforms, Fourier coefficient estimates, Dirichlet odd extension, Cauchy and exponentially weighted Volterra estimates are standard mathematical techniques. Prior status provisional; no accepted erratum, hardware performance or external peer review. Independent cold audit requested.
