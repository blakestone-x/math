# Disordered exclusion on rings: exact all-order rotation–complement symmetry outside two proposed mechanisms, and simultaneous bias/density symmetry at nonuniform bond ratio

Two independent internal mathematical/source audits passed for this structural correction; priority provisional. No first-disproof claim for already-refuted quadratic conjecture; no external acceptance or author erratum asserted.

## 1. Source and priority
I. Sakai and T. Akimoto, *Symmetry breaking of current response in disordered exclusion processes*, Phys. Rev. E 113 (2026), 044123 DOI10.1103/21vm-n8gp; arXiv:2512.03316 latest v2 dated 17 Apr 2026, https://arxiv.org/abs/2512.03316, exact https://arxiv.org/pdf/2512.03316v2. Model §II Eq1 uses p_i(ε)=(1+ε) w_{i,i+1}/2 and q_i(ε)=(1−ε)w_{i,i−1}/2, all positive baselines with product equality for equilibrium. §III.A/B (lines143–186) and §III.C printed p3 state nonuniform bond bias ratio violates particle-hole symmetry; §III.D gives uniform ratio condition (i) and inversion correspondence (ii), then conjectures nonzero ε² coefficient whenever neither holds. It also says inversion with nonuniform ratio breaks particle-hole symmetry. Appendix C p7–8 specifies site inversion index formulas. The current abstract's if-and-only-if wording already has to be read in light of condition (ii) explicitly allowed in body. Our result addresses the sharper claims in body, not the abstract in isolation.

**Material direct priority:** external Turing/omega-institute independent Dec2026 exact counterexample https://www.trureturing.org/research/sakai-akimoto-2026-disordered-exclusion-quadratic-response/ and formal declaration https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/StatisticalMechanics/DisorderedExclusionQuadraticResponseRefutation.html already refute the ε² necessity conjecture by a 4-site exact cancellation but with nonzero fourth coefficient (thus the current not genuinely odd). Do not attribute first disproof to this work. Distinct results below: an explicit symmetry mechanism guaranteeing exact oddness at every order outside both conditions, infinite family on every even ring and full tilted-process symmetry, plus simultaneous exact bias and density symmetries for all fillings with nonuniform ratio (contrary to additional §III.C/D statement). Classical ASEP particle-hole, reflection and rotation identities are not new, see e.g. homogeneous cyclic symmetry discussion arXiv:cond-mat/0611701 §II.B; this proof combines them for the specific disordered rate environment and classifies all such site-permutation/complement conjugacies. Direct live repository exact source ID, author and bias-reversal query yielded no internal match; conventional exact searches for rotation complement half-filling current and source retrieved source and quadratic cancellation, not this structural family. Priority remains provisional.

## 2. Actual generator and transformation rule

Use cyclic site indices j∈Z/LZ, L>=4 (avoid degenerate parallel directions on 2-site ring). Denote forward and backward *bond* baselines A_j=w_{j,j+1}, B_j=w_{j+1,j}. The source condition is Π_j A_j=Π_j B_j, and bond ratio r_j(ε)=(1+ε)/(1−ε) A_j/B_j for |ε|<1. Let η_j∈{0,1}, Ση=N. At bond j a configuration 10 flips to 01 with rate (1+ε)A_j/2 and adds +1 to total signed jump count I(t); 01 flips to 10 with rate (1−ε)B_j/2 and adds −1. For 0<N<L and |ε|<1 the finite state chain is irreducible, since any adjacent swap of unequal occupancies allowed with positive rate and these generate all fixed-count configurations. Its stationary current per bond equals (1/L) times total signed-jump mean rate by conservation. Stationary distribution rational analytic in ε near zero by finite irreducible generator (tree formula or invertible linear system); thus all exact oddness statements imply vanishing even Taylor coefficients. The endpoints ε=±1 are interpreted by continuity if desired; proofs for |ε|<1 suffice for conjecture. No appeal to mean-field factorization.

Let g be any dihedral permutation of sites, with orientation s=+1 for rotation (j→j+t), s=−1 for reflection (j→t−j). It maps bond j to F(j), where respectively F(j)=j+t or F(j)=t−j−1. Optionally complement occupations, e∈{0,1}; transformed η' satisfies η'_{g(j)}=η_j for e=0 and 1−η_j for e=1. Every allowed hop maps to an allowed hop, sign multiplier τ=s(−1)^e. It maps sector N to N'=N if e=0 or L−N if e=1.

The following conditions are necessary and sufficient for this map to conjugate the ε-chain to the τ ε-chain for **all biases** (and reverse/preserve signed count consistently):
- τ=+1: A_{F(j)}=A_j and B_{F(j)}=B_j for every j.
- τ=−1: A_{F(j)}=B_j and B_{F(j)}=A_j for every j.

Indeed a positive hop of original rate (1+ε)A_j/2 becomes positive or negative according to τ. The target hop rate at bias τ ε is then (1+ε)/2 times the corresponding A or B at F(j); equality is exactly listed. Same reasoning for reverse hop. Necessity for any 0<N<L follows each bond supports both orientations in some configuration. This is a complete classification among the specified transformations, not of arbitrary nonlinear state permutations or accidental equal mean currents.

Because rates and signed increments agree, path laws under corresponding initial configurations map exactly; in stationary law

   (I_{N,ε}(t))_{t>=0}  =_law (τ I_{N',τ ε}(t))_{t>=0},
   J_N(ε)=τ J_{N'}(τ ε).                                  (1)

For any real counting-field θ and finite horizon expectation of exp(θ I), this transforms θ→τθ; equivalently finite tilted generators are similar by the configuration permutation. Thus long-time current cumulant generating function (Perron eigenvalue, for real θ) has same exact transformation. This statement includes all fluctuation orders and no mere stationarity approximation.

In particular, bias-odd mechanisms of this class are (a) reflection without complement, preserving N, source condition (ii); (b) rotation combined with complement, exchanging N↔L−N, hence enforcing oddness in half-filled sector on even L. The second is the missing mechanism. Density-symmetric mechanism without changing bias is reflection combined with complement with arrays preserved separately. A rotation without complement is only ordinary spatial symmetry and does not reverse current. Uniform ratio with equilibrium forces A=B; then complement alone maps reversed bias and complementary filling as a special case. No assertion that either these rate symmetries or uniform ratio alone classifies every stationary current, which may have accidental cancellations (the external prior example).

## 3. Every even ring has a strict non-inversion all-order counterfamily at half filling

Let L=2m>=4 and choose arbitrary **pairwise distinct positive** numbers A_0,...,A_{L−1}. Define

   B_j=A_{j+m}.                                           (2)

The equilibrium product equality holds by permutation. The ratio A_j/B_j is not constant: if constant positive r, product equality gives r=1, forcing A_j=A_{j+m}, contradicting distinctness. Thus condition (i) fails.

For rotation by m, F(j)=j+m, we have A_{F(j)}=B_j and B_{F(j)}=A_{j+2m}=A_j. Complement plus rotation therefore gives exact (1) with τ=−1. At N=m, N'=N, so

   J_m(ε)=-J_m(-ε) for all |ε|<1,

and stationary signed-current process and tilted spectra obey the full mirror identity (1). The source's ε² contribution vanishes, as do all even powers, not just an isolated quadratic cancellation. Interacting regime N=m≥2 and number holes≥2, all rates strictly positive.

Check also literal source condition (ii) even under mixed-choice reading. In site notation source p_{k+i}(ε)=q_{k−i}(−ε) or q_{k−i+1}(−ε) for all i around a fixed center k (indices mod L). Here q_ell baseline is B_{ell−1}=A_{ell−1+m}, while p_ell baseline A_ell. Since all A distinct, first equality means 2i ≡ m−1 (mod L), second means 2i ≡ m (mod L). With even L, these are consecutive residues and exactly one is even. The map i→2i mod L attains m≥2 distinct even residues, so these two equations cannot cover every i, even if one may choose different alternatives at different indices. Thus no source inversion correspondence. In bond language the reflection F(j)=t−j−1 would require A_j=A_{t−j−1+m} every j, forcing 2j constant impossible. There is no independent loophole at L=4.

For example A=(1,2,3,4), B=(3,4,1,2), N=2. Products both 24; ratios (1/3,1/2,3,2), not constant. This example is different from the external prior nonodd cancellation (and avoids needing any exact matrix-tree coefficient computation). It is a full-dimensional family within the linear symmetry subspace B=shift_m A, with arbitrarily large even rings. It need not be generic among independent continuous site/bond rates; no almost-sure random-disorder counterclaim.

Classification refinement: if A_j all distinct and rotation-complement mechanism exists, conditions imply A_{j+2t}=A_j, hence 2t≡0 (mod L). If t=0 then B=A, uniform ratio. Otherwise L even, t=L/2 and condition exactly (2). Thus (2) captures all such nontrivial rotation-complement mechanisms with distinct forward rates.

## 4. Both symmetries at every filling despite nonuniform ratio

A separate explicit family addresses the stronger claim in body that nonuniform ratio forces particle-hole symmetry violation, including when inversion supplies bias oddness.

Let even L>=4 and two distinct positive a,b. Set A_j=a when j even, b when j odd, and B_j=A_{j+1}. This is already a standard **site-disorder** example: reverse departure from site j+1 has baseline B_j=A_{j+1}, so both departure directions from each site have the same baseline a or b. It satisfies equilibrium product equality and nonconstant ratios a/b,b/a.

Use site reflection g_1(j)=1−j, whose induced bond map F_1(j)=−j preserves parity. Therefore A,B each preserved; reflection plus occupation complement has τ=+1 and N'=L−N. By (1),

   J_N(ε)=J_{L−N}(ε)                                    (density symmetry).

Use site reflection g_2(j)=2−j, bond map F_2(j)=1−j flips parity, hence swaps A,B. Reflection without complement has τ=−1 and N'=N. By (1),

   J_N(ε)=-J_N(-ε)                                       (bias symmetry).

Both exact for every filling and bias. Thus the source's statement that nonuniform ratio necessarily breaks particle-hole symmetry, including under inversion correspondence, is false for a deterministic allowed site-disorder realization. This example does satisfy inversion condition (ii); it addresses a separate symmetry assertion, not the neither-condition quadratic conjecture of §3. All finite-time signed counts and tilted spectra obey corresponding identities as above. More generally any arrays with separate-preserving reflection and a swapping rotation have both a separate-preserving reflection-complement and a swapping reflection obtained by composition; this supplies any finite period beyond alternating when such dihedral relations hold.

The source simulations in iid continuously distributed trap landscape may indeed have neither structural symmetry almost surely. Our exact counterfamilies are exceptional rate sets, not contradictions to numerical typical-disorder observations. The source makes an unqualified deterministic statement on rates; that is the scope corrected here.

## 5. Summary
The exact all-order conjugacy classification among rotations/reflections and optional occupation complement identifies a missing rotation-complement bias-reversal mechanism at half filling for disordered rings. Pairwise-disinct forward rates with opposite-half swapped reverse rates defeat both listed source mechanisms but preserve all-order oddness, in contrast to the already-known 4-site quadratic-only cancellation. Independent alternating site disorder gives simultaneous bias and particle-hole current symmetries at every filling with nonuniform ratio, directly falsifying another source implication even when inversion condition holds. This is a mathematical statement about the actual finite exclusion generator, not a mean-field approximation or physical-device experiment. The underlying classical symmetries and prior published conjecture refutation credited; no classification of all possible accidental current equalities, generic random-disorder conclusions or new first-priority claim.
