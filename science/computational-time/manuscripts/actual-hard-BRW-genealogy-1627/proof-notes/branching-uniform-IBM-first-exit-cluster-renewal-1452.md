# Critical continuous Yule first-upper-exit cluster: exact renewal and derivative-mark law

Dec22 14:52 wake. Standalone candidate; fresh independent audit requested. Model unrestricted rate-one +1 child, parent survives at same location (equivalently binary split into continuing parent and new child), all positions centered by deterministic drift −e. Start one particle at 0. Stop each actual branch at its first crossing of fixed positive level x (stop child only if crossing; continuing parent is separate future branch). The finite first-exit point measure ℐ_x records overshoots o in [0,1]. No selection or stationary assumption in this note. This microscopic theorem is later used for actual selected high contacts, not itself a family-size transfer.

## 1. Uniform moments and exact DDE

By stopped many-to-one with weight exp(position), tilted particle is centered Poisson S_t=P_{et}−et. It hits every upper level almost surely (centered finite variance walk oscillates, e.g. integer skeleton). Thus exact E Σ_hit exp(o)=exp(−x), and E Z_x between e^-1 exp(−x) and exp(−x), where Z_x=number of first exits. Justify stopping-line many-to-one by finite horizon first, then monotone convergence for positive sum. In particular Z_x finite a.s. The expected number of exits after time T is at most exp(−x) P_tilt(τ_x>T)≤C exp(−x)(x+1)/sqrt(T+1) by upper half-line survival (audited branching-Barak-Erdos-soft-rank-continuous-heat-1252.md §1).

Also E[Z_x(Z_x−1)]≤C exp(−x), uniformly x>0. Unique split birth for ordered pair of first exits, from parent y<x. Expected two independent suffix exit counts product ≤C exp(2(y−x)) even if child is immediate exit (count one and exp(y+1−x)≥1). Expected integrated unselected parent count in unit gap bin d=x−y≥0 before upper killing ≤C exp(−x+d+1)(d+1) by weighted many-to-one and all-time upper-killed Green §1 of cited heat note, starting raw1. Sum product over gap bins gives C exp(−x) Σ exp(−d)(d+1), finite. Birth rate1, ordered factor2. Thus P(Z_x>0)≥c exp(−x) by Paley from first and second moments; all constants uniform.

Fix arbitrary measurable function f:[0,1]→[0,1], q_f(x)=1−E ∏_{o∈ℐ_x} f(o) for x>0 (empty product1). Set q_f(x)=1−f(−x) for −1≤x≤0, representing an immediate boundary hit. First root birth at T~Exp(1), parent at −eT and child at 1−eT. Future independent, so
 q(x)= ∫_0^∞ e^-t (q(x+et)+q(x+et−1)−q(x+et)q(x+et−1))dt, x>0.
The integrand bounded; rewrite as exponential times integral over x+et and differentiate a.e. to obtain
 e q'(x)=−q(x−1)(1−q(x)).
Here q locally absolutely continuous on (0,∞), no assumed match at x=0. Set w(x)=e^x q(x). On x>0, 0≤w≤1 by first moment bound; also 0≤w≤1 on [−1,0]. Then
 w'=w−w(x−1)+e^-x w(x)w(x−1).
K(x)=w(x)−∫_{x−1}^x w(s)ds has derivative K'=e^-x w(x)w(x−1)≥0 a.e. Bounded K has finite limit, necessarily0: ∫_1^T K(x)dx uniformly bounded by cancellation of translated integrals of bounded w. Hence K(x)=−R(x), R(x)=∫_x^∞ e^-s w(s)w(s−1)ds, 0≤R(x)≤e^-x.

## 2. Exact renewal and rare cluster convergence

For x>0, w(x)=G(x)+(U*w)(x), where U is uniform probability on (0,1) and
 G(x)=1{x<1}∫_{x−1}^0 w(s)ds−R(x).
Convolution restricted to [0,x]. Iterate Volterra equation, bounded w and convolution bound U^{*n}([0,x])≤x^n/n! give exact solution w=G+u*G, u=Σ_{n≥1} density U^{*n}. Renewal density u(x)=2+O(e^-c x) for x>1, with fixed constants: Laplace transform of u−density(U) is F(z)^2/(1−F(z)), F(z)=(1−e^-z)/z. On imaginary axis |F(it)|<1 for t≠0; simple root at0 with derivative−1/2, and uniform O(1/|Im z|) on bounded strips. Thus some strip Re z≥−c has no denominator roots other than0 (compactness away from 0). Shift inverse Laplace contour for the integrable O(|t|^-2) transform to Re z=−c, picking residue2; horizontal edges vanish. This proves stated exponential bound and bounded u on compact intervals (also direct series).

|G(x)|≤1{x≤1}+e^-x uniformly over f, so exact limit with **uniform** exponential error
 w_f(x)=C_f+O(e^-c' x), C_f=2∫_0^∞ G(s)ds
 =2∫_{−1}^0 (s+1)e^s(1−f(−s))ds−2∫_0^∞ s e^-s w(s)w(s−1)ds.
Fubini valid by absolute convergence. C_f≥0, and C_0>0 by Paley. In particular, choose f=1 except 0 on an interval I⊂[0,1]; then C_f≤2∫_I (1−o)e^-o do≤2|I|, so
 e^x P(any first-exit overshoot in I)≤2|I|+C e^-c'x.
This holds uniformly I, including endpoints (length0). No lattice phase is being averaged unconditionally; the continuous drift/Exp birth renewal produces this bound directly.

Let ν_x be finite measure e^x P(ℐ_x∈·, Z_x>0) on nonempty finite point measures of [0,1]. Total mass tends C_0; second count moments bounded uniformly (above). Compactness of point-measure sets with at most M atoms and Markov yield tightness; every weak subsequential limit has generating functionals ∫(1−∏f) dν=C_f for continuous f∈[0,1]. These determine finite point process law (total mass known, ordinary Laplace functionals f=exp(−g) for nonnegative continuous g). Thus unique finite measure ν, weak convergence ν_x→ν, ∫ Z² dν≤C, and ∫Σ e^o dν=1 by exact first weighted moment and uniform integrability from second count moment. This is a rare **cluster** law, not one hit.

## 3. Derivative marks and unit Pareto coefficient

At each stopping-line child attach independent copy of critical derivative martingale limit D>0 of subsequent unrestricted Yule centered drift−e. Independence conditional full exploration below stopping line: future subtrees disjoint, independent at each hit. The limit exists and positive from unit-time BRW skeleton (audited Seneta–Heyde/derivative gate in earlier 4477 and prefix takeover). Primary Buraczewski–Iksanov–Mallein arXiv:2002.05215v1 Theorem 2.2 and Remark 2.3 give tP(D>t)→1. Verify: unit skeleton displacements in k−e (negative-sign convention V=e−k), with k=0,1 occurring positive probability. Origin nonarithmetic condition (1.5) in that paper asks not supported on δZ, and irrationality of e gives this since 1 and e cannot both be integer multiples of δ. Boundary slope mean from Poisson(e) tilt exactly centered, variance e. Unit-time Yule count geometric, all moments; expected Σ exp(c k) finite for every c by first moment exp(exp(c)); Hölder plus inequality (Σ e^{k})^m≤count^{m−1}Σe^{mk} bounds all positive moments of W1. Weighted polynomial displacement factors similarly, or absorb by exponential moments. Thus their sufficient EW1(log_+W1)^3 + E ~W1(log_+~W1)^2 finite. Derivative normalization is D=Σ(−position)e^position limit (no arbitrary scaling), matching theorem coefficient1. No need claim affine-lattice point nonarithmetic: explicitly origin nonarithmetic.

Extend ν by conditionally iid independent D marks. Weak convergence of marked cluster measures follows continuous bounded tests + tight mark tails (on finite counts, mark kernel independent and same law; integrate by finite-coordinate permutation symmetric functions). Define S=Σ e^o D_i. Then
 lim_{z→∞} z ν(S>z)=1.
For each fixed nonempty cluster of n overshoots, finite independent heavy-tail convolution has tail coefficient Σ e^o: proof upper split if sum>z and no term>(1−ε)z then at least two terms exceed εz/n (prob O(z^-2) for fixed n), lower union of terms>z; then ε↓0. Dominating z P(S>z |cluster)≤C n² by union if at least one D_i>z/(e n), using uniform bound sup_t tP(D>t)<∞. DCT via ∫n²dν finite gives coefficient ∫Σ e^o dν=1. Similarly probability (under ν) of ≥2 marks e^o D_i>u e^A is O_u(e^-2A) by conditional union pairs. Therefore for fixed u>0
 lim_{A→∞} e^A ν(e^-A S>u)=1/u,
and multiple individually macroscopic marks vanish after e^A rescaling. This is underlying unselected derivative-mark Pareto intensity, not yet selected reproductive fraction. The mark sum result remains valid without computing C_0 explicitly.

Scope: no claim about selected process in this standalone proof, no full genealogy/B-S claim. Fresh cold audit requested.