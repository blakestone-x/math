# A354766 fixed points: the main term and its first correction

Let A(X) count the positive integers n≤X for which A354766(n)=n. The exact fixed-point classification from [batch 1051](https://github.com/blakestone-x/math/blob/1b0bcbe7304fedf1315490e54f5e6efd940bc33c/A354766/fixed-points-zero-density-1051/proof.md) says that these integers are exactly m and 2m with every prime divisor of m congruent to 1 modulo 3. That classification and its zero-density consequence already have a separate proof. The present result determines the decay rate and its first correction:

    A(X) = C X / sqrt(log X) * (1 + B/log X + O(1/(log X)^2)),

where

    P = product_{p≡2 mod 3}(1-p^-2),
    C = sqrt(P/(2 sqrt(3))),
    B = 1/2 + log(2)/6 - gamma/4 - L'(1,chi)/(4 L(1,chi))
        - log(3)/8 - (1/2) sum_{p≡2 mod 3} log(p)/(p²-1).

Here chi is the nonprincipal real character modulo 3, gamma is Euler's constant, and each prime product or sum includes p=2. In particular 0.45178<C<0.45183. More generally the proof gives the fixed-length expansion below. This is an application of established prime-distribution and Landau–Selberg–Delange theorems to the exact OEIS fixed-point set, not a new general Tauberian result.

## Euler factors and singularity

For real s>1 (and by absolute convergence in Re s>1), write

    F(s) = product_{p≡1 mod 3}(1-p^-s)^-1,
    P(s) = product_{p≡2 mod 3}(1-p^(-2s)),
    D(s) = (1+2^-s) F(s).

F is the Dirichlet series for the odd multiplicative semigroup in the fixed-point classification. Its elements and twice its elements are disjoint, so D is the Dirichlet series of the fixed-point indicator. The Euler factors give

    F(s)^2 = ζ(s) L(s,chi)(1-3^-s) P(s).

Indeed at p≡1 the first two factors on the right multiply to (1-p^-s)^-2. At p≡2 they multiply to (1-p^(-2s))^-1 and are canceled by P(s). At p=3 the zeta factor is canceled by 1-3^-s.

The product P(s) and its termwise logarithmic derivative converge absolutely locally in Re s>1/2. At s=1 all factors of the following expression are analytic and nonzero in a neighborhood, with positive real values at 1:

    H(s) = (1+2^-s) [ (s-1) ζ(s) L(s,chi)(1-3^-s) P(s) ]^(1/2).

The square root is chosen positive at 1. This H is the continuation near 1 of (s-1)^(1/2) D(s), verified first on real s>1. Also

    L(1,chi) = integral_0^1 dx/(1+x+x²) = pi/(3 sqrt(3)).

For the integral identity, integrate the nonnegative grouped series sum_{j≥0}(x^(3j)-x^(3j+1)); the quotient is (1-x)/(1-x³) on 0≤x<1. The second equality is the elementary arctangent evaluation.

## Transfer to unweighted counting

Use Theorem 1, specifically (1.2), (1.3), (1.5), of A. Granville and D. Koukoulopoulos, [Beyond the LSD method for the partial sums of multiplicative functions](https://discovery.ucl.ac.uk/id/eprint/10073250/1/Granville-Koukoulopoulos2019_Article_BeyondTheLSDMethodForThePartia.pdf). Its input is a multiplicative f bounded by the divisor function tau_k, with sum_{p≤x} f(p) log p = alpha*x + O(x/(log x)^A). Here f is our zero-one fixed-point indicator, so k=1, and its prime support is the class 1 modulo 3 together with the single prime 2. The fixed-modulus prime number theorem for arithmetic progressions (for instance the modulus-3 specialization of [Walfisz's theorem](https://doi.org/10.1007/BF01218882)) gives this estimate with alpha=1/2 and any fixed A>0. Adding the prime 2 changes the sum by a constant.

For any integer J≥1 choose A=J+3/2, so the error term of that theorem is O(X/(log X)^(J+3/2)) and its included terms extend past j=J. Discarding terms from j=J onward yields

    A(X) = X sum_{j=0}^{J-1} ([z^j] H(1+z)/(1+z))
                         / (Gamma(1/2-j) (log X)^(j+1/2))
           + O_J(X/(log X)^(J+1/2)).

The coefficient extraction means the Taylor coefficient of the entire quotient. In particular this is an unweighted count; it is not an inference from a real-axis singularity alone.

For j=0, Gamma(1/2)=sqrt(pi), so the leading coefficient is H(1)/sqrt(pi). Substituting L(1,chi), H(1)=(3/2)sqrt((2/3)L(1,chi)P) simplifies to C above. For j=1, Gamma(-1/2)=-2sqrt(pi); the ratio of the correction coefficient to C is (1-H'(1)/H(1))/2. Taking the logarithmic derivative gives

    H'(1)/H(1) = -log(2)/3
                 + (1/2)[gamma + L'(1,chi)/L(1,chi)
                         + log(3)/2 + 2 sum_{p≡2 mod 3} log(p)/(p²-1)].

Termwise differentiation of P(s) is justified by absolute local convergence near 1. This proves the formula for B.

## Check and provenance

Run `python3 check.py`; it uses only Python's standard library. It checks prime-power arithmetic and the fixed-point classification through 200,000, independently checks the finite local Euler-factor identities, and bounds C by exact rational arithmetic. For the latter, the Euler product cutoff B0=5000 has omitted product at least 1-1/B0, by the bound sum_{n>B0} n^-2≤1/B0 and the finite-product inequality product(1-u)≥1-sum(u). Combining this with a rational square test for sqrt(3) proves the stated interval.

Neither finite counts nor the rational C interval prove the asymptotic; it follows from the stated analytic theorem. The classical semigroup asymptotic and the transfer theorem are not novelty claims. The new scoped deliverable is the explicit fixed-point expansion for this particular OEIS sequence.
