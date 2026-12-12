# A convergent large-color expansion for the A242249 growth constants

## Scope and provenance

Let A(n,k) count non-plane, unlabeled rooted trees with n vertices, with each non-root vertex colored from a fixed set of k colors; colors need not be proper. Let d(k) be their exponential growth constant and c(k) the amplitude in A(n,k) ~ c(k)d(k)^n n^(-3/2), for fixed integer k>=1.

The model, Euler product and numerical growth constants are recorded in [OEIS A242249](https://oeis.org/A242249), credited there to Heinz, Critzer and Kotesovec. Kotesovec's 2014 conjecture d(k)~ek is **not claimed as a newly solved conjecture here**: [Left to Solve](https://lefttosolve.com/p/oeis-a242249) records an accepted Lean proof by Adventure-Works-LLC / antigravity on December 6, 2026, with the formal statement still being checked against the original problem. We have not audited that formalization.

This note instead proves a convergent all-orders refinement and gives explicit correction terms for both d(k) and c(k). Targeted searches on December 11, 2026 for A242249, colored-rooted-tree growth expansions and the correction 1/(2e) did not locate these formulas. That is not an exhaustive priority claim. Everything below is a classical analytic proof, not a Lean formalization.

## Theorem

There is an epsilon>0 and an analytic function V(u) on |u|<epsilon, with V(0)=e^(-1), such that for every sufficiently large positive integer k,

    d(k) = k / V(1/k).

In particular this is a *convergent* Laurent expansion, rather than merely a formal asymptotic expansion. Its first terms are

    d(k) = ek + 1/(2e)
         + (1/(3e^2) + 1/(8e^3))/k
         + (1/(4e^3) - 2/(3e^4) + 1/(48e^5))/k^2
         + O(k^(-3)).

There is likewise an analytic W(u), W(0)=1, with

    c(k) = W(1/k)/(k sqrt(2 pi)),

and

    W(u) = 1 + u/(2e^2)
             + (1/(2e^3) + 3/(8e^4))*u^2 + O(u^3).

A finite rational-polynomial recurrence below computes every coefficient. All correction coefficients beyond the leading ek term belong to Q[e^(-1)]. Consequently, for all sufficiently large integer k, d(k)-ek is decreasing to 1/(2e), and the increments d(k+1)-d(k) are below e and increase to e. No explicit threshold or all-k monotonicity is asserted.

## 1. Exact generating functions and uniform coefficient control

Put A_k(x)=sum_{n>=1} A(n,k)x^n and T_k(x)=k A_k(x). Coloring the root adds exactly a factor k. The multiset of colored branches gives

    A_k(x) = x product_{n>=1}(1-x^n)^(-k A(n,k)),
    T_k(x) = kx exp(sum_{j>=1} T_k(x^j)/j).

Write P_n(k)=[x^n]T_k(x). Differentiating the first formal identity gives A(1,k)=1 and

    (n-1)A(n,k)
      = k sum_{j=1}^{n-1} (sum_{d|j} d A(d,k)) A(n-j,k).

By induction, A(n,k) is a polynomial of degree n-1 with nonnegative rational coefficients; therefore P_n has degree n and no constant term. Its coefficient sum P_n(1) counts uncolored rooted trees and is at most C_(n-1), the number of plane rooted trees. In particular, for k>=1,

    0 <= P_n(k) <= C_(n-1) k^n <= 4^(n-1) k^n.

All later uniform bounds use this majorant. A separate lower bound follows by taking the k^n n^(n-1) rooted colored labeled trees and observing that each unlabeled colored tree has at most n! labelings:

    P_n(k) >= k^n n^(n-1)/n!.

Thus the common positive radius rho_k of T_k and A_k satisfies

    1/(4k) <= rho_k <= 1/(ek) < 1.

The strict last inequality holds also at k=1.

## 2. The exact characteristic equation

Set S_k(x)=sum_{j>=2}T_k(x^j)/j. This function is analytic on a neighborhood of the closed disk |x|<=rho_k, because rho_k^2<rho_k; the tail in j converges normally there. For 0<x<rho_k, differentiating the functional equation gives

    (1-T_k(x)) T'_k(x) = T_k(x)(1/x + S'_k(x)).

The right side is positive. Starting with T_k(0)=0, the value T_k(x) cannot reach 1 at an interior real point. Consequently T_k(rho_k-) exists and is at most 1. If it were less than 1, the analytic implicit function theorem would extend T_k analytically to a neighborhood of rho_k, contrary to Pringsheim's theorem. Hence

    T_k(rho_k)=1,
    k rho_k = exp(-1-S_k(rho_k)).                 (1)

The Catalan majorant and rho_k<=1/(ek) give, uniformly as k tends to infinity,

    S_k(rho_k)
      <= sum_{j>=2} [k rho_k^j / (j(1-4k rho_k^j))]
      = O(1/k).

The denominators are uniformly separated from zero for sufficiently large k; the remaining geometric sum is O(k rho_k^2). Equation (1) therefore implies k rho_k -> e^(-1).

For completeness the fixed-k coefficient asymptotic and exact amplitude also follow here. The analytic equation near (rho_k,1) has a nondegenerate square-root branch:

    T_k(x) = 1 - sqrt(2(1+rho_k S'_k(rho_k)))
                      * sqrt(1-x/rho_k) + O(1-x/rho_k).

There are no other singularities on |x|=rho_k. The series converges absolutely there since T_k(rho_k)=1. For x on that circle other than rho_k, strict triangle inequality gives |T_k(x)|<1: positive coefficients in degrees 1 and 2 prevent alignment of all summands except at the positive point. Thus 1-T_k(x) is nonzero and the implicit function theorem applies. The analytic S_k and compactness give a dented domain around the circle. The square-root transfer theorem then yields

    d(k)=rho_k^(-1),
    c(k)=sqrt(1+rho_k S'_k(rho_k))/(k sqrt(2 pi)). (2)

Only the usual Pringsheim, analytic implicit-function and square-root transfer theorems are used; standard references are Flajolet and Sedgewick, [Analytic Combinatorics](https://ac.cs.princeton.edu/home/), Chapters IV and VI.

## 3. Analytic dependence on the reciprocal number of colors

Introduce u=1/k and v=kx. Define

    H(u,v) = sum_{j>=2} sum_{n>=1}
                 P_n(1/u) u^(jn) v^(jn)/j.       (3)

Each summand is a polynomial in u, since deg P_n=n. Its u-valuation is at least (j-1)n. The apparent singularity at u=0 is removable term by term.

For |u|<=eta<=1 and |v|<=1, positivity and the coefficient-sum bound imply

    |P_n(1/u)u^(jn)v^(jn)|
       <= C_(n-1) eta^((j-1)n).

Choose any eta<1/4. Summing first over j bounds the series by

    sum_{n>=1} C_(n-1) eta^n/(1-eta^n),

which is finite. The same majorant works locally on smaller closed polydisks, so (3) is analytic for |u|<1/4, |v|<1, and H(0,v)=0.

The equation

    v = e^(-1) exp(-H(u,v))                      (4)

has at (u,v)=(0,e^(-1)) derivative 1 in v after bringing its sides together. The analytic implicit-function theorem gives a unique analytic solution V(u) near zero. For positive integer k tending to infinity, equation (1), equation (3) and k rho_k->e^(-1) show that

    V(1/k)=k rho_k.

This proves the convergent Laurent assertion. Also rho_k S'_k(rho_k)=V(u)H_v(u,V(u)), so

    W(u)=sqrt(1+V(u)H_v(u,V(u)))

is analytic near zero, with the square root chosen to equal 1 at zero, and (2) proves the amplitude assertion.

## 4. Exact coefficient extraction and the displayed corrections

To compute (3) through u^M, only n<=M and 2<=j<=floor(M/n)+1 contribute. This is a finite exact calculation using the polynomial recurrence in Section 1. It proves that all coefficients of V, 1/V and W are rational polynomials in a=e^(-1), apart from the single leading factor 1/a for 1/V. For d, every displayed constant after the leading e is in Q[e^(-1)].

Through degree three one obtains

    H(u,v)=uv^2/2 + u^2(v^4/2+v^3/3)
                    +u^3(3v^6/4+v^4/4)+O(u^4).

Let S(u)=H(u,V(u)), so V(u)=a exp(-S(u)). Substitution gives

    S(u)=a^2 u/2 + a^3 u^2/3
                     +(a^4/4-5a^5/6)u^3 + O(u^4).

Expanding d=exp(S)/(au) gives precisely the theorem. Similarly

    V H_v(u,V)=a^2 u+(a^4+a^3)u^2+O(u^3),

which gives the displayed W. The coefficient of 1/k in d is strictly positive. The convergent Laurent series permits differentiation at real k sufficiently large, proving that d(k)-ek is eventually decreasing and that d''(k)>0; its adjacent increments consequently increase from below toward e.

## Verification and boundaries

Run `python3 verify.py` with Python 3, SymPy and mpmath. It independently constructs Euler products and checks 160 coefficients against the divisor recurrence, checks positivity/degree/Catalan conditions through degree 20, and verifies the displayed truncation and coefficients by exact symbolic arithmetic. The finite checks are supplemental: the all-n and all-orders claims follow from the analytic proof. Numerical comparisons with three published growth constants are illustrations only, not certified interval computations or error bounds.

This note makes no claim that the older leading equivalent was previously unresolved, no assertion of a new best numerical table, and no explicit convergence radius for the implicit branch V beyond a positive neighborhood of zero.
