# No solutions at dyadic exponent twenty-three with exactly three odd primes

**Theorem.** No integer \(8388608p^bq^cr^d\) with distinct odd primes \(p<q<r\) and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted proof for \(v_2(n)=23\). It does not classify larger dyadic exponents or integers with four or more odd prime factors. Together with the preceding exclusions, this forces divisibility by \(2^{24}=16777216\) in the exactly-three-distinct-odd-prime class.

* [Ordinary complement](v2-twentythree-other.md): the ordered sign restricts \(p\le67\), and the first-factor test separates the unique top row \(p=b=23\). Five positive mixed pairs and three negative mixed pairs need their own 519 and 477 thin prefixes respectively.
* [Full top-row fringe](v2-twentythree-top.md): the raw bound \(q\le446062187\) does not require a prime scan. A single two-integer fringe is proved on the *entire* former medium and high region, by using uniform unequal bounds for \(C,D\), a retained-tail sign, and the \(2\)-adic obstruction. It eliminates every positive mixed \(q\); the two residual prime bands need at most one odd prime per ordered exponent pattern.
* [Uniform fringe criterion](uniform-two-integer-fringe.md): a reusable lemma for other fixed prefixes under the stated exponent envelopes and nonvanishing conditions; no further classification claimed.

## Exact replay

Run Node.js 18+:

| Scope | Certificate and selectors | Exact coverage |
|---|---|---:|
| Isolated top row | [checker](verify_v2_twentythree_top.js), `medium` and `high` | 58,550 exponent patterns, 117,089 fringe integers, 9,251 prime tuples, 2,346 ordered odd last ceilings, zero modular survivors |
| Ordinary complement | [checker](verify_v2_twentythree_other.js), `lower`, `upper`, `near`, `negative` | 2,653,218 ordinary mixed pairs, 9,168,006 ordinary late pairs, 8,366,355 bounded ceiling runs, 3,500 terminal equality tests |

No terminal equality holds. The dyadic factor is \(8388608=2^{23}\) throughout, and the normalization is \(t=16777216=2^{24}\).
