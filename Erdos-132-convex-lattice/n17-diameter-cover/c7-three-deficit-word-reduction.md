# Seven-cycle diameter trunks with exactly three turn deficits

**Proposition.** A simple seven-cycle of planar diameter edges whose turn deficits take exactly three distinct values has a reflection symmetry. Its cyclic deficit word, after reversal, rotation, and relabeling equally frequent deficits, is one of
\[
 \mathrm{AAAABCB,\ AAABCCB,\ AABACAB,\ AABBAAC,\ AABCACB,\ ABABACC}.
\]
Each word gives an explicit single bivariate closure equation listed in the replay. This classifies the possible words, not the extensions of the six metric families to seventeen points. It uses no eight-distance assumption.

Use the previous [odd-trunk derivation](diameter-odd-trunk-two-deficits.md) of the canonical star and turning index. It gives positive deficits \(\theta_j\), sum \(\pi\), with each below \(\pi/3\): equality would give a diameter triangle, which cannot coexist with the seven-cycle by the odd-trunk structural lemma. The unit complex rotation from one directed diameter edge to the next is \(z_j=-e^{-i\theta_j}\). Label the three values \(A,B,C\) in nonincreasing multiplicities \(a,b,c\). Enumerating seven-letter ternary words in these orders, modulo cyclic rotation, reversal, and letters of equal multiplicities, gives 31 representatives: 12 of profile \((3,2,2)\), seven of \((3,3,1)\), nine of \((4,2,1)\), and three of \((5,1,1)\).

If \(c=1\), put \(u=z_A,\ v=z_B\) and \(z_C=u^{-a}v^{-b}\), since the product of the seven steps is one. If \((a,b,c)=(3,2,2)\), use the specific square root \(u=e^{i(\pi-\theta_A)/2}\), put \(v=z_B\), and set \(z_A=u^2,\ z_C=-u^{-3}v^{-1}\). Indeed \(u^3 z_Bz_C=-1\) follows directly from \(3\theta_A+2\theta_B+2\theta_C=\pi\); the indicated square root fixes the sign.

For a word \(d_1\cdots d_7\) closure therefore requires the Laurent sum
\[
 1+z_{d_1}+z_{d_1}z_{d_2}+\cdots+z_{d_1}\cdots z_{d_6}=0.
\]
Clear monomials to obtain \(F(u,v)\). As \(u,v\) are on the unit circle, the polynomial \(G\) obtained by clearing the reciprocal Laurent expression must also vanish. Obtain their rational bivariate gcd \(H\). Exactly the six listed words have the respective nonconstant quadratic-in-\(v\) gcds printed in the receipt, except for one further word \(\mathrm{AAABCBC}\) where \(H=u^2+u+1\); this has no zero in the required first-quadrant sector \(\arg u\in(\pi/3,\pi/2)\). Each genuine word satisfies a cyclic reversal. The directed edge angles and one initial unit edge determine the entire polygon up to direct congruence; reflecting a cyclic-reversed traversal preserves its positive turn deficits. Therefore the reversal gives an orientation-reversing isometry of the same finite trunk, necessarily a reflection.

To rule out extra points of the zero set away from \(H=0\), divide both equations by \(H\) and take univariate resultants in both directions. The checker confirms neither resultant is the zero polynomial. Substitute \(v=-(1-is)/(1+is)\), with \(s=\tan(\theta_B/2)\). For \(u\) use the same substitution with its own tangent when \(c=1\), or \(u=i(1-it)/(1+it)\) with \(t=\tan(\theta_A/4)\) when \(c=2\). After clearing denominators, a real phase must be a root of the gcd of real and imaginary parts. The rational isolation windows \((0,29/50)\) and \((0,67/250)\) contain respectively \((0,1/\sqrt3)\) and \((0,2-\sqrt3)\); remove the exact zero and upper physical-boundary factors. Reconstruct interval boxes for both complex variables and the recovered \(z_C\). Checking the two quotient equations and the \(C\)-sector excludes 16 of the 45 resultant pairs. Every remaining row is exactly recognized by its isolated rational factors, not by rounding:

* The 25 regular pairs give \(\theta_A=\theta_B=\pi/7\) and then \(\theta_C=\pi/7\) from the total.
* The four other pairs, all in profile \((3,2,2)\), give \(\theta_A=\theta_B=\pi/5\), hence \(\theta_C=0\).

For this recognition the ordinary tangent factor is (up to sign) the real part of \((1+it)^7\) or \((1+it)^5\); the auxiliary factor for the half-argument divides its rational double-angle substitution. The exact root counts identify the sole root in each respective window, namely the tangent of \(\pi/14\) or \(\pi/10\), or its half-angle tangent. None of the 29 rows has three distinct positive deficits. This proves the reduction.

**Replay.** Run `python c7-three-deficit-word-reduction.py | diff -u c7-three-deficit-word-reduction-replay.txt -` with Python 3 and SymPy 1.14. The only numerical enclosures are outward dyadic intervals evaluated from rational root isolators.
