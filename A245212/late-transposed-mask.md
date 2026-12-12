# Transposed periodic masking in a late negative branch

Let \(H,S,W=2U\) be fixed prefix coefficients in A245212, \(v\) be the next prime, and \(r\) the last prime. For local exponent factors \(C,D\), write \((h_E(x),s_E(x),u_E(x))\) for the unnormalized local weighted sum, geometric sum, and \(Ex^{E-1}\). For each modulus \(m\) at which the two primes are units, the equation requires
\[
 Hh_C(v)h_D(r)+Ss_C(v)s_D(r)-Wu_C(v)u_D(r)\equiv0\pmod m .
\]
The periods from the [odd masks](periodic-exponent-mask.md) and [power-of-two mask](normalized-two-adic-mask.md) apply to both \(C\) and \(D\). For modulus 32 first divide \(H,S,W\) by their common power of 2. The late negative branch takes \(D\) fixed and varies \(C\), so precompute, for each \((v\bmod m,D\bmod P)\), the \(C\bmod P\) classes having at least one last-unit residue witness. This is the transpose of the existing fixed-\(C\) mask. A real solution provides a witness for every modulus separately; combining the necessary tests discards no solution. The cache is tied to the unchanged prefix coefficients, and no upper bound on the actual last prime is used by the masks. Apply the original late branch verification to every surviving pattern.

For \(a=31,p=31,b=30\), the [complement replay](verify_v2_thirtyone_other.js) uses moduli \(5,7,9,11,32\); the last prime exceeds all their prime factors. There are 2,164 distinct modular tables and 8,979,716 tested exponent patterns, of which 7,940,253 fail a witness. The same certified support domain, replayable as `p31 6 --plain-late`, has 4,686,218 calls materializing exact prefix powers without the mask, versus 544,315 with the mask. Neither run finds a ceiling reaching the exact late equality comparison.
