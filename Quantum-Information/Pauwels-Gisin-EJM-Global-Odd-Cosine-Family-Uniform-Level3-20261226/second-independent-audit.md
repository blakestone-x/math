# Independent cold mathematical audit and second explicit global cosine construction: odd-qubit EJM

Exact main candidate 22,192 UTF-8 B SHAac7d843cc01a1534491d1a9f6d41900af81eb10f3cdfa403769c58de235ec8bc. Mathematical PASS, literal published-source open question scope PASS. Priority provisional. Two explicit global odd constructions address the same source question, not separate problem counts, and no implementation/hardware claim.

## Main parity-code construction audit

Primary Pauwels–Gisin arXiv:2607.16020v2 §IV.2–IV.3 lines139–181 and §VI lines197–200 independently verified: even support is punctured coordinate-zero subcube, scan covers only subsets of forced-zero qubits, odd n≥5 universal cosine closed form absent, n3 isolated in ansatz. Main candidate uses arbitrary Boolean indicator, a legitimate phase polynomial in same fixed Pauli-orbit ansatz. Exact all odd n≥5 phase path f_EJM+τ1_A gives unchanged signed axes cosθ for θ=πτ/2 from τ0 EJM to τ1 one-uniform. This addresses the literal gap, not the already solved all-n EJM existence or network nonlocality question.

Orbit/conjugation setup and exceptional baseline phase independently audited previously (local manuscript). For any Pauli row P' = i^k X^a Z^b, c=a⊕b, baseline pair entries γχ_c(z) with γ=i^(k+|a|)(−1)^{a·b}; exceptional z0 and za acquire −i,+i before phase perturbation. Hermiticity parity gives χ_c(a)=(-1)^(k+|a|); paired entries complex conjugate. For odd type γ=iη, unperturbed exceptional real entries both η, assuming s(a)=1 they contribute 2η cosθ. Bulk reals equal −η sinθ times sum χ_c(z)(s(z+a)−s(z)) excluding pair. All-coordinate sum is −2 Σ_A χ_c; exceptional terms +1 each, so bulk zero iff Σ_A χ_c=−1. For even γ=η, exceptional imaginary pair cancels if s(a)=0; unperturbed real bulk −2η because c≠0. Cos correction η(cosθ−1) times signed crossing sum, exact desired factor iff sum=−2. These formulas use signed actual components, no lost sign or factors. θ=0 magnitude2/N for all rows. Group local Pauli orbit has four local sign points with equal multiplicity, regular tetrahedra for η scale>0; at τ=1 all marginals I/2, one-uniform, single-cut entropy monotone up to one. No broader entanglement monotone.

For parity code L, two independent checks on disjoint internal even/odd sets E,O each size(n−3)/2≥2 when n≥7. L⊥ exactly span{E,O}. Odd row shifts only free endpoints (1,n−1,n), hence a∈L nonzero, s(a)=1; chars suffixes include free final bit or are free singleton, never L⊥. Σ_{L\0}χ=−1. Even row adjacent first n−1 shift crosses parity checks (at boundary one internal, inside one of each class), adding free final bit doesn't change, so a∉L. Its support and shifted support disjoint; χ_c(a)=+1; crossing sum=2Σ_Aχ_c. X interior c adjacent pair not E/O (same parity), not E∪O (size≥4); Y interior c includes free final bit. All nontrivial on L, hence −2 crossing. This proof covers all odd n≥7 exactly, not a finite extrapolation.

n5 support exact finite witness is same eleven-string set independently found in this lane via exhaustive Boolean-support scan with constraints; no completeness claim. Independent direct computational check below derives from physical gates alone.

## Independent direct physical action replay

I constructed the physical U action from H_n's two terms and CNOT cascade in actual rightmost-first order; separated amplitudes into Gaussian integer vectors A_y,B_y so ψ_y=(A_y+e^{iθ}B_y)/sqrt(2N). For each physical X,Z,Y directly applied its action to A,B (X bit flip, Z sign, Y ±i bit flip). The full expectation numerator over 2N is then

  C=⟨A,PA⟩+⟨B,PB⟩,    D_cos=2Re⟨A,PB⟩,    D_sin=−2Im⟨A,PB⟩.

All Gaussian operations exact integer JavaScript. For n=5 using eleven-string support, and n=7,9,11 using main parity codes, each of all 3n coordinates has C=0,D_sin=0,D_cos=+4 except final Y_n has D_cos=−4. Therefore actual signed expectations are ±2/N cosθ for every real θ (not numerical angle samples); no mismatch. Independently transformed endpoint phase values via Boolean Möbius, obtaining n5 nonzero coefficient pairs exactly (1,1),(6,1),(7,1),(8,1),(9,3),(10,1),(11,1),(13,1),(14,3),(15,2),(16,1) and weighted level4. n7,9,11 parity endpoints weighted level3.

Analytical endpoint Clifford levels: mod4 even parity indicator P_D=1−Σ z_j+2Σpairs z_jz_k, all higher coefficients divisible4. P_E P_O degree≤3 mod4, cubics even, quartics vanish, odd cross quadratic present. g=|z|−1+P_E P_O gives exactly level3 by source's Cui–Gottesman–Krishna degree/valuation criterion d+1−v2(c) for nonconstant mod4 phase coefficients. n5 finite Möbius gives degree3 odd and degree4 even, max weighted level4. These are phase-gate levels not physical minimum measurement complexity, no finite hierarchy assertion for generic real τ.

## Second independent explicit odd family with smaller support (alternative proof)

This independently discovered construction uses the same n5 support but does not need parity code. Let m=n−1; write z=(w,t) with w∈F2^m,t∈F2. For B⊂F2^m containing0 define phase support A=(B×F2)\{0}. Suppose the following four simple conditions:
(i) e1,e_m∈B;
(ii) v_i=e_i+e_{i+1}∉B for each i=1,...,m−1;
(iii) Σ_B χ_{e1}=Σ_B χ_{e_m}=0;
(iv) Σ_{w∈B,w+v_i∉B}χ_{v_i}(w)=0 for all i.

These suffice via the main candidate's independently verified general support criterion. For odd rows, shifts lie in B×F2 by (i) and 0∈B, all nonzero. All chars either contain the final bit (sum over B×F2 zero) or are one of the two endpoint singleton chars (zero by iii). Puncturing subtracts1, odd sum=−1. For an even row shift a=(v_i,t0) is outside Q=B×F2 by ii; thus crossing indicators for support A=Q\{0} and Q differ exactly at z=0 and z=a, both crossings for Q and neither for A, each χ_c=+1. Hence signed crossing sum for A equals sum for Q minus2. For even X rows c=(v_i,0), sum for Q is 2Σ_wχ_v(w)1{B differs across shift}=4Σ_{w∈B,w+v∉B}χ_v(w)=0 since χ_v(v)=+1. For even Y rows c includes final bit and crossings for Q independent of t, so sum is zero by cancellation. All even conditions met.

Base m4 B4={0,1,7,8,10,11} in first-four-bit integer convention, giving A5 above. Endpoints1,8 included; adjacent pairs3,6,12 excluded. Endpoint χ sums each zero (three plus, three minus). For v3, cut w={0,1,7,10} signs +,−,+,−; v6 cut {0,8,10,11} signs +,+,−,−; v12 cut {0,1,8,10} signs +,+,−,−. Thus (iv) exact.

Recursive B_{m+2}=B_m×{0}×F2. Old adjacent-pair cuts and Walsh sums simply multiply by2. New cross adjacent pair (old last, new constrained-zero) and final adjacent pair (zero,free) are both outside B_{m+2}. Their shifts send the entire B_{m+2} outside, hence signed cuts equal full Walsh sums. For cross pair this is 2Σ_{B_m}χ_{old last}=0 by iii; for final pair it cancels in new free bit. Old first unit retained, new last unit free and present; endpoint Walsh sums remain zero. This proves all conditions by induction.

Explicit for n=5+2k, k≥0: qualify w precisely when its first four bits encode one of B4, and bits 5,7,...,4+2k−1 are all zero; other first-m bits unconstrained. Include either z_n bit, puncture global zero. This is an exact finite multilinear Boolean support, size 12·2^k−1, smaller than main parity support 2^{n−2}−1 for every k≥1. Cosine law identical and global. Its endpoint phase gate level is k+4 (not as good as parity level3 for n≥7): mod4 B4 indicator has nonzero coefficients (0,1),(2,3),(4,3),(6,1),(7,1),(9,3),(10,1),(11,1),(13,1),(14,3),(15,2). Product by ∏(1−z_fixed) raises highest weighted degree by k, with nonzero odd degree3 or even degree4 monomial multiplied by every fixed variable, unique coefficient and no cancellation; |z|−1 adds only linear/constant. Thus parity code is preferable for low level; alternative support size/generation may be useful. No independent problem count or novelty assurance for this companion.

Both constructions complete the missing odd global family inside the actual source ansatz. External priority remains provisional; ordinary literature checked, not an accepted correction or experimental implementation.
