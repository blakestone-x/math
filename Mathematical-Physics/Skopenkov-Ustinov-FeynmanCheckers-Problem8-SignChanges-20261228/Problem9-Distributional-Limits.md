# Feynman checkers §11 Problem9: retarded delta limit and divergence of the probability square

Candidate companion to Problem8; same source, not independent new physics. Direct published Skopenkov–Ustinov, Russian Math Surveys77:3 (2022), DOI10.1070/RM10025, https://www.mathnet.ru/php/archive.phtml?jrnid=rm&option_lang=eng&paperid=10025&wshow=paper ; arXiv2007.12879. Section11 Problem9 asks for weak limits on R² of a/(2ε) and P/(4ε²) evaluated at (2ε ceil(x/(2ε)),2ε ceil(t/(2ε))), whether the former recovers retarded propagator (27) including generalized-function light-cone terms and physical interpretation of the squared limit. The known interior Bessel theorem5/Corollary6/AppendixB and standard continuum retarded propagator (25)–(27) are expressly prior. The exact contribution is the literal grid weak limit including light-ray term, proof that the literal probability limit does not exist, and its grid-specific finite part. No claiming a physically defined product of singular distributions. Current exact source/title prior searches found no matching Problem9 proof; direct 2026 arXiv2611.30403 treats fixed mass ultra-long time asymptotics instead. Specialty negative provisional as in Problem8 note.

## Theorem

Extend the path amplitude by zero for t≤0 (no path can have the required first step then). Write h=2ε, x_h=h ceil(x/h), t_h=h ceil(t/h), C=1{t>|x|}, s=sqrt(t²−x²) inside C. Let Λ be the forward-light-ray distribution, <Λ,φ>=∫_0^∞ φ(u,u)du. Fix m≥0.

In distributions D'(R²),

  a(x_h,t_h,m,ε)/h → iΛ + C (m/2)[J0(ms)−i(t+x)J1(ms)/s].       (1)

This is exactly G^R_11+iG^R_12 in the printed Eq(27) convention.

The other requested limit does not exist in D'; more precisely

  P(x_h,t_h,m,ε)/(4ε²)
    = (1/(2ε))Λ + C (m²/4)[J0(ms)^2+((t+x)/s)^2 J1(ms)^2]
        −(m²/2)tΛ + o_{D'}(1).                               (2)

Consequently the naturally rescaled positive expression P/(2ε) tends to Λ, and subtraction of the displayed divergent term yields the exact finite distribution for this specified grid. The finite part is not an intrinsic square of G^R and need not be a positive measure. If source t=0 were assigned a separate artificial amplitude instead of empty-path zero, the amplitude limit would be unchanged but the probability finite part could acquire an origin point mass; our convention is the literal mandatory-first-step path extension.

## 1. Exact interior formulas and uniform boundedness

At lattice coordinates T=t_h>0, X=x_h, N=T/ε, R=(T+X)/(2ε), L=(T−X)/(2ε). For |X|<T all R,L≥1 are integers. Let c_N=(1+m²ε²)^{(1−N)/2}, positive. With mandatory first right move, odd 2r+1 turns give r+1 positive runs in each direction; even 2r turns ending right give r+1 right runs and r left runs. Compositions imply

 a_1(X,T)/(ε c_N)=m Σ_{r≥0} (-m²ε²)^r binom(R−1,r)binom(L−1,r),
 a_2(X,T)/(ε c_N)=Σ_{r≥1} (-1)^r m^{2r} ε^{2r−1} binom(R−1,r)binom(L−1,r−1).

The second sum begins r=1 because at an interior point some left move is compulsory. These are the source's known binomial formulas, directly reconstructed. On T≤M, bound ε^r binom(R−1,r) ≤ M^r/r!, similarly L and r−1. Both sums uniformly absolutely bounded for fixed m,M; all summands vanish beyond the available composition lengths. For interior continuum t>|x|, as ε→0, εR→A=(t+x)/2, εL→B=(t−x)/2, c_N→1. Termwise dominated convergence gives

 a_1/ε → m Σ_r (-m²AB)^r/(r!)² = mJ0(ms),
 a_2/ε → −m² A Σ_{j≥0} (-m²AB)^j/((j+1)!j!)
         = −m(t+x)J1(ms)/s.

This agrees with source Corollary6, with the extra uniform boundedness up to but excluding actual light-ray lattice sites. The expressions extend continuously to cone sides since J1(z)=z/2+O(z³). The only nonzero boundary lattice values are at X=T>0: the unique straight all-right path gives a=i c_N, P=c_N²; X=−T is inaccessible. Outside forward cone all amplitudes zero; t≤0 zero by no eligible path. Thus the bounded interior lattice contribution divided by 2ε converges pointwise off cone sides and origin to the ordinary locally bounded density in (1), by DCT against compactly supported test functions. Its squared modulus likewise tends to the ordinary density in (2). No uniform pointwise limit of the *whole* expression on the light cone is asserted.

## 2. Exact diagonal-cell expansion

The literal ceiling-grid diagonal consists of cells I_k×I_k with I_k=((k−1)h,kh], k≥1, h=2ε. On each, T_k=kh, N_k=T_k/ε=2k, coefficient c_k=(1+m²ε²)^{(1−2k)/2}. Thus for any smooth compact test φ,

 <a_diag/h,φ>=i Σ_{k≥1} c_k/h ∫_{I_k×I_k}φ(x,t)dxdt,
 <P_diag/h²,φ>=Σ_{k≥1} c_k²/h²∫_{I_k×I_k}φ(x,t)dxdt.

Let u_k=(k−1/2)h. Taylor at (u_k,u_k) shows cell average equals φ(u_k,u_k)+O_φ(h²) uniformly: first-order integrals vanish by symmetry. There are O_φ(h^-1) relevant cells; midpoint quadrature on [0,∞) gives h Σφ(u_k,u_k)=∫_0^∞φ(u,u)du+O_φ(h²). Uniformly on the fixed compact time range, c_k=1+O(ε) and

 c_k²=exp((1−T_k/ε)log(1+m²ε²))
       =1−m² ε T_k+O(ε²)=1−m² ε u_k+O(ε²).

Therefore the first pair converges to iΛ; the second equals

 (1/h)∫_0^∞φ(u,u)du − (m² ε/h)∫_0^∞ u φ(u,u)du + O_φ(ε)
 = (1/(2ε))<Λ,φ> − (m²/2)<tΛ,φ> + O_φ(ε).

All Taylor and quadrature estimates hold also at ray origin because the k≥1 cells exactly tile [0,∞) in the midpoint quadrature, with no spurious endpoint shift. Combining with interior DCT proves both complete expansions. Choose nonnegative φ positive on a compact portion of the ray; the second requested pairing tends to +∞, ruling out finite distributional convergence. This is true even at m=0.

## 3. Identification with printed retarded propagator

Let K= (1/2) C J0(ms), standard scalar retarded Klein–Gordon Green kernel. To confirm directly, in null coordinates u=t−x,v=t+x, wave operator plus mass =4∂u∂v+m²; analytic Bessel series K on u,v≥0 has constant boundary value 1/2, zero tangential derivatives on each side. The regular terms cancel by Bessel equation, and vertex distribution 4(1/2)δ(u)δ(v)=δ(t)δ(x) by determinant2. Fourier transform with retarded pole prescription has multiplier [m²+p²−(ω+i0)²]^-1, giving (27) after applying matrix adjugate (m,∂t−∂x;−∂t−∂x,m). In particular G^R_11=mK, G^R_12=(∂t−∂x)K. Since ∂t−∂x=2∂u, the light-ray derivative is δ(u)H(v), which in physical coordinates is Λ: indeed δ(t−x)H(t+x) integrates φ(t,t) for t>0. The other derivative yields the interior −(m/2)(t+x)J1(ms)/s. Thus (1) recovers the requested complex pair, not the entire matrix from a single complex amplitude; reflection recovers the other column if desired. Standard propagator itself is not a novel result. Formula (2) is a property of the specified discrete regularization, not an assignment to the undefined general square of a distribution and no interpretation as a new physical measurement.

Independent audits required. No publication, experiment, device, Lean or external priority claim.
