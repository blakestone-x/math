# An elementary explicit quantitative fractional isoperimetric inequality at every exponent and the sharp small-s constant order

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `e4df00bc2879bff83a447008d28004b925d946020f2f9a68d260db35bae1f83e`. Repaired malformed display-math escape characters editorially; mathematical statements are unchanged. No human peer review or settled priority.

Independently internally audited mathematical proof, Dec 26 2026. Explicit constants below are deliberately conservative, not best. Source's separate uniform small-interaction-radius Riesz conjecture is not solved.

## 1. Source and statement

Alessio Figalli, Nicola Fusco, Francesco Maggi, Vincent Millot, Matteo Morini, *Isoperimetry and stability properties of balls with respect to nonlocal energies*, Comm. Math. Phys.336 (2015) 441–507, doi:10.1007/s00220-014-2244-1, arXiv:1403.0516v2. Theorem1.1 and Remark1.2 (PDF p2) state the sharp-asymmetry quantitative fractional isoperimetric inequality with an unspecified constant C(n,s0) uniform for s∈[s0,1], conjecture C(n,s0)≈1/s0 as s0→0, and ask for an explicit constant C(n,s). Their s-perimeter convention is P_s(E)=∫_E∫_{E^c}|x−y|^{-n−s}dy dx for 0<s<1. Direct source https://arxiv.org/pdf/1403.0516#page=2.

We give both requested conclusions with an elementary explicit fixed-s estimate. Let n≥2, |E|∈(0,∞), B the equal-volume ball, and α(E)=inf_x |E△(x+B)|/|E|. Put v_n=|B_1|, c_n=(64 n 2^{n/2})^{-1}, R=16. Then for EVERY 0<s<1,

P_s(E)/P_s(B) − 1 ≥ [c_n s(1−s)/(2n R^{n+3})] α(E)². (1)

Thus an explicit admissible C(n,s) is 2nR^{n+3}/[c_n s(1−s)]. It is asymptotically of optimal order as s↓0 (not claimed sharp as s↑1 and not claimed uniform near1). Combining (1) on s≤1/2 with the original Theorem1.1 at s0=1/2 on s≥1/2 proves that the **best possible uniform C(n,s0) is of exact order 1/s0** as s0↓0, with dimension-dependent implied constants. We also obtain a fully explicit elementary absolute deficit bound:

P_s(E) − P_s(B) ≥ [(n+s)c_n/(2R^{n+s+2})] v_n² (|E|/v_n)^{(n−s)/n} α(E)². (2)

The proof uses a quantitative estimate for a bounded truncated quadratic distance energy and ordinary (unquantified) Riesz rearrangement, not a nonexplicit quantitative rearrangement theorem or a regularity theorem. Sharp power α² itself is established prior, not claimed new.

Important priority distinctions: later Christ quantitative Riesz–Sobolev and Frank–Lieb quantitative Riesz rearrangement (for fixed strictly admissible radii) already imply the *order* of C(n,s0) at zero by layer cake, along with original FFM+ uniform upper near1; that implication is credited, not claimed novel. The explicit elementary constant (1) is the separate contribution here. Nicola–Riccardi, *The quantitative isoperimetric inequality for the Hilbert-Schmidt norm of localization operators*, arXiv:2401.04659, JFAA31:12 (2025), doi:10.1007/s00041-025-10145-y, Conj5.2 and Remark5.3 seek a lower bound uniform for ball-kernel radii shrinking to zero, sufficient for an explicit constant also stable as s→1. Our result does NOT prove that stronger radius-uniform statement or their large-volume Conj5.1. Direct modern Frank–Ivanisvili–Lin–Yang–Yang–Yuan–Zhang arXiv:2612.22544v1, December14 2026, Theorem1.2 compares the fractional deficit **above** by the classical deficit, not the present lower asymmetry bound; their Theorem1.1 fixed classical perimeter maximization and Cor1.3 associated stability are distinct. Cinti–Merlino–Ruffini JLMS113 (2026) e70578, doi:10.1112/jlms.70578, Theorem1.1/Remark6.3 stronger nonlocal asymmetry and near-one uniform but uses nonexplicit c_Q; no conflict. Exact internal repo searches 1403.0516, 2401.04659 were empty. Conventional exact title/constant/explicit/truncated kernel and indexed AI archive searches returned these prior results, no matching explicit truncated-quadratic proof; priority provisional.

## 2. Explicit quantitative truncated quadratic pair energy

Normalize |E|=v=v_n. Define J(E)=∫_E∫_E min(|x−y|²,R²) dy dx, with R=16. Since min kernel bounded, finite for all measurable E, no boundedness or perimeter assumption. We prove

J(E) − J(B_1) ≥ c_n v² α(E)². (3)

For the unit ball, since R>2, the energy is untruncated. By its zero centroid and radial integral J(B_1)=2v∫_{B_1}|x|²dx=2n/(n+2)v²<2v².

If J(E)−J(B_1)≥v², (3) follows from α(E)≤2 and c_n≤1/4. Otherwise J(E)<3v², so by Fubini there is x0∈E with ∫_E min(|x0−y|²,R²)dy≤3v. Translate x0 to zero. Let F=E∩B_8, T=E\B_8, τ=|T|, M=|F|=v−τ. The single-point estimate gives τ≤3v/64 and |E∩B_4|≥13v/16. Let r=(M/v)^{1/n}, so 0<r≤1 and r²≥61/64 because n≥2. Let c be the centroid of bounded positive-volume F, K=B_r(c), and δ=|F\K|=|K\F|. We first estimate the inertia of F around c.

Write I(F)=∫_F|x−c|² dx and I(K)=∫_K |x−c|²dx. Equal masses imply

I(F)−I(K) = ∫_{F∖K} (|x−c|²−r²) dx + ∫_{K∖F}(r²−|x−c|²) dx.

Both terms nonnegative. Put L_n=(n/2)2^{n/2-1}≥1. For 0≤h≤r², the outer squared-radius shell {r²<|x−c|²<r²+h} has volume

v[(r²+h)^{n/2}−r^n] ≤ L_n M h/r²

by mean value theorem and n≥2. If δ>0, choose h=δr²/(2L_nM)≤r². At least δ/2 of F\K lies outside this shell, contributing at least hδ/2. Thus I(F)−I(K)≥δ²r²/(4L_nM); also true if δ=0.

For x,y∈F, |x−y|≤16=R, so their pair energy equals the untruncated squared-distance energy 2M I(F) by expanding about the centroid. If j(M)=2n/(n+2)v^{-2/n}M^{2+2/n}, the corresponding ball pair energy, the core contributes at least

J(F) ≥ j(M)+δ²r²/(2L_n) ≥ j(M)+δ²/(4L_n).

For the cross pairs x∈T,y∈E∩B_4⊂F, |x−y|≥4; their truncated squared energy is at least16. Counting both orders gives ≥32 τ·(13v/16)=26vτ. Other cross pairs and all T×T energy are nonnegative. Finally

j(v)−j(M) ≤ 4v(v−M)=4vτ

because j'(u)=4(n+1)/(n+2)v^{-2/n}u^{1+2/n}≤4v for 0≤u≤v. Consequently

J(E)−J(B_1) ≥ δ²/(4L_n)+22vτ.

At the center c, the ball of mass v contains K with extra mass τ. Symmetric differences therefore give α(E)v≤|E△B_1(c)|≤2δ+2τ (E△F mass τ, F△K mass2δ, K△B1(c) mass τ). Since τ≤v,

v²α(E)² ≤ 8(δ²+τ²) ≤ 8(δ²+vτ).

We conclude (3) with any c≤min{1/4,1/(32L_n)}, including chosen c_n=(64 n2^{n/2})^{-1}. All inequalities hold for arbitrary measurable finite-volume E including unbounded with infinite moments; truncation and bounded core remove that issue.

## 3. Layer cake yields explicit absolute fractional deficit

For t>0 let

C_t(E)=∫_E ∫_E 1_{|x−y|<t} dy dx,
H_t(E)=∫_E ∫_{E^c} 1_{|x−y|<t} dy dx = v|B_t|−C_t(E).

Ordinary Riesz rearrangement gives D_t=C_t(B_1)−C_t(E)=H_t(E)−H_t(B_1)≥0 for every t. These quantities finite at each t. The identity min(|x−y|²,R²)=∫_0^R2t 1_{{|x-y|>t}}dt implies

J(E)−J(B_1)=∫_0^R 2t D_t dt

by Tonelli and equal total pair volume. Equality boundary t=distance is immaterial in t integral. The layer-cake formula for r^{-n−s} similarly gives

P_s(E)−P_s(B_1)=(n+s) ∫_0^∞ t^{−n−s−1} D_t dt.

If P_s(E)=∞ this is read in extended reals (P_s(B_1)<∞ shown below), and follows by subtraction of its finite ball integral and nonnegative D_t. For 0<t≤R,

(n+s)t^{−n−s−1} ≥ [(n+s)/(2R^{n+s+2})](2t).

Since D_t≥0, (3) gives the absolute deficit at unit volume v:

P_s(E)−P_s(B_1) ≥ [(n+s)c_n v²/(2R^{n+s+2})] α(E)².

General scaling multiplies both perimeters by r_E^{n-s} where r_E=(|E|/v_n)^{1/n}, with asymmetry invariant; this is (2).

## 4. Explicit normalized constant and sharp small-s order

We need only an elementary upper bound on ball perimeter. By translation variable h,

P_s(B_1)=∫_{ℝ^n} |h|^{−n−s}|B_1∖(B_1+h)| dh.

For |h|=u≤1, B_{1−u}⊂B_1∩(B_1+h), so loss≤v[1−(1−u)^n]≤nv u; for u≥1 loss≤v. Polar integration yields

P_s(B_1) ≤ nv²[n/(1−s)+1/s] ≤ n²v²/[s(1−s)].

Combine with the absolute lower bound and n+s≥n,R^{n+s+2}≤R^{n+3} to obtain (1) with the displayed explicit constant. This resolves the stated fixed-s explicit-constant question, but the explicit bound is not promised uniformly finite as s↑1.

For s∈[s0,1/2], s(1−s)≥s0/2, thus C(n,s0)≤constant_n/s0 in this range. For s∈[1/2,1], use the preexisting FFM+ Theorem1.1 with s0=1/2 (its unspecified finite constant). This yields best uniform C(n,s0)=O_n(1/s0) as s0↓0. The old theorem supplies the near-one uniformity; this argument does not make THAT constant explicit, as distinct from the explicit bound at each s<1.

To show necessity, fix E0 a union of two equal disjoint balls with centers separated, say, by 4 and radii 2^{-1/n}, so |E0|=v. It is bounded, finite perimeter, and not a ball up to null sets. Its α(E0)>0: if asymmetry zero one can choose same-volume ball centers with differences tending to zero; centers remain bounded because E0 bounded and positive overlap, so a convergent subsequence gives equality a.e. with a ball by translation continuity, impossible for the separated union. Choose finite H>diam(E0∪B_1)+1. For |h|>H both E0 and B_1 are disjoint from their translate, so their translation-loss functions equal v and cancel. For |h|≤1 their losses bounded by C|h| by classical perimeter translation estimate (or sum of elementary shell bounds for the two balls); for 1≤|h|≤H their losses bounded by v. Hence |P_s(E0)−P_s(B_1)|≤C_n' uniformly for 0<s≤1/2, by integrating the difference and cancellation, using ∫_0^1 u^{-s}du≤2 and ∫_1^H u^{-s-1}du≤log H. On the other hand, ball shifts with |h|>2 have loss v, so

P_s(B_1) ≥ nv² ∫_2^∞ u^{−s−1} du = nv² 2^{−s}/s ≥ c'_n/s.

Its positive fixed asymmetry thus forces the best fixed-s constant in the normalized inequality to be at least a dimension-dependent multiple of 1/s. Taking s=s0 proves best uniform C(n,s0)≥c_n''/s0, as required.

## 5. Optional endpoint and scope

The nonnegative layer-cake difference at s=0, defined without subtracting divergent integrals by D_0(E)=n∫_0^∞t^{-n-1}D_t dt, has the same explicit positive asymmetry lower bound n c_n v²/(2R^{n+2}) at normalized volume. For bounded finite-perimeter E the difference equals lim_{s↓0}[P_s(E)−P_s(B_1)] by the above near-zero loss bound and cancellation of translated losses at large h; this is a renormalized *difference*, not a new definition of a finite absolute perimeter at s=0. This is a straightforward extension, no separate solve count.

This proof addresses FFM+ Remark1.2 explicit fixed-exponent bound and its sharp small-exponent constant order, with latter also a consequence of later quantitative Riesz plus original theorem (credited). It does not determine numerically optimal C(n,s), produce an explicit near-s=1 uniform normalized bound, or establish Nicola–Riccardi Conj5.2 uniform small interaction radii. Those would require a quantitatively uniform small-scale rearrangement estimate not provided here. No source erratum or external acceptance claim.
