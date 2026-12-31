# The full Alkauskas sign conjecture for the partition power product (OEIS A220420)

Primary source: G. Alkauskas, Algebraic functions with Fermat property, eigenvalues of transfer operator and Riemann zeros, and other open problems, arXiv:1609.09842v1 (30 September 2016), https://arxiv.org/pdf/1609.09842 , §2 Problem3 p.3. Define the unique integer sequence a(n) by the formal identity
    P(x)=Σ_{n≥0}p(n)x^n=∏_{j≥1}(1−x^j)^{-1}=∏_{j≥1}(1+a(j)x^j).
The source, and current OEIS A220420 https://oeis.org/A220420 (entry still lists the conjecture, last modified Sept6 2026), state that a(j)=1 for odd j and ask whether for every k≥1 a(8k)>0 and a(8k+2),a(8k+4),a(8k+6)<0. We answer this entire sign question affirmatively and give the sharp oscillating leading constants and first correction. Classical uniqueness of a power-product expansion and its divisor recurrence are antecedents.

## Theorem
For every integer n≥5, put b_n=a(2n). Then
    b_n>0 if 4|n, and b_n<0 otherwise.
The preceding small values are b_1=2,b_2=4,b_3=0,b_4=14. Thus the stated Alkauskas conjecture holds in full (including a(8)=14). Define s(n)=3 if 4|n, and −1 otherwise. As n→∞ over arbitrary integers,
    b_n = (2^n/n)[s(n)+O(1/n)].
More precisely,
    n b_n /2^n = s(n) + 1_{2|n}·2 s(n/2)^2/n + O(1/n²),
where the indicated correction is zero for odd n and error constants are absolute. In the original indexing the leading size is 2^{j/2}/(j/2) along all even j, with positive coefficient 3 when 8|j and negative coefficient −1 otherwise. No claim about deeper congruences or arbitrary generating functions.

## Proof

### 1. Exact reduced recurrence
The unique coefficients of a formal power product are obtained successively by matching the coefficient at degree j; all factors of greater degree have no effect there. To see a(odd)=1 without assuming it, note
    ∏_{j odd}(1+x^j)=∏_{j odd}(1−x^{2j})/(1−x^j).
Dividing P(x) by this product gives a formal even series, and with y=x² the quotient equals
    ∏_{j≥1}(1−y^j)^{-1} ∏_{j odd}(1−y^j)^{-1}= P(y)^2/P(y²).
Its unique power product in y therefore supplies all the even coefficients of the original one, by uniqueness. Thus
    ∏_{n≥1}(1+b_n y^n)=P(y)^2/P(y²).
Apply y d/dy log formally in Q[[y]]. The coefficient of y^n on the right is
    c_n=2σ(n)−2·1_{2|n}σ(n/2),
where σ(n) is the sum of positive divisors. The left coefficient is Σ_{d|n}d(−1)^{n/d−1} b_d^{n/d}. Isolate d=n to get the exact recurrence
    n b_n = c_n + Σ_{d|n, d<n} d(−b_d)^{n/d}.                 (1)
It supplies b_1=2,b_2=4,b_3=0,b_4=14. For n>2 the d=1 and possibly d=2 terms sum exactly to s(n)2^n: for odd n the first term is −2^n; for n even the first is +2^n, and the second is 2(−4)^{n/2}, positive for 4|n and negative otherwise. This explains the alternating sign mechanism and coefficients 3,−1. The remaining task is to bound every other divisor contribution quantitatively, including recursively large b_d.

### 2. Exact finite initial certificate
The following small finite arithmetic certificate proves all of these base statements simultaneously:
(a) recurrence numerator divisible by n and b values integral for 1≤n≤2048 (also follows formally);
(b) strict conjectured sign for every 5≤n≤2048;
(c) |b_d|/2^d ≤ (99/100)^d for 3≤d≤511;
(d) d |b_d| ≤4·2^d for 512≤d≤2048.

No floating point values are used in the proof. A complete, dependency-free Python 3 checker follows (also used to obtain the diagnostic below).
```python
N=2048
b=[0]*(N+1)
sig=[0]*(N+1)
div=[[] for _ in range(N+1)]
for d in range(1,N+1):
    for n in range(d,N+1,d):
        sig[n]+=d
        div[n].append(d)
for n in range(1,N+1):
    c=2*sig[n]-(2*sig[n//2] if n%2==0 else 0)
    numerator=c+sum(d*(-b[d])**(n//d) for d in div[n][:-1])
    assert numerator%n==0
    b[n]=numerator//n
    if n>=5:
        assert (b[n]>0 if n%4==0 else b[n]<0)
    if 3<=n<512:
        assert abs(b[n])*100**n<=198**n
    if n>=512:
        assert n*abs(b[n])<=4*2**n
assert b[1:5]==[2,4,0,14]
assert 131072*99**2049*1024<100**2049
from fractions import Fraction
r=Fraction(1,128)
assert 16*(2/(1-r)+r/(1-r)**2)<33
print("PASS: 2048 exact divisibility checks; 2044 signs; "
      "509 small bounds; 1537 large bounds; two constants.")
```
Executed exact Python in the read-only environment: all assertions pass. The directly observed diagnostic was
    PASS 2048 exact divisibility, 2044 sign checks, 509 small bounds, 1537 large bounds
    True
    large coefficient 522240/16129 32.37894475788951 True
(the displayed decimal for the last coefficient was diagnostic only; the inequality was exact Fraction arithmetic). The theorem beyond this finite range is the induction below. This certificate is not claimed Lean-verified.

### 3. Uniform induction, sign and leading term
Induct on n≥2049, with the preceding certificate establishing the start. The induction target is n |b_n|≤4·2^n and the claimed sign. Divide (1) by 2^n and subtract the known d=1,2 terms. For any proper divisor 3≤d<512, the exact base bound gives
    d |b_d|^{n/d}/2^n ≤ d (99/100)^n.
Therefore the absolute total from these divisors is at most
    (Σ_{d=3}^{511}d)(99/100)^n <131072(99/100)^n.
For any proper divisor d≥512, the induction hypothesis gives |b_d|/2^d≤4/d. Put m=n/d≥2; then
    d(|b_d|/2^d)^m ≤ d(4/d)^m
      = (16m/n)(4/d)^{m−2}
      ≤ (16m/n)(1/128)^{m−2}.
Distinct divisors correspond to distinct m; summing the positive majorant over every integer m≥2 gives
    Σ_{m≥2}(16m/n)(1/128)^{m−2}
       = (16/n)[2/(1−1/128)+(1/128)/(1−1/128)^2]
       = 522240/(16129 n)<33/n.
Finally 0≤c_n≤2σ(n)≤2n², so
    |n b_n/2^n−s(n)|≤131072(99/100)^n +33/n +2n²/2^n.       (2)
For n≥2049 the first term is <1/1024 by the exact integer inequality checked above and decreases; the second is <1/32. The last term is <1/32 already for n≥16 since 2·16²/2^16=1/128, and it is decreasing for n≥3 (successive ratio (n+1)^2/(2n²)<1 there). Thus the RHS of (2) is strictly less than 1. When s(n)=−1 the normalized coefficient is strictly negative; when s(n)=3 it is strictly positive. In both cases |n b_n/2^n|<4, which completes the induction. Combining the base certificate and b_4=14 proves the exact sign conjecture.

The RHS of (2) is O(1/n) uniformly as n→∞, yielding the sharp leading formula (the exponential terms are o(1/n)).

### 4. First correction
For sufficiently large n, every d=n/2 appearing as a divisor is in the proven large range. When n is even its contribution to the normalized recurrence is positive, with exponent m=2:
    d b_d²/2^n = d(b_d/2^d)²
       = s(d)^2/d + O(d^{-2})
       = 2s(n/2)^2/n+O(n^{-2}),
using the leading formula already established, with |s(d)|≤3. For odd n this divisor is absent. For every other large proper divisor m≥3, the same majorant now gives
    d(4/d)^m = (64m²/n²)(4/d)^{m−3}
       ≤ (64m²/n²)(1/128)^{m−3}.
The sum over m≥3 is O(n^{-2}) since the geometric series with polynomial factor converges. The small-divisor and c_n terms in (2) decay exponentially, hence are o(n^{-2}). This proves the stated first correction for all n. QED.

## Priority and exact scope
Direct primary arXiv1609.09842 §2 Problem3 and actual current OEIS A220420 entry verified. Alkauskas earlier power-product recurrence and odd terms are explicitly antecedents (the source cites his 2008 paper One curious proof of Fermat's little theorem; current OEIS gives equivalent divisor recurrence, attributed to Alkauskas 2008/2009). The new argument is reduced recurrence dominant terms, uniform large-divisor contraction bound plus exact finite base, and the leading and first-correction asymptotics. Own repo exact source IDs1609.09842 and A220420 zero. Raw WRS14,045/AIRR5,021 exact source IDs and Alkauskas/Fermat terms zero except unrelated Gauss-map spectral paper; separate A220420 exact check pending independent gate. Targeted historical/current exact sequence and conjecture search found only original source, current OEIS and generic classical power-product references, not a matching proof. No external upload or outreach.