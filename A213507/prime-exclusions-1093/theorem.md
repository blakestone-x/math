# Prime nondivisibility and exact prime periods for A213507

The [A213507](https://oeis.org/A213507) conjecture holds for all indices: no term is divisible by any of
```
2, 5, 13, 29, 31, 37, 41, 43, 53, 71, 97.
```
Furthermore the sequence has least period 2p modulo every odd prime p, and is constant 1 modulo 2. For each prime p, whether p divides any term is determined by the first p terms. The complete list through 251 of primes that divide no term is
```
2, 5, 13, 29, 31, 37, 41, 43, 53, 71, 97, 107, 109, 137,
151, 163, 167, 179, 181, 191, 197, 239, 251.
```
This is a finite exact prime classification, not a claim about primes above 251. The general period-divisibility congruence was established in prior work by [Peter Bala](https://oeis.org/A047974/a047974_1.pdf), 2017, and is recorded in the [OEIS entry](https://oeis.org/A213507/internal). The prime result below also has an independent short proof by colored permutations.

## A prime-cycle action

Let C_k be the kth Catalan number. By the exponential formula, the defining exponential generating function exp(sum of C_k x^k/k) counts permutations whose k-cycles can each be colored in C_k ways. On the n+p labels, cyclically relabel the last p labels by a p-cycle σ. Orbits outside the fixed colored permutations have size p.

The underlying permutation of a fixed colored object commutes with σ. It must preserve the set of n fixed labels and the set of p moved labels; on the latter it is a power of σ. The identity power has C_1^p=1 coloring. Each of the p−1 remaining powers is a single p-cycle and contributes C_p colorings. Each color is constant on the corresponding cycle and relabeling transports it unchanged. Therefore
```
a(n+p) ≡ a(n) (1 + (p−1) C_p) ≡ −a(n) (mod p),
```
because C_p = binom(2p,p)/(p+1) ≡ 2 modulo p by the coefficient of x^p in (1+x)^(2p) ≡ (1+x^p)^2; the calculation includes p=2. Iterating gives a(qp+r) ≡ (−1)^q a(r). This proves parity, and for odd p the least period must divide 2p. A least period divides every period (apply division with remainder to the periods); p is not a period since a(0)=1 and a(p)≡−1, and 2 is not a period since a(2)=3 differs from a(0) modulo p. Hence the least period is exactly 2p. For a squarefree odd modulus the exact period is twice the modulus by the Chinese remainder theorem; for an even squarefree modulus with an odd factor it is the modulus itself, since the parity period is one.

## Finite certificate

The residue products of the first p terms modulo each of the eleven primes in the displayed order are
```
1, 4, 5, 4, 7, 32, 5, 19, 27, 42, 24.
```
Their nonvanishing proves the all-index claim by the shift congruence. More generally every zero residue r modulo p gives exactly the zero index class n≡r mod p, so the complete zero data in the replay also give the densities for these 54 primes.

To reproduce, run `python3 verify.py`. From A'(x)=A(x)Σ_{k≥1} C_k x^(k−1), the exact integer recurrence is
```
a(n) = Σ_{k=1}^n [(n−1)!/(n−k)!] C_k a(n−k),    a(0)=1.
```
For n<p, the direct recurrence for normalized coefficients b(n)=a(n)/n! modulo p is n b(n)=Σ C_k b(n−k). The two forms are implemented separately and agree, including the canonical 20-term prefix and full first periods for all primes checked. The Catalan factor in the entry's displayed August 2026 recurrence should depend on the summation index: with k running from 0 to n−1 it is C_(k+1), as the entry's Maple implementation already has it. For example a(2)=3, whereas the literal printed factor C_n would give 4.
