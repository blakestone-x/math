# Multiplier-seven Franel roots: all first-depth and unsigned cases

For \(p>7\) prime and \(P=p^q,\ U=P/p\), use the full-row transfer \(\Delta_e\) from [batch 783](three-integer-roots-783.md) with multiplier \(7\). Put \(\omega\) for the Teichmüller lift. We prove:

- At every depth, \(0\) is a root exactly when \(e\) is odd.
- At every depth, \(1\) is a root exactly when, with \(r=e-1\), we have \(6^r\equiv(-1)^r,\ 15^r\equiv1,\ 20^r\equiv(-1)^r\pmod p\).
- At depth one these are all rational roots in \(\mathbb Z_p\).
- At larger depths any additional rational root must be a positive integer \(m\ge2\), with \(r=e-m\) odd and \((u,v,w)=(\omega(6)^r,\omega(15)^r,\omega(20)^r)\in\{\pm1\}^3\). A further sign restriction is given below.

Noninteger rationals are excluded by [batch 787](centered-prime-isolation-787.md), and negative integers by batch 783. For \(m=0\), each local alternating block has sum 1, independent of width, so odd \(e\) gives zero. Even \(e\) would require \(2+2u+2v+w=0\), impossible because the root of unity \(w\) is a unit in the algebraic integers and cannot be divisible by 2 there. The same parity argument for zero works for all odd multipliers: the center block has an unpaired unit.

## Block ordering and the phases

For \(T=U,P\) let \(b_T(j)=2^{-(7T-1)}\binom{7T-1}{j}\). The local sign within each block of length \(T\) is \((-1)^{ks}\), where \(s=e-m\bmod2\) and \(k\) is the local index. Write \(A,B,C,D\) for the first four normalized block moments at \(U\) minus those at \(P\), with exponent \(m\) and those signs. Lucas weights \((1,6,15,20,15,6,1)\) and reflection give the equation
\[
 2A+2Bu+2Cv+Dw=0.
\]
For every \(m\ge1\) we have \(0<A<B\) and \(A+B<C\). Here is a proof in both local parities.

For the first three block tips \(c_{T,j}=b_T(jT-1)\), \(1\le j\le3\), one-step width increases satisfy
\[
 c_{T+1,j}/c_{T,j}\le r_j
 :=(7/j)^j(7/(7-j))^{7-j}/128.
\]
Pair the numerator factors \(7T+i\), \(0\le i\le6\), with the \(j\) lower slope denominators \(jT+i\), \(0\le i<j\), at indices respectively \(\{0\},\{0,3\},\{0,2,4\}\). Pair the remaining factors in increasing order with \((7-j)T+i,\ 1\le i\le7-j\). The unsigned moment for each block is between its tip to the \(m\)-th power and \(T\) times that power. Each signed block moment lies between its tip to that power and that power minus the previous term to the \(m\)-th power, by pairing the increasing terms; the respective previous/last ratios are less than \(1/6,2/5,3/4\). At \(U\ge11\), \(P\ge11U\), so \(Pr_3^{P-U}\le121r_3^{110}<1/20\). In the signed case the child factor is at most \(r_3^{110}<1/1000\). For the other tips we use \(c_{U,1}/c_{U,2}\le(2/5)^U\) and \(c_{U,2}/c_{U,3}\le(3/4)^U\), straight from adjacent binomial ratios. Consequently in the unsigned case
\[
 A+B\le U(3/4)^U\bigl(1+(2/5)^U\bigr)c_{U,3}^m<\tfrac12c_{U,3}^m< C .
\]
The same argument gives \(A<B\) since \(U(2/5)^U<1/2\); positivity of all three differences follows from the tip-ratio bounds. In the signed case the same estimates drop the factor \(U\), and the respective parent lower factors \(5/6,3/5,1/4\) less \(r_3^{110}\) suffice. The scalar bounds decrease from \(U=11\), using consecutive ratios or derivatives.

At \(U=1\) the first three parent moments are the \(m\)-th powers of \(1/64,6/64,15/64\). The unsigned second child mass is at most \(Pr_2^{P-1}(6/64)<(1/2)(6/64)\) already at \(P=11\) and decreases thereafter. The third child mass is strictly less than \(8/64\): exact binomial sums verify this below \(P=73\), and then \(Pr_3^{P-1}(15/64)<8/64\) decreases from 73. The first child mass is less than \(1/64\) by the corresponding \(r_1\) bound. Every child term is less than its corresponding parent tip, so the \(m\)-moment bounds follow by multiplying the mass bound by that tip to power \(m-1\); they also bound the signed sums, which are positive. Hence \(A>0\), \(B>(3/64)(6/64)^{m-1}>A\), and \(C>(7/64)(15/64)^{m-1}\ge A+B\).

If \(D=0\), the displayed relation is impossible by \(A+B<C\). If \(D\ne0\), a proper vanishing subsum would split the relation into two pairs, impossible because \(A,B,C\) are all distinct. [Mann's theorem on irreducible rational relations of roots of unity](https://doi.org/10.1112/S0025579300005210) applied to the four terms therefore gives \(u,v,w\in\mu_6\). If \(w\) is real, nonreal \(u\) or \(v\) would force both nonreal with \(B=C\), impossible. If \(w\) is nonreal, each nonreal unit has imaginary part \(\pm\sqrt3/2\) and real part \(\pm1/2\). Eliminate \(D\) using the imaginary equation; the real equation then reads \(A+\eta B+\theta C=0\) with each of \(\eta,\theta\) in \(\{-1,0,1\}\), impossible by the strict block ordering. Thus only real twists can occur.

At \(m=1\) the standard global phases are \(u=(-1)^s,v=1,w=(-1)^s\). They give constant full ordinary sum (1 unsigned, 0 alternating) at both widths. In the unsigned case \(D=-2(A+B+C)\), and a signed choice of \(u,v,w\) gives zero only at \((1,1,1)\) by positivity. In the signed case \(D=2(A-B+C)\). If \(w=-1\), the equation reduces to \(B(u+1)+C(v-1)=0\), forcing \(u=-1,v=1\). If \(w=1\), it becomes \(2A+B(u-1)+C(v+1)=0\), impossible since \(0<A<B<A+B<C\). This proves the stated root condition at 1.

## Depth one

For \(m\ge2\) and even or odd local parity, the real-twisted parent moment has magnitude \(|2+2u6^m+2v15^m+w20^m|/64^m\), while the child magnitude is at most its unsigned moment \(L_m(P)\). Write \(x_T=b_T((7T-1)/2)\) for the center. At \(m\ge4\) the parent magnitude exceeds \((1/3)(5/16)^m\), by reverse triangle from \(m=4\) onward. This exceeds \(x_P^{m-1}<(1/10)^{m-1}\), since \(x_T\) decreases and \(x_{11}<1/10\). At \(m=3\) the minimum parent magnitude is \(816/64^3\), while \(L_3(P)\le x_P^2\le1/(7P)\); this suffices for \(P\ge47\). At \(m=2\) the minimum parent magnitude is \(20/64^2\), while Vandermonde gives \(L_2(P)=\binom{2(7P-1)}{7P-1}4^{-(7P-1)}\le1/\sqrt{14P-1}\), which suffices for \(P\ge3000\). Both central probability bounds follow by multiplying \(((2j+1)/(2j+2))^2\le(2j+1)/(2j+3)\) from \(j=0\). The [exact checker](verify-seven-partial-795.cjs) exhausts the remaining 6,976 real sign/parity profiles: 49 survive modulo 101, zero modulo 103.

## Unsigned higher depths

Let \(h=(7U-1)/2\), \(x=x_U\), \(c=c_{U,3}\). One step of fair averaging at the center and adjacent value \(tx\), \(t=h/(h+1)\), gives a gap \(L_m(U)-L_m(P)\ge x^m/(4(h+1)^2)\) for \(m\ge2\). Indeed the power mean inequality gives \((1+t^m)/2-((1+t)/2)^m\ge(1-t^{m/2})^2/4\ge(1-t)^2/4\). The twisted difference differs from \(w(L_m(U)-L_m(P))\) by at most \(4(A+B+C)\le12Uc^m\). Thus there is no cancellation when \(48U(h+1)^2(c/x)^m<1\). Now
\[
 c/x=\prod_{j=1}^{(U+1)/2}\frac{h-j+1}{h+j}\le e^{-U/16},
\]
by bounding \(h+j\le4U\) and summing the odd integers \(2j-1\). The sufficient criterion holds for all \(U\ge200\), \(m\ge2\), since \(768U^3e^{-U/8}<1\), decreasing from 200 (there \(e^{25}>2\cdot7^{12}\) suffices). For each smaller prime-power width, the checker finds the first exponent satisfying the strict criterion by integer powers. It replays the 888 remaining profiles by Lucas residues: 25, 15, and zero survive modulo 101, 103, and 107.

## Signed residual phases

Write \(L=L(U)-L(P)\) for the ordinary globally alternating difference. Its sign is \((-1)^{(7U-1)/2}\) for \(m\ge2\), by the same positive centered Fourier convolution and strict size comparison as in [batch 791](five-rational-partial-791.md). Since \(D=2(A-B+C)-L\), the twisted difference is \(2(1+w)A+2(u-w)B+2(v+w)C-wL\). With \(0<A<B\) and \(A+B<C\), only the following real phases are left:
\[
\begin{array}{c|c|c}
U\bmod4 & (u,v,w)& |L|/4\text{ would equal}\\
1 &(+,+,-),(-,-,+)& B,\ B-A\\
3 &(-,-,-),(+,-,-),(+,-,+),(+,+,+),(-,+,+)
  & C,\ C-B,\ A,\ A+C,\ A-B+C
\end{array}
\]
The listed phases need not be realizable by a prime and branch. These remaining signed phases at higher depth are not claimed closed. [Replay output](seven-partial-795.out).
