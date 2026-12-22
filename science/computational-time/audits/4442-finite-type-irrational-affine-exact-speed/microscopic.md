# Finite-type irrational affine lattice: polynomial renewal, derivative reward and terminal occupation

Dec22. New frontier beyond audited periodic and bounded-density results. Work in dimensionless coordinate X with β>1 fixed, physical coordinate (lnβ)X; iid bounded nonempty families, finite real jump support δ∈a+ℤ, support-difference gcd1 after fixing spatial unit. Tilted pδ=EΣ_child β^δ normalized centered variance σ²>0. Assume a irrational of finite Diophantine type: for constants c_a>0,τ<∞, ||k a||≥c_a |k|^-τ for all nonzero integers k. Both signs occur. This proves unselected analytic gates at polynomial rates, not selected speed.

## 1. Two ladder atoms and a Diophantine Fourier gap

Strict ascending ladder J of centered bounded Q walk supported (0,R], finite a.s. by oscillation/recurrent crossing (standard centered nondegenerate real walk). Let positive supported jump P=a+i_+ and negative q=a+i_-; their integer parts differ. One ladder atom j1=P from first positive jump. Another atom j2=q+nP, n minimal positive integer with q+nP>0, from path first q then n copies P (all partial sums≤0 before last). Both atoms positive probability, j2≤P. Their ratio
 θ=j2/j1 = n+1 + (i_-−i_+)/(a+i_+)
is irrational and finite-type: if |m θ−k|≤1 with m large, write q'=m(n+1)−k, so q' has magnitude comparable m (constant det nonzero), and
 |q' a+(q'i_++m(i_-−i_+))|=|mθ−k| |a+i_+|≥c |q'|^-τ.
Thus ||mθ||≥c' m^-τ (small m finite).

Let fhat(z)=E e^{-zJ}, entire bounded on vertical strips. For large |t| choose integer m,n' nearest t j1/(2π),t j2/(2π); |m| comparable |t|. If both phase distances to 2πℤ were small, their difference implies ||mθ||≤C max(dist1,dist2). Therefore at least one ≥c|t|^-τ, and because both J atoms have positive weights,
 Re(1−fhat(it))≥c (1+|t|)^-2τ for |t|≥t0.
Away0 compact imaginary axis no zeros (two atom irrational ratio); near0 1−fhat(z)=m_J z+O(z²), m_J=EJ>0. For T large, choose ε_T=c0 T^-2τ small; bounded J gives |fhat(z)−fhat(it)|≤C|Re z|. Thus rectangle |Im z|≤T, −ε_T≤Re z≤ε_T has no zeros except simple0; vertical line −ε_T and horizontal ±T satisfy |1−fhat(z)|≥c T^-2τ. Near0 use analytic local simple root, away compact gap, high t Diophantine. This is substitute for density exponential strip. Same argument both signs of walk (reverse affine shift −a finite-type).

## 2. Polynomial quantitative renewal interval discrepancy and overshoot CDF

Renewal measure U=Σ_{n≥0} Law(J1+...+Jn) locally finite: pick j0>0 with P(J≥j0)>η, binomial lower tail bounds P(sum≤T0) summably in n. Laplace transform 1/(1−fhat(z)) for Re z>0. For smooth compact supported real test f and h≫1, U*f(h) continuous, weighted L¹ Laplace transform fhat_test(z)/(1−fhat(z)). Along Re z=η=1/h, denominator |1−fhat(η+it)|≥1−E e^-ηJ ≥cη. Thus transform L¹ for smooth f, inversion pointwise.

Choose T=h^θ0, θ0=1/(4τ) (τ≥1 by Dirichlet; any smaller positive works), ε_T=c0 T^-2τ, η=1/h≪ε_T. Shift central contour |t|≤T to Re z=−ε_T, pole residue (∫ f)/m_J. Upper/lower horizontal at ±T. For f support [−A,A], integration by parts m times gives |fhat_test(z)|≤C_A |z|^-m ||f^{(m)}||_1 on these strips; trivially ≤C_A||f||_1. Therefore:
 left vertical error ≤C e^-ε_T h T^{2τ+1} ||f||_1 (decays e^-c√h);
 horizontal error ≤C T^-m ||f^{(m)}||_1 since length ε_T+η and denominator ≥c T^-2τ;
 original vertical tails |t|>T ≤C h T^{1-m} ||f^{(m)}||_1.
No density or Riemann-Lebesgue of ladder law required; test smoothing supplies integrability. Choose smoothing width ω=h^{-θ0/2}. For intervals [u,v]⊂[-A,A], sandwich indicator by smooth f± with supports [−A−1,A+1], integrals differing from length by O(ω), derivatives ||f^{(m)}||_1≤C_{m,A}ω^-m. Take m large fixed so all contour errors O(ω). Positivity of U gives uniformly bounded offsets/open-closed endpoints
 U([h+u,h+v])=(v−u)/m_J+O_A(h^-η0), η0=θ0/2>0.
Sign of test interval reflected (convolution h−s) irrelevant. In particular atom U({h})≤Ch^-η0.

Overshoot O_h for strict crossing >h has renewal representation for CDF y≥0:
 P(O_h≤y)=∫_{s≤h} U(ds) P(h−s<J≤h−s+y).
Only s∈[h−R,h] contribute. In variable t=h−s integrand F_J(t+y)−F_J(t), bounded variation ≤2 uniformly y, so interval discrepancy and Stieltjes integration bound errors O(h^-η0) uniformly y. Limit m_J^-1 ∫_0^R P(t<J≤t+y)dt=E min(J,y)/m_J, equilibrium residual overshoot O with continuous density P(J>y)/m_J. For non-strict crossing ≥h, discrepancy at exact renewal h ≤U({h}) (each path hits at most once), so same bound. Consequently
 sup_y|P(O_h≤y)−P(O≤y)|≤C h^-η0,
 V(h)=h+E O_h=h+c_w+O(h^-η0), b(h)=Eβ^-O_h=C+O(h^-η0),
 c_w=EJ²/(2m_J), C=(1−Eβ^-J)/(lnβ m_J).
V=0 below/equal0, b(x)=β^x there. Exact killed lower-depth harmonic for reverse P follows centered first-step overshoot, with ≥ convention. V increasing by Wald renewal crossing count (index E finite by binomial bound), V≥h and bounded excess. As h↓0, O_h→J a.s. and boundedly, V(0+)=m_J,b(0+)=Eβ^-J. Distributional continuity of u_B at min will be important separately.

## 3. Killed-bin Green and a quantitative Poisson-boundary lemma

For centered bounded real Q killed at ≥H, integrated visits to unit bin [x,x+1] below H ≤C(1+(H−x)_+), uniformly initial site. Force k steps each ≥a1>0 of positive probability with k a1>2. On event either killed or position y≥x+2. Then optional centered position between x+1 and H gives chance upper before lower≥1/(H+R−x−1), successful event no further bin visits after k steps (return to x+1 counts as failure, no density assumption). Group visits into attempts separated by k steps; geometric bound, ≤k visits/attempt. Reverse/lower analogous. Endpoint bins crossing H handled by same force or truncation.

Let real measurable f locally bounded, f(x)=o(x) right, and (P−I)f=e(x) for large x, |e(x)|≤C(1+x)^B e^-ηx, P reverse count-tail shift −δ. For T sufficiently large and x>T, stop reverse walk at exit (T,B0), optional conditional martingale gives f(x)=E f(X_exit)−EΣ e(X_n). Stopping integrable by bounded centered nondegenerate quadratic exit estimate or fixed runs. Lower-killed bin Green bounds absolute forcing before lower exit uniformly any x by CΣ_{j≥0}(j+1)sup_{[T+j,T+j+1]}|e|≤C(1+T)^B e^-ηT. Upper exit probability≤C(x−T+R)/(B0−T), contribution f(B0+O(R))o(B0) vanishes B0→∞ fixed x. Lower exit a.s. by oscillation, bounded lower boundary value. Monotone/dominated convergence gives
 f(x)=E f(T−O_{x−T})+O((1+T)^B e^-ηT).
In particular f bounded on whole right using one fixed T. If f has uniformly bounded variation on all right intervals [T−R,T] (or uniformly Lipschitz), overshoot CDF rate from §2 and Stieltjes imply
 f(x)=E f(T−O)+O((x−T)^-η0+(1+T)^B e^-ηT).
Compare any x,x'≥2T and choose T=min(x,x')/2 large. Thus f converges to constant at polynomial rate O(x^-η0) (or smaller exponent).

## 4. Derivative reward without phase

Killed D_n^H=Σ_{paths<H} β^X V(H−X) exact martingale mean V(H). Parent variance≤C β^{2x}(d+1)^2, integrated unit-bin visits ≤C β^-x(d+1) by many-to-one and Green, so L² limit D^H with E square≤V(H)^2+Cβ^H. Full W_n→0 by killed survival mean→0 and finite global max (Ville contact≤β^-H). Monotone V and nested kills →D^H increasing, all sufficiently high H limits equal full derivative 𝒟=limΣ(−X)β^X since overshoot excess bounded and W_n→0. Positive a.s. by branching equation and family nonempty mean>1, killed mean>0. Tail P(𝒟>x)≤C/x by H=logβ x and killed second moment/contact.

p_D(s)=1−Ee^-s𝒟; H=logβ1/s killed Taylor gives p_D(s)/s=logβ1/s+O(1). Conditional branch product gives p_D(s)=Σ pδ β^-δ p_D(sβ^δ)−ε(s), 0≤ε≤Cs²(1+ln1/s)^2. Let r(x)=β^x p_D(β^-x)−x bounded, recurrence (P−I)r=β^x ε(β^-x) exponentially small. Uniform Lipschitz: q(s)=p_D(s)/s=∫ e^-sy P(𝒟>y)dy, derivative wrt x=logβ1/s bounded ≤(lnβ)s∫ y e^-sy min(1,C/y)dy≤C. Thus r'(x) bounded. Poisson lemma ⇒r→r∞ at polynomial rate. Log reward from integral kernel:
 E ln(1+s𝒟)=s logβ1/s+s γ+O(s(1+ln1/s)^-η0),
 γ=r∞−∫_0^∞ e^-z logβ z dz.
Split z≤s^-1/2 (argument depth≥half) and exp tail; no arithmetic phase.

## 5. Terminal threshold and weighted interval intensity polynomial

g_{h,n}=β^hP(M_n≥h), U_h=Σ g. Mallein terminal upper/lower and tilted Hoeffding early-time split, exactly general integer proof, valid real h: U_h=O(ln h)=o(h), bounded positive lower via n~A h²; negative h summed unscaled ≤C(1+|h|)β^{-2h/3}, positive delay tail ≤C(1+h+ln M)/√M. Conditional union recursion for h>R gives (P−I)U_h=E_h≤C(1+h)β^-h. Poisson first step gives U_h bounded on right. Uniform BV on bounded right intervals: β^-h U_h is nonincreasing all-time terminal tail; multiplied by increasing β^h, variation on [T−R,T]≤C_R using bounded U (product bound or Stieltjes derivative). Thus Poisson lemma yields U_h→D_*>0 at O(h^-η0), bounded all large h. No need density of tip law; may be dense countable atoms in affine case.

Weighted tip measure A(dm)=Σ_n E[β^{M_n}1_{M_n∈dm}]. On half-open [h,h+Δ), exact tail integration formula (tail ≥, excludes right atom):
 A([h,h+Δ))=U_h−U_{h+Δ}+lnβ∫_h^{h+Δ} U_x dx
 =D_* lnβ Δ+O_A(h^-η0), uniformly bounded Δ. Thus local continuum weighted tip intensity despite exact fixed-time affine lattice. Endpoint atoms O(h^-η0) from shrinking interval or threshold jump. This is the real-height ingredient for seam integral, not compatible subset sum (irrational time compatibility has at most one n for exact h).

Microscopic analytic gate complete independent selected law, pending fresh audit. Primary Mallein arXiv:1605.08292 same assumptions; finite-type hypothesis quantitatively used twice (ladder spectral gap and later selected phase). No claim for Liouville a (qualitative renewal may still hold but uniform rates not shown here).