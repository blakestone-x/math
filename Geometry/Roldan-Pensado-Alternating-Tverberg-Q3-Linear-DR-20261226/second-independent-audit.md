# Cold independent mathematical audit — Roldán–Pensado alternating Tverberg Question 3

2026-12-26. Reviewer independent of author. Exact manuscript reviewed: Roldan-Pensado-Alternating-Tverberg-Question3-Linear-Universal-DR-Bound-Cauchy-Sign-Projection-Review-20261226.md, 13082 bytes, independently recalculated SHA256 38fff34a30961dec684a39a219dd400a9e002b8609c03c33646b451c265371d3.

Verdict: PASS on mathematical statement and proof, with no required mathematical amendments. Publication priority remains provisional, no external review.

## Source scope

Direct primary PDF https://arxiv.org/pdf/2612.40327 (v1 24 Dec 2026), printed p2: all increasing d+1-tuples have same nonzero orientation, alternating classes A_i index mod r, tolerance for deletion Y of at most t points from whole X. d,r,t are integers with d≥1,r≥2,t≥0. p2 Eq(1) gives c_t≤c_0+rt by block deletion; p3 Thm2 gives rt+(r−1)(floor(rd/2)+1)+1. Direct p9 Question3 asks exactly for an absolute C bound c_0(d,r)≤Cdr all d,r. Thus the conclusion matches the literal source, no altered tolerance model. Questions1,2 not addressed by this result.

## 1. Sign integral independently reconstructed

For independent symmetric standard Cauchy W_j, characteristic function E exp(i W·c)=exp(−∑|c_j|). For unit l1 a,b let U=W·a,V=W·b. Both standard Cauchy (continuous, no mass zero), although their joint law may be degenerate, e.g. a=±b. Put
 D(s,t)=e^{−|s−t|}−e^{−||sa−tb||_1}+e^{−||sa+tb||_1}−e^{−(s+t)}.
By cos(A−B)−cos(A+B)=2sin A sin B, its half equals E sin(sU)[sin(tU)−sin(tV)]. The first difference nonnegative by reverse triangle for unit a,b; the second by triangle. Thus D≥0 for s,t>0.

Define h_R(x)=∫_{1/R}^R sin(xs) ds/s. Independently, I bound uniformly |h_R(x)|≤4: integrate 0<|x|s<1 trivially by length≤1; on y≥1 integration by parts controls the endpoints (≤2) and ∫ y^{−2}dy≤1. This bound holds for all R≥1 including x=0. Dirichlet integral gives h_R(x)→π sign(x)/2, using either ordinary conditional convergence at ∞, or standard damped sine integral. The compact rectangle calculation
 E h_R(U)(h_R(U)−h_R(V))=(1/2)∫_{1/R}^R∫_{1/R}^R D(s,t)/(st) dsdt
is justified since integrands are bounded on fixed finite log-area rectangle. On the left bounded convergence yields (π²/4)(1−E signU signV)=(π²/2)P(signU≠signV); on the right monotone convergence (D≥0, nested rectangles). Dividing by π²/2 verifies the exact formula P=π^{−2}∫D/(st), including perfect dependence cases.

Discard only second nonnegative term. Use t=us, Jacobian s and st=s²u gives measure ds du/(su), with first exponent s|1−u| and s||a−ub||. A=|1−u|>0 for u≠1, B=||a−ub||≥A. The exact positive Frullani calculation ∫_0^∞ (e^{−As}−e^{−Bs}) ds/s=∫_A^B dy/y follows by expressing difference as ∫_A^B s e^{−ys}dy, Tonelli. Value at single u=1 can be ignored. Write δ=||a−b||_1≤2. For u=1±v, 0<v<δ/2≤1, reverse triangle against a−b gives B≥δ−v>v. Pairing the two intervals obtains ≥2∫_0^{δ/2}log((δ−v)/v)dv. Independent calculation: substituting v=δz, antiderivative of log(1−z)−log z is −(1−z)log(1−z)−z log z (derivative exactly log(1−z)−log z), 0 at z=0 and log2 at z=1/2. Thus lower bound 2δ log2. The open u=0 endpoint when δ=2 is a nonissue, nonnegative improper integral. δ=0 trivial. Hence sign metric bound exact constant 2log2/π². No finite first moment, variance, or independence of the two projections was tacitly assumed.

## 2. Affine separation independently reconstructed

Given nonempty compact K_j, product K disjoint from diagonal Δ iff no common intersection. Projection P(K) onto Δ⊥ compact convex and avoids 0. Norm-minimizer v gives v·z≥||v||² on P(K) by one-sided derivative along segment, and ∑v_j=0 because Δ⊥. Coordinate minima m_j=min_Kj v_j·x; minimizing Σ across the product gives M=Σm_j≥||v||²>0. f_j(x)=v_j·x−m_j+M/r has positive margin M/r on K_j and sum identically 0. Degenerate constant coordinates are allowed; no issue.

## 3. Affine sign budget and normalization

Order-type homogeneous ensures augmented (d+1)×(d+2) matrix formed by any d+2 ordered points has all d+1 minors nonzero and same sign. Its alternating-cofactor kernel vector has strictly alternating signs. If an affine g has ≥d+1 sign changes and no zeros, extract d+2 ordered points with alternating signs; orient null vector so each coefficient same sign as corresponding value. Their weighted affine values sum to zero by augmented linear relation, contradiction since every term positive. Thus ≤d changes, even if g identically constant nonzero. If fewer than d+2 points, trivial. For random W, every z_i nonzero by positive own color coordinate; a_i=z_i/||z_i||_1 has standard Cauchy projection, so finite union of projection-zero events has measure zero. Signs of g_W and W·a_i agree. Expected number of transitions bounded by d, with no independence of changes. Hence total normalized l1 variation ≤π²d/(2log2).

## 4. Blocks and exact threshold

Every normalized a_i with zero sum and l1 norm1 has negative l1 mass1/2. For an r-vertex block, every coordinate appears as own color once; for any coordinate initially negative, its value must become strictly positive somewhere in that block. Sum of its absolute successive changes is at least the magnitude of its initial negative value, independent of other coordinates' changes; summing gives block variation≥1/2. Use floor((n−1)/(r−1)) disjoint blocks of sequence-edges (vertices may share endpoints but not transitions). Therefore variation≥floor((n−1)/(r−1))/2, giving floor≤π²d/log2. At n=(r−1)(floor(π²d/log2)+1)+1 this fails. This n≥r, so each hull compact nonempty in separation argument. Algebra for uniform absolute constant C=π²/log2+2 is conservative and correct since d≥1,r≥2 and floor≤identity.

## 5. Tolerance and larger n

Source exact Eq(1) directly applies: remove complete r-point blocks containing deleted points; if last partial block is removed, it has no later points. Every remaining point keeps its residue class after renumbering; at most rt points removed, including deleted points, so at least c_0 remain. Any subsequence of homogeneous points is homogeneous; c_0 definition extends to larger n via first c_0 points (enlarging convex hulls). Reinstate all non-deleted points discarded from blocks, enlarging hulls and retaining a witness intersection. Thus stated c_t≤rt+(r−1)(floor(π²d/log2)+1)+1 holds for the actual deletion definition.

## 6. Conclusion

No flaw found in proof, constants, signs, Tonelli, zero-projection exception, or source scope. Full affirmative answer to Question3 by internally audited mathematics, not exact c_t or Questions1–2 or external priority. Primary source direct checked; standalone novelty of sign-Cauchy bound not independently asserted. No code or numerical evidence necessary.
