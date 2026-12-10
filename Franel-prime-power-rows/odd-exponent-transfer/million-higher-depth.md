# Higher integer Franel exponents through one million multipliers at depth at least three

For every multiplier \(1\le a\le1{,}000{,}000\), every eligible odd prime \(p>a\), and **all** depths \(q\ge3\), there is **no** integer branch root \(m\ge2\). This extends the previous depth-three result through 10001, without enumerating primes up to a guessed ceiling. The statement is for higher integers; it does not assert independent first-moment, nonintegral, negative, depth-two or depth-one classifications.

Use the [Diophantine sparsity theorem](diophantine-sparsity.md), the [depth-two one-exponent theorem](depth-two-one-exponent.md), and the [real profile and parity obstruction](odd-signs-parity.md). Cases through multiplier 10001 are covered by [811](resonance-third-depth.md). Every remaining candidate has odd \(10003\le a<10^6\), \(k=a-2j\) positive odd, \(m^2>p>a\), and
\[
 km=M=\lfloor \pi a/2\rfloor,\qquad \pi a/2-M<(19+4\log a)/a .
\]
There are precisely 197 multipliers in this range passing the **conservative** Diophantine filter (outward Machin bounds and \(\log a<(7/10)\lceil\log_2 a\rceil\)). Since \(k<2\sqrt a\) and divides \(M\), only 637 divisor/exponent pairs are even possible.

For each pair the checker encloses \(g=am[-\log\cos(\pi/(2m))-D(k/a)]\) with 192-bit fixed-point integer arithmetic, evaluating the entropy by integer logarithms, and certifies its sign. The necessary strict window is
\[
        9/10 < F(V)=gV-\tfrac12\log(aV/m) <7/5,\quad V=p^{q-1}.
\]
If the lower enclosure already exceeds \(7/5\) at \(V=a^2\), with \(g>1/(2V)\), then \(F\) increases from there and the entire row is excluded. This happens in 602 cases. In all remaining 35 cases the same test succeeds at \(a^3\); thus **every** \(q\ge4\) is covered. For \(q=3,\ V=p^2\equiv1\bmod4\), the parity requirement \(j-1\equiv(aV-1)/2\bmod2\) forces \(k\equiv3\bmod4\), leaving only four rows. Their conservative inclusive prime brackets are
\[
\begin{array}{r|r|r|r}
 a & k & m & [p_{\min},p_{\max}]\\ \hline
 32311&3&16918&[32990,33721]\\
 32989&3&17273&[74522,76064]\\
 497547&3&260515&[553527,563354]\\
 895675&7&200989&[989578,1005978]
\end{array}
\]
To find each bracket, double an upper trial then bisect for the two inequalities in \(F(z^2)\). The lower edge uses the **upper** interval enclosure so no valid point is rejected; the upper edge uses the lower enclosure. An actual threshold crossing of either positive level is upwards only, since \(Vg=F(V)+\tfrac12\log(aV/m)>1/2\) at such a level for \(V\ge a^2\). The checker verifies positivity of the derivative at its upper bracketing witnesses.

Let \(\nu\) be the odd part of \(p-1\). Necessary adjacent sign ratios are \(((a-i)/i)^\nu\bmod p\); they must be real signs, with last left-half equality at \(i=j\). Trial primality, the final center block tests and a prefix reality check leave exactly 169 primes spread across the four rows, **all** \(p=3\bmod4\). Their ratios are therefore Legendre signs, reconstructed along the entire half row from a table of quadratic residues. The last equal pair is rechecked.

Finally the original transfer equality is tested exactly modulo 101, then 103: of 169 rows only two survive the first, and neither survives the second. Each child and parent residue is evaluated in two ways. One sums the differences of every pair of consecutive block prefixes directly using a most-significant-first traversal with factorial digit binomials. The other applies reflection at the middle and sums boundary corrections using a least-significant-first recurrence with Pascal digit binomials and independent digit-group size. More explicitly write \(F_T(K)=\sum_{r<K}(-1)^r\binom{aT-1}{r}^m\). Symmetry gives \(F_T(aT-K)=F_T(aT)-F_T(K)\). With \(b=(a-1)/2,\ w_0=1,\ w_i=w_{a-1-i}\), the folded sum is
\[
 H_T=F_T(aT)+\sum_{i=1}^b(-1)^{i-1}(w_{i-1}+w_i)(2F_T(iT)-F_T(aT)).
\]
These independent engines use Lucas' theorem, with each fixed chunk of base-\(\ell\) digits represented by its entire list of point weights and strict-prefix weights. For an additional most significant chunk \(d\), the lower-order recurrence updates its old strict prefix to \((\text{chunk prefix}(d))(\text{full lower total})+(\text{chunk weight}(d))(\text{old prefix})\); the most-significant-first evaluation instead accumulates contributions at successive first differing chunks. All large row-index and normalization exponents use BigInt; incrementing \(iT\) uses digit chunks with exact carries. All ordinary Number products are safe: \(p<5\cdot10^6\) even at the prime sieve's enforced guard, so modular squares and two modular factor products are below \(2.5\cdot10^{13}<2^{53}\); in the auxiliary fields the largest accumulated prefix has at most 13 contributions below \(131^3\) each, while whole-row signed sums have at most \(10^6\) terms of modulus below \(4\cdot131\). The scalar factor in the final comparison is \(2^{ma(p^3-p^2)}\). This completes the integer-root proof.

Run \`node verify-million-higher-depth.cjs\` and compare [the replay](million-higher-depth.out). It is a CPU-bound standalone script; allow several minutes for the dual child/parent replay. No assertion of literature priority.

## Rational-root corollary using earlier results

For these same parameters, the only rational zeros in the p-adic integers are the standard 0 and 1 tests. This follows by combining the higher-integer exclusion above with the [all-depth noninteger exclusion for multipliers through 4,205,000](odd-prime-windows-802.md), the [negative integer exclusion](three-integer-roots-783.md), and the [0 and 1 criteria](general-eventual-rational-798.md) with the [first-moment theorem from depth two](uniform-integer-depth-two-805.md). Explicitly, for a≥2, zero is a root in every odd branch; in an even branch it is a root exactly when the indicated cyclotomic sum of the block phases is zero. One is a root exactly when binom(a−1,i)^(e−1) ≡ (−1)^(i(e−1)) (mod p) for every 0≤i<a. The [a=1 case](first-two-even-rational-781.md) has the same tests at q≥3: zero only in odd branches, and one in every branch. This corollary does not claim any result about irrational roots or about depth one or two through a million.
