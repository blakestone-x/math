# Actual continuous Lévy-walk crossing: exact transform and sharp persistence constants at every fixed starting distance

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [formal-audit.md](formal-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 64a905165d73a63308f419bdc26a4809fbf97e7dc8cc33961e2e1b7ec15c9d35. Historical candidate wording describes the pre-audit state. Prior literature explicitly credited; research priority remains provisional. No external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate mathematical theorem, 26 December 2026. Independent cold and prior audits required. Primary Roberto Artuso, Giampaolo Cristadoro, Mirko Degli Esposti, Georgie Knight, “Sparre-Andersen theorem with spatiotemporal correlations,” Physical Review E 89 (2014), 052111, DOI 10.1103/PhysRevE.89.052111, arXiv:1401.5685, https://arxiv.org/pdf/1401.5685. Source Eq(12) gives a generalized ladder transform for arbitrary iid displacement/time-cost pairs, Eq(13) its symmetric-cost specialization, and §final paragraph printed p5 explicitly leaves continuous velocity-model crossing scaling with displacement/time correlations (in particular the bona fide Lévy walk) as an open question. Their endpoint-arrival transform for symmetric cost T=|X| and its exponents are prior. We prove actual traversal-time asymptotics with exact constant, not just an endpoint bound or a density exponent.

Later V. V. Palyulin, G. Blackburn, M. A. Lomholt, N. W. Watkins, R. Metzler, R. Klages, A. V. Chechkin, “First passage and first hitting times of Lévy flights and Lévy walks,” New J. Phys.21 (2019), 103028, arXiv:1910.05539, DOI10.1088/1367-2630/ab41bb, §§3–4 printed pp7–8, defines actual crossing from fixed distance and predicts/numerically observes the finite/infinite-mean scaling exponents, citing Artuso et al. as [105] for analytical derivation. Their cited Eq(13) concerns completion of the whole crossing flight, whereas the actual crossing uses only a fraction; we distinguish precisely these random variables below. Their exponent observations are not new here. Giona et al. arXiv1909.04604 (2019), §§5–6, offers an age-equation representation and related first-passage computations, not these exact constants. The classical Spitzer ladder identity, stable laws, Karamata theorem, and ladder renewal decomposition are credited below. No assertion of a pointwise density asymptotic, arbitrary temporal dependence, physical experiments, or aging initial preparation.

## 1. Model and theorem

Let X_i be iid real random variables with a nonatomic symmetric law, so P(X_i=0)=0 and every S_n=Σ_{i=1}^n X_i has no atoms. They describe the signed flight lengths in a one-dimensional genuine Lévy walk: each flight moves linearly at fixed speed v>0 in the sign of X_i, for duration |X_i|/v; successive flights concatenate without rests. At time zero the walker starts at -a, with fixed a≥0, and begins a fresh flight. Define the first continuous passage time τ_a=inf{t≥0:position at t>0}, with crossing interpreted as the infimum of entrance into the open positive half-line (for a=0, a positive initial direction gives τ_0=0). Let N_a=inf{n≥1:S_n>a} be the first positive endpoint above a. Each N_a is almost surely finite: at zero the symmetric Sparre-Andersen identity gives survival probability binom(2n,n)4^-n→0, then successive ascending ladder heights are iid strictly positive by strong Markov and their sum diverges.

Write X_- = max(-X,0), X_+=max(X,0). For s>0 define
\[
\delta(s)=1-Ee^{-2s X_-/v}=\tfrac12(1-Ee^{-2s|X|/v}).
\]
This lies in (0,1/2) and decreases to zero as s↓0. Let H=S_{N_0}>0 be the first strict ascending ladder height, let H_j be iid copies, and define the ordinary ladder renewal function
\[
U(a)=\sum_{j\ge0}P(H_1+\cdots+H_j\le a),\quad U(0)=1.
\]
It is finite for each fixed a.

**Theorem.** For every such length law the exact transform of actual continuous crossing at zero is
\[
1-Ee^{-s\tau_0}=\sqrt{\delta(s)}\exp[-D(s)],
\quad
D(s)=\sum_{n\ge1}{1\over n}E\left[e^{-(2s/v)\sum_{i\le n}X_{i,-}}\left(1_{\{S_n>0\}}-\tfrac12\right)\right]. \tag{1}
\]
The exact formula for any fixed a is given in §4 below.

Assume additionally that δ(s) is regularly varying at zero with index α∈(0,1]. When 0<α<1, let A,B be independent positive standard α-stable variables, Ee^{-zA}=e^{-z^α}; put
\[
I_\alpha=\frac{\alpha}{4}E|\log A-\log B|,
\qquad K_\alpha=e^{-I_\alpha}.
\]
This is finite and strictly positive, and 0<K_α<1. Set I_1=0, K_1=1. Then
\[
\boxed{P(\tau_a>t)\sim
{U(a)K_\alpha\over\Gamma(1-\alpha/2)}\sqrt{\delta(1/t)},\quad t\to\infty.}\tag{2}
\]
In particular if E|X|=μ<∞, δ(s)∼μs/v, so
\[
P(\tau_a>t)\sim U(a)\sqrt{\mu/(\pi v t)}.
\]
If P(|X|>x)∼x^{-α}L(x) for 0<α<1, then by the ordinary Laplace-tail relation δ(s)∼2^{α-1}Γ(1-α)(s/v)^α L(v/s) (slow variation absorbs factor 2), and (2) gives
\[
P(\tau_a>t)\sim
\frac{U(a)e^{-I_\alpha}\sqrt{2^{\alpha-1}\Gamma(1-\alpha)}}{\Gamma(1-\alpha/2)}(vt)^{-\alpha/2}\sqrt{L(vt)}.
\]
For borderline α=1, if the truncated mean ℓ(x)=E(|X|∧x) is slowly varying (whether converging to a finite mean or diverging), the standard Abelian formula gives δ(s)∼(s/v)ℓ(v/s). Hence (2) is U(a) sqrt(ℓ(vt)/(π v t)); for tail c/x this is U(a) sqrt(c log(vt)/(π v t)). The critical slowly varying correction is included, not suppressed.

## 2. Actual crossing identity and tilted classical ladder transform

On each flight the trajectory is monotone. Thus no positive crossing can occur in flights preceding N_a, and the N_a-th flight is positive, with exactly a-S_{N_a-1} units traversed by the first passage. All negative flights prior to that are fully traversed, none partly. At the crossing the net displacement is exactly a, so positive distance traversed equals negative distance plus a. Dividing total distance by v gives the pathwise identity
\[
\tau_a=(a+2\sum_{i=1}^{N_a}X_{i,-})/v. \tag{3}
\]
The last full flight's negative component vanishes. For a=0 and X_1>0 this gives zero, consistent with open-half-line convention; otherwise monotonicity and no exact endpoint equalities identify strict crossing almost surely. No explosion of flight times: iid positive |X| with a positive chance of exceeding a fixed epsilon have divergent partial duration sums.

Classical Spitzer strict ascending ladder identity: for iid nonatomic real increments with law F and N the first strict positive partial sum, and 0≤z<1,
\[
1-E z^N=\exp\{-\sum_{n\ge1}z^n P_F(S_n>0)/n\},\tag{4}
\]
taking z^∞=0. This is the standard generalized Sparre-Andersen factorization behind source Eq(12), not a new theorem. Apply it to the probability law tilted by cost,
\[
dF_s(x)={e^{-2s x_-/v}\over 1-\delta(s)}\,dF(x),\qquad z=1-\delta(s).
\]
The tilt keeps nonatomic increments, but is asymmetric; no symmetric-cost formula can be applied directly. The event {N=n} is determined by the first n increments. By product change of measure and (3),
\[
E e^{-s\tau_0}=\sum_{n\ge1}E[e^{-(2s/v)\sum_{i\le n} X_{i,-}};N_0=n]=E_{F_s} z^{N_0}.
\]
Similarly z^n P_{F_s}(S_n>0)=E[e^{-(2s/v)Σ X_-}; S_n>0]. Split this expectation as half its unrestricted mean plus the signed difference in (1). The mean is z^n, and Σ z^n/n=−log(1−z)=−log δ(s). Equation (4) therefore yields (1). Series absolutely converges for each s>0 because the tilted weights' total mean z^n decays geometrically. This avoids possible conditional-probability notation ambiguities in source Eq(12), and works even though the cost assigned to positive flights is zero.

## 3. Sharp small-s limit of the signed term

Write δ=δ(s), and
\[
d_{n,s}=E[e^{-(2s/v)Σ X_{i,-}}(1_{S_n>0}-1/2)].
\]
By unweighted symmetry E(1_{S_n>0}-1/2)=0, hence
\[
|d_{n,s}|\le\tfrac12\min\{1-(1-δ)^n,(1-δ)^n\}
\le\tfrac12\min\{nδ,e^{-nδ}\}.\tag{5}
\]
We show that for any sequences s↓0, n=n(s) with nδ(s)→y∈(0,∞), the d_{n,s} converge to an explicit function d(y). Consider the nonnegative vector
\[
(A_{n,s},B_{n,s})=((2s/v)Σ X_{i,+},(2s/v)Σ X_{i,-}).
\]
For u,w≥0 its joint Laplace transform is exactly
\[
E e^{-u A_{n,s}-w B_{n,s}}=[1-\delta(us)-\delta(ws)]^n,
\]
with δ(0)=0: only one of X_+, X_- is nonzero and their laws are equal. Regular variation implies this tends to e^{-y(u^α+w^α)}. For α<1 this identifies the limit y^{1/α}(A,B), independent stable components of the stated normalization; convergence in distribution follows by the continuity theorem for multivariate Laplace transforms of nonnegative random vectors. Since standard positive α-stable variables have continuous densities (their characteristic function modulus decays as exp(−cos(πα/2)|t|^α)), the equality A=B has probability zero. The bounded test (x,z)↦e^{-z}(1_{x>z}-1/2) has discontinuities only on that null diagonal, giving
\[
d_{n,s}\to d_α(y)=E[e^{-y^{1/α}B}(1_{A>B}-1/2)].
\]
When α=1 the joint limit is deterministic (y,y), so do not invoke that discontinuous test. Instead B_{n,s} converges in probability to y, e^{-B_{n,s}}→e^{-y} in L¹ by boundedness. Since the unweighted sign has mean zero for every n, subtract e^-y inside expectation to conclude d_{n,s}→0. This is why the borderline infinite-mean case is included without a finite-mean LLN assumption.

Riemann sum control without hidden uniform local limits: define step function for u>0 using n=ceil(u/δ), f_s(u)=d_{n,s}/(nδ). Its integral on ((n−1)δ,nδ] is d_{n,s}/n, hence integral over u is D(s). For fixed u>0, nδ→u so f_s(u)→d_α(u)/u (zero for α=1). From (5), |f_s(u)|≤1/2 everywhere, and additionally ≤ e^-u/(2u) for u≥1 since nδ≥u. The latter functions form an integrable dominating envelope. Thus D(s)→0 for α=1, and for α<1
\[
D(s)\longrightarrow I=\int_0^\infty {dy\over y} E[e^{-y^{1/α}B}(1_{A>B}-1/2)].\tag{6}
\]
This signed integral is finite by domination, and has the positive log-distance representation. Let σ=1_{A>B}-1/2, mean zero. Substitute y=r^α in (6) and subtract e^-r inside the expectation:
\[
I=\alpha E[\sigma\int_0^\infty (e^{-rB}-e^{-r})\,dr/r]
=-\alpha E[\sigma\log B].
\]
Fubini is legal because the integral of the absolute exponential difference equals |log B| by the elementary Frullani integral. For completeness E|log B| finite: P(B>x) ≤(1-e^-1)^-1(1-e^{-x^-α})=O(x^-α) from the Laplace transform; P(B<1/x)≤e E e^{-xB}=e e^{-x^α}, x≥1. Integrating on logarithmic scale proves finiteness. Symmetry gives E[sign(A−B)log A]=−E[sign(A−B)log B]. The difference equals E|log A−log B|; consequently
\[
I=-\frac{α}{2}E[\operatorname{sign}(A-B)\log B]=\frac{α}{4}E|\log A-\log B|=I_α>0.
\]
Strict positivity follows from independent nondegenerate laws. By (1), 1−E e^{-sτ_0}∼K_α sqrt δ(s). This proof not only obtains the power exponent but identifies exact correction to the symmetric endpoint-cost calculation.

## 4. Any fixed starting distance by marked ladder renewal

Let (H,A)=(S_{N_0}, 2Σ_{i≤N_0} X_-/v); here the letter A in this section is the nonnegative cost of one ladder segment, not the stable variable earlier. At successive strict ascending ladder epochs, the height differences and their corresponding costs have iid copies of this joint law by the strong Markov property of iid increments. Define the finite subprobability height measure
\[
\mu_s(dh)=E[e^{-sA};H\in dh],\quad k(s)=\mu_s((0,∞))=Ee^{-s\tau_0}.
\]
Let Y_j cumulative ladder heights (Y_0=0), J_a first j≥1 with Y_j>a; its original endpoint index is N_a. Using (3) and ignoring the deterministic a/v term initially,
\[
G_s(a):=e^{sa/v}Ee^{-s\tau_a}=\sum_{j\ge0}\int_{[0,a]} \mu_s^{*j}(dh)\mu_s((a-h,∞)).
\]
All integrands nonnegative; total mass μ_s=k(s)<1. Write U_s(a)=Σ_{j≥0} μ_s^{*j}([0,a]) finite. Each summand in G is k(s) μ_s^{*j}([0,a]) − μ_s^{*(j+1)}([0,a]); positivity of ladder heights ensures restriction to h≤a for any convolution term ending ≤a. Telescoping yields exact formula
\[
G_s(a)=1-(1-k(s))U_s(a),\qquad Ee^{-s\tau_a}=e^{-sa/v}[1-(1-k(s))U_s(a)].\tag{7}
\]
This works at a=0 as μ_s heights positive, U_s(0)=1.

As s↓0, each term μ_s^{*j}([0,a]) increases to P(Y_j≤a) by monotone convergence on iid marked pairs. Thus U_s(a)↑U(a). Its finiteness follows from P(Y_j≤a)≤e^a(Ee^{-H})^j, and E e^{-H}<1 since H>0 a.s. Formula (7) thus gives
\[
1-Ee^{-s\tau_a}=1-e^{-sa/v}+e^{-sa/v}(1-k(s))U_s(a)\sim U(a)(1-k(s)).
\]
Indeed 1-k(s)∼K_α sqrt δ(s) has RV index α/2≤1/2 and dominates s, so the deterministic a/v contribution O(s) negligible. This verifies every fixed starting distance, without assuming a→∞ or equilibrium flight-age preparation.

For nonnegative τ_a the exact Laplace identity 1−Ee^{-sτ_a}=s∫_0^∞e^{-st}P(τ_a>t)dt holds, including the atom at zero. The tail is monotone. Karamata's Tauberian theorem and monotone density theorem for the tail integral, with RV exponent α/2 in (0,1), yield (2) including its factor Γ(1−α/2). For finite mean, heavy RV, and index1 borderline truncated-mean cases substitute standard Abelian consequences as stated in §1. No pointwise density differentiability is assumed or concluded.

## 5. Exact distinction from endpoint-arrival clock

At starting zero the time to finish the whole crossing flight is C_{N_0}=Σ_{i≤N_0}|X_i|/v. Its symmetric-cost transform, already source Eq(13), satisfies 1−E e^{-s C_{N_0}}=sqrt(1−E e^{-s|X|/v}). With δ(s)=½(1−E e^{-2s|X|/v}), the RV condition gives ratio δ(s)/(1−E e^{-s|X|/v})→2^{α−1}. Consequently in the α<1 regime,
\[
\frac{P(\tau_0>t)}{P(C_{N_0}>t)}\longrightarrow 2^{(α-1)/2}e^{-I_α}\in(0,1),
\]
using the same Tauberian theorem, whereas ratio→1 for α=1. Thus the endpoint clock predicts the correct regular-variation exponent but not the genuine continuous-crossing constant in the infinite-mean α<1 regime. This is not merely the original source Eq(13), although (4) is its generalized precursor. The same source first-crossing open query is answered within the precise fresh-flight constant-speed iid symmetric nonatomic length model and regular variation of δ; arbitrary coupling to variable velocities, correlations across flights, moving boundaries, and pointwise density asymptotics remain outside this theorem.

## 6. Source and prior scope

Source arXiv1401.5685 §§2–final printed p5 checked directly, especially endpoint-based Eq12–13 and final paragraph explicitly separating true crossing. Palyulin et al. arXiv1910.05539/J. Phys. 2019 defines actual crossing with last-flight truncation and analyzes numerical scaling / effective coefficient; it explicitly references Artuso et al. [105] as exponent derivation. We credit those exponent predictions and observations; new candidate claims sharp survival constants, exact transform including the truncation, fixed arbitrary starting distance and critical slowly varying factors. Giona et al. age representation arXiv1909.04604 analyzes in particular bounded domains; no matching exact tail constant found there. Closely related critical GI/G/1 busy period finite-variance tails (arXiv2203.15456) and infinitely heavy-mean waiting-time scaling are distinct models, not claims of novelty for general ladder methods. The classical nonarithmetic Spitzer transform with exponential tilting, positive-stable variables, regular variation and renewal methods are fully prior.

Conventional searches exact title, author names, actual continuous crossing, first passage Lévy walk and constant/prefactor, negative-jump cost ladder, and recent follow-ups found the above but no equivalent exact logarithmic stable constant. Live blakestone-x/math source-ID query 1401.5685 zero before investigation and again before freeze; Artuso/Cristadoro name query found nearby Bianchi–Cristadoro–Pozzoli fixed random medium Lévy–Lorentz gas (different model), no overlap. LeftToSolve GitHub issue and PR exact ID searches zero. Direct aiXiv ordinary public search returned HTTP403 in this lane earlier, not bypassed. Priority remains provisional, not a first-priority claim; no public writes or external communication.
