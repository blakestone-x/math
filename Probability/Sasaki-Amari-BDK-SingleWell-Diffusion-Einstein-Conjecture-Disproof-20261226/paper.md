# Single-well Brownian diffusion: the direction of the nonequilibrium Einstein-relation violation can reverse with temperature
Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed. No external peer review or priority certification.

## 1. Precise source and prior
Kazuo Sasaki and Satoshi Amari, *Diffusion Coefficient and Mobility of a Brownian Particle in a Tilted Periodic Potential*, J. Phys. Soc. Jpn. 74 (2005), 2226, DOI10.1143/JPSJ.74.2226, arXiv:cond-mat/0502017, https://arxiv.org/pdf/cond-mat/0502017. Section 4, Conjecture (ii), printed p5: asymmetric periodic potential with exactly one minimum and maximum in a period, ascending distance a from the minimum to the following maximum. For a exceeding half the period the conjecture predicts the inequality D<μk_BT only on a positive force interval beginning at 0; all negative forces should satisfy D≥μk_BT. For a smaller than half the period the signs reverse. Here μ is the differential mobility dv/dF, not secant mobility. The authors explicitly state in §5.1 pp7–9 that they cannot relate their weak-amplitude coefficient's sign to the extremum distance in general. Their Eq. (28) supplies the cubic weak-amplitude formula and Eq. (27) the strong-amplitude coefficient heuristic, prior. Conjecture (i), arbitrary **symmetric** periodic potentials, is not resolved here.

We prove the opposite sign for a concrete smooth single-well shape with a>half the period, and show that for this very same fixed shape the side of the near-zero-force violation reverses as temperature changes. The only potential used in the explicit calculation is a three-segment rational piecewise-linear profile, then a rigorously monotonicity-preserving smoothing. No numerical-only sign.

Another direct source is A. Blanchet, J. Dolbeault, M. Kowalczyk, *Travelling fronts in stochastic Stokes' drifts*, Physica A 387 (2008),5741–5751, DOI10.1016/j.physa.2008.06.011, author's PDF https://www.ceremade.dauphine.fr/~dolbeaul/Preprints/Fichiers/BDK2008b.pdf, §5.4(1) printed p15 of this preprint, and earlier introduction p5. They suspect the effective diffusion coefficient is universally minimized at zero translation speed. We deduce an explicit smooth counterexample from the same 2005 identities; this second source consequence is prior-derived, and does not concern their secant mobility or the homogenized logarithmic-Sobolev question.

Conventional searches for the exact papers, their conjectures, and subsequent diffusion/mobility/Einstein relation work found Hayashi–Sasa Phys Rev E 71 020102 DOI10.1103/PhysRevE.71.020102 (distinct universal squared-mobility inequality, credited); Latorre–Pavliotis–Kramer arXiv1208.2150 (systematic underdamped correction expansions, distinct); and BDK above. No matching direct counterexample located in these queries. Direct ordinary aiXiv and LeftToSolve search URLs were inaccessible through the available search interface, no comprehensive priority guarantee. Live repository commit searches before investment for 0502017, Sasaki Amari, tilted periodic potential, Blanchet Dolbeault Kowalczyk, stochastic Stokes drift returned no matches. No device claims.

## 2. Exact normalization and scalar reduction
Normalize period to 1, inverse-temperature amplitude A=β times the physical amplitude, dimensionless force f=βF times period. The actual dimensionless overdamped diffusion is
    dX_t=(f−A W'(X_t))dt+√2 dB_t,
where W is the normalized physical profile, extended 1-periodically. A positive time rescaling gives D_phys=D_0 D(f), μ_phys k_BT=D_0 v'(f), with D_0=k_BT/ζ (dimensionless spatial scale adjusted by period); thus the dimensionless signs below are the source's signs. Denote spatial integration over [0,1] by ⟨·⟩.

Use the exact source Eq. (2), in period-one form,
    I_±(x;f)=∫_0^1 exp[±A W(x)∓A W(x∓y)−f y]dy,
    J_±=I_±/⟨I_±⟩,      ⟨I_+⟩=⟨I_-⟩,
    K_±(x)=∫_0^x (J_±(y)−1)dy.
Then source Eqs. (5)–(10), themselves credited to classical drift/diffusion formulas and the authors' exact reduction, give
    v(f)=(1−e^(−f))/⟨I_+⟩,
    v'(f)=⟨J_+ J_-⟩,
    D(f)=⟨J_+² J_-⟩=⟨J_+ J_-²⟩,
    D(f)−v'(f)=v(f)s(f),  s(f)=⟨(J_+−1)K_-⟩.        (1)
These integrals are real analytic in A and f for all finite real parameters and bounded W, since exponential integrands on compact domains have uniform local power bounds and denominators strictly positive. In particular v has the sign of f. All use smooth W in the final stochastic counterexample; bounded piecewise linear W is used only for a deterministic coefficient.

At f=0, set
    ψ_±(x)=exp(±A W(x))/⟨exp(±A W)⟩,
    χ_±(x)=∫_0^x(ψ_±−1).
Then
    s_A:=s(0)=⟨(ψ_+−1)χ_-⟩.                          (2)
This exact sign scalar is source Eq. (21). If s_A>0, D(f)−v'(f) is strictly negative for all sufficiently small f<0 and strictly positive for all sufficiently small f>0. If s_A<0, the opposite holds. This follows from continuity of s and exact sign of v. No conjecture about the total number of crossings at non-small force is used.

## 3. Uniform cubic coefficient
For any fixed bounded W let c=⟨W⟩, w=W−c, P(x)=∫_0^x w(y)dy, Q(x)=∫_0^x(w(y)^2−⟨w²⟩)dy. Since additive potential constants cancel, expand the normalized exponents:
    ψ_±=1±A w+(A²/2)(w²−⟨w²⟩)+O(A³)
in uniform norm as A→0. Thus χ_- = −A P+(A²/2)Q+O(A³). Substitution gives
    s_A = −A²⟨wP⟩ +(A³/2)(⟨wQ⟩−⟨(w²−⟨w²⟩)P⟩)+O(A⁴).
The quadratic term is 0 by ⟨P'P⟩=0, and by integration by parts with P(0)=P(1)=Q(0)=Q(1)=0,
    s_A = A³ C(W)+O(A⁴),
    C(W) = −∫_0^1 (W(x)²−⟨W²⟩)∫_0^x(W(y)−⟨W⟩)dy dx.      (3)
Replacing w² by W² does not change the integral since ⟨wP⟩=0. This independently reproduces Sasaki–Amari Eq. (28), with the source's normalization. The constant C is continuous in W under uniform convergence by bounded polynomial operations and integration. Only the new sign/shape construction below is required to contradict the source.

## 4. Rational single-well witness
Let W be piecewise linear through the ordered breakpoints
    (0,0), (1/16,15/16), (3/4,1), (1,0).
On the 1-torus it has precisely one strict minimum at 0 and one strict maximum at 3/4, with positive slopes 15, 1/11 on the increasing arc and negative slope −4 on the decreasing arc. The ascending distance is a=3/4>1/2. Compute the integrals in (3) in exact rationals as follows.

On a segment of length h with starting potential value b and difference d, parameterize local x=x_i+h t, t∈[0,1], W=b+d t. Then
    c=Σ h(b+d/2)=105/128,
    m_2=Σ h(b²+b d+d²/3)=765/1024.
Let P_i denote the value of primitive P at the segment start, P_0=0. On that segment,
    P(x)=P_i+h(b−c)t+(h d/2)t²,
    P_{i+1}=P_i+h(b−c+d/2),
    W²−m_2=(b²−m_2)+2bd t+d²t².
The contribution to the integral without minus sign in (3) is h times the integral over [0,1] of the product of the two displayed quadratic polynomials, evaluated coefficientwise by ∫_0^1 t^j dt=1/(j+1). For the three segments the exact signed contributions are respectively
    24075/67108864,
    1364297/335544320,
    −100697/20971520.
Their sum is −1581/4194304, giving
    C(W)=1581/4194304>0.                              (4)
The primitive indeed closes at P(1)=0. The arithmetic was independently represented in rational BigInt operations, not inferred from quadrature.

For a smooth witness, take a nonnegative even C∞ mollifier on the circle with integral one, support [−η,η], strictly positive in the interior, η>0 small. Let W_η=W*m_η. Uniform convergence W_η→W implies C(W_η)>0 for small η. To verify exactly one minimum and one maximum, choose η less than half the minimum distance between derivative breaks. On arcs away from all breakpoints W_η'=W' equals the corresponding strict signed slope. Near the slope junction 1/16, W_η' is a weighted average of 15 and 1/11, hence positive. At the min and max cusps, the convoluted derivative interpolates monotonically from the left to the right slope, with derivative (right slope−left slope) times the strictly positive mollifier centered at the breakpoint. Thus each has a unique zero in its η-neighborhood, with sign change in the required direction; all other points have the proper strict sign. The ascending distance a_η belongs to [3/4−2η,3/4+2η] and exceeds 1/2 for η<1/8. The smoothed potential is asymmetric: a reflection symmetry with unique extrema would force their separation to be half the period.

Fix one sufficiently small η thereafter. By (3)–(4) there exists A_0>0 such that s_A>0 for every 0<A<A_0. Hence (1) gives D(f)<v'(f) on a punctured negative interval (−ε_A,0). This is forbidden by the source Conjecture (ii), for this same a_η>1/2. Its assertion of the entire violation interval on the **positive** side is conclusively false. The strict sign is robust under small profile perturbations that retain the single-well extremum ordering; no isolated numerical parameter is needed.

## 5. The side of the violation reverses with temperature
A further exact description follows directly from (2). Let independent X_A,Y_A on [0,1] have densities ψ_+,ψ_- respectively. Shift the origin so unique minimum y_* and following maximum x_* are both strictly interior and satisfy y_*<x_*; x_*−y_*=a_η. Then
    χ_-(x)=P(Y_A≤x)−x,
and elementary integration gives
    s_A = P(Y_A≤X_A)−E X_A+E Y_A−1/2
        = E[1/2 − ((X_A−Y_A) mod 1)].                 (5)
The latter expression is exact since X_A,Y_A have continuous densities and equality has probability zero. It also makes translation invariance evident. As A→∞ the two densities concentrate at the unique extrema x_*,y_*, by compactness and strict gap of W away from any fixed extremum neighborhood. Since they are distinct interior points with x_*>y_*, P(Y_A≤X_A)→1 and (5) gives
    lim_{A→∞} s_A = 1/2 − a_η <0.                     (6)
This is a rigorous version of the source's earlier large-amplitude approximation Eq. (27). Thus for all sufficiently large A the near-zero violation is on the **positive** force side, the source's predicted side. For sufficiently small A it is instead on the negative side. Continuity implies at least one intermediate A_c with s_A=0. We do not claim uniqueness of this thermal transition or describe the force interval at such a zero. For fixed physical potential, increasing A corresponds to decreasing temperature.

This proves that geometric extremum spacing alone does not determine the direction of the local nonequilibrium Einstein-relation inequality: the full profile and the ratio of barrier height to temperature matter. Even for the same single-well potential, the side reverses. The Gibbs-pair identity (5) is an elementary exact repackaging of the 2005 coefficient rather than an independent universal FDT claim.

## 6. Exact local diffusion slope, and another source question
At f=0, J_+=ψ_+, J_-=ψ_-, and ψ_+ψ_-=D(0)=1/(⟨e^{A W}⟩⟨e^{−A W}⟩)>0 is constant. Source Eq. (19), or differentiation of I_± under the integral with periodic primitive, gives the exact first derivative
    ∂_f J_±(x;0)= ±ψ_±(x)[χ_∓(x)−⟨ψ_± χ_∓⟩].    (7)
Differentiate D(f)=⟨J_+²J_-⟩. Divide by D(0):
    D'(0)/D(0)
      = ⟨ψ_+ [2(χ_-−⟨ψ_+χ_-⟩)−(χ_+−⟨ψ_-χ_+⟩)]⟩
      = −⟨ψ_+χ_+⟩ +⟨ψ_-χ_+⟩
      = ∫ χ_-'χ_+ = −∫ χ_+'χ_- = −s_A.              (8)
Here ⟨ψ_+χ_+⟩=⟨χ_+⟩ since ∫χ_+'χ_+=0, and both periodic primitives vanish at the endpoints. The source's v'(0)=D(0) is classical; (1) differentiated at zero and (8) also yield v''(0)=−2D(0)s_A=2D'(0). Thus the exact first-order local asymmetry of diffusion and the first-order Einstein difference are controlled by the same scalar, with opposite signs:
    D(f)/D(0)=1−s_A f+O(f²),
    [D(f)−v'(f)]/D(0)=s_A f+O(f²).

Now consider the exact BDK equation (1) for stochastic Stokes drift,
    ∂_t p=∂_xx p+∂_x(ψ'(x−ωt)p),
representing dX_t=−ψ'(X_t−ωt)dt+√2dB_t. In the moving frame Z=X−ωt, this is exactly the tilted diffusion
    dZ_t=(−ω−ψ'(Z_t))dt+√2dB_t.
A deterministic translation changes mean but not variance, so the effective diffusion κ_ω in BDK is D(f=−ω) with dimensionless stationary profile ψ. This follows equivalently from the standard effective diffusion via the cell problem they use. Their κ_0 is exactly D(0). For our smooth ψ=A W_η with large enough A, s_A<0 by (6), and (8) gives, as ω↓0,
    κ_ω/κ_0=1+s_A ω+O(ω²)<1.
This directly refutes the conjectured universal zero-speed minimum in BDK §5.4(1), even for an exactly single-well smooth potential. Alternatively at small A use the reflected profile, which reverses s by (5). This second-source implication already follows from the 2005 exact formulas and any known nonzero s_A, so its proof mechanism is prior-derived and it is not claimed as an independent new FDT theorem. Their observations for their own examples, the positive-large-speed diffusion behavior §5.4(2), their homogenized entropy convergence problem, and symmetric-potential Sasaki–Amari Conjecture (i) are not contradicted.

No hardware, experimental, arbitrary-dimensional, or commercial claim. No priority guarantee.