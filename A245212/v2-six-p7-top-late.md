# Dyadic exponent six: the late ray on the two largest smaller-exponent rows

**Theorem.** The late branch described below contains no solution. With the previous high and bounded-low certificates, it closes both exponent rows \(b=126,127\).

This note concerns the remaining late branch at \(p=7,\ b=126,127\) of the [dyadic-exponent-six search](v2-six-p7-high-scope.md). Here \(7<q<r\) are distinct odd primes, \(A=7,\ t=128\), and use \(\lambda=\alpha h_7(b),\ \nu=\beta S_7(b)\), with \(\alpha=769/128,\ \beta=127/128\). We are in the low region \(\lambda L_q^2>A-(A-\lambda)/2\), and \(\gamma=\lambda L_q<A\). Put \(\delta=A-\gamma\) and \(R=1+\lfloor2\gamma/\delta\rfloor\); this note treats \(r>R\). When \(\nu q\le2\gamma\) the branch is already impossible by the same mixed sign test as earlier, so suppose otherwise.

## The heavy lower exponent forces \(d\le5\)

The earlier late-ray inequalities give
\[
 D=d+1<\nu q/\gamma,\qquad C=c+1<2\nu L_q(1+1/R)/(\delta D).
\]
On the prescribed rows the exact outer-loop comparisons verify \(q\ge2^{16}\), \(q<2^{22}\), \(R\ge2^{17}\), \(D<2^{12}\), and \(C<2^{28}\). The exact interval loop is over odd prime \(q\) below the high-region starting point.

Suppose \(c\ge50\), and set \(X=7^b,\ Y=q^c,\ B=b+1,\ w=6,\ z=q-1\), \(G=769,\ J=127,\ U_2=448\), \(P_p=7(wB-1)\), \(P_q=q(zC-1)\). After dividing the exact lower-cofactor \(H,\sigma,2U\) by \(XY/(w^2z^2)\), write their frozen values as
\[
 P_0=G P_p P_q,\qquad Q_0=J\,7q\,wz,\qquad M=2U_2 BC w^2 z^2 .
\]
The true normalized \(P\) also contains the positive increments \(G(P_q/X+P_p/Y+1/(XY))\); the true sigma term \(Q\) differs by \(Jwz(-q/X-7/Y+1/(XY))\). Define \(g=(d+1)(M-P)-Q>0,\ N=dP+Q\), and their frozen values \(g_0,N_0\).

The correction \(g-g_0\) is negative: its \(X^{-1}\) coefficient is the negative integer \(q[Jwz-(d+1)G(zC-1)]\), and the possibly positive part in \(Y^{-1}\) is at most \(2^{35}/Y\). The mixed term is negative. Since \(X<2^{381}\), \(Y\ge2^{800}\), the \(X^{-1}\) term dominates. Also \(X>2^{350}\) and the displayed envelopes give both \(|g-g_0|\) and \(|N-N_0|<2^{-240}\). Hence the integer \(g_0\ge1\), so \(g>1/2\). As \(P_0<2^{95},Q_0<2^{36}\) and \(d<2^{12}\), we have \(N<2^{108}\) and the last-base ceiling gives \(r<2^{110}\).

Freeze all three odd exponential tails as in the high-region proof. The cleared coefficient is odd. In the telescoping bound on its discrepancy, the 7-tail contributes at most
\[
  [G q^2 r^2 C D+J\cdot7 q^2r^2]/X<2^{315-350}.
\]
The \(q\)-tail similarly contributes at most \([G\cdot7^2 r^2 B D+J\cdot7^2 q r^2]/Y<2^{257-800}\). Finally the \(r\)-tail is at most
\[
  [G\cdot7^2 q^2 B C+J\cdot7^2q^2 r]/r^d.
\]
For \(d\ge6\) and \(r>R\ge2^{17}\), this last term is below \(2^{-7}+2^{-28}\). Thus the absolute discrepancy is less than 1, impossible. This proves \(d\le5\) in the heavy lower-exponent branch.

There is an additional integer test whenever \(r\le2^{50}\). Freeze 7 and \(q\) but retain \(H(r^d),\sigma(r^d),r^d\) exactly. After clearing only the first two odd local denominators, the 7-tail error is below \(2^{42}q^2r^d/X<2^{-14}\), and the \(q\)-tail error is no larger than \((2^{27}+2^{14}q)r^d/Y\), also tiny. Thus the resulting integer vanishes. Reducing it modulo \(q\) shows \(q\mid A B C D\), because \(r^d\) and the retained denominators are units. As \(q>A,B,D\), we get \(q\mid C\).

For fixed \(q,d\), \(g_0(C)\) is integer affine with positive slope, since the frozen \(7\)-factor is smaller than the exact one and \(\gamma<A\). An exact upper bound \(\mathcal N\) on \(N_0(C)\) over the prior \(C\) interval comes directly from its affine formula. If
\[
 g_0\ge \left\lceil \frac{2(\mathcal N+1)}{2^{50}-1}\right\rceil ,
\]
then the exact ceiling gives \(r\le2^{50}\), so only \(C\) divisible by \(q\) need be scanned there. Below that threshold, check the short positive-\(g_0\) interval directly. For each possible \(C\), the tiny frozen ratio error gives only the usual one or two possible ceilings, screened modulo \(q,r\) before constructing \(q^c\). Equality is then tested by the exact integer identity.

## The small lower exponent interval

For \(c<50\), use the \(q\)-fringe idea in the high-region proof. It applies here too: one has \(CD<50\cdot 2^{12}<2^{18}\), \(D\ge109\) for any solution, \(q<2^{22}\), and outside the same \(q\)-fringe \(r\le q^2/256<2^{36}\). In the all-tail case \(c,d\ge6\), the \(q\)-tail is bounded by \(2^{35}r^2/q^c+2^{13}qr^2/q^c<2^{-13}+2^{-19}\); the other two tails are strictly smaller than 1 in total with ample margin (the 7-tail is below \(2^{145}/X\)). If \(c\le5\) or \(d\le5\), the opposite exponent is at least 18 by \(CD\ge109\); retain the small-exponent prime factor and freeze the other two as in the high-region proof, using the same nonzero modulo the omitted large prime. The larger of the two 7-tail bounds in these partial freezes is \(2^{29}q^2r^5/X<2^{-97}\); the other frozen tails are negligible by the opposite exponent at least 18. Thus outside the fringe no solution is possible.

For fixed \(q,c\), the fringe bounds are linear in \(D=d+1\). Writing \(E=2U_0-H_0\) for the fixed \(64\cdot7^b\) cofactor, they are
\[
 [q E(c+1)-H_0c]D\ge(q+1)S_0,\qquad
 [(q-1025)E(c+1)-H_0c]D<(q-1024)S_0.
\]
These are \(q\ge q_*\) and \(q<q_*+1025\) after clearing denominators. Also form the exact cofactor \(m=64\cdot7^b q^c\) with \(H,S,U\) and \(G_m=2U-H\). Put \(R_0=\max(R,q)\). Since \(r>R_0\), the true last gap obeys
\[
 0<(d+1)G_m-S < (dH+S)/R_0 .
\]
Here \(R_0G_m-H>0\): in normalized coordinates \(G_m\) is proportional to \(A-\lambda h_q(c)>\delta\), \(H\) is proportional to \(\lambda h_q(c)<\gamma\), and \(R_0>2\gamma/\delta\). Therefore the inequalities give a second explicit integer interval on \(d\). Test their intersection with the earlier exponent bounds by the exact ceiling and modular screens.

The [exact checker](verify_v2_six_p7_top_late.js) performs these reductions. This note is scoped only to \(b=126,127\), the low-q region \(\gamma<A\), and \(r>R\); it never uses a global input cap on \(r\).


| Stage | Count |
|---|---:|
| Low-region prime rows | 202,255 |
| Rows in the late mixed branch | 145,764 |
| Small lower-exponent choices | 7,142,436 |
| After intersecting the two exact exponent intervals | 2,911,088 |
| Heavy last-exponent rows | 725,277 |
| Heavy lower-exponent candidates from the affine-gap fringe | 23,999 |
| Heavy lower-exponent candidates using \(q\mid c+1\) | 585 |
| Exact equalities | 0 |

The asserted counters come from the full 38.730-second exact replay. The observed largest \(C,D\) bounds were 89,889,939 and 3,047; the smallest \(R\) was 222,939. All prime and integer candidate checks were negative.