# A finite known-prime product window and periodic unit-residue sieve

Let \(m\) be a fixed prefix, \(H=H(m),S=\sigma(m),W=2U(m)>H\), with \(H(n)=\sum_{d\mid n}d\tau(d)\) and \(U(n)=n\tau(n)\). Fix an admissible known second prime \(q\), and consider \(m q^c r^d\) in [A245212](https://oeis.org/A245212) for distinct primes \(q<r\), new to \(m\), and positive \(c,d\). This gives a finite necessary support test without knowing \(r\). It requires both a lower product bound \(F_2\le CD\) and a small upper bound at the given \(q\), where \(C=c+1,D=d+1\). A wide or unbounded product window can harmlessly be left to the ordinary mixed replay.

## The product window and known-\(q\) parity

Since \(r\ge q+2\) and the local ratios are strictly below their limits, the ordered sign gives
\[
 (H+S/(CD))L_qL_{q+2}>W,\qquad L_v=v/(v-1).
\]
Put \(x=q(q+2)\) and \(g=W(q-1)(q+1)-Hx\). If \(g>0\), this says
\[
 F_2\le CD\le \left\lfloor\frac{Sx-1}{g}\right\rfloor .
\]
The \(-1\) implements the strict upper inequality with integer data. The implementation uses the [2-adic startup floor](v2-twentyfour-parity.md) for \(F_2\) and tests this window only when its upper endpoint is at most 64. It enumerates **ordered** factor pairs \((C,D)\) because \(q\) is now known but \(r\) is not. If the upper endpoint is below \(F_2\), the window is immediately empty.

Retain the exact valuations of \(H(mq^c r^d)\) and \(2U(mq^c r^d)\) from the [previous parity proof](v2-twentyfour-parity.md). The known \(q\)-part of the sigma valuation is now exact: it is \(0\) for \(C\) odd, and \(\operatorname{ord}_2(C)-1+\operatorname{ord}_2(q+1)\) for \(C\) even. The remaining \(r\)-part is exactly \(0\) when \(D\) is odd, and is at least \(\operatorname{ord}_2(D)\) otherwise. Apply the same minimum-or-equality test with this sharper known component. This filter is necessary, not sufficient.

## Periodic weighted local sums

For an odd modulus \(m_0\), set \(L=\varphi(m_0)\), \(P=m_0L\), and let \(v\) be a unit modulo \(m_0\). Define
\[
 s_E(v)=\sum_{j=0}^{E-1}v^j,\quad
 h_E(v)=\sum_{j=0}^{E-1}(j+1)v^j,\quad
 u_E(v)=E v^{E-1}\quad(E\ge1).
\]
These are the three local factors at exponent \(E-1\). Each is periodic in \(E\) with period \(P\) modulo \(m_0\). Euler's theorem gives \(v^L=1\). Grouping \(P\) terms in \(m_0\) blocks gives \(s_P=m_0 s_L=0\) and
\[
 h_P=m_0 h_L+ L\frac{m_0(m_0-1)}2\,s_L=0\pmod{m_0},
\]
since \(m_0\) is odd. Also \(v^P=1,\ u_P=0\). Summing an initial block of length \(P\) therefore leaves the ordinary geometric sum unchanged and the weighted sum picks up only an extra \(P s_E=0\); likewise \((E+P)v^{E+P-1}=E v^{E-1}\). Thus the residue index \(E\equiv0\pmod P\) uses the zero values for all three factors.

After the parity check, for each chosen modulus test whether any unit residue \(r_0\) satisfies
\[
 H h_C(q)h_D(r_0)+S s_C(q)s_D(r_0)\equiv W u_C(q)u_D(r_0)\pmod{m_0}.
\]
If at least one modulus has no such residue, the exponent pattern is impossible. The actual last prime must be a unit for these tests; use only moduli whose prime factors are smaller than \(r\), or handle exceptions separately. Candidates are intentionally allowed to choose different unit residues modulo different moduli; this relaxation never excludes a true solution. The modular lookup can store, for each \(C,D\) modulo \(P\), the mask of \(q\)-residues admitting at least one last unit residue. Each period and the zero endpoint are checked in the implementation.

## Verified dyadic-exponent twenty-five startup

Use \(A=26,t=67108864,H(2^{25})=1677721601,S(2^{25})=67108863,U(2^{25})=872415232\). The moduli are \(3,5,7,9,11,13,25,27\); all candidate \(q,r\) exceed 13. The dedicated [exact checker](verify_v2_twentyfive_window.js) asserts all table counts. For clarity it first runs the known-\(q\) parity filter alone, then applies the odd moduli. In these rows the 2,244 additional support exclusions are all attributable to the odd-residue tests at the support level (parity still restricts their candidate exponent pairs).

| \(p\) | \(b\) | Parity \(F_2\) | Integer \(q\) cap | Input prime supports | Excluded by unit tests | Remaining supports |
|---:|---:|---:|---:|---:|---:|---:|
| 13 | 1 | 15 | 20,278 | 2,285 | 1,432 | 853 |
| 17 | 1 | 14 | 227 | 42 | 1 | 41 |
| 19 | 1 | 9 | 181 | 34 | 5 | 29 |
| 19 | 2 | 6 | 1,264 | 197 | 61 | 136 |
| 23 | 1 | 21 | 118 | 21 | 0 | 21 |
| 23 | 2 | 6 | 256 | 45 | 4 | 41 |
| 23 | 3 | 21 | 349 | 61 | 2 | 59 |
| 23 | 4 | 6 | 781 | 128 | 32 | 96 |
| 23 | 5 | 21 | 973 | 155 | 10 | 145 |
| 23 | 6 | 6 | 6,144 | 792 | 367 | 425 |
| 23 | 7 | 21 | 8,789 | 1,086 | 330 | 756 |

There are 4,846 inputs, 2,244 exclusions, 903 supports with a surviving small-window pattern, and 1,699 with a wide or unbounded window left unchanged. At \(p=13,b=1\), the second-prime set drops from 2,285 to 853 without constructing any possible last prime. This note alone does not close the full dyadic-exponent scope.
