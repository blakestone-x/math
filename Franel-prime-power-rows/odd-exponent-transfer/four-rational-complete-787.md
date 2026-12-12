# Complete rational-zero classification for multiplier four

Let \(p\ge5\) be prime, \(P=p^q\), \(U=P/p\), \(q\ge1\). We use the full-row Teichmüller transfer \(\Delta_e(z)=S_{P,e}(z)-2^{4(P-U)z}S_{U,e}(z)\) as in [batch 783](three-integer-roots-783.md), with branch \(e\) modulo \(p-1\).

**Theorem.** The rational zeros in \(\mathbb Z_p\) are exactly
\[
 \{0:\ e\text{ is odd or }3^e\equiv-1\pmod p\}
 \ \cup\
 \{1:\ e\text{ is odd and }3^{e-1}\equiv1\pmod p\}.
\]
No classification of irrational \(p\)-adic roots is asserted.

For \(m=0\), the two row widths give identical local alternating sums (each is 1) when \(e\) is odd. When \(e\) is even the discrepancy is \(2(P-U)(1+\omega(3)^e)\), giving the stated test. Negative integers are excluded by the all-multiplier argument in batch 783. Every noninteger rational is excluded by [the centered-prime argument](centered-prime-isolation-787.md) below, whose \(a=4\) case has no finite exceptions: Nagura gives \(3P<\ell<4P\) for \(P\ge11\), and \(\ell=17,23\) work for \(P=5,7\).

## Positive integers

Let \(p\ge5\), \(P=p^q\), \(U=P/p\), and \(b_T(j)=2^{-(4T-1)}\binom{4T-1}{j}\). For every positive integer \(m\), put \(s=(e-m)\bmod2\) and \(\eta=\omega(3)^{e-m}\). The normalized discrepancy is \(2(A+\eta B)\), where \(A,B\) are the differences (width \(P\) minus width \(U\)) of first and second length-\(T\) block sums of \(b_T(j)^m\) weighted by \((-1)^{ks}\), \(k\) the local index. Indeed the Lucas block coefficients are \(1,3,3,1\), and reflection preserves local parity as \(T\) is odd. Work in a complex embedding of the Teichmüller cyclotomic field. We prove that a positive integer root must be \(m=1\), with \(e\) odd and \(3^{e-1}\equiv1\bmod p\).

Put \(c_T=b_T(T-1)\), \(x_T=b_T(2T-1)\). The first-block difference \(A<0\) in both parities. In fact
\[
\frac{c_{T+1}}{c_T}=\frac4{16}\prod_{j=1}^3\frac{4T+j}{3T+j}<\frac{16}{27}.
\]
In the unsigned case the first block at width \(P\) is at most \(P c_P^m\), and that at width \(U\) at least \(c_U^m\). We have \(P(16/27)^{P-U}\le P(16/27)^{4P/5}<1\) for \(P\ge5\): the right side decreases, since \(\log(27/16)>1-16/27=11/27>1/4\), and its value at 5 is below 1. In the signed case the odd-length increasing block has alternating sum between \(c_T^m-b_T(T-2)^m\) and \(c_T^m\), interpreting \(b_T(-1)=0\). Thus the parent is at least \((2/3)c_U^m\), since \(b_T(T-2)/c_T=(T-1)/(3T+1)<1/3\); the child is at most \(c_P^m<(16/27)^4c_U^m\). Consequently a nonreal \(\eta\) cannot give a root, by taking real and imaginary parts.

## Unsigned local parity

With \(\eta=+1\) the discrepancy is the ordinary unsigned moment difference. This is zero at \(m=1\) and strictly negative at \(m\ge2\) by iterating strict Jensen under one-step averaging of fair binomial probabilities. With \(\eta=-1\), compare \(W_T=4O_T-L_T\), where \(O_T\) is the unsigned first block and \(L_T\) the unsigned full sum. At \(m=1\), \(L_T=1\), and \(A<0\).

For \(m\ge2\), keep the averaging gap from an adjacent pair \(x=x_U,tx\) with \(t=(2U-1)/(2U+1)\). Setting \(a=(1+t^m)/2\), power means give \(a\ge((1+t^2)/2)^{m/2}\) and
\[
a-\big((1+t)/2\big)^m\ge a\big(1-(1+t)^2/[2(1+t^2)]\big)\ge(1-t)^2/8.
\]
It follows that \(L_U-L_P\ge x_U^m/[2(2U+1)^2]\). Also
\[
c_U/x_U=\prod_{j=1}^U (2U-j)/(2U+j)\le\exp(-(U+1)/3).
\]
Here \(1-y\le e^{-y}\) with \(y=2j/(2U+j)\ge 2j/(3U)\). Therefore \(W_P-W_U>0\) if \(8U(2U+1)^2(c_U/x_U)^m<1\). At \(U\ge30\) this holds by \(72U^3\exp[-2(U+1)/3]<1\) (decreasing from 30). Exact integer tests for odd \(5\le U<30\) prove the criterion at \(m=2\) except \(U=5,7\), and at \(m=3\) for those two. The two residual tests have \(P=U^2\) and \(m=2\); cleared differences are respectively 28812788850209678567546727121141684891737833977419779527840 and 170668840134146557938959692802657536408255505691467983386101473578341376027080354482427668480852835091528321169271968, both positive.

For \(U=1\), \(|W_1|=2(3/8)^m(1-3^{-m})\). At \(m=2\) it is \(1/4\). At \(m\ge3\) it exceeds \((3/16)^{m-1}\), since \(2(1-3^{-m})\ge16/9\) and \((3/16)^{m-1}/(3/8)^m=(8/3)2^{1-m}\le2/3\). In contrast \(|W_P|\le L_P\le x_P^{m-1}\) and \(x_P\le\binom{19}{9}2^{-19}<3/16\). Monotonicity of \(x_T\) follows from the successive central probabilities \(\binom{2k}{k}4^{-k}\) having ratio \((2k+1)/(2k+2)\).

## Alternating local parity

Let \(O_T\) now denote the signed first block and set
\[
H_T=\sum_{j=0}^{2T-1}(-1)^j b_T(2T-1-j)^m.
\]
Because \(2T-1\) and \(T\) are odd, \(H_T\) is the second local signed block minus the first. With \(\eta=+1\) we compare \(H_T+2O_T\); with \(\eta=-1\) we compare \(-H_T\).

On the circle of period \(4\pi\) with probability Haar measure put \(f_T(t)=\cos(t/2)^{4T-1}\) and \(G_T=f_T^{*m}\). Both are even and anti-periodic under a shift of \(2\pi\). The function \(f_T\) is decreasing on \([0,2\pi]\); convolution of two even decreasing functions has the same property. To see this, add constants to make both nonnegative and write one as a layer cake of centered arcs of half-width \(r\in[0,2\pi]\). The derivative in \(t\) of the other function integrated over \([t-r,t+r]\) is nonpositive: circular distance of \(t+r\) is at least \(|t-r|\) for \(t\in[0,2\pi]\). Subtracting the constants only changes the convolution by a constant. For an even decreasing anti-periodic \(g\), convolution by \(g\) also preserves nonnegativity on \([-\pi,\pi]\) for an even anti-periodic input \(h\) nonnegative there. Pair \(u,-u\) in the integral after folding to \([-\pi,\pi]\); the kernel there for \(0\le t,u\le\pi\) is a positive constant times \(g(t-u)+g(t+u)\). It is nonnegative by \(|t-u|\le2\pi-(t+u)\) and \(g(2\pi-v)=-g(v)\). Telescoping each convolution factor thus gives \(G_U-G_P\ge0\) on \([-\pi,\pi]\) since \(f_U-f_P\ge0\) there (when \(m=1\) this is direct).

The binomial Fourier coefficients of \(G_T\) on frequencies \(\pm(j+1/2)\) are \(b_T(2T-1-j)^m\). We have
\[
H_T=\frac1{2\pi}\int_{-\pi}^{\pi}\frac{G_T(t)}{2\cos(t/2)}\,dt.
\]
Indeed the mean of \(\cos((j+1/2)t)/\cos(t/2)\) is \((-1)^j\), by elementary cosine recursion, and each conjugate frequency pair contributes twice its coefficient. The ratio has removable endpoint singularities. On this interval, \(1/(2\cos(t/2))\ge\cos(t/2)/2\) almost everywhere; since both the product with \(\cos(t/2)\) and the ratio are \(2\pi\)-periodic, the coefficient identity and pointwise gap yield
\[
H_U-H_P\ge(x_U^m-x_P^m)/2>0.
\] Since the signed first-block proof above gives \(O_U>O_P\), it follows that both \(H_T\) and \(H_T+2O_T\) decrease strictly from width \(U\) to width \(P\). This closes both alternating phases.

The [exact arithmetic checker](verify-four-integer-787.cjs) replays the unsigned residual comparisons and 384 real-sign phase spot checks. [Replay output](four-integer-787.out).
