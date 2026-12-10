# Multiplier-five Franel rational roots at depth one and all unsigned positive phases

Let \(p\ge7\) be prime, \(P=p^q\), \(U=P/p\), \(q\ge1\). For branch \(e\bmod p-1\) use the full-row Franel transfer \(\Delta_e(z)=S_{P,e}(z)-2^{5(P-U)z}S_{U,e}(z)\) of [batch 783](three-integer-roots-783.md). Then:

- Zero is a root exactly when \(e\) is odd.
- One is a root exactly when \(4^{e-1}=(-1)^{e-1}\) and \(6^{e-1}=1\bmod p\), at every depth.
- There are no other rational roots at \(q=1\).
- At any depth, a further positive integer root \(m\ge2\) requires odd \(e-m\) and real twist phases \(u=\omega(4)^{e-m},v=\omega(6)^{e-m}\). In addition the ordinary alternating phase \((u,v)=(-1,+1)\) never vanishes. At depths \(q\ge2\) the only remaining possibilities are \((+1,-1)\) if \(U\equiv1\bmod4\), and \((+1,+1)\) if \(U\equiv3\bmod4\); listed phases need not be realizable by \(p,e,m\).

Here \(\omega\) is the Teichmüller lift. Negative integers are excluded by the all-multiplier result in batch 783. Noninteger rationals in \(\mathbb Z_p\) are excluded by [centered isolation](centered-prime-isolation-787.md). The remaining integer phases are not claimed closed.

## Block comparison and nonreal phases

Set \(b_T(j)=2^{-(5T-1)}\binom{5T-1}{j}\) for \(T=P,U\). Put \(s=(e-m)\bmod2\), and weight a term in block \(i\) by \((-1)^{ks}\), with local index \(k=j-iT\). Let \(A,B,C\) denote the child minus parent differences of the first, second, and center block sums of \(b_T(j)^m\) with these signs. Lucas' theorem gives leading block weights \(1,4,6,4,1\), and reflection preserves local parity as \(T\) is odd. In a complex embedding the normalized discrepancy is therefore \(2A+2uB+vC\).

For \(m=0\), all local sums equal 1 when \(e\) is odd. When \(e\) is even the discrepancy is \((P-U)(2+2u+v)\), which cannot vanish: taking absolute values of \(2+2u=-v\) would force the algebraic integer \(u+u^{-1}\) to be the rational noninteger \(-7/4\).

For every positive integer \(m\) we prove \(A,B<0\) and \(|A|<|B|\). Let \(a_T=b_T(T-1)\), \(c_T=b_T(2T-1)\), the respective block tips. Comparing factorials for \(T\) and \(T+1\) gives
\[
 a_{T+1}/a_T<3125/8192,\qquad c_{T+1}/c_T<3125/3456=:r.
\]
For the second bound pair numerator factors \(5T,5T+2\) with \(2T,2T+1\), and \(5T+1,5T+3,5T+4\) with \(3T+1,3T+2,3T+3\); multiply the bounds \(5/2,5/3\) and the normalization \(1/32\). For the first bound the comparable factors are \(5T/T=5\) and \((5T+j)/(4T+j)<5/4\) for \(1\le j\le4\).

The unsigned outer sum is between \(a_T^m\) and \(Ta_T^m\). By pairing consecutive terms in the alternating sum of an odd-length increasing block, the signed sum is between \(a_T^m-b_T(T-2)^m\) and \(a_T^m\) (with \(b_T(-1)=0\)); the ratio \(b_T(T-2)/a_T<1/4\). Thus the outer parent exceeds the child: \(P(3125/8192)^{P-U}\le P(3125/8192)^{6P/7}\le7(3125/8192)^6<1\) in the unsigned case; the signed child is below \((3125/8192)^6a_U^m<(3/4)a_U^m\). These upper-bound functions decrease on the stated ranges by \(\log(1/z)>1-z\) for \(0<z<1\).

At \(U\ge7\), the unsigned second-block parent is at least \(c_U^m\). The child is at most \(P r^{P-U} c_U^m\), with \(P r^{P-U}\le P r^{6P/7}\le49 r^{42}<0.72\). For the signed block use the same adjacent pairing, now with adjacent ratio \((2T-1)/(3T+1)<2/3\); the parent is at least \(c_U^m/3\) and child at most \(r^{42}c_U^m\). In either case \(-B>0.28c_U^m\). On the other hand
\[
 a_U/c_U=\prod_{j=U}^{2U-1}\frac{j}{5U-j}
 \le (3/7)^{\lfloor U/2\rfloor}(2/3)^{\lceil U/2\rceil}.
\]
Multiplying the bound by \(U\) gives less than 0.11 at \(U=7\), and it decreases thereafter. Hence \(|A|\le U a_U^m<|B|\). At \(U=1\), the first and second parent blocks are \((1/16)^m,(1/4)^m\). The second unsigned child mass at \(m=1\) is less than \(3/16\) by exact binomial sums for \(p=7,11,\ldots,41\), and for larger \(p\) by \(P r^{P-1}<3/4\). Every second-block child probability is less than \(1/4\), so its \(m\)-moment is less than \((3/4)(1/4)^m\) at any \(m\), also bounding the absolute signed sum. Consequently \(-B>(1/4)(1/4)^m\ge(1/16)^m\ge |A|\).

Suppose now \(2A+2uB+vC=0\), with a nonreal phase. If exactly \(u\) is nonreal, its nonzero coefficient gives an immediate contradiction; if exactly \(v\) is nonreal then \(C=0\), contradicting \(|A|<|B|\). If both are nonreal then \(C\ne0\), and taking moduli in \(vC=-2A-2uB\) and in \(2uB=-2A-vC\) shows that \(u+u^{-1}\) and \(v+v^{-1}\) are rational algebraic integers. Each belongs to \(\{-1,0,1\}\), and \(v\in\mathbb Q(u)\), so they both lie in the Gaussian field or both in the sixth-root field. In the Gaussian case the real part of the relation would give \(A=0\). In the sixth-root case imaginary parts force \(|2B|=|C|\), and each real part is \(\pm1/2\), giving \(A=0\) or \(|A|=|B|\). This excludes every nonreal phase.

At \(m=1\) the standard phase \(u_0=(-1)^s,v_0=1\) gives the ordinary normalized full sum, 1 if unsigned and 0 if alternating, at both widths. Thus \(C=-2A-2u_0 B\); for real \(u,v\) the discrepancy is \(2(1-v)A+2(u-vu_0)B\). It is zero exactly for \(u=u_0,v=1\), from \(0<|A|<|B|\).

## Depth one

For real signs the parent value is \((2+2u4^m+v6^m)/16^m\) independently of \(s\); the child has magnitude at most \(L_m(P)=\sum_j b_P(j)^m\le x_P^{m-1}\), where \(x_P=b_P((5P-1)/2)\) is the central probability. The central probabilities decrease as row length grows, directly from the central binomial ratio, and \(x_7=2333606220/2^{34}<3/20\). At \(m=3\) the minimum parent magnitude \(86/4096\) exceeds \(x_7^2\). For \(m\ge4\) the parent magnitude exceeds \((3/5)(3/8)^m\) by reverse triangle, which exceeds \((3/20)^{m-1}\). At \(m=2\) the parent magnitude is at least \(1/128\); Vandermonde gives \(L_2(P)=\binom{2N}{N}4^{-N}\le1/\sqrt{2N+1}\) for \(N=5P-1\), by multiplying squared ratios \(((2j+1)/(2j+2))^2\le(2j+1)/(2j+3)\) from \(j=0\). This is below \(1/128\) for \(P\ge1640\). The residual exact modular checker covers every one of 2,048 real sign/parity profiles for \(7\le P<1640\), leaving 20 after reduction modulo 101 and none after 103. It compares the cleared integer discrepancy; the powers-of-two normalizers are invertible at both moduli.

## Unsigned local parity at higher depths

For \(s=0\), let \(L_m(T)\) be the ordinary unsigned full sum and \(h=(5U-1)/2\). One step of averaging the normalized binomial row gives a strict Jensen gap at the parent center \(x=x_U\) and an adjacent value \(tx\), \(t=h/(h+1)\). For \(m\ge2\), the power mean inequality gives
\[
 \frac{1+t^m}{2}-\left(\frac{1+t}{2}\right)^m
 \ge \frac{(1-t^{m/2})^2}4\ge \frac{(1-t)^2}4.
\]
Subsequent averaging steps are nonincreasing in the full moment, so \(L_m(U)-L_m(P)\ge x^m/[4(h+1)^2]\). For real phase \(v=\pm1\) the difference from \(v(L_m(P)-L_m(U))\) has magnitude at most \(4|A|+4|B|\le8Uc_U^m\). Moreover
\[
 \frac{c_U}{x}=\prod_{j=1}^{(U+1)/2}\frac{h-j+1}{h+j}\le \exp\!\left(-\frac{((U+1)/2)^2}{3U}\right)\le e^{-U/12}.
\]
Thus there is no zero if \(32U(h+1)^2(c_U/x)^m<1\). For \(U\ge126\) and \(m\ge2\) this follows from \(288U^3e^{-U/6}<1\), decreasing from 126, where \(e^{21}>(5/2)7^{10}\) suffices. At each remaining prime-power parent width \(7\le U<126\), use the exact rational product \(c_U/x\) to find the first \(m\) where the strict criterion holds. The modular checker tests every remaining real-sign case, 272 in total; the residual counts at primes \(101,103,107,109,113,127\) are respectively \(17,6,5,4,2,0\).

## Some alternating phases at higher depths

For \(s=1\), let \(L(T)\) be the ordinary globally alternating full sum. On the \(2\pi\)-circle with normalized measure, the centered Fourier polynomial of \(b_T\) is \(\cos(t/2)^{5T-1}\). It is nonnegative, and the child kernel is strictly smaller almost everywhere. Their \(m\)-fold convolutions at \(\pi\) therefore satisfy \(0<J_P<J_U\) for \(m\ge2\), via pointwise comparison of products away from null sets. Since \(L(T)=(-1)^{(5T-1)/2}J_T\), \(L(U)-L(P)\) is nonzero and has the sign of \(L(U)\), positive if \(U\equiv1\bmod4\). Set \(a=-A,b=-B\), so \(0<a<b\). The parent-minus-child weighted discrepancy is \(v(L(U)-L(P))+2(1-v)a+2(u+v)b\). Its terms cannot cancel for the standard \((-1,+1)\) phase, for \((+1,+1),(-1,-1)\) when \(L(U)>0\), or for \((+1,-1)\) when \(L(U)<0\). Furthermore, if \(U\equiv3\bmod4\), then \(p\equiv3\bmod4\) and \(q\) is even; \(u=-1\) is impossible because \(4^{e-m}\) is a square modulo \(p\). This proves the stated restriction.

The [standalone exact checker](verify-five-rational-partial-791.cjs) replays the finite inequalities and both modular residual ranges. [Recorded output](five-rational-partial-791.out).
