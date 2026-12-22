# Sharp long killed-strip heat for arbitrary finite third-moment steps by L² translation chain
Dec22. New proof component for all-moment actual genealogy cubic lower (not by itself genealogy theorem). Avoids growing overshoot pad. Elementary discrete Dirichlet eigenvalue plus Lebesgue L² convolution norm; no claim this spectral technique is externally novel. Targeted search on nonlocal Poincaré/finite chain did not locate an identical lemma, not exhaustive. All short-time heat inputs previously audited in joint all-moment near-cubic. Fresh independent audit requested.

## 1. One-dimensional translation energy, exact leading coefficient
Let I be any real interval of length D≥1, f∈L²(R) supported in I, possibly complex. For z≠0, decompose Lebesgue integral into cosets x mod |z|: x∈[0,|z|), k∈Z. For a.e. x, finite sequence f(x+k|z|) can be nonzero only in a consecutive index interval of size m≤floor(D/|z|)+1. Extend by zero beyond both boundaries (including any holes). The discrete Dirichlet first eigenvalue on m sites of the nearest-neighbor energy Σ_k|a_{k+1}−a_k|² is 4 sin²(π/(2(m+1))), by sine eigenvectors (complex by real/imag parts). Hence
 ||f(·+z)−f||²_2 ≥ 4 sin²[π/(2(D/|z|+2))] ||f||²_2
 ≥ [π² z²/D²−C |z|³/D³] ||f||²_2 .
Last inequality uniform z: |z|≤D by sin² t≥t²−Ct⁴, (1+2|z|/D)^-2≥1−4|z|/D and absorb quartic into cubic; |z|>D RHS≤0 choosing C≥π². At z=0 both sides0.

Let ξ have any real law ν with finite nonzero variance σ_ν² and E|ξ−ξ'|³ finite for independent copy ξ'. P convolution backwards Pf(x)=E f(x+ξ), K=1_I P 1_I killed on I. Lebesgue invariant under translations, P is contraction and P* is convolution by reflected law. For f supported I,
 ||K f||²≤||P f||²
 =||f||²−(1/2)E ||f(·+ξ−ξ')−f||².
Proof by expanding double expectation of inner product, symmetry difference gives real. Variance of difference =2σ_ν², hence
 ||K||_{2→2}²≤1−π² σ_ν²/D²+C E|ξ−ξ'|³/D³,
 log||K||≤−π²σ_ν²/(2D²)+O(D^-3)
as D→∞, uniform for fixed variance compact range and third moment uniformly bounded. No nonlattice, density, support, reversibility or centering assumption needed for this norm estimate (centering used only short heat). Cases norm0 trivial. For complex f same identity. This is only a sharp spectral upper, not matching eigen lower claimed.

## 2. From L² norm to pointwise killed unit-bin heat, even singular laws
Assume ν centered and uniform short two-ended killed unit-bin upper at time n0=ceil L² (D=L+O(l)): for any start x and unit target bin [y,y+1] inside/intersecting strip I, bound C φ0(x)φ0(y)/L, with φ0(z)=(1+min distances to walls)/L, target margin enlarged O(1). Same for reverse law. These short upper estimates already proved uniformly for all-exp moving tilt in joint all-moment near-cubic §2. Extend to intervals of any fixed length by summing finitely many bins. 
For deterministic x∈I, target band J=[y,y+1]∩I, translate every path by u∈[−1/2,1/2]. A path staying I from x and ending J remains in I'=(a−1,H+1) from x+u and ends in J'=[y−1,y+2]. Therefore K_I^n(x,J)≤∫_{x−1/2}^{x+1/2} K_{I'}^n(z,J') dz = inner product <1_{I_x},K_{I'}^n 1_{J'}>. This works pathwise even if transition law has atoms or compatible grid phase; no density of path kernel required. Use width D'=D+2; distances to walls from x,y altered by O(1), comparable φ0.
For n≥2 n0, split two short blocks:
 <1_Ix,K^{n}1_J'> = <(K*)^{n0}1_Ix, K^{n−2n0} K^{n0}1_J'>.
Adjoint with respect Lebesgue is exact reflected killed operator by translation invariance, even atomic laws. Short two-end heat pointwise gives (K*)^{n0}1_Ix(z)≤C φ0(z)φ0(x)/L and K^{n0}1_J'(z)≤C φ0(z)φ0(y)/L (enlarged interval fixed lengths; if I_x outside I' not issue since x interior). Their L² norms ≤C φ0(x)/√L, C φ0(y)/√L because ∫_{I'} φ0²≤C L. Cauchy and norm yields
 K_I^n(x,J) ≤ C φ0(x)φ0(y)/L × exp[−σ_ν² π² n/(2D²)+C n/D³]
for n≥2n0, absorbing n0=O(L²) and D'−D=2 into constants/exponent. For n∈[n0,2n0] direct short heat gives same bound up to fixed factor. Thus sharp long heat with actual endpoint margins, no growing spectral pad. This is compatible interval upper, not density or pointwise LLT. Sum O(L) unit bins gives weighted total counterpart. 

## 3. Moving exact speed and cubic application
Fixed-law branching normalized p all exp, small exponential tilt p_s with mean λ, shifted ξ=δ−λ centered, λ actual fine speed −K/L²+6K l/L³+O(L^-3), s=O(L^-2), σ_s²=σ²+O(L^-2), uniform exp moments. Weighted moving killed path from x is e^x exp(ρn) E^{p_s}_x[e^{-s(S_n−x)}f(S_n);survive], ρ=−λ+O(L^-4). Endpoint RN bounded uniformly strip, short weighted heat unchanged. Choose width D=L+3l+A+B+R_pad where A,B,R_pad fixed. Then
 ρ−σ_s² π²/(2D²)=O((1+A+B+R_pad)/L³),
by cancellation −λ=K/L²−6K l/L³+O(L^-3), eigen correction +2K(3l+A+B+R_pad)/L³. Thus for n≤T=ηL³, long weighted kernel ≤C E_η φ0(x)φ0(y)/L, E_η=exp(C(1+η(1+A+B+R_pad))) bounded as η↓0 for fixed cutoffs. This is exactly the sharp spectral input absent from joint all-moment near-cubic note. Reuse its overshoot-weighted entry/exit and true sibling MRCA estimates at cubic horizons with fixed B,A,R_pad and upper H=lnW+l+R_pad instead of lnW+ln h_T+R_pad. 
Still need actual stopped fixed projection moving raw lower and quantitative weighted trim-small-G tail for unbounded families. This note does NOT prove cubic genealogy alone or a full coalescent result. Independent audit requested. No public action.
