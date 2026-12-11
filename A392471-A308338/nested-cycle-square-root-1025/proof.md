# Nested-cycle partitions: the square-root law and its exact constant

## Theorem and source scope

Choose uniformly a nested-cycle partition of n labeled nodes, as defined by
Marko Riedel and OEIS A392471, and let K_n be its number of components. Then

    E[K_n] ~ exp(-gamma/2) sqrt(n),

where gamma is Euler's constant. More strongly, for every fixed delta>0 there
is c_delta>0 such that, for all sufficiently large n,

    Pr(|K_n/sqrt(n)-exp(-gamma/2)| >= delta) <= 2 exp(-c_delta sqrt(n)).

The normalized variable converges to exp(-gamma/2) in every fixed positive
L^p. We also prove, for every fixed u>0,

    log([z^n] exp(u Q(z))) ~ 2 sqrt(u exp(-gamma) n),
    Q(z) = Product_(m>=1)(1+z^m/m)-1.

This resolves the square-root mean conjecture in Riedel's January 2026
primary note, page 3, and determines its previously unspecified constant.
The displayed decimal estimate in that note is a finite-data estimate,
not the exact constant. No central limit theorem, variance equivalent, full
coefficient equivalent, or Lean formalization is claimed.

Primary sources checked 2026-12-11:
* https://combinatorialsums.risc.jku.at/papers/ncp-comp2.pdf
  Marko Riedel, *Nested Cycle Partitions: a conjecture*, January 2026, pp.1-4.
  The conjecture is E[K_n]~N sqrt(n) with N undetermined (p.3).
* https://combinatorialsums.risc.jku.at/ lists the same square-root conjecture.
* https://oeis.org/A392471 gives the two-variable component enumeration.
* https://oeis.org/A308338 gives the total counts and their recurrence.
* https://oeis.org/A007838 already records the stronger classical asymptotic
  for distinct-cycle-length permutations, including the leading constant
  exp(-gamma). That component limit is **not a new discovery here**; an
  elementary sufficient proof is included for self-containment. Prior works
  linked there include Lehmer (1972), Knopfmacher-Warlimont (1996), and
  Flajolet-Fusy-Gourdon-Panario-Pouyanne (2006).

Targeted current searches of the author's page, OEIS, indexed literature,
blakestone-x/math and actual main files of lefttosolve2/open-math-agents
found no prior proof of this nested-cycle mean conjecture. This is an
account of the checks, not a guarantee of exhaustive novelty.

## 1. Correct probability model

A component is a permutation with distinct cycle lengths; arranging its
cycles concentrically in decreasing order adds no choices. A directed cycle
on m labels has (m-1)! realizations, giving EGF z^m/m. Thus the component
EGF is Q(z)=Product_(m>=1)(1+z^m/m)-1. A set of components has bivariate EGF

    F(z,u)=exp(u Q(z)).

Consequently T(n,k)=n![z^n]Q(z)^k/k!, A_n=n![z^n]F(z,1), and

    E[u^K_n] = Z_n(u)/Z_n(1),   Z_n(u)=[z^n]F(z,u).                 (1)

This is uniform over labeled nested-cycle partitions, not uniform over
integer partitions or over permutations. The factorial cancels in (1).

## 2. Component coefficients tend to exp(-gamma)

Write P(z)=1+Q(z), and

    P(z)=H(z)/(1-z),
    H(z)=(1+z)e^(-z) exp(R(z)),
    R(z)=sum_(m>=2) sum_(j>=2) (-1)^(j+1) z^(mj)/(j m^j).

The sum of absolute coefficients of R is finite, since it is bounded by

    sum_(m>=2) sum_(j>=2) m^(-j)
      = sum_(m>=2) 1/(m(m-1)) = 1.

The power series with absolutely summable coefficients form a normed
algebra under convolution: ||AB||_1<=||A||_1||B||_1. In particular the
exponential of such a series again has absolutely summable coefficients,
as does (1+z)e^(-z). Thus if H(z)=sum h_j z^j, then sum |h_j|<infinity.
It follows directly from P=H/(1-z) that

    [z^n]P(z) = sum_(j=0)^n h_j -> H(1).

The infinite product for H converges absolutely after the linear terms
are removed. Its value at 1 is

    H(1)=lim_(M->infinity) Product_(m=1)^M (1+1/m) exp(-1/m)
        =lim_(M->infinity) (M+1) exp(-H_M)=exp(-gamma),              (2)

where H_M is the Mth harmonic number. Hence q_n=[z^n]Q(z)->C=exp(-gamma)>0
for n>=1. The m=1 factor was separated deliberately; expanding log(1+z)
at z=1 and taking its absolute coefficient sum would be invalid.

## 3. An elementary assembly coefficient lemma

**Lemma.** Suppose Q(z)=sum_(j>=1) q_j z^j with q_j>=0 and q_j->C>0.
Then for every fixed u>0,

    lim_(n->infinity) log([z^n]exp(uQ(z)))/sqrt(n)=2 sqrt(uC).       (3)

The coefficient is positive for all sufficiently large n, because q_n>0.

**Upper bound.** Fix 0<epsilon<C, set alpha=u(C+epsilon), and choose L
so q_j<=C+epsilon for j>=L. Coefficientwise,

    uQ(z) <= alpha z/(1-z)+B(z),

where B is the finite polynomial with coefficients
max(uq_j-alpha,0) for 1<=j<L. Both sides have nonnegative coefficients,
so exponentiation preserves this inequality. For any 0<r<1, positivity
therefore bounds the nth coefficient by

    r^(-n) exp(alpha r/(1-r)+B(r)).

Set r=1-sqrt(alpha/n) for sufficiently large n. Since B(r)<=B(1),
its logarithm is at most 2 sqrt(alpha n)+O(1). This proves the required
limsup bound 2sqrt(u(C+epsilon)).

**Lower bound.** Enlarge L if necessary so q_j>=C-epsilon for j>=L,
and put beta=u(C-epsilon)>0. Coefficientwise,

    exp(uQ(z)) >= exp(beta z^L/(1-z)).

For n>=Lk, the kth exponential summand contributes exactly

    beta^k/k! * binomial(n-(L-1)k-1,k-1).                          (4)

Choose k=floor(sqrt(beta n)), positive for large n. Then n>Lk, and

    binomial(n-(L-1)k-1,k-1) >= (n-Lk)^(k-1)/(k-1)!.

Since k=sqrt(beta n)+O(1), Stirling's formula and
log(n-Lk)=log n+O(n^(-1/2)) show that the logarithm of this lower bound
multiplied by beta^k/k! is

    k log beta +(k-1) log(n-Lk)-log(k!)-log((k-1)!)
       =2 sqrt(beta n)+O(log n).

Thus the liminf is at least 2sqrt(u(C-epsilon)). Let epsilon decrease
to zero. This proves (3) without complex singularity or saddle estimates.

## 4. Extracting the mean without differentiating an asymptotic error

For each sufficiently large n let

    f_n(t)=log Z_n(e^t)/sqrt(n),  t real.

This is a differentiable convex function: it is the logarithm of a finite
sum of positive exponentials divided by sqrt(n). Its derivative at zero
is E[K_n]/sqrt(n). By (3), pointwise for every real t,

    f_n(t) -> f(t)=2 sqrt(C) exp(t/2).

Convexity gives, for h>0,

    (f_n(0)-f_n(-h))/h <= f_n'(0) <= (f_n(h)-f_n(0))/h.

First take liminf/limsup as n tends to infinity, then let h decrease to
zero. Since f is differentiable at zero, both bounds converge to
f'(0)=sqrt(C). With (2), this proves the asserted mean equivalent.
No uniform differentiability of an unspecified error term is assumed.

## 5. Exponential concentration and moments

Write a=sqrt(C). Equation (1) and (3) give, for every fixed real t,

    log E[exp(t K_n)]/sqrt(n) -> 2a(exp(t/2)-1).                   (5)

For any delta>0, the function
2a(exp(t/2)-1)-t(a+delta) is negative for some sufficiently small t>0,
because its derivative at zero is -delta. Markov's inequality applied
to exp(t K_n) and (5) gives an upper-tail bound exp(-c sqrt(n)).
For the lower tail, use t<0 and the function
2a(exp(t/2)-1)-t(a-delta), whose derivative at zero is +delta; it is
negative for small negative t. The same argument applies. If the lower
threshold is negative the event is empty. Combining the bounds proves
the displayed concentration statement after possibly reducing c_delta.

Finally 0<=K_n<=n. For every fixed p>0 and delta>0,

    E[|K_n/sqrt(n)-a|^p]
      <= delta^p + (sqrt(n)+a)^p * 2exp(-c_delta sqrt(n)).

Taking the limsup and then delta->0 proves convergence in every L^p.

## Exact replay

`python3 check.py` requires only standard-library Python >=3.8. It checks
all 22 printed A308338 terms, all A392471 rows through n=10 and their
marked moments, literal permutation enumeration through n=8, 64 exact
independent divisor/product coefficient identities, and 600 exact instances
of formula (4). Decimal mean ratios at n=10,30,100,300 are diagnostics only.
The asymptotic theorem is proved above, not inferred from a finite sweep.
