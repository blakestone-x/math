# Seven-cycle diameter trunks with deficit multiplicities 4,1,1,1

**Proposition.** A planar set determining at most eight distances cannot contain a seven-cycle of diameter edges whose turn-deficit multiplicities are \(4,1,1,1\). This is one part of the exactly-four-deficit problem, not an exclusion of all seven-cycle trunks.

Use the [odd-trunk angle reduction](diameter-odd-trunk-two-deficits.md): in traversal order the unit directed edges rotate by \(-e^{-i\theta}\) at a positive deficit \(\theta<\pi/3\), and all seven deficits sum to \(\pi\). Any two distinct edge directions are neither equal nor opposite. Indeed the ratio between them is \((-1)^j e^{-i\Theta}\) with \(0<\Theta<\pi\), the sum of a proper cyclic interval of turn deficits.

## The sole possible cyclic word

Let \(a\) be the deficit occurring four times and write \(u=-e^{-ia}\). Separate the seven directed edges into three consecutive blocks by the three singleton turns. If the \(j\)-th block contains \(r_j\) copies of \(a\), its vector sum is \(b_j S_{r_j}(u)\), with initial unit direction \(b_j\) and \(S_r=1+u+\cdots+u^r\). The nonnegative block counts sum to four. Up to cyclic permutation and reversal their patterns are \((4,0,0),(3,1,0),(2,2,0),(2,1,1)\).

If two block counts coincide and all three vector sums are nonzero, reflect in the line of the third sum. Closure and equality of the other two vector lengths imply that reflection exchanges those vector sums. It reverses the edges within each exchanged block, because \(\overline{S_r(u)}=u^{-r}S_r(u)\); it also reverses the fixed block. To see this explicitly, for the reflection \(z\mapsto\eta\bar z\), mapping a sum \(b S_r\) to \(b' S_r\) gives \(\eta\overline b=b'u^r\), hence it sends \(bu^j\) to \(b'u^{r-j}\). This reverses the full cyclic edge word and swaps the two singleton turns at the ends of the fixed block. Their steps are equal: a unit direction ratio is inverted by complex conjugation and inverted again by traversal reversal. The supposedly distinct singleton deficits would coincide. No \(S_r\) for \(r\le3\) can vanish on \(0<a<\pi/4\) (from \(4a<\pi\)); the only possible vanishing sum is \(S_4=0\) at \(a=\pi/5\). In that \((4,0,0)\) case closure makes the two one-edge blocks antipodal, also impossible.

The sole surviving count pattern is \((3,1,0)\), giving the word \(\mathrm{AAABACD}\) up to rotation, reversal and singleton relabeling.

## Quadratic equation and exact physical branch

Start with unit direction \(1\). The first six edge directions are
\[
 1,u,u^2,u^3,p,up
\]
and the last is \(q=-(1+u)(1+u^2+p)\). Put \(s_0=2+u+u^{-1}\), \(A=1+u^2\), and \(B=1+u^{-2}\). The condition \(|q|=1\) on \(|u|=|p|=1\) is
\[
 H(u,p)=s_0 Bp^2+\bigl(s_0(AB+1)-1\bigr)p+s_0 A=0.
\]
Multiplication by \(u^3\) gives the primitive polynomial printed in the receipt. It is irreducible over \(\mathbb Q(u)\): the discriminant at \(u=4\) is nonsquare modulo \(101\), with nonzero leading and constant coefficients. As in the earlier finite-locus proof, a rational-function square of an integral polynomial would be a polynomial square with \(101\)-integral coefficients by the multiplicative Gauss valuation, contradicting the specialization. Its leading and constant coefficients are nonzero on the physical \(a\)-arc, since \(u\ne0\), \(s_0=4\sin^2(a/2)>0\) and \(A,B\ne0\).

The physical root of the quadratic is unique whenever it exists. Set \(\phi=2a+b\), where \(b\) is the singleton \(B\)-deficit of the word. Then \(0<\phi<\pi\) and \(p=e^{-ia}(\cos\phi-i\sin\phi)\). The first two block sums have lengths \(c_3=4\sin(a/2)\cos a\) and \(c_1=2\sin(a/2)\), with phase difference \(-\phi\), so
\[
 \cos\phi=\frac{1-c_3^2-c_1^2}{2c_3c_1},\qquad
 \sin\phi=\sqrt{1-\cos^2\phi}>0.
\]
All quantities in the cosine formula are rational in \(t=\tan(a/2)\), as the common \(\sin^2(a/2)\) factors combine in the denominator. The outward interval checker uses precisely this unique sign choice; it tests \(u,p/u^3,q/(up),q^{-1}\) against the turn sector \(\operatorname{Im}(z)>0,\ \operatorname{Re}(z)<-1/2\).

## Exact spectrum obstruction

Use coordinates \((z,\bar z)\) as reciprocal edge sums in \(\mathbb Q(u)[p]/(H)\). The seven anchors give ten distinct formal squared lengths. Therefore a genuine at-most-eight-distance trunk must be at a collision of two formal labels. For every difference \(f=a_0(u)+b_0(u)p\), compute its nonzero quadratic norm numerator, multiplied by the leading coefficient as in the three-deficit proofs, and take its gcd with its reciprocal, since \(u\) is a unit root. None of the reductions introduces poles on the stated physical arc. There are 43 distinct projected polynomials. Substitution \(u=(-1+it)/(1+it)\), followed by a real-imaginary gcd and exact rational isolation in \(0\le t\le21/50\), yields 21 distinct phase rows. This window contains the full physical range \(0<t<\tan(\pi/8)\).

One row is exactly \(a=0\), eleven fail the sector by a strict interval test, and six have at least nine separated intervals among the squared distances. The remaining three are excluded by exact recognition:
* The tangent factor \(t^6+35t^4-29t^2+1\) divides both parts of the numerator of \(H(u,-u^3)\). This is the physical sign branch because \(p e^{ia}=e^{-2ia}\) with \(0<2a<\pi\), so the \(B\)-deficit is exactly zero.
* The sole positive root of the real part of \((1+it)^7\) in the window is \(\tan(\pi/14)\). With \(p=u^4\), the directed edges then form the regular seven-star, and this again is the unique physical sign branch. The deficits are equal.
* The corresponding real-part factor of \((1+it)^5\) identifies \(t=\tan(\pi/10)\), i.e. \(a=\pi/5\). The same choice \(p=u^4\) is in the physical triangle sign branch; \(u^5=1\) makes the last edge \(q=-1\). Thus the last two singleton deficits are exactly zero.

No physical four-distinct-deficit trunk has eight or fewer lengths in this multiplicity type.

**Replay.** `python c7-four-deficits-4111.py | diff -u c7-four-deficits-4111-replay.txt -`, Python 3 with SymPy 1.14. The printed decimal tangents identify exact rational isolators; no decisions use floating point.
