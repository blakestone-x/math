# Spectrally masked exceptional points of every order in periodic lattices with exactly trivial pseudospectra

Companion to [the baseline paper](../paper.md) (frozen baseline SHA256 84c32616b1f291ce7aa0a588457195a0fde0822ca878e4904710416ac7da94d9), §4. The original Drysdale–Colbrook–Woodley continuous-spectrum motivation and the distinction between local resolvent growth and normal similarity remain as stated. Operators satisfying exact first-order resolvent equality are known in general (often called class G1). The additional result here is an explicit finite-range two-dimensional Bloch family with defective fibers of arbitrary order, its exact G1 threshold, and a closed coefficient formula for the two-band case. No claim that the general existence of nonnormal G1 operators is new.

Let m≥2, s≥0, ζ1,ζ2∈T. Write f=ζ1+ζ2, g=s(ζ1−ζ2)^2, and let J_m be the nilpotent m×m immediate superdiagonal shift. Consider the bounded block-Laurent operator H_{m,s} with symbol

  A_{m,s}=f I_m + g J_m.

It has integer Laurent coefficients when s is integer and exact rational coefficients when s is rational. It acts on ℓ²(Z²,C^m), and extra independent torus coordinates can be ignored to place it in any d≥2. Its total spectrum S is the closed disk |w|≤2, because the sum of two unit complex numbers fills that disk. For s>0, at every ζ1≠ζ2 the single fiber eigenvalue f has one Jordan chain of length m, hence defective almost everywhere; by Theorem C of the baseline H is not boundedly similar to any normal operator. At ζ1=ζ2 the symbol becomes scalar normal.

**Theorem.** Put w_m=cos(π/(m+1)). All s≥0 have sharp exponent p=1. Moreover, H_{m,s} has globally exactly trivial pseudospectra,

  ||(H_{m,s}−λI)^−1|| = 1/(|λ|−2) for every |λ|>2,

if and only if 0≤s≤1/(4w_m). In particular for positive s in this range the operator is not similar to normal and its Bloch fibers are maximally defective almost everywhere, yet its norm pseudospectra for every ε>0 are precisely the closed disks of radius 2+ε, identical to a normal multiplication operator with the same spectrum.

For all fixed s≥0 the exact leading coefficient C_m(s) in the baseline's M(δ)~C_m(s)/δ is

  C_m(s)=max_{0≤v≤1} (1−v) ψ_m(4 s v),
  ψ_m(t)=||(I_m−tJ_m)^−1||₂, t≥0.                           (1)

The maximum is finite and equals 1 exactly in the same G1 threshold range. For m=2 it is explicit:

  C_2(s) = 1                      if 0≤s≤1/2,
           s+1/(4s)               if s>1/2.                  (2)

For the base case s=1,m=2 this gives C=5/4, sharpening the rough bound in baseline §4.

## Proof

Let λ exterior and put δ=|λ|−2>0, a=2−|f|∈[0,2]. Then |λ−f|≥δ+a and |g|=s|ζ1−ζ2|²=s(4−|f|²)=s a(4−a)≤4sa. The elementary nilpotent series for the inverse gives

  ||(A−λI)^−1|| ≤ Σ_{j=0}^{m−1} |g|^j/|λ−f|^{j+1}
                   ≤ [Σ_{j=0}^{m−1}(4s)^j]/δ.

The global norm is the maximum over fibers, and at a=0 choose f aligned with λ to obtain 1/δ exactly. This proves the sharp p=1 for all s≥0.

The numerical radius of the shift J_m is w_m. Indeed, each e^{iθ}J_m is diagonally unitarily equivalent to J_m, and the Hermitian part Re J_m=(J_m+J_m^*)/2 has top eigenvalue cos(π/(m+1)) by the standard sine eigenvector of the symmetric tridiagonal matrix with super/subdiagonal 1/2. Thus for any complex c and scalar z≠0, the least singular value of zI−cJ_m is at least |z|−|c|w_m whenever that is nonnegative: multiply by e^{−i arg z}, and use ||Bv||≥|Re<v,Bv>|≥|z|−|c|w_m for every unit v. Applying to z=λ−f and c=g,

  σ_min(λI−A)≥δ+a−4s a w_m≥δ

whenever s≤1/(4w_m). Hence the resolvent norm is ≤1/δ, matched by the boundary scalar fiber as above, proving exact equality in the stated range.

Conversely take any exterior λ and for each small a>0 choose f=(2−a)e^{i arg λ}, possible by selecting the two torus phases symmetrically about argλ. Its distance to λ is exactly δ+a and |g|=s a(4−a). Diagonal unitary equivalence for phase of the shift gives exact inverse norm at this fiber

  (δ+a)^−1 ψ_m(s a(4−a)/(δ+a)).                             (3)

Near t=0, ψ_m(t)=1+w_m t+O(t²). To verify this, (I−tJ)^−1=I+tJ+O(t²) in operator norm and its Gram matrix is I+2t Re J+O(t²); Weyl's Hermitian eigenvalue bound and square root expansion give the claimed norm. Multiply (3) by δ and differentiate at a=0+ with δ fixed. The result is (4s w_m−1)/δ, strictly positive if s>1/(4w_m). Hence for small a the global norm is strictly above 1/δ, for every exterior λ, proving the threshold necessity.

It remains to compute the coefficient. For a fixed |f|=2−a, the smallest possible |λ−f| is δ+a and is attained at the aligned f above. The norm factors as |λ−f|^−1ψ_m(|g|/|λ−f|) by diagonal unitary equivalence. The function ψ_m(t) is nondecreasing on t≥0: its matrix inverse has nonnegative entries t^k on the upper diagonals, entrywise nondecreasing, and the operator 2-norm of a nonnegative real matrix can be maximized on a nonnegative vector (replace an optimizing vector with componentwise absolute values). Both factors therefore decrease as |λ−f| increases, so (3) is the maximum for each a. Consequently the exact exterior norm depends only on δ, and

  δ M(δ)= max_{0≤a≤2} δ/(δ+a) ψ_m(s a(4−a)/(δ+a)).

Set v=a/(δ+a), so 0≤v≤2/(δ+2). The expression is (1−v)ψ_m(s v(4−δv/(1−v))). For fixed v∈[0,1) it tends to (1−v)ψ_m(4sv). On any compact subinterval of [0,1) convergence is uniform; the remaining part is uniformly bounded by (1−v)ψ_m(4s) and tends uniformly to zero as the lower endpoint of that part tends to one. Every v<1 is admissible for all sufficiently small δ, and v=1 contributes zero in the limit. Thus the maximum converges to the right-hand side of (1). In the exact G1 range it is 1. Outside that range its derivative at v=0 is 4s w_m−1>0, hence it strictly exceeds 1. For m=2 the triangular inverse is [[1,t],[0,1]], whose norm is φ(t)=(sqrt(4+t²)+t)/2 by its two singular values. For s>0,

  d/dv log[(1−v)φ(4sv)] = −1/(1−v) + 2s/sqrt(1+4s²v²).

This derivative is nonpositive for all v∈[0,1) when s≤1/2 (strict for v>0), since the second term ≤2s≤1 and the negative term ≤−1. If s>1/2 it crosses from positive to negative just once, at v*=1/2−1/(8s²), obtained by equating positive terms and squaring. There φ(4s v*)=2s and the maximum is (1−v*)2s=s+1/(4s). The s=0 case is immediate. This proves (2) and the theorem.

For physical interpretation the only assertion is spectral: the ordinary infinite-lattice resolvent norm and norm pseudospectra can be exactly indistinguishable from a normal operator even though the full interior of the Bloch family is filled with local Jordan degeneracies of arbitrary order. This does not claim that finite specimens with open boundaries, transient dynamics, eigenvectors or experimentally measured responses are equivalent to those of a normal system.

**Classical antecedent.** George H. Orland, *On a class of operators*, Proc. Amer. Math. Soc. 15 (1964), 75–79, DOI 10.2307/2034353, characterized equality of the numerical range closure and convex hull of the spectrum by the first-order resolvent bound relative to that hull. In particular, when the spectrum is a disk, exact G1 equality is equivalent to the numerical range closure being that disk. This directly anticipates the geometric mechanism of our threshold computation: each symbol fiber has numerical range a disk of radius |g|w_m about f. This result and Colbrook, *On the Computation of Geometric Features of Spectra of Linear Operators on Hilbert Spaces*, Found. Comput. Math. 24 (2024), 723–804, arXiv:1908.09598, §3.1, are important related antecedents. Our scope is the explicit periodic Jordan-symbol realization and its sharp parameter-dependent coefficient, not a new general theorem about G1 operators.
