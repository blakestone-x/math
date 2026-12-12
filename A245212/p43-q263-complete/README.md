# A245212: the q263 slice at exact valuation 36 is excluded

**Theorem.** There is no equality `H(n)+σ(n)=2nτ(n)` with `v₂(n)=36` and exactly three distinct odd prime divisors `43,263,r`, where `r>263`. The [original least-prime-43 arithmetic reduction](../p43-preflight/README.md) gives the strict necessary inequality `24r<407148`, with no restriction on the three positive exponents other than the proven owner bounds. This yields exactly 1,900 prime supports by trial primality. The [authenticated owner cover](../p43-q263-remainder/README.md) accounts for every one of them and gives disjoint integer windows for the surviving candidates.

| Certificate | Original ordinals | Supports | Windows | Slots |
|:--|:--|--:|--:|--:|
| [B1–4](../p43-q263-tranche-1-4/README.md) | 0–319 | 320 | 23,979 | 345,517 |
| [B5/K6](../p43-q263-open/smallest-exact-proof.md) | 397–399 | 3 | 508 | 13,142 |
| [B5–8 excluding B5/K6](../p43-q263-tranche-5-8/README.md) | 320–639 except 397–399 | 317 | 48,811 | 1,666,989 |
| [B9–12](../p43-q263-tranche-9-12/README.md) | 640–959 | 320 | 32,122 | 2,925,765 |
| [B13–20](../p43-q263-tranche-13-20/README.md) | 960–1599 | 640 | 25,297 | 2,955,011 |
| [B21/K1](../p43-q263-pilot/README.md) | 1600–1679 except 1611 | 79 | 28 | 259 |
| [Legacy isolated support](../p43-terminal-pilots/README.md) | 1611 | 1 | 1 | 1 |
| [Analytic tail](../p43-q263-tranche-13-20/tail-replay.ndjson) | 1680–1899 | 220 | 0 | 0 |
| **Total** | **0–1899** | **1,900** | **130,746** | **7,906,684** |

Every nonempty packet was excluded by authenticated exact arithmetic, with independent signed replay. The B1–20 certificates also include separate valuation-band audits without the exponent quotient or ordered signed gates. The prior singleton ordinal 1611 `(43,263,14173)` was excluded independently and then physically omitted from all subsequent owner scopes. The three tail blocks have no windows after the analytic reductions. Their canonical models, with the B21 model, were independently regenerated and byte-compared.

This closes q263 for this specified valuation and three-prime support pattern only. Together with the separate q269 and q271 proofs, it discharges all three negative-near second-prime cases in the pinned p43 partition. It does not settle other p43 branches, other 2-adic valuations, or the full A245212 conjecture.
