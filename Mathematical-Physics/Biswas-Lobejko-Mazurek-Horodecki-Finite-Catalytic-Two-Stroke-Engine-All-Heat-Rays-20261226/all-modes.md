# All heat directions and all three operating modes of finite microscopic catalytic two-stroke machines

**Review status:** Independent internal mathematical audits recorded; original frozen source SHA256 `3d72a99728c566398bd66918ac7570a4d279c8b4556d230a055fa3e2d887341e`. No external peer review or settled priority. Original conjecture and other-device question are §VII Conclusion p19. Known qubit cyclic construction credited; Fu et al. qubit refrigeration prior included in modes companion.

Companion to Biswas–Łobejko–Mazurek–Horodecki all-dimension engine manuscript, 26 December 2026. Primary Phys.Rev.E110 044120 (2024), arXiv:2402.10384v2, §VII Conclusion printed p19 explicitly asks whether catalysis also improves coolers and heat accelerators. Appendix A §1 gives modes by signs, Proposition9 compares common ratio η=W/Q_h. We characterize every possible heat direction with finite catalyst, the strict refrigeration advantage, and the exact circumstances in which the noncatalytic heat accelerator already has the optimal dimensionless ratio. This is the same theoretical program, not a new hardware performance claim.

Prior credit: source Theorems5–6/Definition3 cyclic qubit permutations, source Appendix B Birkhoff characterization for engine, and follow-on Fu–Pan–Fan–Tang–Su–Lin–Chen, *Unlocking inaccessible performance of the quantum refrigerator with catalysts*, arXiv:2507.12016v3 (2025), directly extends catalyst qubit refrigerator COP/cooling and operating range, including two permutation types in that two-qubit model. We do not claim first catalytic refrigerator enhancement or novel qubit mechanism. The present claim concerns arbitrary finite nonconstant Hamiltonians, exact all-directions theorem, uniform noncatalytic strict margins, and accelerator optimum classification from the basic model; exact conventional searches located the Fu qubit result but no direct arbitrary finite-dimension characterization including accelerator. Broader correlating-catalysis state conversion theorems and standard entropy, Gibbs passivity, Schur–Horn, Birkhoff and Pinsker are prior. This is constructive extension, priority provisional, no claim over 2025 conference or continuous-device results.

## 1. Model and theorem

Identical model as source Definition1, Eqs1–8,10–13. Finite H_h,H_c each nonconstant, β_h∈(0,β_c), independent initial product Gibbs τ_h⊗τ_c. Arbitrary finite catalyst with initial σ and H_C=0 without loss for heat energies. Arbitrary work-stroke unitary U preserves catalyst marginal exactly; hot and cold systems fully reset independently after it. Heat signs Q_i=Tr H_i(τ_i−ρ_i') positive when bath supplies heat to body, extracted work W=Q_h+Q_c. Define the strict Clausius half-plane
\[
 \mathcal H=\{(x,y)\in\mathbb R^2:\ \beta_h x+\beta_c y<0\}.
\]
The following hold:

(a) A nonzero direction v is attained as heat pair (Q_h,Q_c)=λv for some λ>0 by a finite catalyst and permutation work stroke iff v∈H. In fact for each v∈H, all sufficiently small positive λ are attainable, using larger finite direct-sum catalyst. Zero vector attained by identity. No nonzero direction on the Clausius boundary is attainable. This is a local ray statement, not a complete characterization of attainable magnitudes along each ray.

(b) Refrigerators (Q_c>0,W<0) have precisely attainable coefficients of performance COP=Q_c/(−W) in (0,β_h/(β_c−β_h)), using finite catalysts. Every fixed noncatalytic pair that admits refrigeration has a uniform strict COP margin below Carnot, and a finite catalyst strictly improves that optimum. If no noncatalytic refrigeration is possible, a catalyst makes it possible. Approaching Carnot requires Q_c→0 uniformly over catalysts.

(c) Heat accelerators with strict Q_h>0 and W≤0, including the source's zero-work edge, have exactly attainable ratios η=W/Q_h∈(−∞,0] by finite catalyst. Equivalently for strictly work-consuming accelerators W<0 the performance R=Q_h/(−W) ranges over all positive reals, unbounded above; at W=0 positive heat transfer is also attained exactly. For fixed noncatalytic bodies, maximal η=0 is achievable iff either a noncatalytic engine can operate or the spectra of H_h,H_c have a common positive energy gap. In these cases the optimal accelerator ratio is already attained noncatalytically, so no universal strict ratio improvement by catalyst is possible. Otherwise every noncatalytic accelerator with Q_h>0 has a uniform strict negative margin η≤−δ for some δ>0, if such accelerators exist; catalytic η=0 strictly improves it. We make no universal statement about maximizing amount of transferred heat at zero work or fixed ratio.

## 2. Necessary heat direction and finite construction

For every admissible work stroke, entropy preservation and exact catalyst marginal return imply
\[
 D(\rho'_{C,h,c}\Vert \sigma\otimes\tau_h\otimes\tau_c)
 =-\beta_h Q_h-\beta_c Q_c.
\tag{1}
\]
Even singular σ is harmless: PSD and preserved marginal imply final support within suppσ⊗h⊗c; use logs restricted to support. Entropy unchanged under unitary; catalyst log-σ expectation unchanged by marginal. Relative entropy is nonnegative, equality iff final state is initial, then both heats zero. Thus every nonzero attainable pair lies strictly in H.

To construct all directions, choose two energy eigenvectors on each body with positive gaps ω_h,ω_c. On their joint sector, conditional Gibbs excited weights proportional a_h=e^-β_hω_h and a_c=e^-β_cω_c. Let A=a_h/[(1+a_h)(1+a_c)], B=1/[(1+a_h)(1+a_c)], D_1=a_h a_c/[(1+a_h)(1+a_c)]. With catalyst dimension d=m+n for positive integers m,n, choose cyclic sequence m H letters and n C letters. At catalyst index i apply disjoint swap |i,10>↔|i+1,00> for H, or |i,10>↔|i+1,11> for C. All origins distinct and no origin can be a target, targets distinct by catalyst index. For catalyst probabilities p_i, net directed current J_i=Ap_i−b_i p_{i+1}, b_i=B or D_1. Exact return iff J_i=J common. Write r_i=b_i/A and R_0=∏ r_i=a_h^{-m}a_c^n. For R_0≠1, the cyclic equations yield
\[
 p_i=\frac{J/A}{1-R_0}\left(1+\sum_{j=1}^{d-1}\prod_{\ell=0}^{j-1}r_{i+\ell}\right).
\]
Normalize Σp_i=1 to give unique solution with all p_i>0, and J has sign 1−R_0. For R_0=1 current zero, not used. Direct energy bookkeeping gives conditional sector pair (mω_hJ,−nω_cJ). Extending the unitary by identity off the selected sector scales both heats by its positive initial Gibbs probability s. Catalyst remains exactly returned in full space and no postselection is involved.

Hence with r=nω_c/(mω_h)>0, the following directions occur:
- If r>β_h/β_c, then R_0<1 and J>0, so Q_h>0,Q_c<0 and −Q_c/Q_h=r.
- If 0<r<β_h/β_c, then R_0>1 and J<0, so Q_h<0,Q_c>0 and Q_c/(−Q_h)=r.

These r values from n/m are dense in each stated open interval. For any exact real ratio in either interval choose two such bracketing rational ratios r_-<r<r_+. Use a direct-sum catalyst σ=λσ_-⊕(1−λ)σ_+ and block-diagonal permuting unitary on body and catalyst. Each branch returns its own normalized catalyst exactly; because branch weight is unchanged, the full catalyst returns. If x_i=|Q_{h,i}|>0, choose λ=x_+(r_+−r)/[x_+(r_+−r)+x_-(r−r_-)]; absolute hot heat and cold heat ratio then equals r. This is exact finite operation, not an external random mixture. Thus every permitted opposite-sign direction in H attained. In particular r=1 is exactly attainable with Q_h>0, Q_c=−Q_h<0, W=0 because β_h/β_c<1. No need rational equality of gaps.

Remaining nonzero directions in H have both heat coordinates nonpositive, including negative axes. Local swap on two distinct Gibbs energy levels raises a body's average energy strictly (lower level starts with higher population), so its Q<0 while other Q=0. Direct-sum mixture of these two local swaps gives every strictly negative-negative ratio exactly (or local swap alone for axis). Finally mix any realized heat pair with an identity block in a larger catalyst, exact marginal return, to achieve any positive scale up to its original magnitude. This proves (a) without requiring entire finite-magnitude attainable set.

## 3. Refrigeration classification and strict enhancement

Let c=Q_c>0, I=−W>0. Then Q_h=−I−c, so (1) is
\[
 D=\beta_h I-(\beta_c-\beta_h)c.
\tag{2}
\]
Strict positivity gives 0<c/I<β_h/(β_c−β_h). All such values attained by part(a), or by opposite-sign construction with r=Q_c/(−Q_h) and COP=r/(1−r), mapping (0,β_h/β_c) onto full permitted COP interval. This is exact even if ratio irrational.

For fixed noncatalytic H, write heats and D of any work-stroke unitary as convex combination of finitely many permutation heats and D_j. This follows from diagonal population doubly stochastic mixing and Birkhoff theorem, and D linear in heats by entropy identity for unitary or each permutation. If refrigeration exists then some permutation has c_j>0. Such permutation has W_j<0 by Clausius; D_j>0. Define δ=min_{j:c_j>0} D_j/c_j>0 finite. On any unitary with c>0, including possible negative cold-heat permutation contributions,
\[
 D=\sum_j\lambda_j D_j\ge \delta\sum_{j:c_j>0}\lambda_j c_j\ge\delta c.
\]
Combining (2) yields noncatalytic COP≤β_h/(β_c−β_h+δ), strictly below Carnot, and this bound is attained by the minimizing permutation. If no positive-c permutation exists, no unitary can refrigerate. Thus finite catalytic advantage generalizes the already established two-TLS Fu et al results to all finite dimensions in exact model.

Quantum Pinsker and trace-norm contraction yield D≥2c²/R_c² for spectral range R_c=max H_c−min H_c, using midpoint shift of H_c on traceless state difference. Then (2), with r_COP=c/I, gives
\[
 0<c\le \tfrac12 R_c^2 [\beta_h/r_{\rm COP}-(\beta_c-\beta_h)].
\]
The right tends zero as COP→Carnot, uniformly in catalyst dimension and choice. This is per-cycle cooling amount, not power or cooling rate.

## 4. Accelerator classification, including exact noncatalytic case

For accelerator as source Appendix A §1 says W≤0,Q_h≥0, restrict to Q_h>0 so η defined. Part(a) proves catalytic attainability of every η∈(−∞,0], since choosing Q_c/Q_h=η−1 gives r=1−η≥1>β_h/β_c. In particular η=0 physically means positive heat flow hot to cold with zero net work, thermodynamically permitted and not an engine. Its exact catalyst construction may be viewed as positive-work engine and work-consuming accelerator blocks with their work contributions canceling. Catalyst state exactly restored globally. Do not interpret zero net work as vanishing entropy production: (1) at W=0 is D=(β_c−β_h)Q_h>0.

Write t for fixed noncatalytic joint Gibbs population vector, and E for additive joint energy vector. By Schur–Horn, the attainable diagonal of V diag(t) V* for arbitrary unitary V is exactly the convex hull of permutations of t; not just contained in it. Thus attainable heat pairs equal the finite polytope hull of all permutation heat pairs. This stronger direction than Birkhoff containment matters for constructing zero-work mixtures.

If some noncatalytic engine exists with W_e>0,Q_{h,e}>0, mix its heat pair with the local cold heating swap, whose W_l=Q_{c,l}<0,Q_{h,l}=0. Choose positive weights summing1 so mixed W=0. Mixed Q_h>0. Schur–Horn ensures this mixture heat pair realized by a single noncatalytic unitary. Hence η=0 already noncatalytically attainable whenever any engine exists.

If H_h,H_c share a positive common gap ω, choose hot levels e_h^0<e_h^1 and cold levels e_c^0<e_c^1 with both gaps ω. Joint |10>,|01> have equal total energy, but initial probabilities ratio exp((β_c−β_h)ω)>1 from |10> to |01>. Their transposition decreases hot energy by ω(p_10−p_01)>0, increases cold by same amount, W=0 exactly. Thus shared gap also suffices.

Conversely assume no engine and no common positive gap. Then every unitary, in particular every permutation, has W≤0. Equivalently t is globally passive in additive energy E: if some pair E_i<E_j had t_i<t_j, their swap would yield positive W, contrary to assumption. Any permutation with W=0 assigns populations in a globally energy-nonincreasing arrangement again (otherwise a strict inversion could be swapped to lower total energy below passive optimum). Therefore each exact total-energy level block has unchanged multiset of populations: both initial and final vectors are sorted across strictly ordered blocks, and any ties crossing block boundaries involve equal population values only. Without common positive gap, two joint levels with same total E cannot differ in hot energy: differing hot energies at equal total force equal opposite cold gap. Thus hot energy constant on each total-energy block. Since total population per block unchanged under a zero-work permutation, its Q_h=0. Cold likewise. A convex-diagonal representation of any zero-work unitary can place positive weight only on zero-work permutations, because all W_j≤0 and mixture W=0. Hence that unitary also has Q_h=0. This proves necessity of engine or common-gap alternatives for noncatalytic accelerator η=0.

Still in the no-engine, no-common-gap case, every permutation with x_j=Q_{h,j}>0 has W_j<0. If any accelerator exists there must be such a permutation, since diagonal mixtures preserve x linearly. Put δ=min_{j:x_j>0}(-W_j/x_j)>0. All other permutations have −W_j≥0, so any accelerator x>0 satisfies −W≥δ Σ_{j:x_j>0} λ_j x_j≥δ x. Thus η≤−δ<0 and bound attained by the minimizing permutation. In accelerator COP convention Q_h/(−W), exact optimum is 1/δ finite. If no such permutation, no noncatalytic accelerator with strict positive hot heat exists at all. This is a complete finite characterization for the ratio objective, with positive vs zero-work distinction.

Examples: two identical positive gaps at different temperatures have shared gap and already allow zero-work heat transfer by ordinary swap, so catalytic strict accelerator-ratio advantage is not universal. By contrast two qubits with ω_c>ω_h and β_cω_c>β_hω_h have no engine by the usual Otto range, no common gap, and ordinary 10↔01 swap is accelerator W<0,Q_h>0 with finite ratio. Catalyst attains zero-work heat transfer positive without requiring gap resonance.

## 5. Exact scope of source Appendix A inequalities

The source Proposition9 states using common η=W/Q_h a claimed iff cooler condition η≥1−β_h/β_c. Under the source's strict cooler definition Q_c>0,W<0, exact dedicated restriction is actually
\[
 1-\beta_h/\beta_c < \eta <1
\]
for unitary work strokes with positive cooling. Lower strictness from (1), upper from η=1+Q_c/Q_h with Q_h<0. Conversely if η lies in this interval and heat pair satisfies strict Clausius and Q_h≠0, then Q_h must be negative: if Q_h>0, coefficient β_c(η−η_C)Q_h in β_hQ_h+β_cQ_c is positive, impossible. Hence W=η Q_h<0 and Q_c=(η−1)Q_h>0. Thus correct strict equivalence on actual nonzero unitary heat pairs. Literal source condition omits upper endpoint and is false, e.g. a local hot-only excitation gives Q_h<0,Q_c=0, η=1, not cooler. Both local excitations give Q_h<0,Q_c<0, η>1, likewise not cooler. Another degenerate case Q_h=0 makes η undefined, including cold-only local excitation; source weak accelerator definition permits such zero-hot-heat cases but our theorem explicitly restricts positive hot heat for ratio. This is a source wording correction, not an accepted erratum. When discussing source's broader entropy-nondecreasing CPTP strokes, its non-strict Carnot boundaries may be possible only with zero relative entropy and no actual heat for exact catalyst return; our claims here are restricted to actual unitary work strokes.

The ordinary refrigerator COP comparison by Fu et al arXiv:2507.12016 already covers two TLSs; our arbitrary finite Hamiltonian extension and accelerator ratio classification are distinct from their proof. Source engine advantage addressed in previous note. No claim for physical cycling speed, simultaneous enhanced cooling/work amounts, infinite systems, energy-conserving work strokes, self-contained machines, fixed small catalyst bound, or actual device/commercial performance. Priority provisional.
