# The remaining \((5,23)\) pair at dyadic exponent three

**Theorem.** No number \(8\cdot5^b23^c r^d\) with \(b,c,d\ge1\) and \(r>23\) prime belongs to [OEIS A245212](https://oeis.org/A245212). With the [complementary dyadic-exponent-three certificate](v2-three-except-5-23.md), this excludes the entire class with exactly three distinct odd primes and \(v_2(n)=3\).

Normalize as in the [three-prime proof](three-odd-prime.md): \(A=4\), \(\alpha=49/16\), \(\beta=15/16\), and \(h_w,S_w,L_w\) are the normalized prime-power factors. The identity requires \(4=\alpha h_5(b)h_{23}(c)h_r(d)+\beta S_5(b)S_{23}(c)S_r(d)\). The exact doubling test \(\alpha h_5(E)h_{23}(E)>4\) succeeds at \(E=1024\), so \(b<1024\) or \(c<1024\). Fix such a prime \(u\in\{5,23\}\) and exponent \(e\), letting \(v\) be the other with exponent \(f\); both orientations are checked. Put \(\gamma=\alpha h_u(e)L_v\), \(B_0=\beta S_u(e)\). Mixed nonresonance excludes \(\gamma=4\).

The checker first covers all 159 choices of \(23<r\le1000\), using fixed-support bounds and ray tests as in the complementary proof. Hence assume \(r>1000\). Call the lower pair *large* if \(5^b,23^c\ge2^{224}\), equivalently \(b\ge97,c\ge50\). If the lower pair is not large, choose its small exponent in the preceding orientation; it is below 1024. For either such small exponent the actual rational comparison gives \(\gamma<4\).

## The \(\gamma<4\) orientations

Let \(\delta=4-\gamma\), \(s=S_v(f),t_r=S_r(d)\). The normalized expression is
\[
 \gamma L_r(1-s/v)(1-t_r/r)+B_0 s t_r
 \le \gamma L_r+(B_0t_r-\gamma L_r/v)s.
\]
If \(B_0v\le2\gamma\), then \(t_r<L_r/2\), so the actual expression is below \(\gamma L_r\). Thus \(r\le1+\lfloor\gamma/\delta\rfloor\) is necessary. Otherwise use the familiar mixed cutoff at \(R=1+\lfloor2\gamma/\delta\rfloor\), with the [compressed late-ray branch](v2-two-three-primes.md) for \(r>R\). The latter has an empty exponent domain in this replay. Across these orientations the largest \(R\) is 1,509,376. Enumerate the remaining \(1000<r\le R\) as fixed supports with two free exponents, applying both the valuation and coefficient-sign refinements from the earlier proofs. If the fixed exponent is above its large-pair threshold, we need only seek large-pair solutions; a small opposite exponent is already covered by its own orientation. Hence the checker may use the large-pair lower exponent bound for the opposite prime in those checks. The corresponding modular ray screen modulo \(v^k\) is required whenever the lower bound on its last exponent is at least \(k\).

## The \(\gamma>4\) orientations: \(d\le9\) in the large-prime region

These orientations have a large lower pair or are covered by the other, small-exponent orientation. Since \(4>\gamma(1-S_v(f)/v)\), they satisfy \(f+1<\gamma L_v/[v(\gamma-4)]\). Evaluating the rational bound for \(e<1024\) yields \(f\le96,255\). In particular \(B=b+1,\ C=c+1\) satisfy \(BC<2^{27}\).

For a solution, the prime-ray divisibility gives
\[
 r^{d-1}\le H(8\cdot5^b23^c)+\sigma(8\cdot5^b23^c)
   <192BC\,5^b23^c .
\]
The divisibility bracket is nonzero by the prime-ray argument. With \(r>1000>2^9\), one of \(b,c\le1023\) and the other at most 96,255, the inequality gives \(d+1<2^{16}\). This is only an intermediate bound.

To refine it, let \(X=5^b,Y=23^c\), \(w=4,z=22\), \(G=H(8)=49,J=\sigma(8)=15,U_2=U(8)=32\), and
\[
 P_5=5(wB-1),\qquad P_{23}=23(zC-1).
\]
After dividing by \(XY/(w^2z^2)\), the exact lower-cofactor \(H,\sigma,2U\) are
\[
 P=G(P_5+1/X)(P_{23}+1/Y),\quad
 Q=Jwz(5-1/X)(23-1/Y),\quad
 M=2U_2 BCw^2z^2.
\]
Use \(P_0=G P_5 P_{23}\) and \(Q_0=Jwz(5\cdot23)\) for their frozen values. The true last-base ceiling is \(\lceil N/g\rceil\) with \(N=dP+Q\) and \(g=(d+1)(M-P)-Q>0\). Its frozen numerator and denominator are \(N_0=dP_0+Q_0,\ g_0=(d+1)(M-P_0)-Q_0\).

The gap \(g-g_0\) is strictly negative: the \(1/X\) and \(1/Y\) impacts are respectively \(23[Jwz-(d+1)G(zC-1)]/X\) and \(5[Jwz-(d+1)G(wB-1)]/Y\), both negative already for the indicated lower bounds on \(B,C\), and the mixed \(1/(XY)\) impact is also negative. Moreover, since \(P_5+P_{23}+1<2^{27}\), \(G<2^6\), \(d+1<2^{16}\), and \(X,Y\ge2^{224}\), one has \(|g-g_0|,|N-N_0|<2^{-174}\) (including the smaller \(Jwz\) terms). Therefore \(g_0\ge1\), \(g>1/2\). The bounds \(P_0,M<2^{46}\), \(Q_0<2^{18}\) follow from \(BC<2^{27}\); hence \(N<2^{63}\), and \(r<2^{65}\).

Now clear all three odd local denominators and freeze all three exponential tails. The coefficient of the product of the three odd prime powers is odd: its \(H\) term is a product of \(G\) and odd local factors, and the sigma/target terms are even. With \(Z=r^d\), the exact telescoping estimate of the complementary proof bounds its absolute value at any solution by
\[
 16tA\,BC(d+1) w^2z^2 r^2\,(X^{-1}+Y^{-1}+Z^{-1}).
\]
Here the prefactor without \(r^2\) is below \(2^{66}\). The two lower-prime contributions are each below \(2^{66+130-224}=2^{-28}\). If \(d\ge10\), the last contribution is below \(2^{66}/1000^8<2^{-13}\). This contradicts oddness. Thus \(d\le9\) for this branch.

## Double-frozen ceiling and modular screens

For each \(d=1,\ldots,9\) the integer \(g_0\) is positive in any solution and the preceding bounds imply
\[
 \left|N/g-N_0/g_0\right|<1/g_0.
\]
Indeed apply the cross-multiplication estimate from the dyadic exponent two proof with error \(2^{-174}\) and \(N_0<2^{50}\). Thus if \(N_0/g_0\notin\mathbb Z\) there is one prospective integer \(r\), its ceiling; at an integer there are at most the value itself and its successor. These candidates require neither \(5^b\) nor \(23^c\) to be formed. The checker applies the following necessary screens:
- Odd \(r>1000\), and nonzero residues modulo 5 and 23.
- Modulo 5, \(G H(23^c)H(r^d)+J\sigma(23^c)\sigma(r^d)=0\); modulo 23, the analogous condition using \(5^b\). These follow since both local \(H\) and \(\sigma\) at a prime power are 1 modulo its own prime. Small-modulus geometric local tables evaluate the terms directly.
- Modulo \(r\), test \(r\mid H(8\cdot 5^b23^c)+\sigma(8\cdot5^b23^c)\). Multiplying by \(w^2z^2\) leaves
\[
 G(P_5 X+1)(P_{23}Y+1)+Jwz(5X-1)(23Y-1)\equiv0\bmod r ,
\]
with \(X,Y\) computed by modular exponentiation.

Finally recompute the actual \(r\) from the exact geometric sums and test the divisor identity. Temporary composite candidates do not matter: every screen is necessary for a prime, and no candidate yields the exact equality even in the enlarged integer test domain. Both numerator and denominator products for \(d\le9\) are exact safe integers; the integer rounding loop compares products bounded by \(N_0+g_0\), and the checker asserts the machine envelope. All modular residue loops, sieve bounds and final equality operations are also exact.

## Exact residual replay

The [checker](verify_v2_three_5_23.js) asserts these counts:

| Stage | Count |
|---|---:|
| Fixed supports with \(r\le1000\) | 159 |
| Partially fixed support checks at \(r>1000\) | 611,681 |
| Recursive nodes / modular pair-ray screens | 716,464 / 222,169,985 |
| Fixed-support final-ray recoveries / exact tests | 77,802 / 77 |
| Large lower-power pairs tested | 1,052,903 |
| Frozen last-base candidates after modulo 5 / after also modulo 23 | 1,327,783 / 56,938 |
| After modulo \(r\), recovered exactly | 68 |
| Equalities | 0 |

The exact residual replay took 60.176 seconds before adding counter assertions. Together with the independently scoped complementary replay, it covers every prime base and odd exponent at \(v_2(n)=3\) in the exactly-three-odd-prime case.
