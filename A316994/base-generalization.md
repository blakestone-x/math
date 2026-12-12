# The binary-substring permutation theorem in every base

Fix an integer base B≥2 and any finite list of distinct positive integers. After the seed, at sum S choose the least unused positive x whose ordinary base-B expansion is a contiguous word in S+x. A continuation can stop if no legal value exists.

**Theorem.** Every infinite continuation is a permutation of the positive integers. Moreover, if at any stage the integer floor(S/(B−1)) exceeds both 2B and the largest seed value, the continuation from that stage cannot stop. The result does not say that every small seed continues in every base: at B=3 the seed (2,1) stalls. Indeed for its sum S=3 the possible one-digit positive values are both used. A longer legal x would have to occur as a suffix of x+3 or as a word with at least one trailing digit; the former requires divisibility of 3 by at least 9 and the latter requires x+3≥3x, both impossible for x≥3.

## Availability after a finite threshold

Put x=floor(S/(B−1)). It is legal because S+x=Bx+v with 0≤v<B−1, making x a prefix. If x exceeds both 2B and the largest seed value, it was not used in the seed. An earlier selection with at least one trailing digit in some occurrence would have produced a sum at least Bx>S; the inequality follows from S≤(B−1)x+B−2. An earlier suffix occurrence would make the sum just before that selection divisible by B to the power of the word length of x. Consequently every positive integer u<x was legal at that selection as a suffix, so all were already used. But then S≥x(x+1)/2>(B−1)x+B−2, again impossible. Thus x is unused and the greedy next choice is at most S/(B−1). The threshold persists as S increases.

## Reduction to the permutation argument

The [binary proof](permutation.md) extends with the following precise changes. Suppose k is omitted in an infinite continuation. It is eventually never legal, because whenever it is legal a distinct smaller term must be chosen. For large H take the step crossing kB^H in S+k; the new sum plus k is at least (k+1)B^H, since otherwise k is its prefix. The jump exceeds B^H, and the preceding bound on the chosen term gives (B−1)B^H<S<kB^H. Thus along a subsequence, S/B^H tends to a positive value α with a next term bounded below on that scale. Call such α a state. Any integer power of B times a state is again a state.

Write D_e=B^e−1, and let I be the open cylinder having the base-B digits of k followed by one zero; its length is B^(−b−1), where b is the word length of k. For every state α and all large fixed e, the legal prefix floor(S/D_e) is smaller than the next term and was selected earlier. If B^j α/D_e modulo 1 lay in I, the corresponding bits of its earlier occurrence would display k and the buffer zero, with arbitrarily many digits below. Adding k cannot carry past that zero. This would make k legal infinitely often. Thus for all j≥0 the expression avoids I.

Use the same simultaneous van der Waerden coloring of the fractional parts B^j α_i. The progression identity
`(B^(h+(t+1)e)−B^(h+te))/D_e = B^(h+te)`
shows that the limiting rotations avoid I. As in the binary proof, there is a fixed Q=lcm(1,...,B^(b+1)) such that for every rational integer combination of finitely many states, the part of its reduced denominator coprime to B divides Q.

For clarity, one arithmetic adjustment matters: if d is prime and 0<r<2d with r≠d, then gcd(D_r,D_d)=B−1, not 1. This fixed factor is harmless. Recovering the earlier selections of legal prefixes produces states of the form A+D_rγ/D_d, with A in Z[1/B] and 0<r<d. The suffix case is excluded by the same quadratic lower bound used above. A rational state γ=p/q would now produce a rational state whose denominator part coprime to B is at least D_d/((B−1)|p|), impossible for arbitrarily large prime d. Two states differing by a nonzero integer u are likewise impossible: their two derived prefix states give an integer combination equal to an element of Z[1/B] plus D_r D_s u/D_d, with denominator part at least D_d/((B−1)^2 |u|).

Finally scale an irrational state to γ=U+y with U≥1 and 1/B<y<1. For large fixed prime d the internal word floor((S−UB^H)/D_d) has length exactly H−d; adding it to S places that word immediately before d trailing digits. Recovering its earlier selection gives a state T=C+D_s y/D_d, with C in Z[1/B] and 0<s<2d. If s=d, the earlier word-length identity makes C integral, and the earlier resulting sum is at most the current one, so C+B^d y/D_d≤U+y and C<U. This would give two states differing by a nonzero integer. Otherwise gcd(D_s,D_d)=B−1. Combining with the derived prefix state P=A+D_rγ/D_d gives D_s P−D_r T in Z[1/B]+D_r D_s U/D_d, again with unbounded denominator part coprime to B. This contradiction rules out omission.

The proof is classical, not a finite search or a formalization.

Run `python3 verify_base_generalization.py` and compare [base-verification.txt](base-verification.txt) for exact finite checks of the prefix bound, base-word legality, higher-base stalls, and the adjusted Mersenne gcd identity. These checks complement the proof rather than establish the asymptotic argument.
