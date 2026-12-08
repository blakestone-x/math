# No solutions at dyadic exponent nineteen with exactly three odd primes

**Theorem.** No integer \(524288p^bq^cr^d\) with distinct odd primes \(p<q<r\) and positive exponents \(b,c,d\) belongs to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted proof for \(v_2(n)=19\); the normalization uses \(t=2^{20}\). Together with the preceding exponent exclusions, this forces divisibility by \(2^{20}=1048576\) within this three-distinct-odd-prime class.

* [Ordinary complement](v2-nineteen-other.md): the ordered sign gives \(p\le53\); no resonance \(p=A=20\) is possible. The marked top row is \(p=b=19\). Five non-top near pairs have an exact jointly frozen quadrant and only 481 thin prefixes.
* [Top-row high fringe](v2-nineteen-high.md): the potentially vast raw bound \(q\le118270563\) is reduced above \(q=521792\) to at most two consecutive integers per exponent pattern, hence at most one odd prime. The exact replay sees 67 prime tuples and no last-ceiling congruence survivor.
* [Top-row parity envelope](v2-nineteen-top-envelope.md): at \(p=b=19\), the valuations \(v_2(H,\sigma,2U)=(1,3,24)\) imply that a zero frozen last gap forces \(8\mid D\), where \(D=d+1\). The prime-ray divisor rules this out for large lower power. Integral tail comparisons then bound the smaller free exponent in both positive and negative mixed branches.
* [Top-row lower replay](v2-nineteen-top-lower.md): product bounds shorten the positive and bounded ranges, and the parity envelope allows exact slab-by-slab late intervals. Positive and bounded modes find no last-exponent intervals; late mode has 96 inverse terminal tests, all negative.

## Literal replay scopes

All checkers require Node.js 18+.

| Scope | Source and selectors | Selected counts |
|---|---|---:|
| Ordinary complement | [checker](verify_v2_nineteen_other.js), `lower`, `upper`, `near` | 4,676,204 ordinary mixed, 2,644,910 ordinary late, 2,422,981 bounded ceiling runs, 3,815 terminal tests |
| Top high | [checker](verify_v2_nineteen_high.js), no args | 1,850 factor patterns, 1,000 fringe integers, 67 prime tuples, no terminal equalities |
| Top exponent envelope | [checker](verify_v2_nineteen_top_envelope.js), no args | exact inequalities for all \(q\le521791\), no long-prime or exponent sweep |
| Top low | [checker](verify_v2_nineteen_top_lower.js), `positive`, `bounded`, `late 1` through `late 6` (or aggregate `late`) | 31,001 late prime supports; 33,905,940 affine \(D\)-values and 96 inverse terminal tests |

There are 3,911 terminal equality tests in total, all negative. The stated theorem does not cover four or more distinct odd prime factors or a larger dyadic exponent.
