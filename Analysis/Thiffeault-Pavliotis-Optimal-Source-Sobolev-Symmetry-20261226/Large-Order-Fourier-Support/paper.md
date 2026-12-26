# Exact large-Sobolev-order asymptotics of optimal-source mixing for every smooth fixed periodic flow

Mathematical companion, December 26, 2026. The central Fourier-tail and strictness calculations were developed by AI-assisted exploratory research, independently reconstructed and twice cold-audited internally. Same fluid-mixing program as the reversed-flow duality and universal midpoint minimum; not another named conjecture count. No external acceptance or hardware claim.

## Source and prior boundary

J.-L. Thiffeault and G. A. Pavliotis, "Optimizing the source distribution in fluid mixing", Physica D 237 (2008) 918–929, DOI10.1016/j.physd.2007.11.013, physics/0703135v2. Direct author final PDF https://www.ma.ic.ac.uk/~pavl/srcopt.pdf §4.3 printed pp925–926 and Fig.8 caption printed p928. The source reports increasing optimal enhancement at both extremes and, importantly, the caption already gives a numerical approximate (2.2)^|p| tail for its basic cellular flow. We credit this numerical precursor explicitly: our exact cellular base √5≈2.236 is consistent with it, not a disproof of the observed curve. The source gave no all-fixed-flow exact Fourier-support criterion, prefactor or proof of tail norm convergence in this section. Its Eq.(1) is the enhancement-factor ratio, not its square; Eq.(22) uses squared eigenvalue. Source's constant-flow exact Fourier solution §3.1 already appears for the variance and is trivially independent of the order: no novelty claim for that case. The main existing program (commit fa2c2e4c7fd752f633769246798498cd303bf444) gives the correct reversed-flow duality, q=1 minimum, log convexity and explicit same-flow asymmetry. The present fixed-flow tail result is distinct from allowing both source and flow to vary at fixed kinetic energy. Targeted primary and conventional searches for large q / optimal source mixing / Fourier tail found the original numeric result, the arXiv1105.1101 review, and adjacent mixing norms literature but no matching general classification. A live repository search on related Fourier-tail terms returned no matching companion (the existing main program is already published). Priority remains provisional; no entire-source-distribution convergence claim.

## 1. Setup and the exact theorem

Take the 2π-periodic torus in fixed dimension d≥1 with mean-zero scalar space H=L²_0(T^d), complexified when useful, normalized Haar measure. Fix a real smooth divergence-free velocity u and diffusivity κ>0. Write A=−Δ, B=u·∇, and the actual steady concentration equation κAθ+Bθ=s, mean-zero smooth source s. The unforced-flow reference is θ_ref=κ^-1A^-1s. The maximal source enhancement at order q∈R is
   E_q(u)=sup_{s ≠0} ||A^{q/2} θ_ref||₂ / ||A^{q/2}θ||₂
          = ||T_q||,  T_q=I+κ^-1 K_q,
   K_q=A^{q/2−1} B A^(-q/2).
The source normalization to fixed ||s||₂ does not affect the homogeneous ratio. Equivalence follows by varying θ over nonzero smooth mean-zero scalars (s=(κA+B)θ) and using density. Conversely all such s give smooth θ by coercivity and elliptic regularity, so no omitted sources. Each K_q maps H^r to H^{r+1} for every real r by smooth coefficient first-order calculus and A powers, hence is bounded compact on H. Real and complex norms agree by real/imaginary decomposition. On smooth functions the Fourier formula is
   (K_q)_{k,l} = (|k|/|l|)^q i u_{k−l}·l / |k|²,
where k,l∈Z^d\{0}, and u_m is the normalized complex Fourier coefficient. No nonzero coefficient couples to the removed zero mode by incompressibility.

If u is a nonconstant trigonometric polynomial, let
   R=max{|k|/|l| : k,l≠0, u_{k−l}·l ≠0}.
Define finite-rank matrix D by keeping exactly the entries of K_0 for which |k|/|l|=R, and setting all other entries to zero. Then R>1, D≠0, and
   E_q ∼ κ^-1 ||D|| R^q,              q→+∞,
   E_q ∼ κ^-1 ||D|| R^(2−q),          q→−∞.
In fact R^(-q)T_q→κ^-1D in operator norm as q→+∞, with exponentially small error. The maximum ratio is attained by finitely many pairs and the prefactor is an exactly computable finite matrix norm. Equivalently
   lim_{|q−1|→∞} E_q/R^|q−1| = R||D||/κ.
This equality of the leading two tails does NOT imply finite-order same-flow symmetry.

For constant u=U, E_q is independent of q and equals sqrt(1+||U||_∞²/κ²), where ||U||_∞ is largest absolute coordinate in this 2π integer-lattice setting, not its Euclidean magnitude.

For any smooth velocity with infinite Fourier support,
   lim_{|q|→∞} log E_q / |q| = +∞.
Thus nonconstant trigonometric-polynomial velocity is exactly the case of positive finite exponential growth rate at high orders; constant velocities are the zero exponential growth class; smooth infinite-support velocities the faster-than-every-fixed-exponential class. There is no uniform bound on E_q as q varies in the latter class despite finiteness at every fixed real q.

## 2. Independent reconstruction of the Fourier tail proof

If m≠0 and u_m≠0, some coordinate j has (u_m)_j≠0. Choose l=±e_j with m·l≥0. Then k=l+m has squared length 1+|m|²+2m·l>1, and u_m·l≠0. Thus the edge ratio exceeds 1. In the finite-support case all allowed shifts have |m|≤M, and |l+m|/|l|≤1+M/|l| uniformly. Consequently the supremum of ratios >1 is attained within a finite set, and the collection of maximizing edges is finite. More precisely, choose a cutoff L such that 1+M/L<R; outside the cutoff ratios are bounded by that number, and among the finitely many ratios inside strictly below R the maximum (if present) is strictly below R. There is therefore a common R₂∈[1,R) for all nonmaximizing edges. Incompressibility means m·u_m=0, giving u_m·l=u_m·k and
   |(K_0)_{k,l}|≤|u_m|/|k|≤|u_m|.
For q≥0, each nonmaximal entry of R^(-q)K_q has magnitude at most |u_m|(R₂/R)^q. Each row and each column contains at most one entry for each shift m. Both absolute row and column sums of the remainder are bounded by (Σ_m |u_m|)(R₂/R)^q. The Schur test gives exactly that bound in operator norm, including any constant-mode diagonal shift. In particular
   ||R^(-q)T_q−κ^-1 D|| ≤ R^(-q)+κ^-1(Σ_m |u_m|)(R₂/R)^q.
Norm continuity gives the first asymptotic with nonzero finite prefactor.

On smooth test functions, B*=-B by integration by parts, and K_q*=-K_(2−q), extending by boundedness. Thus T_q(u)*=T_(2−q)(−u) and E_q(u)=E_(2−q)(−u). Reversing u changes every coefficient sign but preserves the edge set and R, and replaces D with −D without changing its norm. Apply the positive tail result to −u at 2−q to obtain the negative tail. This is an exact leading-tail symmetry around q=1 even for flows whose finite-order enhancement curve is not symmetric.

The same norm convergence implies convergence of each fixed positive-index singular *approximation number* after rescaling to the corresponding number of κ^-1D (indeed Lipschitz in operator norm via the rank-approximation definition). This optional reformulation concerns the operator, not convergence of the optimized physical source. For constant u, K_q is diagonal i U·k/|k|² at every q. For integer k, |U·k|≤||U||_∞Σ|k_j|≤||U||_∞|k|², equality achieved in a coordinate direction with largest magnitude. This gives the stated flat curve.

If infinitely many m with u_m≠0, choose such shifts of arbitrarily large magnitude. The above unit-input choice yields off-diagonal ratio |l+m|≥sqrt(1+|m|²), arbitrarily large. For each fixed such edge, |(T_q)_{k,l}|=κ^-1|u_m·l||k|^(q−2) with nonzero fixed coefficient. Hence liminf_{q→∞} q^-1 log E_q≥log|k| regardless of the tiny magnitude of u_m. Taking arbitrarily large shifts gives +∞. The exact same argument applies to −u and reversed order by the adjoint identity. No lower bound on Fourier amplitudes or analytic regularity beyond smoothness is needed. This proves all three classes in every fixed dimension, with d=1 admitting only constants by incompressibility.

## 3. Exact finite matrices for two controls

(a) The earlier three-wave counterexample has ψ=2cos(x+y)+4cos y+cos(x+2y), u=(ψ_y,−ψ_x). Shifts are ±(1,1), ±(0,1), ±(1,2); their Fourier coefficients in ψ have magnitude 1,2,1/2, respectively. For any nonunit lattice input l, |k|/|l|≤1+sqrt(5/2)<sqrt(8), so no maximum among those. For the four unit inputs, inspect these six shifts: only l=(0,1),m=(1,2) gives k=(1,3), and l=(0,−1),m=(−1,−2) gives k=(−1,−3), maximizing norm sqrt(10). The other unit input norms are ≤sqrt(8). Both maximizing entries are nonzero (|m×l|=1) and |K_0 entry|=(1/2)/10=1/20. These use disjoint rows and columns. Hence
   R=√10, ||D||=1/20,
   E_q ∼ (√10)^q/(20κ) as q→+∞,
   E_q ∼ (√10)^(2−q)/(20κ) as q→−∞.

(b) Source basic cellular control ψ=A₀ sin x sin y, u=(ψ_y,−ψ_x), A₀ real amplitude ≠0. Shifts (±1,±1) have Fourier magnitude |A₀|/4. Nonunit inputs have ratio≤1+sqrt(2)/sqrt(2)=2. Each of the four unit inputs l hits two maximal outputs at |k|²=5, with |m×l|=1. For instance e_x maps to (2,±1), e_y maps to (±1,2), and their negatives have disjoint output pairs. Each such entry magnitude |A₀|/(4·5)=|A₀|/20, disjoint row supports for distinct input columns. Thus
   R=√5, ||D||=√2 |A₀|/20.
The source normalization ||u||₂=1 with normalized torus average gives A₀=√2 up to sign, hence ||D||=1/10. For unit amplitude the constant is √2/20. Its exact growth factor √5 explains the source's approximate numerical (2.2)^|p| tail. Translation by π in x reverses u and preserves A, so for this control E_q=E_(2−q) at all q by exact flow reversal, not only the leading tails. The three-wave control is known to lack that full symmetry by the earlier exact certificate.

## 4. Strict unique midpoint for the three-wave control, all κ>0

General lemma. Let C=K_1=A^-1/2 B A^-1/2, compact skew-adjoint real operator. If C≠0, let σ=||C||>0. Its compact self-adjoint multiple iC has eigenvalue of maximal absolute value, and complex conjugation interchanges ±iσ since C is real; choose nonzero finite-dimensional eigenspace F=ker(C−iσ I). Every vector of F is smooth by repeatedly using C's gain of one derivative on the eigenvector. E_1=||I+C/κ||=√(1+σ²/κ²), directly by skew-adjointness and maximal eigenvector. For b=(q−1)/2, K_q=A^b C A^-b on smooth functions and K_q*=-A^-b C A^b. For each φ∈F, v=A^bφ is nonzero smooth and T_qv=(1+iσ/κ)v. Thus E_q≥E_1.

Suppose q≠1 and E_q=E_1. Norm is attained on each such v. A bounded operator T with Tv=λv and ||Tv||=||T||||v|| satisfies T*T v=||T||² v (apply positive square root to ||T||²I−T*T), hence T*v=conj λ v here λ≠0. Therefore K_q* A^bφ=−iσ A^bφ, equivalently C A^(2b)φ=iσ A^(2b)φ. This establishes A^(2b)F⊂F, not a formal similarity on all H. The finite-dimensional restriction is Hermitian positive on smooth F, so has nonzero eigenvector φ∈F. Since 2b≠0, distinct positive Laplace eigenvalues give distinct powers, so φ is supported on exactly one nonzero Laplace Fourier shell. Moreover if Aφ=λ_A φ, the equation Cφ=iσφ implies Bφ=iσ Aφ by applying A^1/2 and the shell relation. Thus equality at any nonmidpoint order requires a single-shell smooth trigonometric-polynomial solution of this nonzero eigenvalue equation. This necessary condition is general; no claim that it is sufficient, or that every nonconstant flow must have strict midpoint.

For our three-wave flow assume such φ exists. Its finite nonempty support S lies in one shell, does not contain zero. Let L=max_{l∈S} l_x. For sufficiently small ε>0, generic projection directions n_+=(1,ε) and n_-=(1,−ε) each select a unique maximizing l_± from S, both with first coordinate L: since S finite, choose ε small enough that no smaller integer first coordinate overtakes L, and within that column the second-coordinate extremum is unique. For the velocity shift support, n_+ uniquely selects m_+=(1,2), n_- uniquely selects m_-=(1,1), for any sufficiently small positive ε<1/2. At k=l_±+m_± the projection is strictly larger than every input in S because the selected m has positive projection. It is therefore outside S. Its convolution coefficient in Bφ has just one decomposition into a shift and an input, because attaining the sum of the two support-function maxima requires both unique maximizers. This coefficient equals i (u_{m_±}·l_±) φ_{l_±}, so Bφ=iσ Aφ forces u_{m_±}·l_±=0. For these streamfunction shifts u_m is a nonzero complex multiple of (m_y,−m_x); hence l_± is parallel to m_±. The common first coordinate forces l_+=(L,2L), l_-=(L,L). If L=0 these are forbidden zero modes. Otherwise their squared lengths are 5L² and 2L², contradicting a single shell. This disproves equality in the general lemma and proves
   E_q>E_1 for every q≠1 and every κ>0 for this control.
Because the earlier main theorem also proves log E_q convex, unique minimization implies strict monotonic increase on (1,∞) and strict monotonic decrease on (−∞,1): for 1<a<b convexity gives f(a)≤(1−t)f(1)+tf(b)<f(b), t=(a−1)/(b−1), and similarly on the other side. Thus the curve has an exact unique minimum and two matched exponential tails despite its certified lack of reflection symmetry.

## 5. Scope

Fixed smooth periodic velocity throughout; no turbulence, device, heat-flux estimate, arbitrary bounded domains, time dependence or source convergence claim. Large enhancement values at high Sobolev order are a consequence of the objective's spectral weighting, not evidence of physically unbounded heat removal. The strict result is for a particular three-wave real field at every fixed diffusivity, with a necessary condition for equality in general; constant velocity disproves universal strictness. The source numerical cellular exponent is already known approximately; exact constants/general all-support classification are the mathematical content. All novel-priority and external-review claims remain provisional.
