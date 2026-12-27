# Calibration-free truncated stable divisible sandpiles: uniform odometer and weak-* final mass by strict barrier and translation comparison

27 December 2026. Three independent internal mathematical/source audits passed. Priority provisional; not externally peer-reviewed. Source: Susana Frómeta and Milton Jara, *Scaling limit for a long-range divisible sandpile*, SIAM J. Math. Anal. (2018), DOI 10.1137/16M1068062, arXiv:1507.03624, introductory physical page 3. They explicitly conjecture weak-* final-density convergence without the calibrated nearest-neighbor correction; they additionally speculate that calibration is needed for uniform odometer convergence (their Thm 1.3). We obtain both conclusions under their actual continuous compactly supported nonnegative initial density, even in every dimension and for all 0<alpha<2, with proper operator normalization. We do not claim the sharp Green-function error rate without calibration; their Theorem 1.4 addresses a different, quantitative issue.

Primary version notation issue: the accessible arXiv PDF Eq (1.14) defines L_{M,n}=n^alpha(P_n-I) and Eq (1.23) imposes nu_n=rho_n+L_{M,n}u_n, while Eq (1.21) literally prints n^{-2} times the total emitted mass. For the source's fixed density normalization rho_n=rho restricted to lattice (mass cap 1), the actual accumulated emitted mass E_n satisfies nu_n=rho_n+(P_n-I)E_n. Thus the operator-normalized odometer in Eq (1.22)/(1.23), and the meaningful uniform limit, is u_n=n^{-alpha}E_n. We use that exact algebraic convention, not the incompatible literal factor. This is an arXiv-version observation; published Eq (1.21) not directly accessible and no accepted erratum claim. If one uses literal n^{-2}E_n it converges uniformly to zero for alpha<2, not the generally nonzero obstacle limit.

## 1. General theorem

Let d>=1, M>0, r>0, 0<alpha<2. Let X_n=n^{-1}Z^d. For y nonzero in X_n define F_n(y)=n^d times the volume of its centered cube intersected with {r/n<|z|<M}. Let k_n be any bounded nonnegative sequence and define

p_n(y)=c_n[k_n 1_{|y|=1/n}+F_n(y)/(n^{d+alpha}|y|^{d+alpha})],

with p_n(0)=0, c_n chosen to normalize. Assume c_n→c>0; in particular k_n=0 or k_n→k finite has this property. The continuum operator is

L f(x)=(c/2)∫_{|y|<M}(f(x+y)+f(x-y)-2f(x)) |y|^{-d-alpha}dy.

Define L_n=n^alpha(P_n-I). For nonnegative continuous compactly supported rho, run actual divisible sandpile from rho restricted to X_n with cap 1. Use any legal exhaustive full-toppling schedule, as made precise below. Its normalized emitted-mass odometer u_n=n^{-alpha}E_n and final density nu_n obey

u_n>=0, 0<=nu_n=rho+L_n u_n<=1, u_n(1-nu_n)=0.

Extend lattice functions constantly on centered cubes. There exists a unique pair u,nu of continuous compactly supported nonnegative u and essentially bounded compactly supported nu with

nu=rho+Lu in distributions, 0<=nu<=1 a.e., u(1-nu)=0 a.e.

Moreover u_n→u uniformly on R^d and nu_n→nu weak-* in L^infty. In fact the u_n have a common support bound, uniform sup norm, and a lattice modulus C omega_rho(|h|). If rho is Lipschitz, the limit u is Lipschitz as well. All statements hold for every sufficiently large n. Pure uncalibrated case is k_n=0, and the source calibrated family is covered by their Lemmas 4.1–4.2 (bounded k_n and positive limiting c_n).

Normalization: different nearest-neighbor corrections change the limiting multiplicative factor c, but not final nu. Indeed for L=cL_0 and L'=c'L_0 the same pair transforms as u'=(c/c')u, nu'=nu. If one wishes to compare the source's calibrated continuum odometer at c_cal with the uncalibrated physical odometer at c_uncal, multiply the latter by c_uncal/c_cal before comparison. No u_n normalization ambiguity affects final density.

## 2. Uniform consistency and moments

Symmetry under coordinate sign flips and permutations gives

L_n f=(1/2)n^alpha Σ p_n(y) [f(x+y)+f(x-y)-2f(x)].

For f smooth compactly supported, sup_x |L_n f(x)-Lf(x)|→0. Proof: the nearest-neighbor contribution is O(n^{alpha-2}) uniformly. For the tail, away from zero the Riemann sums, weighted by the cell volume F_n/n^d, converge uniformly in x, by uniform continuity of the integrand on a bounded x-region (outside it both operators vanish). For |y|<δ use the symmetric difference bounded by ||D²f||∞ |y|². Shell counts give n^{-d} Σ_{0<|y|<δ} |y|^{2-d-alpha}≤C δ^{2-alpha} uniformly (empty when δ<1/n); the integral has the same bound. Then δ→0. Supports of L_n f and L f lie in a single fixed compact set since maximal jump length <=M+sqrt(d)/(2n) or 1/n. The same proof applies to bounded smooth functions with uniformly continuous derivatives on any fixed support-neighborhood; in particular all tests used below.

The second moment satisfies

A_n=(n^alpha/(2d)) Σ_y p_n(y)|y|² → A=(c/(2d)) ∫_{|y|<M}|y|^{2-d-alpha}dy>0.

The fourth moment coefficient B_n=n^alpha Σ p_n(y)|y|^4 is uniformly bounded by the second moment times the max jump length squared. These follow by identical near-zero splitting plus k_n bounded. The normalization c_n→c for convergent k_n follows by setting y=z/n: F_n(z/n)→F_infty(z), the cell volume fraction outside |z|<r, and Σ_{z≠0}|z|^{-d-alpha} is summable. Hence c^{-1}=2dk+Σ F_infty(z)|z|^{-d-alpha}, finite positive. This includes k=0, even if near-neighbor weights vanish.

## 3. Uniform strict compact supersolution

This is the key that avoids all asymptotic Green estimates. Set H=||rho||∞. We first construct a nonnegative radial C∞ compactly supported function phi on R^d with

Delta phi=-1 in the unit ball; Delta phi<=epsilon everywhere,

where epsilon>0 can be arbitrarily small. Choose smooth radial nonnegative a with a=1 on B_1, compact support B_2, and a smooth nonnegative b supported in a disjoint distant annulus, with integral equal to integral a and ||b||∞<=epsilon. Such b is obtained by dilating a smooth fixed nonnegative bump in an annulus and rescaling its total mass. Put g=-a+b. For radial coordinate s, its cumulative integral G(s)=∫_0^s t^{d-1} g(t) dt is nonpositive and vanishes outside the outer annulus. Define

phi(s)=-∫_s^∞ G(t)t^{1-d}dt.

Then phi>=0, compactly supported, phi'(s)=G(s)s^{1-d}, Delta phi=g; smoothness at 0 follows because g=-1 near zero, giving phi(s)=phi(0)-s²/(2d), and smoothness at outer edge follows from the smooth compact support of g and zero total integral.

Take epsilon so small that (H+2)epsilon≤1/8. Fix normalization A>0 above and set w_R(x)=(H+2)R²/A * phi(x/R). Then w_R>=0 compactly supported, and A Delta w_R=-(H+2) on B_R and <=1/8 globally. By symmetry of p_n and Taylor through order four,

||L_n w_R - A_n Delta w_R||∞ ≤ C_d B_n ||D^4 w_R||∞ ≤ C/R²,

with C independent of n,R for all large n. The isotropic quadratic term is exactly A_n Delta w_R. Take R large enough to contain supp rho, and to make the remainder <=1/8. For n large enough A_n/A lies between 3/4 and 5/4, or closer if H large: choose |A_n/A-1|≤min(1/4,1/[4(H+2)]), so inside B_R L_n w_R<=-(H+2)+1/4+1/8. Everywhere outside B_R L_n w_R≤(5/4)/8+1/8<1/2. Consequently

rho(x)+L_n w_R(x)≤1/2 for all x in X_n,

and the same inequality holds for continuum L by consistency (or identical Taylor estimate). Denote fixed w=w_R. This construction works in d=1 as well.

## 4. Least action, support and modulus from translations

For clarity, write each toppling in terms of u_n: mass excess e is emitted by adding e/n^alpha to the normalized odometer at that site. Any nonnegative v on lattice with rho+L_n v<=1 dominates every legal partial normalized odometer U. Induction: at x with excess e>0, if U<=v before toppling then the new U(x)=n^{-alpha}(rho(x)-1)+Σ_y p_n(y)U(x+y) ≤ n^{-alpha}(rho(x)-1)+Σ p_n(y)v(x+y) ≤v(x), with off-site values unchanged. This uses p_n(0)=0, exactly the model. Thus v=w supplies finite support and a finite pointwise total bound to every legal partial odometer. Choose an exhaustive schedule visiting each of the finitely many possibly toppling sites infinitely often, toppling positive excess in full on each visit. Every partial coordinate is monotone bounded, hence convergent, and the finite-range operator gives limiting mass nu. Nonnegativity holds at every stage; if nu(x)>1 eventually then scheduled topplings would emit a fixed positive excess infinitely often, contradiction. A site that ever toppled has mass >=1 at all subsequent times (its own legal full topplings leave 1 and incoming mass is nonnegative), hence final mass exactly 1 there. This proves complementarity and least action: u_n is feasible, and <= every nonnegative feasible v. It also proves independence of schedule and no toppling outside supp w. Final nu supported on supp rho plus the fixed jump-neighborhood of supp w.

Let omega(t)=sup_{|x-y|≤t}|rho(x)-rho(y)|. For a lattice shift h, z(x)=u_n(x+h) obeys rho(x)+L_n z(x)≤1+omega(|h|). Mix z with strict barrier: for theta=omega/(omega+1/2), put V=(1-theta)z+theta w>=0. Then rho+L_n V≤(1-theta)(1+omega)+theta/2=1. Least action gives u_n(x)≤(1-theta)u_n(x+h)+theta w(x)≤u_n(x+h)+theta||w||∞. Applying same result with -h and x+h proves

|u_n(x+h)-u_n(x)|≤2||w||∞ omega(|h|).

Also 0<=u_n<=w. No random-walk local limit, Green estimate, ellipticity, or generator inversion is required. Piecewise multilinear interpolation shares the support/sup bound up to a mesh neighborhood, and has uniform modulus tending to zero with distance (adjacent vertices and lattice point comparison, using |h|≤|x-y|+O(1/n)). The constant interpolation differs uniformly from the multilinear one by at most 2||w||∞omega(sqrt(d)/n). Thus every subsequence has a further subsequence uniformly converging on R^d to continuous compactly supported nonnegative u.

## 5. Identification and uniqueness

The bounded final mass densities have common support, so along any such subsequence a further subsequence has nu_n weak-* convergent to nu in L∞ (weak-* sequential compactness on bounded support, L¹ separable). 0<=nu<=1. For f smooth compactly supported, discrete self-adjointness gives

n^{-d}Σ_x nu_n(x) f(x)=n^{-d}Σ_x rho(x)f(x)+n^{-d}Σ_x u_n(x)L_n f(x).

The lattice and cell-extension versions differ by quantities tending to zero by uniform continuity of f, rho, Lf and their fixed support, consistency, and uniform bounds. Taking limits gives nu=rho+Lu in distributions. Integrating the discrete complementarity identity against cell volume and using uniform convergence u_n→u and weak-* convergence nu_n→nu gives ∫u(1-nu)=0, hence complementarity a.e.

Unique solution in this class: let (u,nu),(v,eta) be two pairs. h=u-v is continuous compactly supported and Lh=nu-eta a bounded compactly supported function in distributions. For a smooth compact mollifier psi_e of mass 1, h_e=h*psi_e is smooth compact, and Lh_e=(nu-eta)*psi_e. The symmetric kernel gives

∫ h_e Lh_e = -(c/2)∫_{|y|<M}∫ (h_e(x+y)-h_e(x))² dx |y|^{-d-alpha}dy ≤0.

Uniform convergence h_e→h and L¹ convergence of (nu-eta)*psi_e imply the left side tends to ∫h(nu-eta). But complementarity and the bounds on nu,eta give

∫h(nu-eta)=∫u(1-eta)+∫v(1-nu)≥0.

Therefore equality holds. Fatou's lemma in the displayed nonnegative energy integral implies ∫∫(h(x+y)-h(x))² |y|^{-d-alpha}=0. For a.e. |y|<M the translation difference has L² norm zero. Continuity extends this to every |y|<M (or translation continuity in L²); iterating small translations makes h constant a.e., hence zero by compact support. Then nu=eta. Entire sequence converges because all subsequential limit pairs agree.

## 6. Exact source correspondence

Source Eq (1.11)–(1.15) in d=2 uses the same F_n, truncated macroscopic radius M, calibrated k_n and normalized c_n; their calibration converges to a positive constant, as explicitly stated. Setting k_n=0 is precisely the source's noncalibrated modification. Their Thm1.2 assumes rho in C_c² and their Thm1.3 uniform convergence; our C_c initial data includes these assumptions. Their continuous operator Eq(1.24) agrees with L at appropriate c. Their already-established calibrated Thm1.3 together with their Eq(1.22)/(1.23) identifies the continuous obstacle odometer Eq(1.30) with the unique pair just proved, because the calibrated discrete sequence also satisfies our compactness/complementarity argument. Thus there is no need to develop an independent continuum obstacle comparison to identify the source object. Multiplicative c conversion above recovers exactly the same final mass distribution rho+L_cal u_cal. If the original conjecture refers to Eq(1.23)-normalized odometer, calibration is not needed for qualitative uniform convergence. It still may be needed for their quantitative Green's rate, not claimed here.

## 7. Priority ledger

Current conventional direct searches for Frómeta–Jara, noncalibrated truncated alpha-stable sandpile, calibration-free odometer, exact conjecture, DOI and title retrieve primarily the source, its SIAM abstract, and related later work (Chiarini–Jara–Ruszel 2021 random torus initial data/fields, different model). No exact later solution found in these searches. GitHub current repository code search for source ID 1507.03624 gave no results; direct archive coverage incomplete and no first priority claim. Three independent audits verified the stated arXiv normalization caveat and mathematical argument. The published journal equation remains unverified; no accepted erratum or first-priority claim.
