# Initial-segment cycle sets: the exact square-root constant

## Theorem

Let S_n be the set of permutations of [n] whose set of cycle lengths is
{1,2,...,m} for some m. Repeated cycles of the same length are allowed,
but every length from 1 to m must occur and no larger length may occur.
Choose uniformly from S_n, and let M_n=m. Then

    E[M_n] ~ sqrt(2n).

More strongly M_n/sqrt(n) converges to sqrt(2) in every fixed positive L^p,
and, for each 0<delta<sqrt(2), there is c_delta>0 such that eventually

    Pr(M_n <= (sqrt(2)-delta)sqrt(n))
       <= exp(-c_delta sqrt(n) log n).                            (1)

The total count also satisfies

    log(|S_n|/n!) = -(1/sqrt(2))sqrt(n)log n + O(sqrt(n)).           (2)

Thus the square-root mean conjecture for A393036 is true with constant
sqrt(2). The separate finite-data fit n! exp(-1.218 n^(2/3)) in the source
is not the leading logarithmic asymptotic: in fact

    log(|S_n|/n!)/n^(2/3) -> 0.

This is not a theorem about the total number of cycles (A392215), ordinary
unrestricted permutations, or distinct-cycle-length permutations. The random
variable here is the number of DISTINCT cycle lengths, which equals the
largest cycle length under the initial-segment condition.

## Source and prior-work checks

Primary definition: https://oeis.org/A393036 and /internal.
Primary conjecture: Marko Riedel, *A class of cycle type restricted
permutation*, February 2026,
https://combinatorialsums.risc.jku.at/papers/dcs-statA.pdf, pages 2-3.
The source asks E[M_n]~N sqrt(n), estimates N around 1.27 from finite data,
and separately suggests the n^(2/3) exponential count fit. We determine
the constant and leading logarithmic count by the proof below.
The author's https://combinatorialsums.risc.jku.at/ lists this square-root
question among its conjectures.

Checked 2026-12-11: canonical entry, author's PDF and website; targeted
searches for A393036 with proof/asymptotic and cycle-length initial-segment
asymptotics; GitHub main-file search in blakestone-x/math and
lefttosolve2/open-math-agents. No prior target proof was found (the latter
search had only irrelevant encoded-string matches). This documents a
bounded novelty check, not a claim of exhaustive literature coverage.
The generating function and coefficient recurrence are Riedel's, not new.
No external submission or Lean kernel formalization is claimed.

## 1. Exact weights and an explicit lower-bound family

Put s_m=m(m+1)/2 and h=h(n)=floor((sqrt(8n+1)-1)/2). Necessarily m<=h,
since at least one cycle of each length is needed. Standard labeled cycle
counting, also given in the source, gives

    p_(n,m) = T(n,m)/n!
            = [z^n] Product_(j=1)^m (exp(z^j/j)-1),
    Z_n = |S_n|/n! = sum_(m=1)^h p_(n,m).                          (3)

Here the product is finite and entire, with nonnegative coefficients.
Let r=n-s_h, so 0<=r<=h. If r=0, take exactly one cycle of each length
1,...,h; its normalized count is 1/h!. If 1<=r<=h, take one cycle of each
length and ONE additional cycle of length r; its normalized count is
1/(2r h!). (The factor 2 is the factorial of the multiplicity two.) Thus

    Z_n >= p_(n,h) >= 1/(2h h!)                                  (4)

for every n>=1. As h=sqrt(2n)+O(1), this implies

    log Z_n >= -(1/sqrt(2))sqrt(n)log n - O(sqrt(n)).               (5)

For example log(h!)<=h log h already suffices; no asymptotic counting
theorem is required for this direction. The residual r is filled by a
single extra cycle, not r fixed points: that distinction is essential.

## 2. A uniform coefficient bound for every possible m

Assume n>=2 and 1<=m<=h, and put R=sqrt(n), x=R^(1/m)>1. Positivity in
(3), and e^t-1<=t e^t for t>=0, imply

    p_(n,m) <= x^(-n) Product_(j=1)^m(exp(x^j/j)-1)
             <= x^(s_m-n)/m! * exp(sum_(j=1)^m x^j/j).             (6)

For 0<=a<=1, convexity gives R^a<=1+(R-1)a. Applying this with a=j/m,

    sum_(j=1)^m x^j/j <= H_m+R-1.                                (7)

Since log(m!)>=m log m-m, (6)-(7) give

    log p_(n,m)
       <= -(n/m-(m+1)/2)(log n)/2 -m log m+m+H_m+sqrt(n)-1.

If p_(n,m)=0 the inequality is interpreted as automatic. Writing
c=m/sqrt(n), with 0<c<=sqrt(2), rewrites the non-error part as

    -(sqrt(n)log n)/2 * (1/c+c/2)
       +sqrt(n)*c(1-log c)+sqrt(n)+(log n)/4+H_m-1.

The function c(1-log c) is at most 1 for all c>0. Also
H_m<=1+log m<=1+(log n+log 2)/2. We obtain the fully uniform estimate

    log p_(n,m) <= -(sqrt(n)log n)/2 * f(c)
                    +2sqrt(n)+(3/4)log n+(1/2)log 2,
    f(c)=1/c+c/2.                                                (8)

Uniformity includes m=1 and m=o(sqrt(n)); no compactness assumption away
from zero is used.

## 3. Total count and concentration at the upper boundary

For every c>0,

    f(c)-sqrt(2) = (c-sqrt(2))^2/(2c) >= 0.                      (9)

Summing (8) over at most h<=sqrt(2n) terms gives

    log Z_n <= -(1/sqrt(2))sqrt(n)log n+O(sqrt(n)).                (10)

Together with (5), this proves (2).

For 0<delta<sqrt(2), f is decreasing on (0,sqrt(2)), so for every
c<=sqrt(2)-delta,

    f(c)>=sqrt(2)+g_delta,
    g_delta=f(sqrt(2)-delta)-sqrt(2)>0.

Using (8) and summing only those m yields a numerator in (1) at most

    exp(-(1/sqrt(2)+g_delta/2)sqrt(n)log n+O(sqrt(n))).

Divide by the lower bound (5) for Z_n. For sufficiently large n the
result is at most exp(-(g_delta/4)sqrt(n)log n), which proves (1).

Finally 0<=M_n/sqrt(n)<=sqrt(2). For every p>0,

    E[|M_n/sqrt(n)-sqrt(2)|^p]
      <= delta^p + (sqrt(2))^p Pr(M_n/sqrt(n)<=sqrt(2)-delta).

First let n tend to infinity, then delta decrease to zero. This proves
all L^p convergence, in particular the stated expectation equivalent.

## Replay and boundaries

`python3 check.py` uses only standard-library Python >=3.8. It checks all
canonical rows 0..14, literal permutation enumeration through n=8, an
independent rational generating-product calculation through n=60, and the
explicit maximal-m family and lower bound for every 1<=n<=300. It also
checks the exact rate-gap identity. The displayed decimal expectations
are diagnostics, not the proof of an asymptotic. All limits above follow
from the uniform inequalities (4) and (8), independently of the finite
checks. n=0 is the empty permutation with m=0 and is irrelevant to the
asymptotic; the exact checker includes that row.
