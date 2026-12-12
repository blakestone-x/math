# Periodic last-exponent masks for affine ceiling rays

This reduction moves unit-residue checks before a last-prime ceiling division. It preserves the entire exact affine exponent interval and its integer endpoints; it changes which exponent factors need a ceiling computed.

Fix a cofactor \(m\) with exact values \(H,S=\sigma(m),W=2U(m)\), and a known next prime \(v\nmid m\) with fixed exponent factor \(C=f+1\). Let the unknown last prime satisfy \(q<r\le R\) with \(q\ge v\). For its exponent factor \(D=d+1\), the [exact last-gap calculation](v2-sixteen-p17.md) gives an affine interval of eligible integer \(D\)'s, and a ceiling for each such \(D\). Every such interval can first be restricted by the following periodic local masks.

## Construct the allowed residues of \(D\)

Choose odd moduli \(m_i\) with respect to which \(v\) and every possible prime \(r\) are units. For example, if \(r>v>11\), \(m_i=5,7,9,11\) are usable. For \(m_i\) write \(P_i=m_i\varphi(m_i)\). Use the **unscaled** local factors
\[
 h_E(x)=\sum_{j=0}^{E-1}(j+1)x^j,\qquad
 s_E(x)=\sum_{j=0}^{E-1}x^j,\qquad
 u_E(x)=E x^{E-1}
\]
at exponent \(E-1\). For \(x\) a unit, their residues modulo \(m_i\) are periodic in \(E\) with period \(P_i\), by [the weighted-block identity](v2-twentyfive-window.md). For each \(m_i\) precompute the allowed positions \(j\bmod P_i\) where there is at least one unit \(r_0\bmod m_i\) satisfying
\[
 H h_C(v)h_j(r_0)+S s_C(v)s_j(r_0)\equiv W u_C(v)u_j(r_0)\pmod{m_i}.
\]
Cache the result for \(C\bmod P_i\) at that fixed prefix and \(v\). Here \(j=0\) represents positive multiples of the period, whose local residues are all zero. If no residue is allowed for a modulus, the entire column is impossible. If all residues are allowed, that modulus can be ignored. This is a necessary condition only: permitting a different unit residue \(r_0\) for each modulus cannot erase any true last prime.

## Jump over incompatible exponent factors, then over exact ceiling runs

For each nontrivial periodic mask define \(\delta_i(D)\) to be the distance from \(D\) to the next integer allowed by that mask, with \(\delta_i(D)=0\) if \(D\) is allowed. Its values for one period are obtained by reading two consecutive copies of the mask from right to left. If \(\max_i\delta_i(D)>0\), one of the masks rejects every integer from \(D\) up to, but not including, \(D+\max_i\delta_i(D)\). Advance directly there and recheck. Stop if the interval ends. Thus no compatible exponent is skipped, and the first integer found is accepted by all masks.

Starting from that first compatible exponent, compute the exact last ceiling \(r\) and the inclusive end of the full [constant-ceiling run](v2-sixteen-p17.md) in the affine interval. For a nondegenerate inverse ray there is at most one exponent factor \(D_*\) in the run to test; require that it also passes every periodic mask. In the both-zero inverse case the usual exact test at the current compatible exponent is retained. Then advance to the first compatible exponent *after* the run endpoint. The interval can include incompatible factors inside a constant run: they do not require separate divisions, and testing the only possible inverse exponent (if compatible) suffices. The next run need not start at the first integer of an exact-ceiling run if earlier integers in it were already ruled out by residues.

If using [surrogate weights](surrogate-ceiling.md), they are only for the affine ceiling, not for these congruences. Construct the masks from the true prefix \(H,S,W\) and the exact modular local sums at \(v,C\); reconstruct the true cofactor on a last-base survivor before testing its inverse.

## Verified dyadic-exponent twenty-six comparison

The [a26 verifier](verify_v2_twentysix_three_odd_primes.js) uses this mask with \(5,7,9,11\), and exposes `negative 1 --plain-d` with these masks disabled. Both comparison modes start with exactly 6,852,925 integers in their affine \(D\) intervals on the hard \((29,379),(29,383),(29,389)\) prefixes. The plain calculation executes 4,927,464 ceiling runs, versus 1,140,229 with the masks. There are 262 plain inverse terminal tests and 42 after the masks, all failing. Different terminal-test counts are expected because impossible exponent factors are removed beforehand; any actual solution has its last prime as a unit witness and survives both computations.