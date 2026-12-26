# Exact work-optimal rank rearrangements for the Gaussian finite-bath model: all-state sharp first-order work law

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `c72643cfd37fb3b597a8b4c022b432834ae5ca8d8059fa9e327b890ebeddf596`. No external review, accepted erratum or settled priority.

Independently internally audited mathematical result, 26 December 2026. Primary J. G. Richens, Á. M. Alhambra, L. Masanes, *Finite-bath corrections to the second law of thermodynamics*, Phys. Rev. E97 (2018) 062132, DOI10.1103/PhysRevE.97.062132, arXiv:1702.03357v2. The direct **published** version is available at https://discovery.ucl.ac.uk/id/eprint/10056071/1/PhysRevE.97.pdf, Eq(13) Gaussian density of states, Appendix A Eqs(A3)–(A8) diagonal transition constraints, Theorem3 Eq(19) claimed optimal varentropy penalty for initial uniform distributions, and conclusion p062132-5 explicitly leaves work-optimal arbitrary state transitions with finite bath open. 

Here we take their Gaussian density-of-states approximation as an **exact continuum classical model** and solve the stated diagonal transition optimization under the source stochasticity and microscopic-volume-preservation constraints. We construct an actual invertible classical microstate rearrangement including the ideal weight, not merely a relaxation giving a bound. The optimum for every fixed pair of full-support distributions is attained by this rearrangement for all sufficiently small inverse heat capacity, with exact leading loss \((\Delta S)^2/(2\beta C)\), **without the extra varentropy term asserted in Eq(19)**. The result also extends to nondecreasing support sizes. In particular it is a correction to the claimed necessity of that term within the exact Gaussian DOS and volume-preserving classical model used for the expansion. It is not a general result for arbitrary discrete finite quantum baths, coherent state transformations, deterministic work, or physically constrained finite-time protocols. The continuous DOS is itself an idealization in the source, not a literal trace-class quantum bath with continuum multiplication spectrum. No claim of an accepted erratum or experimental result.

## 1. Precise model and theorem

Let the system have d labels, diagonal initial distribution \(p=(p_s)\) and desired final distribution \(q=(q_j)\), fixed independent of \(\gamma\downarrow0\). Their initial and final energies may be any fixed finite lists, with mean change \(\Delta U\). Let \(\beta>0\), \(\gamma>0\), and take the source Eq(13) model exactly:
\[
 \Omega_\gamma(E)=\exp(\beta E-\gamma E^2/2),\quad E\in\mathbb R,\quad
 Z_\gamma=\int_{\mathbb R}e^{-\beta E}\Omega_\gamma(E)\,dE=\sqrt{2\pi/\gamma}.
\]
The bath reference microstate measure is \(\Omega_\gamma(E)dE\), having finite total volume \(M_\gamma=\int\Omega_\gamma(E)dE>0\), and the Gibbs energy distribution \(g_\gamma(E)=Z_\gamma^{-1}e^{-\gamma E^2/2}\) has mean0 and variance \(1/\gamma\). The source heat-capacity parameter is \(C=\beta^2/\gamma\). Adding a positive multiplicative factor to the DOS does not change any probabilities or the conclusions.

A transition kernel on (label, bath energy) is admissible if stochastic and preserving reference volume, i.e. using source (A6)–(A8) with sums over continuum energies interpreted as integrals of kernels, including deterministic delta maps:
\[
 \sum_j\int t(j,dE'|s,E)=1,\qquad
 \sum_s\int \Omega_\gamma(E)dE\,t(j,dE'|s,E)=\Omega_\gamma(E')dE'.
\]
Desired marginal q is (A5) and is imposed exactly. Average extracted work by first law, source (A4), is
\[
 W=-\Delta U-\mathbb E E',
\]
because initial mean bath energy is zero. Arbitrary fluctuating work is allowed. Every invertible volume-preserving rearrangement of classical bath microstates induces such a kernel, and below we explicitly implement the optimal kernel by one such rearrangement with a weight that translates by the pointwise energy difference.

Write \(S_p=-\sum_s p_s\log p_s,\ S_q=-\sum_j q_j\log q_j,\ \Delta S=S_q-S_p,\ \Delta F=\Delta U-\Delta S/\beta\). Assume \(p_s,q_j>0\) for all s,j, or more generally \(|\mathrm{supp}\ p|\le|\mathrm{supp}\ q|\). Then for all sufficiently small γ there exists an exact optimal process, and the optimal work is
\[
 W_\gamma^*=-\Delta F-\frac{\gamma}{2\beta^3}(\Delta S)^2+o(\gamma)
 =-\Delta F-\frac{(\Delta S)^2}{2\beta C}+o(C^{-1}).
 \tag{1}
\]
Its final joint state and exact finite-γ optimization rule are given in §2–4. If target support is smaller than source support, an exact transformation is impossible at any γ in this finite-volume model; approximated support-reducing erasure is a different matter. For state formation from strictly uniform p to any nonuniform full-support q, Eq(1) has strictly smaller leading loss than the published Eq(19) because \(\operatorname{Var}_q(\log q_j)>0\). We only need full-support q for this counterexample, so no rank-loss approximation or support-zero subtleties can account for it.

## 2. Exact rank rearrangement and feasibility

Let \(P=\{s:p_s>0\}\), \(Q=\{j:q_j>0\}\), with cardinalities r≤l. Define \(a_s=\beta^{-1}\log p_s\) for s∈P. Use real shifts \(\lambda_j\) for j∈Q, whose common additive gauge does not matter; normalize \(\sum_{j\in Q}e^{\beta\lambda_j}=1\). Put
\[
 G_\gamma(x)=\int_{-\infty}^x\Omega_\gamma(E)dE,\qquad
 U(t)=\sum_{s\in P}G_\gamma(t+a_s),\qquad
 V_\lambda(c)=\sum_{j\in Q}G_\gamma(c+\lambda_j).
\]
Both functions are strictly increasing continuous from0 to rM and lM respectively. The initial probability density relative to microstate volume in branch s and energy E is \(p_s e^{-\beta E}/Z_\gamma=e^{-\beta t}/Z_\gamma\) where \(t=E-a_s\). Therefore sorting initial microstates by decreasing probability density is exactly sorting by increasing t, and \(U(t)\) is their cumulative volume. Zero-probability branches follow at the end in arbitrary order. On allowed output branches Q sort by increasing adjusted energy \(c=E'-\lambda_j\) and cumulative volume \(V_\lambda(c)\). Place the positive initial density ranks into the corresponding output ranks, leaving zero density everywhere else. In detail define
\[
 T_\lambda(c)=U^{-1}(V_\lambda(c))\quad\text{if }V_\lambda(c)<rM,\quad
 T_\lambda(c)=+\infty\quad\text{otherwise}.
\]
At r=l the second case never occurs at finite c. The resulting output joint **energy** density is
\[
 P_\lambda(j,E')=\frac{\Omega_\gamma(E')}{Z_\gamma}
 \exp[-\beta T_\lambda(E'-\lambda_j)],\quad j\in Q;
 \qquad P_\lambda(j,E')=0,\ j\notin Q.
 \tag{2}
\]
This preserves the distribution of probability density values with respect to reference microstate volume; consequently output has mass1 and joint entropy relative to that reference exactly equals input entropy.

For clarity an admissible kernel and its reversible microstate realization are explicit. For initial positive branch s at E, calculate t=E−a_s, rank \(v=U(t)\), and \(c=V_\lambda^{-1}(v)\) on active output rank range. Then select output label j with probability \(\Omega_\gamma(c+\lambda_j)/V_\lambda'(c)\), and set \(E'=c+\lambda_j\). The conditional rank decomposition of reference volume is
\[
 \Omega_\gamma(t+a_s)\,dt=\frac{\Omega_\gamma(t+a_s)}{U'(t)}\,dv,
\quad
 \Omega_\gamma(c+\lambda_j)\,dc=\frac{\Omega_\gamma(c+\lambda_j)}{V_\lambda'(c)}\,dv.
\]
Thus this kernel transports the active input reference measure exactly to the first rM volume of active output, and sends initial probability density constant on each rank to the same value there. The remaining input branches (zero probability) and remaining output volume have the same total measure, \((d-r)M\); transport that volume by any preserving kernel. If r=d this remainder absent. All source stochasticity and volume constraints hold exactly, and (2) follows.

One may avoid any stochasticity beyond the original classical bath microstate by adjoining the usual within-shell coordinate \(u\in[0,1]\) with uniform reference measure (thus reference measure on full microstates is counting label times Ω(E)dEdu, and initial density independent of u). At rank v, its input branch s occupies a subinterval of a unit interval of length \(\Omega_\gamma(t+a_s)/U'(t)\); map u linearly onto that subinterval, arranged in a fixed label order. This is an almost-everywhere invertible reference-volume coordinate transformation to (v,within-rank coordinate). The output decomposition gives analogous subinterval lengths at rank v. Use the common rank and within-rank coordinate to invert the output transformation, producing a measurable reference-volume-preserving bijection on the positive-rank portion. Complete it by an arbitrary reference-volume-preserving bijection of equal-volume nonatomic remainder spaces (e.g. by cumulative measure coordinates in each remaining energy interval); these satisfy the standard nonatomic standard-Borel space identification, also directly implementable for the present finite label intervals. This deterministic map gives (2) and exactly the preceding energy output probabilities under uniform input u. If the energy of the ideal work store is w, extend the map by
\[
 w'=w+\varepsilon_s+E-\varepsilon'_j-E'.
\]
This pointwise conserves total energy and commutes with every translation of w; Fubini plus translation invariance of Lebesgue measure in w gives an invertible measure-preserving map on the full classical microstate/weight space. It has no hidden entropy-consuming randomizing ancilla: within-shell coordinate was part of the reference density of states and is mapped invertibly. This is the classical continuum counterpart of the source ideal weight procedure. We are not identifying classical measure-preserving bijections with finite-dimensional unitaries or claiming physical continuum trace-class Gibbs states.

If r>l, exact q is impossible: the initial density is strictly positive throughout the r active microstate branches. Since no output probability is allowed on inactive target branches, any kernel must send all active-branch volume into target active branches (zero probability from positive initial density implies zero volume). But the former volume rM exceeds the latter lM, contradicting column volume preservation. This is an exact support obstruction in the present finite-volume model, not an approximation about pure-state erasure.

## 3. Exact optimality over admissible processes for fixed q

For appropriate \(\lambda\), the output law (2) has marginal q; existence for small γ will be proved next. Then it is already the optimum, not just a near-optimal construction.

For any admissible kernel having output marginal q, it sends positive input density \(f_{\rm in}(s,E)=p_s e^{-\beta E}/Z_\gamma\) into active output branches, with total active input **volume** rM mapped into target Q. In this active output region, adjusted energy \(c=E'-\lambda_j\) has cumulative reference volume \(V_\lambda(c)\). Consider an adjusted-energy sublevel event \(A_c\) in target active branches. Its incoming conditional probability \(h_c(x)=\Pr(A_c\mid x)\) satisfies \(0\le h_c\le1\) and \(\int h_c(x)d\mu(x)=\mu(A_c)=V_\lambda(c)\) by reference-volume preservation. Among all such h, the largest \(\int f_{\rm in}h\,d\mu\) is obtained by selecting exactly the greatest \(f_{\rm in}\) values up to this volume (Hardy–Littlewood ordering, or directly subtract the threshold density \(\tau\): \(\int(f_{\rm in}-\tau)(h-h_*)d\mu\le0\) and \(\int(h-h_*)=0\)). If this volume exceeds active input volume, the maximum is1. The rank construction achieves equality for **every** threshold c simultaneously, as it sends each positive rank to equal output rank and fills remaining active target ranks with zeros. Hence its adjusted-energy distribution is stochastically dominated by that of every admissible output: its CDF is largest everywhere. For processes with finite energy expectation this implies minimum expectation of adjusted energy (integrate positive and negative tail probabilities, or first apply increasing truncated identity). In fact all admissible processes here have finite first absolute output energy moments: for a volume-preserving kernel, Cauchy-Schwarz with \(f_{\rm in}\in L^2(\mu)\) and target E∈L²(\mu) gives \(\int f_{\rm in}(x)|E'|t(dx'\mid x)d\mu(x)\le\|f_{\rm in}\|_2\|E'\|_2\), since both marginals of reference coupling are μ. These norms are finite at fixed γ by Gaussian DOS. The adjusted-energy shift term averages to the fixed \(-\sum_j\lambda_jq_j\) for all competitors. Therefore (2), when its marginal equals q, minimizes \(\mathbb E E'\) and exactly maximizes W over all stochastic volume-preserving kernels, including all reversible ones. This is a constrained rearrangement principle, not an unproven invocation of passivity when target marginals fixed.

## 4. Construct exact target shifts and uniform asymptotics

All estimates below hold uniformly for normalized λ in a fixed compact neighborhood of \(b_j=\beta^{-1}\log q_j\) on active Q, for γ sufficiently small. The p,q and active support sizes are fixed.

For any finite c with \(V_\lambda(c)<rM\), put \(\delta=T_\lambda(c)-c\); when saturated put δ=+∞. There is a uniform global lower bound on δ: if \(d_0=\min_j\lambda_j-\max_s a_s\), then \(U(c+d_0)\le rG_\gamma(c+\min\lambda)\le V_\lambda(c)\), so δ≥d0. Thus \(e^{-\beta\delta}\le C\) globally, also in saturated case. For r=l one similarly gets uniform upper bound on δ, but not needed for tails when r<l.

Let z=\(\sqrt\gamma E'\), c=E'−λ_j. On \(|z|\le\gamma^{-1/12}\), write \(k=\beta-\gamma c\) so \(k\in[\beta/2,3\beta/2]\) for sufficiently small γ. The exact Gaussian DOS gives, without any tail approximation of rank CDF itself,
\[
 G_\gamma(c+x)=\Omega_\gamma(c) I_\gamma(k,x),\qquad
 I_\gamma(k,x)=\int_{-\infty}^x\exp(ku-\gamma u^2/2)\,du .
 \tag{3}
\]
For bounded x and this compact positive k interval, \(I_\gamma(k,x)=e^{kx}/k+O(\gamma)\) uniformly. Indeed \(|e^{-\gamma u^2/2}-1|\le\gamma u^2/2\), and \(u^2 e^{ku}\) integrable uniformly over negative half-line for k≥β/2, and bounded x positive part. Consider
\[
 d(k)=k^{-1}\log\frac{\sum_{j\in Q}e^{k\lambda_j}}{\sum_{s\in P}e^{ka_s}} .
\]
It is uniformly bounded for the compact λ,k and fixed a. Equation
\(\sum_s I_\gamma(k,\delta+a_s)=\sum_j I_\gamma(k,\lambda_j)\)
has unique solution \(\delta=d(k)+O(\gamma)\) uniformly in this range. To justify existence and bound even r<l, evaluate the left at \(d(k)\pm L\gamma\): leading expression \(\sum_s e^{k(d(k)+a_s)}e^{\pm k L\gamma}/k\) differs from right leading expression by a fixed positive multiple of \(L\gamma\), with opposite signs. The Oγ errors uniform on bounded offsets can be dominated by choosing L large. Monotonicity yields root between them. In particular no saturation occurs on this central range.

Both sums at k=β equal1. Taylor expansion of their logarithms, uniform due finite bounded shifts, yields
\[
 d(k)=\frac{k-\beta}{\beta}(\bar\lambda-\bar a)+O((k-\beta)^2),
\quad
 \bar\lambda=\sum_j e^{\beta\lambda_j}\lambda_j,\quad
 \bar a=\sum_s p_s a_s.
\]
Thus for central range,
\[
 \delta=\frac{\gamma c}{\beta}(\bar a-\bar\lambda)+O(\gamma+\gamma^2 c^2)
 =\sqrt\gamma\,z\, A(\lambda)+O(\gamma(1+z^2)),
\quad A(\lambda)=(\bar a-\bar\lambda)/\beta .
 \tag{4}
\]
All errors uniform j and compact neighborhood shifts.

By (2) the output active marginal is exactly
\[
 Q_j(\lambda)=e^{\beta\lambda_j}
 \mathbb E_{z\sim N(0,1)}
 [\exp(-\beta\delta(E'-\lambda_j))],\quad E'=z/\sqrt\gamma .
\]
The function δ is defined via the same \(\lambda\), and may equal ∞ on a far-tail portion, with exp treated as zero. It is measurable and \(e^{-\beta\delta}\) is bounded uniformly globally. The normal tails outside the central range decay faster than every power γ, uniformly bounded integrands justify tail removal. On central range (4) gives \(\delta=o(1)\) uniformly because \(|z|\le\gamma^{-1/12}\); exponential Taylor and Gaussian integrability yield
\[
 Q_j(\lambda)=e^{\beta\lambda_j}(1+O(\gamma)).
 \tag{5}
\]
Specifically first linear term in z integrates to zero by symmetric cutoff; remainder O(γ(1+z²)) is integrable and omitted tail negligible. This proves uniform relation (5), not merely weak convergence of marginals.

To impose q exactly, use coordinates \(\theta_j=\lambda_j-\lambda_{j_0}\) for one reference active index \(j_0\), \(\theta_{j_0}=0\). Given θ normalize λ by adding the common shift making Σe^{βλ}=1. Target \(\theta_j^0=\beta^{-1}\log(q_j/q_{j_0})\). Define the continuous map
\[
 \mathcal B_j(\theta)=\theta_j+\beta^{-1}
 \left[\log(q_j/Q_j(\lambda))-\log(q_{j_0}/Q_{j_0}(\lambda))\right],\quad j\ne j_0 .
\]
Continuity follows from continuity of G, U^{-1}, Vλ for finite rank and continuity of exp(−β U^-1(v)) as v approaches rM from below (limit0 beyond), dominated by global bound for Gaussian integral, on compact λ. All Q_j positive for small γ by (5). Equation (5) implies \(\mathcal B_j(\theta)=\theta_j^0+O(\gamma)\) uniformly in some fixed compact neighborhood, because the softmax log ratio is exactly βθ_j. Hence \(\mathcal B\) maps a closed cube centered at θ0 of radius Cγ into itself for sufficiently large fixed C and small γ. Brouwer yields fixed point, at which all Q_j/q_j equal the common ratio of reference index; total masses sum1, so exactly Q=q. Also \(\lambda=b+O(\gamma)\) after normalization. When l=1 and r≤l both labels deterministic, choose λ=0 and no adjustment is needed.

This proves existence of exact optimal shifts for every sufficiently small γ. It also gives constructive finite-dimensional prescription (rank integrals and exact target solve) for the optimal work itself via (2), not only first-order correction. No uniqueness of shifts, no claim for general larger γ where exact target may be infeasible.

## 5. Entropy loss and all-state sharp coefficient

For these selected λ, \(\bar a=-S_p/\beta,\ \bar\lambda=-S_q/\beta+O(\gamma)\). Thus in (4), \(A(\lambda)=\Delta S/\beta^2+O(\gamma)\). The density ratio of final joint energy law to product target and original Gibbs energy law on active j is
\[
 R_{\gamma,j}(z)=\frac{P_\lambda(j,E')}{q_jg_\gamma(E')}
 =\frac{e^{\beta\lambda_j}}{q_j} e^{-\beta\delta(E'-\lambda_j)} .
\]
It is nonnegative uniformly bounded globally (may vanish on saturated tail if r<l), since q positive on active set and δ lower bounded. On the central range formula (4) and \(\lambda=b+O(\gamma)\) give
\[
 R_{\gamma,j}(z)=1-\sqrt\gamma\, z\,\Delta S/\beta+O(\gamma(1+z^2))
 \tag{6}
\]
uniformly. Since output marginal q is exact, each \(\mathbb E_g R_{\gamma,j}=1\). Relative entropy
\[
 D_\gamma = D(P_\lambda\|qg_\gamma)
 =\sum_j q_j \mathbb E_g[
 R_{\gamma,j}\log R_{\gamma,j}-(R_{\gamma,j}-1)] .
\]
On the central range \(|R-1|=o(1)\) uniformly and function in brackets is \((R-1)^2/2+O(|R-1|^3)\). Integrating (6) with normal moments gives main \(\gamma(\Delta S)^2/(2\beta^2)\) and remainder \(o(\gamma)\); for example cross errors are O(γ^{3/2}E|z|(1+z²)), squared remainder O(γ²), cubic O(γ^{3/2}) using bounded normal moments. Outer tail contributes \(o(\gamma)\) because 0≤R≤C and \(r\log r-r+1\) continuous bounded on [0,C] including r=0, and Gaussian tail superpolynomial. Hence
\[
 D_\gamma=\frac{\gamma}{2\beta^2}(\Delta S)^2+o(\gamma).
 \tag{7}
\]

The rank transformation preserves joint Shannon entropy relative to reference microstate volume \(\mu\). Indeed it simply reassigns the initial density values and preserves their distribution exactly, so \(-\int f\log f\,d\mu\) unchanged (zero portions contribute0; all integrals finite because initial Gaussian and finite p). Input entropy is \(S_p+\log Z_\gamma\) since initial energy mean0. For the final microstate density \(f_{\rm out}(j,E')=P_\lambda(j,E')/\Omega_\gamma(E')\), the reference product target Gibbs density is \(q_j e^{-\beta E'}/Z_\gamma\). Thus the same relative entropy is
\[
 D_\gamma= -S_{\rm joint}^{\rm out}+S_q+\beta\mathbb E E'+\log Z_\gamma
 =\Delta S+\beta\mathbb E E'.
\]
Together with average work \(-\Delta U-\mathbb E E'\) this is the exact source-style identity
\(W=-\Delta F-D_\gamma/\beta\).
Equation (7) proves (1). Exact optimality already follows from §3. As an independent check of asymptotic lower bound, any admissible kernel preserves volume and increases Shannon entropy by pointwise Jensen (disintegrate reference coupling into conditional initial microstate given output, a probability kernel by column preservation). Hence \(B=\Delta S+\beta\mathbb E E'\ge D(P\|qg_\gamma)\). By data processing to energy and the entropy variational inequality using linear tilt of the centered Gaussian,
\[
 B\ge D(P_E\|g_\gamma)\ge \frac{\gamma}{2}(\mathbb E E')^2
 =\frac{\gamma}{2\beta^2}(B-\Delta S)^2 .
\]
The variational lower follows from log mgf \(t^2/(2\gamma)\) optimized in t. For the minimizing process B=O(γ) by construction; thus all near-optimal processes have lower loss at least \(\gamma(\Delta S)^2/(2\beta^2)+o(\gamma)\), matching (7). No separate entropic variance term is forced by these assumptions.

## 6. Source consequence and exact limitation of claim

The **published** primary version PDF p062132-4 Theorem3 Eq(19) asserts, for initial uniform p, work upper bound \(-\Delta F-[\Delta S^2+\operatorname{Var}(q)]/(2\beta C)+O(C^{-2})\). It explicitly defines varentropy Eq(20) and claims tightness. The arXiv v2 has the same claim. In the exact continuum model of their Eq(13) and Appendix A volume constraints, take e.g. d=2, p=(1/2,1/2) and q=(3/4,1/4) at any fixed system Hamiltonian (for simplicity both H=0). Both have full support, so no rank-loss issue, and \(\operatorname{Var}(q)=3(\log3)^2/16>0\). Our explicit admissible reversible family gives
\[
 W_\gamma=-\Delta F-\frac{(\Delta S)^2}{2\beta C}+o(C^{-1}),
\]
strictly exceeding the asserted work upper bound for all sufficiently large C; difference times C tends \(\operatorname{Var}(q)/(2\beta)>0\). Thus the varentropy penalty is not a necessary optimality cost in this mathematical model. This is not just another protocol attaining the already-known final-uniform special case; it handles all full-support state transitions and proves exact work optimization for small γ. 

The source proof around (B21)–(B28) in arXiv and corresponding published Appendix B assumes perturbative optimal heat-shift delta kernels with corrections to a zeroth-order fixed-shift representation. The present energy-adjusted sorted mapping t−c has variation proportional to γE (order \(\sqrt\gamma\) at typical thermal energies), which is allowed by A5–A8 but not uniformly described by a small constant correction to fixed heat shifts over the thermal energy scale. It is not necessary to identify a unique failed algebraic line in their proof to dispute the bound in the continuum model: the admissible construction and exact work calculation suffice. Be cautious about the source additional physical assumptions; we make no claim that the same effect persists in an arbitrary bath with integer degeneracies, discrete or constrained energy levels, exact energy-conserving Hilbert-space unitaries without the continuous idealization, or fixed restricted control protocol. In particular an actual continuum multiplication Hamiltonian cannot yield a normal trace-class Gibbs operator on standard \(L^2(\mathbb R)\); the source DOS is an approximation to a microscopic count, not a literal continuous Hilbert-space trace. Our result is exact under that idealization. Extending the optimization to discrete bath sequences approximating the Gaussian density at adequate scale is a separate problem unless such assumptions are proved.

The source's open work-optimal arbitrary transformations question is therefore answered for its explicit continuum Gaussian DOS and exact classical diagonal transition constraints for all fixed input/target vectors with nondecreasing support at sufficiently large C. Coherence, finite-temperature state preparation with exact support decrease, deterministic work and error exponents, and finite-dimensional quantized bath remain separate. No claim of universal finite-bath correction without a specified bath.

## 7. Prior and status

The entropy/KL bound is standard and explicitly credited to source Eq(2)/(17), Reeb–Wolf finite-bath Landauer and related prior; rearrangement/majorization and convex Gaussian entropy lower bound are standard. Łobejko, *The tight Second Law inequality for coherent quantum systems and finite-size heat baths*, Nature Commun.12 (2021)918, arXiv:2008.05278, gives tight unconstrained extractable work via ergotropy of system–bath; the present target-marginal constrained optimization uses adjusted cost and explicit source Gaussian model. No novelty claim for the ordinary rearrangement inequality or prior ergotropy.

Direct primary DOI and published open version verified; exact repo ID1702.03357 search zero before work. Conventional direct title/author/varentropy-correction queries return original article and related works, no exact correction identified. Priority provisional; ask independent specialist reviewers to verify current and model scope. This manuscript is private pending mathematical cold review. No external publication, outreach or hardware claim.