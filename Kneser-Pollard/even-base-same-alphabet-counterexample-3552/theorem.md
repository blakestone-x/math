# A noninterval alphabet beats all interval alphabets in an even base

For the same-alphabet problem in base b=4, cyclic modulus q=16, and n=9 summands, the digit system \(A=\{0,1,2,7\}\) gives 65,024 tuples with zero carry. Every interval alphabet gives 63,680, and the same bound holds for all its unit dilates. Moreover the same fixed noninterval alphabet beats every interval translate and unit dilate for all \(n\ge305\) with \(n\equiv17\pmod{32}\). This does not classify the maximizing even-base alphabets.

Set \(\zeta=e^{2\pi i/16}\) and \(F_A(j)=\sum_{a\in A}\zeta^{ja}\). Character orthogonality gives the same-alphabet zero-carry count as
\[
 N_n(A)=\frac1{16}\sum_{j=0}^{15}|F_A(j)|^2 F_A(j)^{n-1}.
\]
Changing conventions conjugates the total without changing it. The zero frequency contributes \(4^{n+1}/16=4^{n-1}\), the uniform baseline. All nonzero multiples of four vanish because A is a transversal modulo 4.

For any ordinary cyclic interval \(I_a=\{a,a+1,a+2,a+3\}\), write \(F_{I_a}(j)=\zeta^{j(a+3/2)}R_j\) with \(R_j\) real. Here fractional powers denote exponentials as in the definition of \(\zeta\). The nonzero even frequencies are \(j=\pm2,\pm6\), with squared moduli \(4+2\sqrt2\) and \(4-2\sqrt2\), respectively (sum four consecutive powers of \(e^{2\pi i/8}\)). For n=9 all odd-frequency terms cancel in conjugate pairs because their phases raised to the eighth power are purely imaginary. The even phases raised to the eighth power are −1. So every interval has count
\[
 \frac{4^{10}-2[(4+2\sqrt2)^5+(4-2\sqrt2)^5]}{16}=63680.
\]
For A, the simple exact recurrence \(f_0(x)=1_{x=0}\), \(f_{r+1}(x)=\sum_{a\in A} f_r(x-a)\), with indices reduced modulo 16, gives \(f_9(0),f_9(1),f_9(2),f_9(7)=16456,16392,16120,16056\); these sum to 65,024. Multiplication by a unit of the cyclic group preserves zero-carry counts and therefore does not improve any interval value.

For the infinite progression, write \(n-1=16s\) with s odd. Each interval's odd-frequency terms have phase −1, its even terms have phase +1. At frequencies ±1 the interval modulus is \(2\cos(\pi/16)+2\cos(3\pi/16)>7/2\) by \(\cos u\ge1-u^2/2\) and \(\pi^2<10\). The at most four nonzero even terms have modulus <3. Therefore the total from nonzero frequencies is at most \(4\cdot3^{n+1}-2(7/2)^{n+1}<0\) for n≥305 (already clear from Bernoulli's inequality). Every interval is strictly below the uniform baseline.

The reduction of A modulo 8 is \(\{-1,0,1,2\}\), so its even-frequency phases are centered at 1/2 in that group and are +1 after the exponent \(n-1=16s\). The ±2 terms have squared modulus \(4+2\sqrt2\). For odd j, set \(\theta=\pi j/8\). The distance multiset \(\{1,1,2,5,6,7\}\) gives \(|F_A(j)|^2=4+2(\cos\theta-\cos3\theta)\), using the oddness of j. The maximum difference over the eight odd values is \(\cos(\pi/8)+\cos(3\pi/8)\), whose square is \(1+\sqrt2/2<16/9\). So every odd squared modulus is <20/3. The nonzero-frequency contribution is bounded below by
\[
 2(4+2\sqrt2)^{(n+1)/2}-8(20/3)^{(n+1)/2}>0.
\]
Indeed the ratio of the two bases exceeds \(51/50\) because \(\sqrt2>7/5\), and Bernoulli's inequality gives \((51/50)^{(n+1)/2}>4\) for n≥305. The noninterval alphabet is strictly above the uniform baseline throughout the specified progression.

This is not in conflict with the sharp mixed-alphabet majorization theorem: the output alphabet is constrained to equal every input alphabet here, and it may not be positioned at a centered block of the sum distribution.
