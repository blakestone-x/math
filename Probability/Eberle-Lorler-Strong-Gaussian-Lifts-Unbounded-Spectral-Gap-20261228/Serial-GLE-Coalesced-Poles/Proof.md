# Serial generalized Langevin Gaussian lifts: exact all-order coalesced poles and divergent gap with worsening actual relaxation

Internally audited structured companion, not a second named problem. Parent: [arbitrary linear Gaussian lift theorem](../Proof.md). That theorem concerns arbitrary linear projections of Gaussian OU lifts. Here even a nearest-neighbor serial auxiliary-variable chain, with the usual position-to-velocity coupling fixed and noise/damping only on the terminal auxiliary variable, has asymptotic gap tending to infinity for a fixed scalar base. More strikingly, its actual L² relaxation time tends to infinity as well, at the same square-root dimension order. No hardware or performance claim.

## 1. Exact model and result

Let n≥2. Write z=(z_1,...,z_n), position x=z_1, velocity v=z_2, and auxiliary variables z_3,...,z_n. Let A be the real tridiagonal matrix

    A_{j,j+1}=k_j, A_{j+1,j}=−k_j (1≤j<n),
    A_{nn}=−γ, all other diagonal entries zero,

and consider dZ=A Zdt+√(2γ)e_n dW. All k_j, γ positive. Thus dx=k_1 v dt and damping/noise acts only at last site; for n=2 this is standard unit-mass Gaussian underdamped Langevin, for n=3 exactly the one-auxiliary GLE of Brigati–Lörler–Wang Example4.2 at m=1, and for larger n it is a serial multi-auxiliary extension. No claim about a generic memory model or all auxiliary parametrizations.

For any a>0 choose

    γ=na,
    k_j²=a² j(2n−j)/[4(n−j)²−1], 1≤j≤n−1.             (1)

Then det(sI−A)=(s+a)^n exactly. All k_j² positive. This is the unique such serial chain with all eigenvalues −a and positive couplings. Its normalized invariant Gaussian is γ_n; its strong second-order scalar collapse for projection x=z_1 is the OU generator L=(k_1²/2)(∂²−x∂), whose gap equals k_1²/2. Since k_1²=a²/(2n−3), setting

    a=a_n=√(2n−3)

makes k_1=1 and the base exactly the same standard OU L=(1/2)(∂²−x∂) for every n. The full asymptotic gap is a_n and every strict smaller exponential rate is admissible with a finite delay/averaging window in source Definition7. Thus asymptotic gap/base square-root gap ratio diverges even for this explicitly structured class.

In contrast, the true unmodified L² relaxation time of the same chain satisfies uniform absolute constants

    (1−e^−1) cot(π/(2n))/a ≤ t_rel ≤
       [2(n−1)log3+2]/a.                                 (2)

In particular with k_1=1, t_rel=Θ(√n)→∞. This chain has an arbitrarily large asymptotic exponent and arbitrarily slow actual fixed-accuracy relaxation simultaneously. It is not an improvement of real convergence, and should not be selected by spectral abscissa alone.

## 2. Exact characteristic polynomial (elementary and all n)

For the undamped real skew tridiagonal leading j×j block let P_j(s) be det(sI−A_j^0). It obeys P_0=1, P_1=s and P_j=sP_{j−1}+k_{j−1}²P_{j−2}. The characteristic polynomial of the full damped matrix is P_n+γ P_{n−1} by multilinearity in its final diagonal.

Scale a=1 for now. Put h=n−j and define

    P_j(s)=Σ_{l=0}^{⌊j/2⌋} C_{j,l} s^{j−2l},
    C_{j,l}=j! / [(j−2l)! 2^l l! Π_{r=1}^l(2h+2r−1)].

Empty products equal one; out-of-range coefficients zero. Clearly P_0=1, P_1=s. For j≥2 and 1≤l≤⌊j/2⌋, direct factorial cancellation yields

    C_{j−1,l}/C_{j,l} = (j−2l)(2h+1)/[j(2h+2l+1)],
    C_{j−2,l−1}/C_{j,l}
       = 2l(2h+1)(2h+3)/[j(j−1)(2h+2l+1)].

The first identity also holds when j=2l, since both sides zero for the missing term. Subtracting the first ratio from one gives

    2l(j+2h+1)/[j(2h+2l+1)].

Their quotient is (j−1)(j+2h+1)/[(2h+1)(2h+3)], exactly k_{j−1}² in (1) at a=1. Thus C_{j,l}=C_{j−1,l}+k_{j−1}² C_{j−2,l−1}; the l=0 identity holds with C=1. This proves the continuant recurrence on the entire polynomial including endpoints. For j=n, h=0 and 2^l l! Π(2r−1)=(2l)!, giving C_{n,l}=binom(n,2l). For j=n−1, h=1 and corresponding denominator=(2l+1)!, giving n C_{n−1,l}=binom(n,2l+1). Hence

    P_n(s)+n P_{n−1}(s)=(s+1)^n.

Rescaling all entries of A by a proves the arbitrary-a statement. Uniqueness: trace fixes γ=na; coefficients of even and odd parity relative to n determine the two polynomials P_n,P_{n−1} separately. Their remainder P_n−sP_{n−1} has leading coefficient k_{n−1}² and monic remainder part P_{n−2}. Repeating backward determines every positive k_j² uniquely. This uniqueness is only among coalesced-pole serial chains, not an assertion that coalescence globally optimizes the asymptotic gap for arbitrary serial coefficients.

## 3. Actual diffusion, source lift and full spectrum

A+Aᵀ=−2γ e_ne_nᵀ. Since A stable with all eigenvalues −a, Lyapunov identity gives invariant γ_n and transition covariance I−e^{tA}e^{tAᵀ}>0 for all t>0, exactly as proven in parent (analyticity and total limiting covariance I show strictly positive). The diffusion is conservative, unique invariant Gaussian and positive transition density. Projection x=z_1 has no diffusion and lifted generator on f(x) is k_1 z_2 f'(x). The independent Gaussian velocity mean zero, variance one gives source Eqs7,8 with scalar Gaussian form k_1²/2∫f'g' dγ_1. Normalized Hermite expansion and the reducing kth Gaussian chaoses give exact graph norm of f∘π from parent: kth term h_k has image norm squared k k_1², so Dom(Lhat) restricted to position functions is exactly the scalar first-order Gaussian Sobolev space. It is a strong second-order lift (Eq9), not only a formal generator identity. The exact L²_0 semigroup norm is ||e^{tA}||, via classical Gaussian second quantization (parent proof). Finite Jordan polynomial growth times e^−at gives asymptotic decay exponent a, full mean-zero gap=a by Laplace resolvent and first-chaos eigenvalue. Every ν<a has finite delayed contractivity and finite averaged window, regardless of Jordan degeneracy.

## 4. Why actual relaxation is worse at larger n

Any real rank-one dissipative drift B with all eigenvalues −a, satisfying B+Bᵀ=−2h hᵀ, is orthogonally similar to a times the parent Cayley matrix C=(S−I)(I+S)^−1. Indeed choose real orthogonal Schur form triangular (all eigenvalues real), reversing order if necessary to lower triangular. Its diagonal is −a. In Schur coordinates the vector g=Oᵀh satisfies g_j²=a for every j, by diagonal entries of symmetric part. Since triangular above diagonal zero, each entry below diagonal equals −2g_i g_j. A further diagonal orthogonal sign change puts g_j=√a (−1)^{j−1}, giving lower entries −2a(−1)^{i+j}, diagonal −a. This equals a C by geometric expansion C=−I+2S−2S²+⋯. Hence this equivalence applies to the exact serial chain (1), and its semigroup operator norm depends solely on n,a, not on the chosen projection.

The parent lower bound uses a unit vector e=(I+S)y/||(I+S)y|| with y_j=sin(πj/n), y_0=y_n=0, which satisfies ||Cᵀe||=tan(π/(2n)) and is noise-free. For the linear observable f(z)=eᵀz, norm1, contraction and generator identity give

    ||P_t f−f||≤t ||Lhat f||=a t tan(π/(2n)).

Thus reaching e^-1 contraction on all mean-zero functions requires t≥(1−e^−1)cot(π/(2n))/a. For upper bound diagonal similarity of C with Cayley(rS) gives

    ||e^{atC}||≤r^{−(n−1)} exp[−a(1−r)/(1+r)t],

as derived in parent by direct quadratic form, take r=1/3. Then t=[2(n−1)log3+2]/a makes norm≤e^-1. This proves (2). In the chain k_1=1, a∼√(2n) while cot(π/(2n))∼2n/π, so actual relaxation grows like √n despite asymptotic decay exponent also growing like √n. Constant ν/a ratio is achievable only with an increasing delayed prefactor/time offset in this family; it reconciles the apparently contradictory behaviors without violating Eberle–Lörler Theorem11. The lower bound on the genuine relaxation is about the entire lifted distribution, not necessarily relaxation of the marginal position alone.

## 5. Prior and source scope

Eberle–Lörler arXiv2402.05041v3, PTRF194(2026)173–203 Remark12(ii), Definition1, Definition7 and Theorem11 as in parent. Their own n=2 Gaussian Example14 is exactly this critically damped pair. Brigati–Lörler–Wang arXiv2412.10890, https://arxiv.org/pdf/2412.10890 §4 Eq20, Example4.2, pp14–15, KRM DOI10.3934/krm.2025020: for their scalar one-auxiliary GLE, exact coefficients at m=1 are λ=2√2, γ=3√3, asymptotic gap√3 and numerical relaxation 0.964; these are exactly our n=3 instance, no new claim there. Their Cor2 protects actual relaxation, not rate-only gap.

Important mathematical prior: Y. Arlinskiĭ and E. Tsekanovskiĭ, *Non-self-adjoint Jacobi matrices with rank one imaginary part*, arXiv:math/0602033, JFA238 (2006), Theorem5.1 gives unique finite dissipative Jacobi matrix with any prescribed multiset of upper-half-plane eigenvalues, including repeated identical ones. Its Corollary6.5 identifies zero real diagonals for symmetric imaginary-axis spectrum; after multiplying by i, reversal and a diagonal phase change this is precisely skew serial drift with terminal damping. Their p. 51 explicitly prints the real skew serial chain and the unitary phase conversion, crediting earlier mechanical inverse-spectrum work by Veselić for even dimensions. Therefore existence and uniqueness of a coalesced spectrum in a general inverse Jacobi problem is prior-derived, not newly solved. The explicit binomial continuant coefficients (1)–(2) and GL-lift transfer give the new specialized quantitative conclusion; the proof is supplied rather than relying on a prior continued-fraction formula. Rank-one contraction model theory (Arlinskiĭ et al. math/0611439) likewise prior structurally. Gaussian OU norm/spectrum formulas explicitly credited in parent. Conventional searches for generalized Langevin arbitrary-order all-coalesced pole spectral gap, explicit tridiagonal formulas and inverse Jacobi yielded the above relevant mathematical prior and only restricted low-order GLE benchmarks, not this fixed-base divergent-gap and simultaneously divergent-relaxation theorem. Priority provisional. No physical experiment, hardware, numerical integration performance or all-parameters optimum claim.