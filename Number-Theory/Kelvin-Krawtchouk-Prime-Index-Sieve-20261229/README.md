# Arithmetic sieve for binary Krawtchouk integer zeros: normalized prime indices in degrees 9–30

**Status:** complete restricted theorem, internally independently audited. No general resolution, formalization, external acceptance or settled priority.

## Source and prior literature

[John C, MathOverflow 515696](https://mathoverflow.net/questions/515696/if-2f-1-k-a-ab2-0-for-integers-a-b-k-must-min-a-ab-2k-le8), 2 October 2026, asks for nonvanishing of normalized binary Krawtchouk coefficients in the region A≤k≤(A+B)/2 and min(A,A+B−2k)≥9. Earlier [related question 506180](https://mathoverflow.net/questions/506180/when-must-all-the-coefficients-1-xa1xb-not-be-0) and [Formal Conjectures PR 12691](https://github.com/google-deepmind/formal-conjectures/pull/12691) give context. Symmetries normalize parameters; our assumption is **prime normalized k**, not necessarily prime before normalization.

Classical integral-root and modular congruence results by Chihara–Stanton ([1990](https://www-users.cse.umn.edu/~stant001/PAPERS/krlaur.pdf)), Habsieger–Stanton ([1993](https://www-users.cse.umn.edu/~stant001/PAPERS/krhab.pdf)), and Krasikov–Litsyn ([1996](https://doi.org/10.1006/jcta.1996.0038), §6 digit modular congruence and shift lemmas) are important antecedents. The elementary leading modular obstruction is classical; the divided-by-k residue and explicit finite prime-index degree sieve are the scope here. Targeted primary literature search and independent referee inspection did not locate this precise restricted result; priority remains provisional.

## Theorem 1: large-prime-factor sieve
Let a≥2, k≥a, t=N−2k≥1, N=2k+t. Set 
P_a(k,t)=[z^a](1−z²)^k(1+z)^t.
Binary Krawtchouk duality binom(N,a)K_k(a;N)=binom(N,k)K_a(k;N) follows by termwise identity counting intersection size j; both binomial coefficients positive. Thus this P_a is zero iff original target K_k(a;N) zero. 
Suppose p is a prime divisor of k with p>floor(a/2) and t<p. If t≥a, P_a(k,t)≠0. If 1≤t<a and P_a(k,t)=0, then p divides numerator of the strictly positive rational number
R(a,t)=sum_{j=1}^{floor(a/2)} binom(t,a−2j)/j,
in reduced fraction (zero binomial if out of range). Therefore every zero whose k contains a prime factor larger than max{floor(a/2),t} has that prime in a finite, explicit degree-dependent exceptional list (over 1≤t<a; use 9≤t<a in source conjecture). Removing t<p does not follow from this proof.

Proof: P_a(k,t)=Σ_{j=0}^{floor(a/2)}(−1)^j binom(k,j)binom(t,a−2j). For j≥1, j<p, hence p-divisibility of k implies binom(k,j) divisible by p, so P≡binom(t,a) mod p. When a≤t<p, latter is p-unit. Otherwise t<a, constant term j0 vanishes exactly. Divide P by k in p-local integers: binom(k,j)/k=(k−1)…(k−j+1)/j! ≡ (−1)^(j−1)/j mod p, each denominator p-unit. Hence P/k≡−R(a,t) mod p. If P=0 rationals, R≡0 mod p, equivalent numerator divisible by p. R>0: for a even, term j=a/2 has binom(t,0)=1; for a odd, term j=(a−1)/2 has binom(t,1)=t≥1. This excludes t=0 deliberately (odd degree center is a classical zero). No claim all primes on exceptional list yield zeros.

## Theorem 2: finite search for every fixed degree with prime index
For each fixed a≥9, all possible normalized source zeros with prime k≥a and t≥9 occur in explicit finite set:
(i) primes a≤k≤12(a−1), integers t≥9 satisfying t²≤4(a−1)(2k+t);
(ii) t∈{9,...,a−1}, primes k>12(a−1) dividing reduced numerator R(a,t).
Proof: write H_j(t,N)=j!K_j(k;N), with H_0=1,H_1=t. From differentiating generating function (1−z)^k(1+z)^(N−k) and multiplying by 1−z², coefficients give
H_{j+1}=t H_j−j(N−j+1)H_{j−1}.
For j up to a≤N, H_a equals characteristic polynomial of symmetric a×a Jacobi matrix with diagonal zero and offdiagonal at j (between indices j−1,j) sqrt(j(N−j+1)), j=1..a−1 (determinant expansion). Every eigenvalue |t|≤max row absolute sum≤2sqrt((a−1)N); direct eigenvector maximal-coordinate argument avoids external theorem. Thus t²≤4(a−1)(2k+t). If t≥k, this implies t²≤12(a−1)t, so k≤t≤12(a−1). Larger k implies t<k, and applying Theorem1 with p=k gives case(ii). Both sets explicit finite and independent of arbitrary N cutoff. A composite k with prime factor p larger than max{floor(a/2), 2(a−1)+sqrt(4(a−1)^2+8(a−1)k)} also satisfies the sieve's t<p condition by same bound. This arithmetic exclusion does not resolve all composite indices.

## Corollary: complete prime-index subclass in a=9,...,30
Ran exact integer certificate over all sets (i),(ii) for every a=9..30. Trial factorization uses BigInt, exact binomial/fraction arithmetic and recurrence H_a BigInt. Tested 158,251 small-candidate triples and 225 large-prime divisor triples; no zeros. Largest reduced R numerator 2,133,210,857, largest exceptional prime 464,728,883. Thus nonvanishing proved for every prime k and arbitrary N in these fixed 22 degrees, not just k≤ cutoff; all composite indices and larger degrees remain open by this method unless certificate extended. Earlier independent number arithmetic A≤25 run had 91,776 small and118 large, zero failures, consistent; BigInt A≤30 is authoritative. No assertion of general conjecture solution.


## Verification

Run [verify.js](verify.js) with Node. [Actual output](verification.txt) records 158,251 small and 225 large prime-divisor candidates, 158,476 total, 22 degrees, zero vanishing coefficients. Both independent referees reconstructed spectral radius, p-local first coefficient and finite search completeness and independently matched every row by direct binomial sums and independent denominator/factorization methods. Root ran the included script, independently observing the same output. These exact finite computations exhaust a provably finite candidate set for each normalized prime-index degree, certifying unbounded k/N, not a cutoff sweep. Composite normalized indices and larger degree cases remain open (the latter finite-reduced but not evaluated in this release). No machine-formalized theorem claimed.

