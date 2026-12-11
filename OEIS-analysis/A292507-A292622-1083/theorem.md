# A292507 / A292622: a full equivalent and a three-regime transition

## Scope and prior work

Let Q(z)=Product_{j>=2}(1-z^j)^(-1), q(m)=[z^m]Q(z), and

    A(n,k)=[z^n](1+z)^k Q(z).

These are the canonical [A292622](https://oeis.org/A292622) coefficients; A292507(n)=A(n,n). Each of the k distinguished kinds of 1 can occur at most once. Parts of size at least two are ordinary unrestricted partition parts. Heinz introduced the array; Gutkovskiy recorded the generating function. The known fixed-k leading equivalent is credited to Kotesovec. The [A292507](https://oeis.org/A292507) logarithmic ratio conjecture already has a [Lean-accepted proof credited to pmaster](https://lefttosolve.com/p/oeis-a292507), accepted November 29, 2026, with statement verification pending. Its displayed statement is only log(A(n,n))/(n log 2 + pi sqrt(n/3) - 3 log(n)/2) -> 1. We do not claim that leading-ratio theorem as a new closure or audit its Lean proof.

We instead prove a full multiplicative equivalent, its first relative correction, a tilted Gaussian law, and the distinct subcritical/critical/supercritical regimes of the two-parameter array. Targeted searches on December 11, 2026 did not locate the same full constant or phase diagram; this is not an exhaustive originality claim. All proofs here are classical, not Lean.

## Results

Set B=pi sqrt(2/3), C=B/(8 sqrt(3))=pi/(12 sqrt(2)), and t=pi/(2 sqrt(3)).

**Diagonal theorem.**

    A(n,n) ~ (pi/6) exp(pi^2/24) * 2^n * n^(-3/2) * exp(pi sqrt(n/3)).

More precisely, the ratio to that expression is

    1 + K/sqrt(n) + O(1/n),
    K = -3/(2t) - 17t/6 - t^3/4.

In particular the additive logarithmic expansion, stronger than the ratio statement, is

    log A(n,n) = n log 2 + pi sqrt(n/3) - (3/2)log n
                  + log(pi/6) + pi^2/24 + K/sqrt(n) + O(1/n).

If J counts the colored one-parts in a uniform A(n,n) object, then

    (J-n/2)/(sqrt(n)/2) -> Normal(-t,1).

The first two moments converge as well: E J=n/2-pi sqrt(n)/(4 sqrt(3))+o(sqrt(n)) and Var J~n/4.

**Array theorem.** Let k=k(n) be integers.

1. If k/n -> alpha with 0<alpha<2, put mu=n-k/2. Then

       A(n,k) ~ 2^k C mu^(-3/2) exp(B sqrt(mu)+B^2 k/(32mu)).

   The use of the actual mu, rather than replacing k by alpha n in this formula, avoids floor and rate-of-approach errors.
2. Exactly at k=2n,

       A(n,2n) ~ (sqrt(2)/6) * 4^n/n
                       * exp((3pi^4/64)^(1/3) n^(1/3)).

   Writing M=n-J for the total mass in parts of size at least two and
   m_*=(B/4)^(2/3)n^(2/3), we have

       (M-m_*)/sqrt(n/3) -> Normal(0,1).

3. If k/n -> alpha>2, set r_n=n/(k-n). Then

       A(n,k) ~ binomial(k,n) Q(r_n).

   Here M converges to the probability distribution with mass
   q(m) r^m/Q(r), m>=0, where r=1/(alpha-1). Thus the typical uncolored residual mass changes from order n, through order n^(2/3), to bounded order.

The first and third regimes are stated away from the transition. Section 6 supplies the uniform critical window k-2n=O(n^(2/3)).

## 1. The needed partition estimate, including the error

Since q(m)=p(m)-p(m-1), the [Hardy–Ramanujan–Rademacher series](https://www.pnas.org/doi/10.1073/pnas.23.2.78) implies

    q(m)=C m^(-3/2) exp(B sqrt(m))
             * (1+h/sqrt(m)+O(1/m)),
    h=-3/B-13B/48.                                      (1)

The coefficient h also agrees with Kotesovec's expansion in [A002865](https://oeis.org/A002865). For rigor, do not difference two arbitrary asymptotic errors. With u=x-1/24, the smooth first Rademacher term is

    F(x)=exp(B sqrt(u))/(4sqrt(3)u)*(1-1/(B sqrt(u)))

up to an exponentially decaying term, and p(m)=F(m)+O(exp(B sqrt(m)/2)). Indeed, for the remaining Rademacher summands, |A_j(m)|<=j, and

    y cosh y - sinh y = integral_0^y v sinh(v) dv <= y^3 exp(y)/3.

The derivative in the j-th term has y=B sqrt(u)/j; after multiplying by sqrt(j)|A_j(m)| the bound is a constant times j^(-3/2)exp(B sqrt(u)/j). Summing j>=2 yields the stated exponential error. Taylor expansion of the explicit F(m)-F(m-1), retaining its first two relative terms, proves (1) with relative remainder O(m^-1). In particular there is a global upper bound q(m)<=C_0 exp(B sqrt(m)), after increasing C_0 for finitely many m, and (1) holds uniformly whenever m tends to infinity through a proportional interval. This is the only partition-theoretic analytic input.

## 2. Binomial tilting and the subcritical range

The exact identity

    A(n,k)=sum_{j=0}^{min(k,n)} binomial(k,j) q(n-j)

may be written 2^k E q(n-X), where X~Bin(k,1/2), and q of a negative integer is zero. Put mu=n-k/2, sigma=sqrt(k)/2 and Z=(k/2-X)/sigma. In the subcritical range mu is a positive constant multiple of n. For each fixed bounded Z,

    q(mu+sigma Z)/(C mu^(-3/2)exp(B sqrt(mu)))
       = exp(lambda_n Z)(1+o(1)),
    lambda_n=B sqrt(k)/(4sqrt(mu)).

Z converges to a standard normal. To justify passing expectations, on mu/2<=mu+sigma Z<=3mu/2 use concavity of sqrt and (1) to bound the ratio by a constant times exp(lambda_n Z). Binomial exponential moments at every fixed real argument are uniformly bounded, because

    E exp(sZ) = cosh(s/sqrt(k))^k -> exp(s^2/2).

The same bounds with s+/-epsilon give uniform integrability after multiplication by any fixed power of Z. Outside this proportional interval, Hoeffding's binomial tail is exp(-c n), while the partition factor is at most exp(O(sqrt(n))) times a polynomial. These tails are negligible. Thus the expectation tends to exp(lambda^2/2), or equivalently is exp(lambda_n^2/2)(1+o(1)), proving the first array formula. The tilted Z law is Normal(lambda,1); its first two moments converge by the same integrability argument. For k=n, lambda=t and J=n/2-sqrt(n)Z/2, giving the diagonal formula and its Gaussian law.

## 3. The diagonal correction

For k=n put epsilon=n^-1/2. On central values, after removing C(n/2)^(-3/2)exp(B sqrt(n/2)), expansion of (1) gives

    exp(tZ) * [1+epsilon*(sqrt(2)h-3Z/2-tZ^2/4)
                 +O(epsilon^2*(1+|Z|^6)exp(epsilon C_1 Z^2))].

One may take |Z|<=n^delta for any fixed 0<delta<1/8 and use the preceding exponential-moment bounds on the complement; alternatively use a fixed proportional interval and Taylor remainders there. The tails beyond n^delta contribute less than every inverse power after binomial tilting. Thus the remainder is O(1/n) in expectation. The exact binomial moment generating function and its first two derivatives differ from the Gaussian limits by O(1/n); symmetry gives no term of order n^-1/2. Under the exp(tZ) tilt, E Z=t and E Z^2=1+t^2. The relative correction is consequently

    sqrt(2)h-3t/2-t(1+t^2)/4
       = -3/(2t)-17t/6-t^3/4.

The equalities use B=2sqrt(2)t. This proves the displayed correction without differentiating an uncontrolled asymptotic estimate.

## 4. The critical diagonal k=2n

The exact convolution becomes

    A(n,2n)=sum_{m=0}^n binomial(2n,n-m)q(m).

For m in a fixed positive proportional interval of n^(2/3), Stirling's formula gives uniformly

    binomial(2n,n-m) = 4^n/(sqrt(pi n))
                      * exp(-m^2/n)*(1+O(n^-1/3)),

since the next entropy term is O(m^4/n^3)=O(n^-1/3). Equation (1) applies uniformly as well. The exponent is

    f_n(m)=B sqrt(m)-m^2/n.

It has a unique maximum at m_*=(Bn/4)^(2/3). At this point

    f_n(m_*)=3(B/4)^(4/3)n^(1/3)
             =(3pi^4/64)^(1/3)n^(1/3),
    f_n''(m_*)=-3/n.

For m=m_*+z sqrt(n/3), f_n(m)-f_n(m_*)=-z^2/2+o(1) uniformly on bounded z. The grid spacing in z tends to zero. A discrete Laplace sum gives

    sum m^(-3/2)exp(f_n(m))
       ~ m_*^(-3/2)exp(f_n(m_*))*sqrt(2pi n/3).

For completeness, localize to |m-m_*|<=sqrt(n) log n. The pointwise Hoeffding bound gives binomial(2n,n-m)<=4^n exp(-m^2/n) everywhere. Combined with q(m)<=C_0 exp(B sqrt(m)), strong concavity f_n''<=-2/n bounds the sum outside that band by at most C_0(n+1)4^n exp(f_n(m_*))exp(-log^2 n), negligible even against the n^-1 main prefactor. The endpoints m=0,1 obey the same bound by continuity. Inside the band Stirling's quartic entropy error is O(n^-1/3) and the cubic Taylor error of f_n is O(n^-1/6 log^3 n), both o(1). The remaining lattice Gaussian sum converges to its integral; its center need not be an integer. These bounds also give convergence with fixed polynomial weights.

Multiplying the Laplace sum by 4^n C/sqrt(pi n), and using C m_*^(-3/2)=n^-1/(2sqrt(3)), gives sqrt(2)/(6n). The same localized sum with bounded continuous functions of z proves the critical Gaussian law. Polynomial moments are uniformly integrable by the Gaussian majorant and the exponentially suppressed tails.

## 5. The supercritical range

For k>2n eventually, divide the convolution by binomial(k,n). At each fixed m,

    binomial(k,n-m)/binomial(k,n)
       = product_{i=0}^{m-1}(n-i)/(k-n+i+1) -> r^m.

It is bounded above by (n/(k-n+1))^m, which is at most r_0^m for some fixed r_0<1. Since sum q(m)r_0^m=Q(r_0)<infinity, dominated convergence proves the claimed coefficient equivalent and the limiting residual distribution. Analytic continuity of Q replaces Q(r) by Q(r_n) with relative error tending to zero. The same bound gives convergence of all fixed moments of M.

## 6. Uniform critical window for the full array

Let \(q(m)\) count partitions with no ones, \(q(m)\sim C m^{-3/2} e^{B\sqrt m}\), with \(B=\pi\sqrt{2/3}\) and \(C=B/(8\sqrt3)\). Let \(A(n,k)=\sum_{m=0}^n\binom{k}{n-m}q(m)\) (binomial zero outside its natural domain). For \(k=2n+O(n^{2/3})\), define
\[
 \beta=\frac{k/2-n}{n^{2/3}},\qquad a=\frac{2n}{k},\qquad
 F(s)=B\sqrt{s}-a(s+\beta)^2\quad(s\ge0).
\]
Let \(s_*>0\) be the unique solution of \(B/(2\sqrt{s_*})=2a(s_*+\beta)\), and \(J=2a+B/(4s_*^{3/2})\). Then, uniformly for bounded \(\beta\),
\[
 A(n,k)\sim
  \frac{2^k}{n}\,\frac{2C\,s_*^{-3/2}}{\sqrt{(k/n)J}}\,
      \exp\bigl(n^{1/3}F(s_*)\bigr).
\]
Under the uniform count of these partitions, the non-one mass \(M\), centered at \(s_*n^{2/3}\) and divided by \(\sqrt{n/J}\), converges to a standard normal. Keeping \(a=2n/k\) exact in the exponent is important: dropping it can change the multiplicative constant.

**Proof.** The concave function \(F\) has derivative tending to positive infinity at zero and to negative infinity at infinity. Also \(F''(s)=-2a-B/(4s^{3/2})\), so the unique maximizer and \(J\) stay uniformly bounded away from zero and infinity for bounded \(\beta\) and sufficiently large \(n\). Put \(m_*=s_*n^{2/3}\). In \(|m-m_*|\le\sqrt n\log n\), Stirling's formula and symmetry of the entropy about \(k/2\) give uniformly
\[
 \binom{k}{n-m}
 =2^k\sqrt{\frac{2}{\pi k}}
        \exp\!\left(-\frac{2(m+k/2-n)^2}{k}\right)(1+o(1)),
\]
since the quartic entropy exponent error is \(O((m+k/2-n)^4/k^3)=O(n^{-1/3})\); the prefactor has relative error tending to zero. On this band \(q(m)=(1+o(1))C s_*^{-3/2}n^{-1}e^{B\sqrt m}\). The resulting exponent is \(n^{1/3}F(m/n^{2/3})\). A third-order Taylor bound on a fixed compact neighborhood of the possible maximizers yields
\[
 n^{1/3}F(m/n^{2/3})
 =n^{1/3}F(s_*)-\frac{J(m-m_*)^2}{2n}+O(n^{-1/6}\log^3 n).
\]
Outside the band, the pointwise Bernoulli Hoeffding bound (or the entropy bound) gives \(\binom{k}{j}\le 2^k\exp[-2(j-k/2)^2/k]\) and \(q(m)\le C_0 e^{B\sqrt m}\) for all \(m\ge0\). Uniform strong concavity bounds the lost exponent by at least \(a(m-m_*)^2/n\), covering the endpoint \(m=0\) by continuity. Summing \(n+1\) tail terms loses a factor \(O(n e^{-c\log^2n})\) relative to \(2^k e^{n^{1/3}F(s_*)}\), negligible against the \(n^{-1}\) main prefactor. The Gaussian lattice sum contributes \(\sqrt{2\pi n/J}(1+o(1))\), independently of the fractional center; multiplying gives the formula. The same sum truncated at any fixed standardized position gives the Gaussian distribution function. At \(k=2n\), \(s_*=(B/4)^{2/3}\), \(J=3\), and the constant is \(\sqrt2/6\).

## Verification

Run `python3 verify.py` (requires mpmath) or `python3 independent.py` (Python standard library). The first verifier builds q by direct restricted-partition dynamic programming and independently by Euler's pentagonal recurrence followed by differencing. It checks the canonical initial diagonal and array terms and independent coefficient products. Exact large integer convolutions then illustrate the three asymptotic regimes and the moment laws. Numerical ratios support but do not prove the limits, which follow from the arguments above. No external submission or priority assertion is made.
