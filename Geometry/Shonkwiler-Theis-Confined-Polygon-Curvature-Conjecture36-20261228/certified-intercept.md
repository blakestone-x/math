# Certified radius-one curvature intercept interval: separation from source numerical fit

Companion to exact Shonkwiler–Theis all-fixed-radii theorem, manuscript16475B SHA53d5c8eb02650525f3c1aba883e0eeb46a205e5bb8c5fb663faf7541476c83e6. Same source program, not a new named count. This independently reproducible integer arithmetic certificate establishes the rigorous (deliberately not five-decimal) numerical interval
                         0.4555 < b_1 < 0.4621.
It excludes the source's fitted numerical value 0.46742, while confirming the exact two-term form of the conjecture. The source called b≈.46742 an approximation; we distinguish discrepancy of the fit from refutation of the asymptotic form. Direct source published Conjecture36 p528 and §8 analytic b request, https://epubs.siam.org/doi/10.1137/25M1747610. Exact theorem and source Eq23 bulk prior credited as in main note. No claim of accepted erratum.

## 1. Angular expansion and dimension reduction

Use q=π/2 and c_h=q(b_h²−b_(h+1)²) with b_h=binom(2h,h)/4^h, ℓ=2h+1. By the angular identity (8) of parent, and spherical addition theorem,
 k(r,s,t)=q+Σ_(h≥0)c_h P_ℓ(A(r,s)) P_ℓ(D(t,s)).
For cosine sign, use arcsin applied to −incoming·outgoing and parity of odd P_ℓ; independent uniform azimuth eliminates all nonzonal harmonics. This gives the positive sign in the displayed series. At R=1 parameterize r=1−sz, t=1−sw with z,w∈[0,1]. Put
 L(s,z)=z+(s/2)(1−z²),
 f_ℓ(s)=∫_0^1 cos(qsz)P_ℓ(L(s,z))dz,
 g_ℓ(s)=∫_0^1 (2sz−1)sin(qsz)P_ℓ(L(s,z))dz.
The principal eigenfunction at r=1−sz is √2 cos(qsz); the boundary resolvent (11) is q(2sz−1)sin(qsz)/√2. Thus substituting into formula (12) of parent yields
 b_1 = −2q+2J+q² Σ_(h≥0)c_h
        [10∫_0^1 s² f_ℓ(s)² ds
         −2q∫_0^1 s² g_ℓ(s) f_ℓ(s) ds
         −2∫_0^1 s P_ℓ(s/2) f_ℓ(s) ds],                (A)
 J=∫_0^1 cos(qt)/√(1−t²/4)dt.
Indeed the endpoint expectation E=2q−J by integration by parts in q∫ sin(qt)[π−2arcsin(t/2)]dt; the boundary C has vanishing constant part by u⊥φ, whereas A and D have constant part q. This reduces all numerical work to radial integrals with explicit polynomial Legendre factors.

## 2. Rigorous truncation of the angular series

Use the classical Bernstein inequality |P_ℓ(x)|≤√(2/(πℓ))(1−x²)^(-1/4), ℓ≥1, −1<x<1. See Szegő, *Orthogonal Polynomials*, §7.3, also direct modern primary statement Eq.(2.15) in Magomed-Kasumov–Shakh-Emirov–Gadzhimirzaev, Sb. Math. 215 (2024), 234–249, https://www.mathnet.ru/php/archive.phtml?jrnid=sm&option_lang=eng&paperid=9891&wshow=paper. For 0≤s,z≤1,
 1−L(s,z) ≥ (1−z)²/2, so |P_ℓ(L)|≤ℓ^(-1/2)(1−z)^(-1/2)
(the constant 2^(1/4)√(2/π)<1). Therefore |f_ℓ|,|g_ℓ|≤2/√ℓ uniformly s. Also |P_ℓ(s/2)|≤1/√ℓ. Integrating s² and s shows absolute value of q² times the bracket in (A) is at most
 q²(40/3+8q/3+2)/ℓ <50/ℓ.
Because c_h≥0 and their tails telescope,
 |b_1−b_1^(H)| ≤ 50 q b_H²/(2H+1).                     (B)
For H=64, this exact elementary upper bound is <0.0031; the checker below uses fixed-point arithmetic to evaluate it with much smaller error. No asymptotic approximation or cancellation hypothesis in this tail bound.

## 3. Finite coefficient quadrature certified by polynomial exactness

For H=64 the largest ℓ=127. Replace cos(qsz) by its degree-20 Taylor polynomial, sin(qsz) by degree-21 Taylor polynomial, and (1−t²/4)^(-1/2) in J by the degree-60 binomial polynomial Σ_(h=0)^30 b_h (t²/4)^h. Since q<1.6 and 0≤s,z,t≤1, uniform alternating Taylor remainder <10^(-15) for each trig expression, binomial remainder ≤(4/3)4^(-31)<10^(-18). With |P_ℓ|≤1, all replacements alter the finite expression by <10^(-12). The polynomial f_ℓ thus has degree ≤ℓ+20≤147 in s, integrands in z degree ≤2ℓ+20≤274. Polynomial g_ℓ has degree ≤ℓ+22≤149 in s and ≤276 in z. Products in (A), with factors s or s², degree≤298 in s. The J polynomial degree≤80. A 150-point Gauss–Legendre rule on [0,1] is exact through degree 299. Thus calculating these nested quadratures at exact nodes and weights gives exact polynomial integrals, not an unvalidated integration convergence estimate.

To certify approximate nodes and weights without relying on floating evaluations, use the attached checker in standard Node JS:
 check-intercept.js
 exact 2764B SHA256 2fda5077f8a20290e38e15d7560ef63d2604f36a1424d6b60be7e3fe10a6bfe5.
Every arithmetic value except initial floating root guesses and final display is represented as a scaled integer with scale S=10^100. Multiplication/division truncate toward zero. Floating root proposals are converted to decimal rational centers z_i; checker proves sign changes of P_150 at z_i±10^−14 and disjoint brackets contained in (−1,1). It does NOT assume the proposals are accurate. For fixed rational |x|≤1, standard recurrence computes P_j with absolute rounding error bounded by 3 times prior maximal error plus 3/S at each step; hence for every j≤150 error <2·3^150/S<10^−27. Sign values are verified at magnitude >10^−25. As P_150 has exactly 150 simple roots in (−1,1), these disjoint 150 brackets account for every node. Newton step floating precision otherwise irrelevant.

On [0,1], quadrature nodes are (1+z_i*)/2 for exact Legendre roots z_i*, so approximate error≤5·10^−15. Quadrature weights are (1−z_i*²)/[150² P_149(z_i*)²]. Formula follows from standard Gauss–Legendre weights and derivative identity at root, with affine scaling to [0,1]. Checker certifies at approximate z_i that |P_149(z_i)|>0.008 and 1−z_i²>0.00025. By Markov's inequality |P_149'|≤149², moving to exact root alters P_149 by at most 149²·10^−14<2.23·10^−10, so relative change <2.8·10^−8. Numerator relative change <8.1·10^−11. Thus each computed weight differs relatively by <10^−7 from exact weight (fixed-point division/roundoffs negligible at these verified denominator margins). Every computed weight positive. Exact weights sum to one; checker also verifies approximate sum differs from1 by <10^−7.

For explicit uniform numerical error accounting, represent each term in (A) before nested quadrature as a 2D or 3D product in s,z,w. Removing constants q² c_h, the sum of absolute sup bounds of the three integrands is <16, as |cos|,|sin|,|2sz−1|,|P_ℓ|≤1 and q<1.6. Moving each node from the bracket center to exact root moves by ≤5·10^−15. Each coordinate derivative of the three combined integrands has absolute bound <10^6: |P_ℓ'|≤127², |∂_z L|≤1, |∂_s L|≤1/2, derivatives of trig factors ≤1.6, derivative of 2sz−1≤2, factors s² and s derivatives≤2. Product rule gives the stated generous universal bound. Hence node perturbation induces error <3·5·10^−15·10^6 per coefficient, times q²Σc_h<4. Replacing each exact weight by one with relative error <10^−7 changes 3-way product weights relatively <3.1·10^−7 (2-way smaller); exact product quadrature weight sum1. Total finite-series weight error <4·16·3.1·10^−7<2·10^−5. The J term derivatives bounded by a constant on [0,1] and ≤2 absolute integrand, so 2J additionally contributes <5·10^−7. All fixed-point recurrence/finite summations far below 10^−20: P evaluations at arguments rounded on scale 10^−100 have same 3-step bound with a few more units, input shifts ≤10^−98; at most O(10^7) operations on bounded numbers, no unstable small denominator except Gauss weights already bounded, and weighted sums do not amplify errors. π constant is a rational truncation within 10^−49 (verify by Machin arctangent alternating series if desired; known decimal digits shown), Taylor/binomial rounding likewise negligible. In total the evaluated finite intercept differs from b_1^(64) by <10^−4. This conservative bound includes trig polynomial replacement, node and weight effects, and all arithmetic; no floating convergence assumption.

The exact checker asserts the computed scaled-integer finite intercept lies between .4587 and .4589 and bound (B) computed lies below .0031. The actual fixed-point diagnostic output:
 {"N":150,"H":64,"weightSum":0.9999999999999865,"partialIntercept":0.4587977206202041,"tailBound":0.0030162954489121,"bH2":0.004954201970965865,"rows":150}
The strict tail margin >8·10^−5 dwarfs its rounding error. Combining both safe finite arithmetic bounds and tail bound yields
 .4587−.0001−.0031 < b_1 < .4589+.0001+.0031,
 i.e. the claimed .4555<b_1<.4621. The certificate is intentionally broad, sufficient to establish the discrepancy with fit .46742. It does not certify exact decimal rounding to five places. No full numeric proof of the slope is needed as the source supplies its exact integral and our analytic expansion uses it.

Two independent audits reproduced the checker, verified the sign-change error bound, quadrature degrees, endpoint/core sign and all margins. This is exact post-freeze numerical companion, not an alteration of main frozen mathematics; no external acceptance claim.
