# Complete rational-zero classification for Franel multiplier five

Let \(p\ge7\) be prime, \(P=p^q\), \(U=P/p\), \(q\ge1\), and let \(e\) be an exponent branch modulo \(p-1\). For the full-row Franel transfer \(\Delta_e\) of [batch 791](five-rational-partial-791.md), the rational zeros in \(\mathbb Z_p\) are exactly
\[
 \{0:\ e\text{ odd}\}\ \cup\
 \{1:\ 4^{e-1}\equiv(-1)^{e-1},\ 6^{e-1}\equiv1\pmod p\}.
\]
No irrational-root classification is asserted.

Batch 791 proves the tests for 0 and 1, rules out all other rational roots at \(q=1\), and at arbitrary depth reduces the remaining possibilities to positive integers \(m\ge2\) with \(e-m\) odd and real local phases. Write
\[
 b_T(k)=2^{-(5T-1)}\binom{5T-1}{k},\quad T=U,P.
\]
Let \(O_T,B_T\) be the first and second length-\(T\) sums of \(b_T(k)^m\) with alternating local-index signs. Put \(\Delta O=O_U-O_P\), \(\Delta B=B_U-B_P\), and let \(L_T\) be the ordinary alternating sum over the full row, using the global index. The two remaining possibilities are:

- Outer case: \(U\equiv1\bmod4\), twists \((u,v)=(1,-1)\). Here \(L_U-L_P>0\) and a zero requires \(|L_U-L_P|=4\Delta O\).
- Second-block case: \(U\equiv3\bmod4\), twists \((u,v)=(1,1)\). Here \(L_U-L_P<0\) and a zero requires \(|L_U-L_P|=4\Delta B\).

Indeed the parent-minus-child signed moment at fixed twists is \(v(L_U-L_P)+2(1-v)\Delta O+2(u+v)\Delta B\). In this notation \(a_U=b_U(U-1)\), \(c_U=b_U(2U-1)\) denote the two block tips. From the increasing alternating sums and tip ratios proved in batch 791, for \(U\ge7\) we have
\[
 \tfrac7{10}a_U^m<\Delta O\le a_U^m,\qquad
 \tfrac7{25}c_U^m<\Delta B\le c_U^m.
\]
For the first lower bound use the parent lower bound \(3a_U^m/4\) and the child upper bound \((3125/8192)^{P-U}a_U^m\); \(P-U\ge42\). For the second use the corresponding \(1/3\) and \((3125/3456)^{42}\).

## Fourier gap and tilted tip bounds

Put \(N_T=5T-1\). The centered Fourier polynomial of \(b_T\) is \(f_T(\theta)=\cos(\theta/2)^{N_T}\) on the circle of circumference \(2\pi\), with normalized measure. The \(m\)-fold convolution at \(\pi\) is \(J_T=|L_T|=(-1)^{N_T/2}L_T>0\). For angles \(\theta_1,\ldots,\theta_m\in[-\pi,\pi]\) with sum \(\pi\bmod2\pi\), the triangle inequality and concavity of \(\log\cos(x/2)\) on \([0,\pi)\) give
\[
 \prod_i\cos(\theta_i/2)\le \cos(\pi/(2m))^m.
\]
Consequently
\[
 J_T\le \cos(\pi/(2m))^{N_Tm},\qquad
 J_P\le e^{-\pi^2(N_P-N_U)/(8m)} J_U.
\]
The second inequality uses \(\cos x\le e^{-x^2/2}\). In both remaining phases the exact bound \(|L_U-L_P|\ge J_U-J_P>J_U/(m+1)\) follows from \(\pi^2(N_P-N_U)/8>1\) and \(e^{1/m}\ge1+1/m\). Also \(|L_U-L_P|\le J_U+J_P<2J_U\).

For any positive \(\eta\) with \(\pi/m+\eta<\pi\), restrict the first \(m-1\) angles in the convolution to \(\pi/m+x_i\), with \(x_i\in[-\eta,\eta]\) and every running partial sum still in \([-\eta,\eta]\). At each step the permitted interval has length at least \(\eta\). The final angle has deviation minus the sum of the first \(m-1\), so every angle has absolute value at most \(\pi/m+\eta\). This proves
\[
 J_U\ge(\eta/(2\pi))^{m-1}\cos((\pi/m+\eta)/2)^{N_Um}.
\]

Define rates \(R_o,R_s>0\) by \(R_o^5=3125/8192\), \(R_s^5=3125/3456\). With \(N=N_U\), comparison with the binomial laws of success probabilities \(1/5,2/5\) gives
\[
 \frac{R_o^N}{20U}<a_U\le R_o^N,\qquad
 \frac{R_s^N}{10U}<c_U\le R_s^N .
\]
For instance the ratios of the fair to the tilted probabilities at \(U-1,2U-1\) are respectively \(R_o^N4^{-4/5}\) and \(R_s^N(3/2)^{-3/5}\). Each tilted index is a mode, tied with its successor, since \((N+1)/5=U\) and \(2(N+1)/5=2U\). Its probability is at least \(1/(N+1)\) and at most 1, and the two extra factors lie strictly between \(1/4\) and 1, and \(1/2\) and 1, respectively.

## Analytic exclusions

In the outer phase with \(m=2\), use \(\cos(\pi/4)<71/100\) and \(R_o>41/50\). For \(U\ge16\),
\[
 J_U/a_U^m < \big(20U(71/82)^{5U-1}\big)^m<1 .
\]
In fact the base on the right is less than \(1/2\) there, by the same integer-power comparison at 16 and decreasing successive ratios. Thus \(|L_U-L_P|<2a_U^m<4\Delta O\).

In the second-block phase with \(2\le m\le7\), use \(\cos(\pi/(2m))\le\cos(\pi/14)<39/40\), \(R_s>49/50\). For \(U\ge500\),
\[
 J_U/c_U^m < \big(10U(195/196)^{5U-1}\big)^m < (1/2)^m.
\]
The inequality follows by the exact integer-power comparison at 500 and decreasing successive ratios. Then \(|L_U-L_P|<2c_U^m/4<4\Delta B\).

For the remaining large-width cases, the following constants are sufficient. \(R\) is the corresponding tilted rate, and \(D\) is a positive integer such that \(\eta/(2\pi)>1/D\).
 
| Case | \(\eta\) | \(D\) | lower bound for \(\cos((\pi/m+\eta)/2)/R\) | first \(U\) covered |
|---|---:|---:|---:|---:|
| Outer, \(m\ge3\) | \(3/50\) | 105 | \(34/33\) | 40 |
| Second block, \(m=8\) | \(1/1000\) | 6300 | \(49033/49005\) | 3500 |
| Second block, \(m\ge9\) | \(1/100\) | 630 | \(9838/9801\) | 420 |

For the first line, \(\cos(\pi/6+3/100)>17/20\) and \(R_o<33/40\). For the other lines use \(\pi<22/7\), the alternating Taylor lower bound through degree six at angles \(2757/14000\) and \(2263/12600\), and \(R_s<9801/10000\). Validity of these cosine estimates, rate comparisons, and all integer-power inequalities used here is checked by the [standalone exact replay](verify-five-complete-792.cjs). At the first covered width, each displayed ratio to the power \(5U-1\) is already \(>3D\). Thus
\[
 |L_U-L_P| > D^{-(m-1)}(3D)^m R^{N_Um}/(m+1)>4R^{N_Um};
\]
the last inequality holds for \(m\ge3\). Since the corresponding tip is at most \(R^{N_U}\), cancellation is impossible.

For the outer case no finite check remains. If \(q\ge2\), \(U<40\), and \(U\equiv1\bmod4\), then \(U=p\in\{13,17,29,37\}\), since \(7^2>40\). The multiplicative orders of 4 are respectively \(6,4,14,18\), so the required \(u=1\) cannot occur for odd \(e-m\).

## Exact finite second-block residual

Here \(U\equiv3\bmod4\) implies \(p\equiv3\bmod4\) with \(q-1\) odd. Since \(v=\omega(6)^{e-m}=1\) and \(e-m\) is odd, 6 is a quadratic residue. The quadratic characters of 2 and 3 then give \(p\equiv19,23\bmod24\). The finite region has \(U<3500\), so \(U=p\), since \(19^3=6859\).

For the \(m\ge9\) finite-width part an effective exponent cutoff is necessary. Let \(h=(5U-1)/2\), \(x_T=b_T((5T-1)/2)\), and \(t=h/(h+1)\). All parent probabilities other than the central term are at most \(t x_U\), and the central term has coefficient of absolute value 1 in the signed moment. The child absolute moment is at most \(5P x_P^m\). The squared ratio of consecutive central binomial probabilities, from width index \(2j\) to \(2j+2\), is \(((2j+1)/(2j+2))^2\le(2j+1)/(2j+3)\); multiplying gives \(x_P/x_U\le\sqrt{U/P}<1/2\). Thus any \(m\) with \(m\ge(h+1)\lceil\log_2(10U)\rceil\) and \(2^m>10P\) is excluded: \(t^{h+1}<1/2\), making the sum of the other parent terms smaller than \(x_U^m/2\), while the entire child is also smaller than \(x_U^m/2\). The checker computes this cutoff by integer doubling.

For the remaining \(p,m\), the cleared discrepancy is an integer. For auxiliary prime \(\lambda\) and width \(T\), let \(F(z)=\sum_{0\le j\le z}(-1)^j\binom{5T-1}{j}^m\bmod\lambda\). Reflection and local-to-global signs show that the unnormalized signed moment with \(u=v=1\) equals \(4F(T-1)-3F(2T-1)+F(3T-1)\). Lucas' theorem factors the summands over base-\(\lambda\) digits, with signs also factoring since \(\lambda\) is odd. The two replay engines independently evaluate these sums by digit prefix tables or recursive digit blocks with Pascal tables. The first also checks a selection of profiles directly using literal integer binomial coefficients. The finite scan covers **138** profiles with \(m\le7\), **123** with \(m=8\), and **116,374** with \(m\ge9\). The residue-zero counts under \(101,103,107,109,113,127,131\) are \(1937,165,89,4,1,1,0\) in both engines, so no profile vanishes. [Recorded output](five-complete-792.out).
