# A sharp power-of-two period for the inverse-ray mask

Let \(x\) be odd and, at nonnegative \(E\), write
\[
 S_E(x)=\sum_{0\le i<E} x^i,\qquad
 H_E(x)=\sum_{0\le i<E}(i+1)x^i,\qquad
 U_E(x)=E x^{E-1},
\]
with all three quantities zero at \(E=0\). For every \(m=2^k\), \(k\ge1\), the triple modulo \(m\) is periodic in \(E\) with common period \(2m\). This is the least possible simultaneous period over all odd \(x\); thus it gives 64 exponent classes modulo 32, rather than the 512 classes from blindly using \(m\varphi(m)\).

Indeed, for a dyadic length \(j\), splitting the sums into two blocks gives
\[
 S_{2j}=(1+x^j)S_j,\qquad
 H_{2j}=(1+x^j)H_j+jx^j S_j.
\]
By induction \(j\mid S_j\), and \(j/2\mid H_j\) for \(j\ge2\) (start at \(j=2\)). Taking \(j=m\) now gives \(m\mid H_{2m}\) as well as \(m\mid S_{2m}\). Also \(x^{2m}\equiv1\pmod m\): the group of odd residue classes has order \(m/2\), which divides \(2m\). Since \(m\mid2m\), appending the first block of length \(2m\) preserves each of the three coordinates modulo \(m\), including \(U\) at 0. At \(x=1\) the first sum is \(E\), so any common period is a multiple of \(m\); the triangular second sum at an odd multiple of \(m\) is not \(0\bmod m\). This proves sharpness.

## Application to the A245212 bounded inverse step

For any fixed integer cofactor with \((H,S,W)=(H(n_0),\sigma(n_0),2U(n_0))\), divide all three coefficients by \(g=2^{\min(\nu_2(H),\nu_2(S),\nu_2(W))}\), not the eventual residual. The equation for remaining odd primes \(v,r\) and exponent factors \(C,D\) implies
\[
 (H/g)H_C(v)H_D(r)+(S/g)S_C(v)S_D(r)
 \equiv(W/g)U_C(v)U_D(r)\pmod{32}.
\]
For known \(v\) and \(C\bmod64\), enumerate the 16 odd residues for \(r\) to retain an exact set of necessary \(D\bmod64\) classes. Neither a primality assumption on a computed ceiling nor \(\gcd(v,r)=1\) is needed for the mask: it is only necessary that the actual last prime is odd. The mask can be combined with independent odd-modulus masks using the [mask jump lemma](periodic-exponent-mask.md); full equal-ceiling runs keep their exact endpoints. Use the true unscaled cofactor for the equality check.

In the [a=27 checker](verify_v2_twentyseven_three_odd_primes.js), the first negative shard \((p,q)=(29,787),(29,797),(29,809)\) has 6,324,296 affine exponents. Comparing `negative 1 --odd-only` with `negative 1` holds that domain fixed. The added normalized modulo 32 filter lowers executed ceiling divisions from 969,499 to 217,225 and exact terminal tests from 37 to 4; both runs find no equality. This is a deterministic workload comparison, not an assertion about wall-clock speed.
