# Feynman checkers: exact eventual sign count at small lattice step, including critical mass-time

Candidate solution of Skopenkov–Ustinov §11 Problem 8 (attributed to Blank–Shlosman), *Feynman checkers: towards algorithmic quantum theory*, Russian Math Surveys 77:3 (2022) 445–530, DOI10.1070/RM10025, arXiv2007.12879, direct published full text https://www.mathnet.ru/php/archive.phtml?jrnid=rm&option_lang=eng&paperid=10025&wshow=paper and https://repository.kaust.edu.sa/server/api/core/bitstreams/b4a2663b-ebf3-4daa-b055-4236ab327d1e/content#page=31. They ask whether the number of sign changes of the real amplitude a_1(x,t,m,ε) on [−t,t] stays bounded as ε→0 for fixed t,m. We prove its exact eventual value including the degenerate mass-times at a Bessel zero. This is purely a mathematical lattice model, not a continuum device/particle experiment.

Prior gates: source Appendix B Theorem8 (A. Lvov) already gives the pointwise Bessel J0 limit by the same binomial coefficients, and Corollary6 gives a uniform interior formula. We explicitly credit this prior and extend it to complex interpolation, derivative-level uniformity, and degenerate root location, necessary to conclude sign counts. Kuyanov–Slizkov arXiv2210.07306v1 https://arxiv.org/pdf/2210.07306 Theorem3 concerns sign alternation and damping at/above the caustic with different large-time regime; their Theorem5 answers the dips problem, and no fixed-m,t small-step sign-count theorem found in direct full text. Kuyanov–Drmota–Skopenkov–Ustinov arXiv2611.30403v1 (Nov23 2026) https://arxiv.org/abs/2611.30403 gives uniform large-time wave amplitudes by Airy/gamma conformal mappings (Problems1/2 related), not this fixed mass-time small-step root theorem. Conditional limit for absorbing quantum walks already in Phys Rev A98 (2018)012136; no claim on that source problem. Exact arXiv ID and broad title/sign-change searches of live blakestone-x/math returned no matching packet. Current indexed searches across WRS, LTS, Hexagon, aiXiv, certXiv and AIProofWatch by source ID/title/Problem8 returned no matching result; negative is not exhaustive priority. No new claim on other problems.

## Theorem

Fix t,m>0, take ε>0 with N=t/ε a positive integer tending to infinity. Read the nonzero signs of the real amplitudes in increasing lattice x (ignore zeros, including the two endpoints and the opposite-parity zero lattice entries). Write j_{0,k}, k≥1, for the positive zeros of J0. For all sufficiently large N (depending only on mt), the number of sign changes is exactly

  2 #{k≥1 : j_{0,k}<mt}.

In particular the answer is affirmative, and strict inequality is required at every degenerate central zero mt=j_{0,k}. For m=0 the real part is identically zero, count 0. At each pair of interior continuum roots x_* = ±sqrt(t²−(j_{0,k}/m)²), 0<|x_*|<t, the explicit polynomial interpolation described below has a unique real nearby root x_{*,ε}, satisfying

  x_{*,ε}=x_*−(t/x_*) ε+o(ε).

There are no other real interpolation roots on [−t,t] for sufficiently small ε. At critical mt=j_{0,k}, the central double root of the limiting analytic function splits into two conjugate imaginary roots ±i sqrt(2t ε)(1+o(1)); neither creates a real sign change. This interpolation root statement concerns the particular explicit polynomial, not arbitrary interpolation of discrete data.

## 1. Exact path formula and interpolation

The source Definition2 has mandatory first step up-right, amplitude i (1+m²ε²)^{(1−N)/2} times sum over paths of (−imε)^{turns}. The real part comes from an odd number 2r+1 of turns, ending up-left. At accessible x=(R−L)ε, R+L=N, R,L≥1 integers, the path has r+1 positive right runs and r+1 positive left runs, interleaved starting right and ending left. Their compositions give exactly binom(R−1,r)binom(L−1,r) paths. Also i(−i)^{2r+1}=(-1)^r. Consequently

  a_1(x,t,m,ε)/(mε(1+m²ε²)^{(1−N)/2})
   = Σ_{r≥0} (-m²ε²)^r binom(R−1,r)binom(L−1,r).

This is the binomial formula already present in the source (used by its Appendix B). It vanishes beyond finite path counts. In physical coordinates put A=(t+x)/2, B=(t−x)/2. Define the real even polynomial

  F_ε(x)=Σ_{r=0}^{N} (-m²)^r/(r!)² ∏_{l=1}^r (A−lε)(B−lε).

For admissible interior lattice points this equals the normalized real amplitude: once r≥R or L a factor is exactly zero. For x=±t the actual real amplitude is zero: the all-right path is imaginary and all-left is forbidden. These zeros are removed for sign counting; polynomial value there need not equal amplitude. Opposite-parity points have no paths and hence zero real amplitude. Every physical interior sample is therefore exactly a positive multiple of Fε.

## 2. Uniform complex convergence and first derivative

Fix any complex disk |x|≤M. For 1≤l≤r≤N, |A−lε|,|B−lε| ≤(t+M)/2+t=:C, since Nε=t. Absolute summands bounded by (mC)^{2r}/(r!)², summable, so dominated convergence locally uniformly in x gives

  F_ε(x)→F_0(x)=Σ_{r≥0} (-m² AB)^r/(r!)²
                 =J0(m sqrt(t²−x²)).

The expression on the right is defined by its entire power series, no branch cut. All complex x derivatives converge locally uniformly by Cauchy's formula. Crucial difference from pointwise continuum formulas: this controls zeros and derivatives throughout the closed spatial interval, including the light-cone endpoints.

We also have locally uniform first-order expansion Fε=F0+ε G+o(ε). Indeed for each r≤N the difference quotient of the product is uniformly bounded by C' r(r+1)(1+C)^{2r}, by telescoping its 2r factors, each difference lε, and dividing by ε. This bound times m^{2r}/(r!)² is summable. The omitted r>N terms of F0 divided by ε also tend to zero locally uniformly (factorial decay and 1/ε=N/t). Dominated convergence differentiates each fixed product at ε=0. Where AB≠0 the resulting formula is

  G(x)=−[t/(2AB)] (D²+D)F0(x),
  D=y∂_y, y=m²AB, F0=Σ(-y)^r/(r!)².

This follows from Σ_{l=1}^r l = r(r+1)/2 and A^{-1}+B^{-1}=t/(AB). By the defining series, D²F0=−y F0; hence at each F0 root in |x|<t, G=−t/(2AB) DF0, with DF0=(z/2)J0'(z), z=m sqrt(t²−x²)>0. In particular at a simple root,

  G(x_*)=−t z J0'(z)/(t²−x_*²),
  F0'(x_*)=−x_* z J0'(z)/(t²−x_*²).

The derivative of J0 does not vanish at any positive zero, by uniqueness of the Bessel ODE initial-value problem (a solution with both value and derivative zero there would be identically zero, contradict J0(0)=1). Zeros on any compact positive interval are finite by nonzero real-analyticity.

## 3. Root classification and the critical case

The positive Bessel zeros strictly below mt correspond to pairs ±x_* of simple real roots inside (−t,t). Away from disjoint sufficiently small neighborhoods of these roots and of the possible central critical root, the continuous F0 is bounded away from zero on the compact real interval. Uniform convergence proves no real Fε roots there; in particular F0(±t)=1. Within each simple-root neighborhood, F0' has constant nonzero sign; Cauchy convergence gives the same monotonicity for Fε, and endpoint signs opposite persist. Thus each gives exactly one real root. By first-order uniform expansion and the mean value theorem its shift is −ε G(x_*)/F0'(x_*)+o(ε)=−ε t/x_*+o(ε).

At mt=j_{0,k}, F0 has double root at 0 because z=mt−m x²/(2t)+O(x⁴), and

  F0(x)=c x²+O(x⁴), c=−m J0'(mt)/(2t)≠0.
  G(0)=−m J0'(mt)=2t c.

Thus Fε(0)=2tcε+o(ε), having exactly the same sign as the quadratic curvature. Evenness gives Fε'(0)=0; choose a fixed small neighborhood where F0'' has sign c and modulus at least |c|. Uniform second derivative convergence gives the same sign for Fε'' there. By integration Fε(x) has sign c throughout this real neighborhood, so no real roots emerge. Moreover scaling x=sqrt(ε)w gives ε^{-1}Fε(sqrt(ε)w)→c(w²+2t) locally uniformly complex w. Rouché near each simple root ±i sqrt(2t) gives one root converging there after rescaling. Since the polynomials are real and even, each isolated pair of roots is conjugate and oppositely signed, hence purely imaginary. Rouché on a fixed small x-disk also confirms precisely two roots there, though the real sign proof already suffices. If mt is not a positive J0 zero there is no central degeneracy.

## 4. Translate back to the actual discrete amplitude

The finite list of simple continuum roots has positive minimal separation from each other and endpoints. Choose smaller disjoint real neighborhoods with fixed opposite endpoint signs. For sufficiently small ε the physical parity lattice, mesh 2ε, has sample points on both sides of each neighborhood and between each consecutive pair of roots. Since Fε changes sign exactly once in each simple-root neighborhood and nowhere else, the actual sampled nonzero signs change once per root. If a root lands on a lattice point its zero is deleted and the neighboring nonzero signs still differ. The central double root at a critical mass-time generates no sign change by §3. This yields exactly the displayed count, not merely boundedness. Endpoint amplitude zero and parity zeros cannot create sign changes when zeros are ignored. If one instead counts only strictly negative products of adjacent *nonzero-mesh* values without deleting an intervening zero, the result is still bounded but the exact count need not be identical when a root lands exactly on-grid.

## 5. Scope

The key reusable mechanism is finite binomial path-product interpolation extending the prior continuum Bessel limit to entire convergence and the first perturbation of the degenerate zero. The integer path count is exact; no asymptotic probability or experimentally validated physical claim. Fixed t,m (equivalently parameter mt) only; no uniform simultaneous large mt,N theorem. Candidate pending independent mathematical/source reviews. No external acceptance, Lean formalization, public edits or exhaustive priority assertion.
