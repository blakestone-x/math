# Odd representation counts for every shift: the number of Pell families

For positive integers \(k,n\), let \(C_k(n)\) count ordered positive pairs \((a,b)\) satisfying \(n(n+k)=a(a+k)+b(b+k)\). This extends [the shift-five Pell proof on main](https://github.com/blakestone-x/math/blob/c688bb6835e3f6e599943e556b864a8b633e4892/A134002/odd-representation-count.md), which treats the representation count associated with OEIS A134002. No priority claim is made for the generalization.

**Theorem.** The positive indices with \(C_k(n)\) odd form the disjoint union of exactly
\[
 D(k)=\prod_{\substack{p\mid k\\p\equiv1,7\bmod8}}(2v_p(k)+1)
\]
infinite increasing Pell sequences. The distinct families are indexed by the finite set of integer solutions
\[
 0<x\le2\sqrt2\,k,\quad y>0,\quad x^2-2y^2=-k^2,\quad x\equiv y\equiv k\bmod2.
\]
For each seed, iterate \((x,y)\mapsto(3x+4y,2x+3y)\) and keep \(n=(x-k)/2>0\). Each retained family satisfies \(n_{j+2}=6n_{j+1}-n_j+2k\). In particular, the shift-five single family persists exactly for shifts with no prime divisor congruent to \(1\) or \(7\bmod8\). For a fixed shift the number of odd-count indices up to \(X\) is
\[
 \frac{D(k)}{\log(3+2\sqrt2)}\log X+O_k(1).
\]

## Parity and the finite seeds

Swapping \(a,b\) cancels all off-diagonal pairs modulo two. There is at most one diagonal solution, by strict increase of \(a(a+k)\), and its defining equation becomes \(x^2-2y^2=-k^2\) for \(x=2n+k,\ y=2a+k\). Every integral solution to the latter has the indicated parity: if \(k\) is odd, reduction modulo four forces \(x,y\) both odd; if \(k\) is even, reduction modulo two and then modulo four forces \(x,y\) both even. Moreover, \(x>k,y>0\) implies \(y>k\), so these conditions are sufficient for a positive diagonal solution.

For \(x,y>0\), multiplying \(x+y\sqrt2\) by \(3-2\sqrt2\) gives \((3x-4y,3y-2x)\). The new \(y\) is positive, and the new \(x\) is strictly smaller than \(x\), since \(y>x/\sqrt2>2x/3\). The new \(x\) is positive exactly when \(y<3x/4\), or \(x^2>8k^2\). Descent therefore stops exactly at a listed seed. Positive forward iteration is strictly increasing and the transformation has a unique inverse, so distinct seeds yield disjoint families and every solution is covered. The trace and norm of \(3+2\sqrt2\) give the recurrence for \(x\); substituting \(x=2n+k\) gives that for \(n\).

## Counting the families

The ring \(R=\mathbb Z[\sqrt2]\) is Euclidean for absolute norm. To divide, round both rational coefficients of the quotient to the nearest integer. The error \(u+v\sqrt2\) has \(|u|,|v|\le1/2\), so \(|u^2-2v^2|\le1/2<1\). Consequently \(R\) is a principal ideal domain. For odd \(p\), \(R/(p)\) is \(\mathbb F_p[t]/(t^2-2)\). By the quadratic reciprocity supplement for 2, it splits into two distinct index-\(p\) primes exactly for \(p\equiv1,7\bmod8\), and otherwise \((p)\) is itself prime of index \(p^2\). The prime 2 has a single prime factor \((\sqrt2)\) of index 2.

For an ideal of index \(k^2\), each inert prime \(p\) contributes a unique exponent \(v_p(k)\), and the prime above 2 contributes the unique exponent \(2v_2(k)\). For each split \(p\), the exponents at its two primes can be any nonnegative pair summing to \(2v_p(k)\): exactly \(2v_p(k)+1\) choices. Ideals of that index are therefore counted by \(D(k)\). Every such principal ideal has a generator of norm \(-k^2\): the absolute norm of a generator equals the ideal index by the determinant of multiplication, and if necessary the unit \(1+\sqrt2\) changes the sign of the norm. Multiplying by \(-1\) makes its real embedding positive. Two positive generators of norm \(-k^2\) for the same ideal differ by a positive norm-one unit.

The positive norm-one units are precisely the powers of \(\varepsilon=3+2\sqrt2\). If \(u>1\) has norm one, then \(y=(u-u^{-1})/(2\sqrt2)\) is a positive integer and \(x=(u+u^{-1})/2>0\). The case \(y=1\) would give \(x^2=3\); hence \(y\ge2\), \(x\ge3\), and \(u\ge\varepsilon\). Dividing any positive norm-one unit by a power of \(\varepsilon\) to put it in \([1,\varepsilon)\) proves the claim. For every negative-norm positive generator \(\alpha\), the element \(\alpha\varepsilon^j\) has \(y>0\) and eventually \(x>k\), since \(x=(\alpha\varepsilon^j-k^2/(\alpha\varepsilon^j))/2\). Thus each counted ideal yields exactly one of the Pell families. The same formula gives \(n\asymp_k\varepsilon^j\) on each (with its seed fixed), proving the logarithmic count.

## Replays

The included [checker](verify-odd-representation-families-788.cjs) independently counts seeds for every \(k\le1000\), and compares the orbit output with an exact diagonal-existence test on 200,000 pairs \((k,n)\). The latter tests whether \(n^2+(n+k)^2\) is square: if its square root is \(y\), then \((2n+k)^2-2y^2=-k^2\) and the parity argument applies. For \(k=7\) the three seeds are \((1,5),(7,7),(17,13)\); for \(k=5\) the sole seed is \((5,5)\), giving the existing \(15,100,595,\ldots\). [Recorded output](odd-representation-families-788.out).
