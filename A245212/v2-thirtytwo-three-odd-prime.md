# No solutions at dyadic exponent thirty-two with exactly three odd primes

**Theorem.** No integer \(4294967296p^bq^cr^d\) with distinct odd primes \(p<q<r\) and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted exclusion for \(v_2(n)=32\) and exactly three distinct odd prime factors.

For \(H(n)=\sum_{e\mid n}e\tau(e), S(n)=\sigma(n), U(n)=n\tau(n)\), the identity is \(H+S=2U\). The [ordered normalization](three-odd-prime.md) uses
\[
 A=33,\quad t=8589934592,\quad G=274877906945,\quad J=8589934591,\quad U(2^{32})=141733920768,\qquad \alpha=G/t .
\]
The necessary \(\alpha L_pL_qL_r>A\) implies \(p\le89\), because the first excluded triple \((97,101,103)\) gives exactly \(55475364399407399/1682252790497280<33\). The original dyadic factor is \(2^{32}\), not \(t\). Neither the resonance \(p=A\) nor a prime top row \(p=a\) occurs.

## Prescribed first-prime rows

The necessary \(\alpha h_p(b)<A\) eliminates \(p=3,5,7,11,13\), and limits \(b\le1,1,2,7,15\) at \(p=17,19,23,29,31\). The endpoint rows \(p=29,b=7\) and \(p=31,b=15\) are also explained by the [general positive-offset floor theorem](positive-offset-floors.md). Their exact mixed crossing floors are 6,468 and 14,850, and the product floors from \(S/\Delta\) alone are 26 and 30. The checker verifies these strict rational intervals at the endpoint prefixes.

The [pair parity floor](v2-twentyfour-parity.md) and [known-\(q\) window](v2-twentyfive-window.md) with unit moduli \(3,5,7,9,11,13,25,27\) when the product cap is at most 64 further reduce the ordered support. For \(p=31\) and \(b\) odd, the [odd-first parity lemma](odd-first-parity.md) forces \(CD\ge93\). The table uses the largest odd \(q\) at the strict ordered cutoff (one less than the integer cutoff if even). Overall 14,978 prime inputs are retained from 40,300.

| \(p\) | \(b\) | \(F_2\) | Odd \(q\) cap | Prime inputs | Retained |
|---:|---:|---:|---:|---:|---:|
| 17 | 1 | 14 | 3,139 | 439 | 292 |
| 19 | 1 | 9 | 661 | 113 | 83 |
| 23 | 1 | 21 | 233 | 42 | 38 |
| 23 | 2 | 10 | 3,779 | 517 | 410 |
| 29 | 1 | 14 | 157 | 27 | 25 |
| 29 | 2 | 6 | 337 | 58 | 52 |
| 29 | 3 | 14 | 487 | 83 | 81 |
| 29 | 4 | 6 | 1,109 | 176 | 161 |
| 29 | 5 | 14 | 1,565 | 236 | 195 |
| 29 | 6 | 6 | 41,791 | 4,359 | 1,078 |
| 29 | 7 | 27 | 214,935 | 19,198 | 3,246 |
| 31 | 1 | 93 | 135 | 21 | 21 |
| 31 | 2 | 6 | 269 | 46 | 40 |
| 31 | 3 | 93 | 317 | 55 | 55 |
| 31 | 4 | 6 | 551 | 90 | 85 |
| 31 | 5 | 93 | 571 | 94 | 94 |
| 31 | 6 | 4 | 1,223 | 189 | 146 |
| 31 | 7 | 93 | 945 | 149 | 149 |
| 31 | 8 | 6 | 1,797 | 267 | 212 |
| 31 | 9 | 93 | 1,553 | 234 | 234 |
| 31 | 10 | 6 | 3,689 | 503 | 422 |
| 31 | 11 | 93 | 2,719 | 386 | 386 |
| 31 | 12 | 6 | 13,545 | 1,592 | 702 |
| 31 | 13 | 93 | 5,853 | 758 | 758 |
| 31 | 14 | 12 | 61,445 | 6,169 | 1,514 |
| 31 | 15 | 93 | 43,197 | 4,499 | 4,499 |

## Upper mixed partition \(p\ge37\)

In these rows \(\alpha L_p<A\); the possible \(q>p\) satisfy \(\alpha L_pL_q^2>A\). The mixed limit cannot equal \(A\) because \(Gpq\) is odd and \(At(p-1)(q-1)\) even. In a negative pair with limit \(g/h<A\), \(r\le R=\lfloor(Ah-1)/(Ah-g)\rfloor\). With \(R<5000\) we enumerate the 11,403 fully fixed ordered supports directly. For larger \(R\), use the seven negative near pairs below. In a positive pair choose the first power of two \(E_0\) with \(\alpha h_p(E_0)h_q(E_0)>A\); some exponent \(b\) or \(c\) is below \(E_0\). When \(E_0>64\) this gives the fourteen positive near pairs below, otherwise use ordinary mixed. The `support` mode asserts the entire partition.

Apply the [monotone mixed endpoints](v2-twentyone-three-odd-prime.md) and [signed doubly frozen tails](v2-eighteen-near.md) on the positive near pairs. If the exceptional \(r\) divides \(2U_0\), it divides the fixed exponent factor, which is smaller than \(H_0/S_0\); the other factors of \(2U_0\) cannot be the last prime. The exact retained-power comparisons exclude \(b\ge b_0,c\ge c_0\), leaving 1,014 thin prefixes.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+, C_+, D_+\) | Bit lengths \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 37, 263 | 55, 46 | 128 | 128; 1,402; 1,493 | 266, 256 |
| 37, 269 | 60, 49 | 128 | 128; 105,572; 105,663 | 303, 287 |
| 37, 271 | 55, 46 | 128 | 128; 3,283; 3,374 | 273, 263 |
| 37, 277 | 55, 46 | 128 | 166; 13,850; 13,940 | 286, 274 |
| 37, 281 | 55, 46 | 256 | 256; 4,506; 4,678 | 278, 268 |
| 37, 283 | 55, 46 | 256 | 302; 4,463; 4,635 | 279, 269 |
| 37, 293 | 65, 52 | 1,024 | 60,500; 61,988; 62,648 | 317, 311 |
| 41, 157 | 55, 46 | 128 | 143; 3,108; 3,211 | 269, 260 |
| 41, 163 | 60, 49 | 512 | 56,157; 32,514; 56,871 | 309, 306 |
| 43, 131 | 50, 43 | 128 | 128; 1,965; 2,073 | 263, 256 |
| 43, 137 | 60, 49 | 512 | 66,376; 51,116; 67,058 | 311, 308 |
| 47, 107 | 60, 49 | 256 | 146,766; 169,709; 169,930 | 321, 318 |
| 53, 83 | 50, 43 | 128 | 159; 587; 711 | 251, 248 |
| 59, 73 | 60, 49 | 512 | 49,347; 36,921; 49,897 | 304, 303 |

For the negative near pairs use the [endpoint-spacing theorem](v2-twenty-negative.md) and [uniform last-two bounds](uniform-last-two.md). Their exact cutoffs exclude \(b\ge b_*,c\ge c_*\) and check the remaining 1,199 thin prefixes without enumerating last primes.

| \(p,q\) | \(R\) | \(b_*,c_*\) | \(U_0\) | Bit length of \(U\) | Short retained \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 37, 307 | 9,088 | 105, 65 | 1,274,391,105 | 137 | 43 |
| 37, 311 | 6,576 | 104, 65 | 311,737,828 | 136 | 42 |
| 37, 313 | 5,791 | 103, 64 | 207,243,017 | 135 | 42 |
| 41, 167 | 13,695 | 101, 73 | 849,622,621,464 | 137 | 47 |
| 43, 139 | 47,817 | 102, 78 | 849,622,621,464 | 142 | 50 |
| 47, 109 | 20,493 | 97, 80 | 849,622,621,464 | 137 | 51 |
| 61, 71 | 17,325 | 90, 86 | 849,622,621,464 | 135 | 55 |

## Bounded replay

Run [the complete checker](verify_v2_thirtytwo_three_odd_primes.js) under Node.js 18+, first with `support`, then all 17 selectors below. The `p29` shards cover \(b=1\)–5, 6, and 7; the `p31` shards cover \(b=1\)–10, 11–13, and 14–15. `upper1` is \(p=37\), and `upper2` is \(p\ge41\). The [ordinary mixed routines](v2-five-three-odd-prime.md), [positive remainder cut](v2-eighteen-other.md), [surrogate affine ceilings](surrogate-ceiling.md), [periodic jump](periodic-exponent-mask.md), and [normalized modulo 32 mask](normalized-two-adic-mask.md) apply unchanged.

| Selector | Scope | Ordinary mixed pairs | Late patterns | Bounded inverse ceilings | Exact terminal tests |
|---|---:|---:|---:|---:|---:|
| `lower` | 823 retained prefixes | 12,339 | 551,064 | 1,006 | 0 |
| `p29 1` | 514 retained prefixes | 33,351 | 8,619 | 1,170 | 1 |
| `p29 2` | 1,078 retained prefixes | 12,252 | 38,214 | 3,160 | 0 |
| `p29 3` | 3,246 retained prefixes | 64,309 | 2,042,567 | 337 | 0 |
| `p31 1` | 1,458 retained prefixes | 92,680 | 6,527 | 7,377 | 1 |
| `p31 2` | 1,846 retained prefixes | 87,074 | 53,826 | 3,324 | 0 |
| `p31 3` | 6,013 retained prefixes | 309,935 | 4,622,723 | 13,410 | 2 |
| `upper1` | 4,264 fixed and ordinary mixed | 2,053,550 | 0 | 21,170 | 1,033 |
| `upper2` | 7,139 fixed and ordinary mixed | 4,008,772 | 0 | 45,060 | 1,067 |
| `near 1` | 206 positive thin prefixes | 827,166 | 0 | 13,488 | 11 |
| `near 2` | 198 positive thin prefixes | 1,227,013 | 0 | 14,204 | 14 |
| `near 3` | 198 positive thin prefixes | 1,619,761 | 0 | 17,475 | 19 |
| `near 4` | 214 positive thin prefixes | 533,115 | 0 | 47,125 | 6 |
| `near 5` | 198 positive thin prefixes | 326,998 | 0 | 39,276 | 8 |
| `negative 1` | 500 negative thin prefixes | 0 | 0 | 230,399 | 12 |
| `negative 2` | 525 negative thin prefixes | 0 | 0 | 278,874 | 20 |
| `negative 3` | 174 negative thin prefixes | 0 | 0 | 158,656 | 15 |
| **Total** | Entire ordered domain | **11,208,315** | **7,323,540** | **895,511** | **2,209** |

The bounded affine intervals contain 24,388,044 integers \(D\), of which 22,679,510 fail residue masks before division, separately from equal-ceiling jumps. The 2,209 terminal equality tests are 2,017 fixed-support tests, 122 ordinary mixed, and 70 bounded inverse. All fail.
