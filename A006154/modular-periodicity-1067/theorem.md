# Modular periodicity of ordered odd-block partitions (OEIS A006154)

Let a(n) count ordered partitions of an n-element labeled set into nonempty blocks of odd size, with a(0)=1. This is [OEIS A006154](https://oeis.org/A006154). Peter Bala's April 2023 conjecture in that entry is eventual periodicity modulo every positive integer.

**Theorem.** For an odd prime p and e≥1, a(n) modulo p^e has period p^(e−1)(p−1) from n=e (this is a period bound, not a least-period claim). Modulo 2^e, its least eventual period is exactly 2^e. For distinct positive odd integers n,m,
$$
v_2(a(n)-a(m))=v_2(n-m).
$$
In particular the odd-index residues permute the odd residue classes modulo 2^e, and the even-index terms eventually vanish modulo 2^e. Consequently a(n) is eventually periodic modulo every positive integer. Modulo 10 its least eventual period is 4 and starts at n=1 with residues 1,2,7,2.

## Factorial truncation and odd primes

Let T(n,k) count ordered odd-block partitions into exactly k blocks, including T(0,0)=1. Thus a(n)=Σ_k T(n,k) and T(n,k) is divisible by k!, since the action of permutations on the k distinct nonempty blocks is free. The labeled product rule gives the exponential generating function sinh(x)^k and expansion
$$
2^k T(n,k)=\sum_{j=0}^k(-1)^{k-j}\binom{k}{j}(2j-k)^n.
$$
Both the expansion and the recurrence used below are printed in Bala's [OEIS A196776](https://oeis.org/A196776); we do not claim them as new.

For a fixed modulus m, choose K with m dividing K!. Only columns k<K contribute. For m=p^e odd, division by 2^k is valid modulo m. If n≥e, an integer base divisible by p contributes zero modulo p^e; other bases are units and have period p^(e−1)(p−1) by Euler's theorem. This includes the k=0 column with the convention 0^0=1; when n≥e>0 it contributes zero. The claimed period follows after summing.

## Sharp powers of two and the isometry

Differentiating sinh(x)^k twice gives
$$
T(n+2,k)=k^2T(n,k)+k(k-1)T(n,k-2).
$$
For k=0,1 the second term is zero. Also T(n,k)=0 unless n and k have the same parity. Fix e and truncate at any K≥4 with 2^e dividing K!. For each parity separately, the step n→n+2 is multiplication by a lower bidiagonal integer matrix with diagonal k² and lower neighboring entry k(k−1) in row k. The recurrence does not depend on omitted columns.

On the even branch every entry of this matrix is even, hence for n≥2e even, a(n)=0 modulo 2^e. On the odd branch write the matrix as M=I+2B. Modulo 2, B has diagonal zero (odd squares are 1 modulo 8); a lower neighboring entry is k(k−1)/2, odd just when k≡3 mod4. No two successive lower entries are odd. Hence B²=0 modulo 2. Inductively
$$
M^{2^j}=I+2^{j+1}B_j,\quad B_j\equiv B\pmod{2}\qquad(j\ge 0).
$$
Indeed B_0=B and B_(j+1)=B_j+2^j B_j², whose added term is even also at j=0 because B² is even. The state vector at odd n is M^((n−1)/2) times the unit vector in coordinate k=1; it is congruent to that unit vector modulo 2. The sum of entries of B times that unit vector is odd, because the sole possibly odd entry is in row k=3, where it equals 3.

Since K can be chosen for any modulus, for any j≥0 and positive odd n we have
$$
a(n+2^{j+1})-a(n)\equiv2^{j+1}\pmod{2^{j+2}}.
$$
For any positive even difference m−n=2^{j+1}u with u odd, sum u such differences, giving exactly the displayed valuation. In particular, all odd-index values are odd (their state is the unit vector mod 2). Any eventual period must therefore be even, since even-index values are eventually even; and the valuation identity forces an even period to be divisible by 2^e. The identity also supplies period 2^e on odd indices, while the even subsequence is zero from n≥2e. Thus 2^e is exact, and the valuation identity gives the claimed permutation of the odd classes.

## All moduli, mod 10, and scope

Combine the prime-power periods by the Chinese remainder theorem. For m=2^b∏p^e, one admissible period is the least common multiple of 2^b (omit if b=0) and the odd prime-power bounds; it holds from max(0,2b−1,all odd prime exponents), omitting irrelevant bounds. The modulus 1 case is constant. For 10 this gives period 4 from n=1; the first four terms there are 1,2,7,32, and the residues are not invariant under shift by 2. Their cycle therefore has least period 4, and a(0)=1 differs from a(4)=2 modulo 10, so n=1 is the earliest starting index.

This is a proof for the ordered odd-block model, not the unordered even-block sequence [A005046](https://oeis.org/A005046), whose modular periodicity was separately proved by Wang and Dong (2026). Targeted searches of the canonical entries and linked references did not locate an earlier statement of this exact A006154 result; that is not a priority claim. See the checker for independent finite tests using the first-block recurrence, column formula, and exact modular matrix operations; the proof above is not conditional on those tests.
