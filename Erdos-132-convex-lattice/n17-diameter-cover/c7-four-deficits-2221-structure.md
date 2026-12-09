# The 2,2,2,1 multiplicity branch of an exactly-four-deficit seven-cycle

**Proposition (structural reduction).** In a seven-cycle diameter trunk whose turn-deficit multiplicities are \(2,2,2,1\), the cyclic word is one of \(\mathrm{AABBCCD}\), \(\mathrm{ABACBCD}\), \(\mathrm{ABACCBD}\), \(\mathrm{ABCCBAD}\), up to the usual symmetries and relabeling equally repeated deficits. For the first three words, the eight-distance condition leaves only finitely many algebraically constructible metric phases. The last word has a separate reflection-symmetric quadratic model in two base angles in which the eight-distance condition imposes at least one of 19 explicit nonzero collision projections, a finite union of algebraic curves and points. These restrictions do not exclude every remaining phase.

Use the [odd-trunk angle reduction](diameter-odd-trunk-two-deficits.md): the edge rotation steps are \(-e^{-i\theta_j}\) with \(0<\theta_j<\pi/3\) and total deficit \(\pi\). Let \(u,v,z\) be the steps of the repeated deficits \(A,B,C\). The sole \(D\) step is \((uvz)^{-2}\). Start immediately after \(D\); enumerate each length-six word on \(A,B,C\) with each repeated twice, up to reversal and relabeling the three letters. There are eleven representatives. With initial unit edge \(1\), let \(F(u,v,z)\) be the sum of all seven prefixes including the empty prefix, and \(G(u,v,z)=(uvz)^2 F(u^{-1},v^{-1},z^{-1})\). The monomial factor is nonzero physically. On the unit torus closure requires \(F=G=0\).

## Ten nonpalindromic words and their exceptional fibers

For the ten words other than \(\mathrm{ABCCBAD}\), the rational gcd of \(F,G\) is one and their resultant in \(z\) is nonzero. Factor it over \(\mathbb Q[u,v]\). For an individual factor \(H(u,v)\), first discard unit-arc impossibilities or forced \(A=B\). Otherwise derive a linear relation \(Lz=M\) by canceling the \(z^2\) terms of \(F\) and \(G\). Explicitly, if \(F=\sum f_i z^i,\ G=\sum g_i z^i\), then \(L=f_1g_2-f_2g_1,\ M=f_2g_0-f_0g_2\). On every checked component \(L\) is nonzero as a rational function.

A physically exceptional fiber would have \(L=M=0\). Project both equations with \(H\) to \(u\) and take the gcd of the projected numerators, treating a coefficient independent of \(v\) directly. Every factor's unit roots are outside the open \(u\)-sector except \(u=e^{5\pi i/6}\) from \(u^4-u^2+1\). Only the words \(\mathrm{ABACBCD},\mathrm{ABCABCD}\) have that factor. At those words, reduce \(L,M\) modulo \(u^4-u^2+1\) in \(\mathbb Q(u)[v]\); the exact gcd is \(v(v+1)\), which has no root in the physical \(v\)-sector. Thus none of these exceptional fibers is physical. The checker also lists all other possible factors: their zeros are \(0,\pm1,\pm i\), primitive cube roots of unity (sector endpoint or exterior), \(-1/2\), or roots of \(u^2+u+1/3\) of modulus \(1/\sqrt3\).

On each retained irreducible \(H\) substitute \(z=M/L\) in \(\mathbb Q(u)[v]/(H)\). The four turn steps are \(u,v,z,(uvz)^{-2}\). The checker counts 19 arc/equality exclusions, eight repeated-step factors, and one zero-deficit factor. The latter identities hold on every physical specialization: after clearing the original nonzero denominators, primitive-factor divisibility extends each rational identity to every point of \(H=0\). Exactly three factors remain, one for each nonpalindromic word listed in the proposition, and their formal core spectra have respectively 11, 9, and 11 squared lengths. At most eight distances therefore forces a collision. A nonzero difference of formal labels has a nonzero resultant with the irreducible \(H\) in \(v\); add the finitely many roots of reduced denominators and leading coefficients. As no primitive \(H\) has a whole vertical fiber, this proves the stated finite-phase reduction. It does not evaluate those phases.

## The reflected word and its equations

For \(\mathrm{ABCCBAD}\) one has \(F=G\). Put \(p=uvz\), \(S=1+u+uv\), and \(S^\ast=1+u^{-1}+u^{-1}v^{-1}\). The closure equation simplifies to
\[
 S^\ast p^2+p+S=0,\qquad |u|=|v|=|p|=1.
\]
Equivalently \(2\operatorname{Re}(p\overline S)=-1\), so \(S\ne0\) and for any fixed pair \(u,v\) there are at most two possible \(p\)'s. The four steps are \(u,v,p/(uv),p^{-2}\). The quadratic is irreducible over \(\mathbb Q(u,v)\): after clearing the Laurent monomials by a square, any rational-function square discriminant would have \(101\)-integral polynomial square root by Gauss valuation. The specialization \(u=2,v=3\bmod 101\) instead gives discriminant \(42\), a nonsquare.

The formal squared labels are unit, four short skip-two labels, and four longer-index skip-three labels corresponding to the adjacent deficit types \(AB,AD,BC,CC\). Here “skip-three” specifies the index gap, not a claim about its metric order relative to a skip-two label. Distinct turn deficits have distinct skip-two lengths, and any nontrunk chord equaling the unit diameter would give an additional diameter cycle, impossible by odd-trunk structure. The skip-three squared length at consecutive deficits \(a,b\) is
\[
 f(a,b)=3-2\cos a-2\cos b+2\cos(a+b).
\]
It is strictly decreasing in each variable on the open deficit sector, since \(\sin(a+b)-\sin a=2\cos(a+b/2)\sin(b/2)>0\). Thus two different skip-three types sharing a deficit cannot coincide. The 19 possible collision equations are the sixteen short-to-skip-three pairs and the three disjoint-type comparisons \(AB\) with \(CC\), \(AD\) with \(BC\), and \(AD\) with \(CC\).

The checker constructs these 19 equations by reducing differences of squared coordinate distances modulo the quadratic. If the reduced difference is \(\alpha(u,v)+\beta(u,v)p\), use the numerator of
\[
 S^\ast\alpha^2-\alpha\beta+S\beta^2 .
\]
Each is nonzero, and the union has 25 distinct rational irreducible factors. No pole lies on the physical torus because all inverted Laurent variables and \(S,S^\ast\) are nonzero. Thus on an eight-distance support the two base angles must lie on at least one of these explicit collision projections. Via their rational half-angle substitutions, the 19 nonzero polynomial conditions describe a finite union of real algebraic curves and points. The reflected metric extensions on those curves remain open.

**Replay.** `python c7-four-deficits-2221-structure.py | diff -u c7-four-deficits-2221-structure-replay.txt -` with Python 3 and SymPy 1.14.
