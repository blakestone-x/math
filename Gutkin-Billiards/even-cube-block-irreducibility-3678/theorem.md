# Complete even Gutkin families with arbitrarily many odd cube blocks

Independently audited, 18 December 2026. This uses the published even evaluator and complementary deficiency identities, not a new result on all indices. Primary historical context: Borisov–Filaseta–Lam–Trifonov, *Acta Arithmetica* 90 (1999), [Conjecture 3 and Theorem 4](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf).

**Theorem.** Suppose n≥4 is twice an odd integer and gcd(n,q−1)=2 for every odd prime q dividing n.

1. For n=2∏q_i^{a_i}, put U₀=∏q_i^{⌊a_i/2⌋}. If n≥U₀³ then the reduced Gutkin polynomial Q_n is irreducible over Q. This strengthens the n≥4U₀³ criterion in [3642](https://github.com/blakestone-x/math/blob/main/Gutkin-Billiards/repeated-index-prime-irreducibility-3642/theorem.md) for this precise 2-adic valuation.
2. Let n=2m³s or n=2p²m³s, where m,s are odd squarefree coprime integers, and, in the second case, p is an odd prime coprime to ms. Then Q_n is irreducible (n≥4). There is no bound on the number of distinct prime blocks in m and s and no relative size restriction on the primes. In particular all distinct odd primes used may be taken in an interval (T,2T), which ensures the gcd assumption: if an odd prime r>T divides q−1<2T, then q−1=r, impossible since q−1 is even.

## Exact reduction

Suppose Q_n has nonconstant positive-leading primitive complementary factors F,G of degrees d,e and leading coefficients 1<L≤M. Write C=F(−1), K=G(−1). The published [even evaluator 3628](https://github.com/blakestone-x/math/blob/08ac11f7747ec6a854b95b01e73e3281e2138106/Gutkin-Billiards/even-factor-evaluation-3628/theorem.md) gives LM=n−1, C,K>0, CK=n/2, and even d,e with d+e=n−2, as well as
```
C L^(n−1) ≡ 2^d  (mod M and n+1),
K M^(n−1) ≡ 2^e  (mod L and n+1).
```

For each q write a_q=v_q(n), b_q=v_q(C), j_q=max(b_q,a_q−b_q). The [minus-center congruence 3637](https://github.com/blakestone-x/math/blob/dfcdf9af70043d6637dff36578114b1a7c5fc726/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md), odd-prime LTE, and LM≡−1 (mod q^{a_q}) give L≡±1 (mod q^{j_q}), exactly as in [3642](https://github.com/blakestone-x/math/blob/main/Gutkin-Billiards/repeated-index-prime-irreducibility-3642/theorem.md). Set D=2∏q^{j_q}, W=n/D, and k=(L²−1)/D. Then W is odd, W|D since j_q≥a_q−j_q, and W|U₀. Since L²≤n−1 and L>1, 0<k<W. From k(n−1)=W(L²−1)−k it follows that L divides W+k. The new condition is **4|k**, since 8|L²−1 for odd L while v₂(D)=1. Thus
```
4D ≤ L²−1 ≤ (2W−1)²−1 = 4W(W−1) < 4W².
```
This forces n<W³≤U₀³, proving part 1. For n=2m³s one has U₀=m and n≥m³ immediately.

## One square plus arbitrarily many cubes

Let n=2p²m³s. If m=1, the one repeated block theorem of 3642 already gives the result, so m≥3. Here W divides pm, D≥2pm²s and D/W≥2m. If p∤W then W≤m and n≥W³, impossible. Thus p|W and p|D.

Put a=(W+k)/L, a positive odd integer, and x=k/W in (0,1). The exact identity gives
```
a²(1+kD)=(W+k)².
```
Reducing mod p gives k≡±a (mod p). Since a≥1, we have 2m≤D/W<(1+x)²/x. The function on the right is strictly decreasing for 0<x<1, so x<m−1−√[m(m−2)]. Consequently, with B=3(2−√3)<5/6,
```
k < pm(m−1−√[m(m−2)]) ≤ Bp,
a² < W²(1+x)²/(kD) < Bp/k.
```
Indeed m(m−1−√[m(m−2)])=1/(1−1/m+√[1−2/m]) decreases for m≥3; and W²/D≤p/(2s)≤p/2, while (1+x)²/2<(3−√3)²/2=B. For p≥7, the convex function u+√(Bp/u) on [4,Bp] is bounded by max(4+√(Bp/4),Bp+1)<p; the last two inequalities follow also using B<5/6 (for the first, (p−4)²>5p/24). If the interval is empty then no k exists either. Thus k+a<p, so k≡±a mod p forces k=a, contrary to 4|k and odd a.

For p=3 we have k<Bp<4. For p=5 we must have k=4 and a=1. If m≥5 the sharper factor m(m−1−√[m(m−2)]) is at most 5(4−√15)<4/5, impossible. Thus m=3. If s>1, W²/D≤5/(2s), so k≥4 is impossible: kD<(W+k)² gives k < W²(1+x)²/D ≤5B/s. Likewise if W<pm, divisibility W|pm gives W≤pm/3 and W²/D=W³/n≤5/(54s), also impossible. It remains p=5, m=3, s=1, W=15, n=1350. Here L=W+k=19, M=71, and balanced exponents force C=15 or 45. If C=15, then K=45 and K·71^1349≡10 (mod 19), a non-square, impossible since e is even. If C=45, then K=15 and K·71^1349≡16 (mod 19). Since 2 has order 18 modulo 19, e≡4 (mod 18), hence d=n−2−e is divisible by 3. But 7 divides n+1 and C·19^1349≡2 (mod 7), whereas 2^d≡1 (mod 7). Both cases contradict the exact evaluator. This finishes part 2.

**Scope.** The new part includes every n=2m³s and covers one square prime in addition to arbitrarily many cube primes, but does not cover several square primes, arbitrary repeated exponents, or the full Gutkin conjecture. No historical-priority or peer-review claim. 


## Arbitrary fixed 2-adic valuation: uniform finite exception

Suppose n=2^s m³b with s≥1 and odd squarefree coprime m,b, and retain gcd(n,q−1)=2 at all odd index primes. Let
```
H=max(0, floor((s−1)/2)−1),     K=2^max(0,3H−s).
```
Then Q_n is irreducible whenever n≥2^14 K^6. Thus every fixed s permits only finitely many indices not covered uniformly in m,b, even when the earlier n≥4U₀³ sufficient condition cannot hold in this family (for example s=11 and b=1).

Proof: For the more general D,W,k in 3642, take d₂=min(s,j₂+1), with j₂=max(v₂(C)+1,s−v₂(C)), and write h=s−d₂. Thus 0≤h≤H, and W=2^h v for some v|m, because the local cube exponents have j_q∈{2,3} and odd squarefree blocks have j_q=1. Set r=D/W²=n/W³=2^{s−3h}b(m/v)³. Then r is a positive integer multiple of 1/K and r≥1/K. From 0<k<W, a=(W+k)/L∈ℕ, and a²(1+kD)=(W+k)², we get a² k r<4, hence r<4, k<4K and a²<4K. But the exact equality is
```
a² k r−1 = 2k/W + (k²−a²)/W².
```
The left side is an integer multiple of 1/K. If W>16K², the right side's absolute value is less than 8K/(16K²)+(16K²+4K)/(256K⁴)<1/K, so both sides vanish. This forces a²=2kW+k²>4K, a contradiction. Thus W≤16K² and n=rW³<4W³≤2^14 K^6. This is an explicit sufficient threshold, not an analysis of every smaller index at an arbitrary s.
