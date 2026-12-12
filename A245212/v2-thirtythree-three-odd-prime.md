# No solutions at dyadic exponent thirty-three with exactly three odd primes

**Theorem.** No \(8589934592p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted exclusion only at \(v_2(n)=33\) and exactly three distinct odd prime factors.

Use \(H(n)=\sum_{e\mid n}e\tau(e),\,S(n)=\sigma(n),\,U(n)=n\tau(n)\) and the identity \(H+S=2U\). The [ordered normalization](three-odd-prime.md) has
\[
 A=34,\quad t=17179869184,\quad G=566935683073,\quad J=17179869183,\quad U(2^{33})=292057776128,\qquad \alpha=G/t.
\]
The original dyadic factor is \(2^{33}=8589934592\), not \(t\). The necessary ordered sign \(\alpha L_pL_qL_r>A\) gives \(p\le97\), since at \((101,103,107)\) the exact product is \(631068014477900833/18574874561740800<34\). Neither \(a=33\) nor \(A=34\) is prime, so there is no prime-top row or resonance.

## Prescribed first factors

The necessary \(\alpha h_p(b)<A\) eliminates \(p=3,5,7,11,13\), and bounds \(b\le1,1,2,5,10\) for \(p=17,19,23,29,31\) respectively. The [positive-offset floors](positive-offset-floors.md) for \(p=29,b=5\) and \(p=31,b=10\) give exact mixed-crossing floors \(1366\) and \(10200\), and initial product floors 7 and 29 before parity. The [new ordered rational bound](positive-offset-ordered-bound.md), after parity \(CD\ge14,30\) respectively, gives \(q\le5420,336612\). The exact ordered window is slightly sharper in the second case, \(q\le336598\), and agrees in the first. The checker independently verifies the strict prefix intervals and both comparisons at these endpoints.

Apply the [2-adic product floor](v2-twentyfour-parity.md) and the [known-\(q\) modular window](v2-twentyfive-window.md) for finite product cap at most 64 using \(3,5,7,9,11,13,25,27\). The [closed parity lemma](odd-first-parity.md) also explains the high floor 93 when \(p=31\) and \(b\) is odd. Overall, 14,362 of the 36,388 prime inputs survive the startup filters. The table shows the largest odd integer satisfying the strict ordered inequality, which is one below the full integer bound when the latter is even.

| \(p\) | \(b\) | \(F_2\) | Odd \(q\) cap | Prime inputs | Retained |
|---:|---:|---:|---:|---:|---:|
| 17 | 1 | 27 | 6,933 | 883 | 627 |
| 19 | 1 | 9 | 927 | 149 | 103 |
| 23 | 1 | 21 | 261 | 46 | 44 |
| 23 | 2 | 18 | 20,445 | 2,301 | 1,860 |
| 29 | 1 | 14 | 171 | 29 | 28 |
| 29 | 2 | 6 | 395 | 67 | 56 |
| 29 | 3 | 14 | 627 | 104 | 99 |
| 29 | 4 | 6 | 2,189 | 317 | 217 |
| 29 | 5 | 14 | 5,419 | 706 | 620 |
| 31 | 1 | 93 | 145 | 23 | 23 |
| 31 | 2 | 6 | 305 | 51 | 45 |
| 31 | 3 | 93 | 373 | 63 | 63 |
| 31 | 4 | 6 | 729 | 118 | 91 |
| 31 | 5 | 93 | 773 | 126 | 126 |
| 31 | 6 | 4 | 2,667 | 375 | 221 |
| 31 | 7 | 93 | 1,669 | 252 | 252 |
| 31 | 8 | 6 | 9,495 | 1,165 | 719 |
| 31 | 9 | 93 | 5,413 | 703 | 703 |
| 31 | 10 | 30 | 336,597 | 28,910 | 8,465 |

## Upper mixed partition

For \(p\ge37\) one has \(\alpha L_p<A\), and \(q\) is retained only while \(\alpha L_pL_q^2>A\). The mixed limit cannot equal \(A\): \(Gpq\) is odd but \(At(p-1)(q-1)\) is even. A negative mixed limit \(g/h<A\) gives \(r\le R=\lfloor(Ah-1)/(Ah-g)\rfloor\). At \(R<5000\) this yields 15,314 fully fixed supports; all other negative limits enter the eleven rows below. A positive mixed limit admits the first doubling cutoff \(E_0\) such that \(\alpha h_p(E_0)h_q(E_0)>A\), which forces \(b<E_0\) or \(c<E_0\). Use the ordinary mixed branch for \(E_0\le64\); the rest are the nineteen positive near pairs below. The `support` mode verifies the complete partition.

The [monotone endpoint estimates](v2-twentyone-three-odd-prime.md) and [signed doubly frozen-tail proof](v2-eighteen-near.md) exclude \(b\ge b_0,c\ge c_0\) in the following positive pairs. An exceptional \(r\mid2U_0\) divides the fixed exponent factor because the other prime factors are smaller than \(r\). The prefix ratio \(H_0/S_0\) exceeds that exponent factor, preserving the uniform nonvanishing argument. This leaves 1,014 positive thin-prefix calls.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+, C_+, D_+\) | Bit lengths \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 37, 347 | 55, 46 | 128 | 128; 631; 718 | 264, 256 |
| 37, 349 | 55, 46 | 128 | 128; 3,713; 3,800 | 279, 268 |
| 37, 353 | 55, 46 | 128 | 128; 1,233; 1,319 | 270, 260 |
| 37, 359 | 55, 46 | 128 | 128; 4,077; 4,163 | 280, 269 |
| 37, 367 | 55, 46 | 128 | 128; 1,266; 1,352 | 271, 261 |
| 37, 373 | 55, 46 | 256 | 256; 2,738; 2,902 | 279, 269 |
| 37, 379 | 60, 49 | 256 | 256; 8,393; 8,557 | 289, 277 |
| 37, 383 | 55, 46 | 256 | 265; 3,554; 3,717 | 282, 272 |
| 37, 389 | 60, 49 | 256 | 405; 9,335; 9,498 | 292, 280 |
| 37, 397 | 60, 49 | 512 | 1,580; 15,603; 15,920 | 300, 290 |
| 37, 401 | 65, 52 | 1,024 | 53,681; 106,933; 107,559 | 327, 319 |
| 41, 179 | 50, 43 | 128 | 128; 1,748; 1,848 | 268, 260 |
| 41, 181 | 55, 46 | 128 | 128; 5,726; 5,826 | 278, 268 |
| 41, 191 | 60, 49 | 512 | 19,498; 157,583; 157,955 | 322, 314 |
| 41, 193 | 65, 52 | 1,024 | 124,761; 170,961; 171,693 | 328, 323 |
| 43, 149 | 55, 46 | 128 | 128; 6,943; 7,048 | 278, 269 |
| 43, 151 | 55, 46 | 128 | 132; 24,252; 24,357 | 289, 278 |
| 43, 157 | 60, 49 | 512 | 42,774; 89,582; 89,973 | 318, 313 |
| 61, 73 | 50, 43 | 128 | 128; 128; 251 | 242, 242 |

The [negative endpoint spacing](v2-twenty-negative.md) and [uniform last-two-prime bound](uniform-last-two.md) give the next excluded quadrants \(b\ge b_*,c\ge c_*\), with 1,883 remaining negative thin-prefix calls. The checker uses affine last-prime inversion, not a scan to \(R\).

| \(p,q\) | \(R\) | \(b_*,c_*\) | \(U_0\) | Bit length of \(U\) | Short \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 37, 409 | 166,464 | 115, 68 | 1,750,830,785,958 | 153 | 45 |
| 37, 419 | 15,504 | 108, 64 | 1,750,830,785,958 | 143 | 42 |
| 37, 421 | 13,181 | 108, 64 | 995,841,261 | 142 | 42 |
| 37, 431 | 7,627 | 107, 63 | 217,434,405 | 139 | 41 |
| 37, 433 | 7,050 | 106, 63 | 639,251,796 | 139 | 41 |
| 37, 439 | 5,764 | 106, 62 | 159,009,780 | 138 | 41 |
| 37, 443 | 5,152 | 106, 62 | 179,275,074 | 138 | 41 |
| 41, 197 | 14,029 | 103, 72 | 1,282,154,775 | 140 | 47 |
| 41, 199 | 8,160 | 102, 71 | 1,750,830,785,958 | 137 | 46 |
| 43, 163 | 5,931 | 99, 73 | 156,893,740 | 135 | 47 |
| 59, 79 | 51,272 | 95, 88 | 1,750,830,785,958 | 142 | 57 |

## Bounded exact replay

Run [the complete checker](verify_v2_thirtythree_three_odd_primes.js) under Node.js 18+ with `support` and each of the 16 selectors below. The three \(p=31\) shards cover \(b=1\)–7, 8–9, and 10; `p29 1` covers \(b=1\)–5. `upper1` is \(p=37\) and `upper2` is \(p\ge41\). All retained supports use the [ordinary mixed and fixed checks](v2-five-three-odd-prime.md), [positive-prefix tail](v2-eighteen-other.md), [surrogate ceiling](surrogate-ceiling.md), [periodic jumps](periodic-exponent-mask.md), and [normalized modulo 32](normalized-two-adic-mask.md).

| Selector | Scope | Ordinary mixed pairs | Late patterns | Bounded inverse ceilings | Exact terminal tests |
|---|---:|---:|---:|---:|---:|
| `lower` | 2,634 retained ordered prefixes | 38,268 | 908,637 | 1,506 | 0 |
| `p29 1` | 1,020 retained ordered prefixes | 17,646 | 1,108,029 | 2,041 | 0 |
| `p31 1` | 821 retained ordered prefixes | 22,651 | 7,926 | 2,236 | 0 |
| `p31 2` | 1,422 retained ordered prefixes | 46,404 | 36,471 | 3,052 | 0 |
| `p31 3` | 8,465 retained ordered prefixes | 173,405 | 2,175,628 | 2,822 | 0 |
| `upper1` | 6,656 fixed and ordinary mixed | 2,579,829 | 0 | 23,988 | 2,060 |
| `upper2` | 8,658 fixed and ordinary mixed | 3,572,421 | 0 | 37,366 | 1,234 |
| `near 1` | 198 positive thin prefixes | 653,186 | 0 | 9,169 | 70 |
| `near 2` | 198 positive thin prefixes | 831,179 | 0 | 10,282 | 70 |
| `near 3` | 198 positive thin prefixes | 1,342,293 | 0 | 9,245 | 70 |
| `near 4` | 206 positive thin prefixes | 1,922,922 | 0 | 12,570 | 83 |
| `near 5` | 214 positive thin prefixes | 1,694,640 | 0 | 29,077 | 83 |
| `negative 1` | 521 negative thin prefixes | 0 | 0 | 284,676 | 21 |
| `negative 2` | 501 negative thin prefixes | 0 | 0 | 210,016 | 12 |
| `negative 3` | 510 negative thin prefixes | 0 | 0 | 254,042 | 13 |
| `negative 4` | 351 negative thin prefixes | 0 | 0 | 170,193 | 10 |
| **Total** | Entire ordered domain | **12,894,844** | **4,236,691** | **1,062,281** | **3,726** |

The bounded affine intervals contain 31,382,351 integer \(D\) values, and the residue masks reject 29,256,149 before division, separately from the equal-ceiling jumps. The 3,726 terminal equality tests are 3,055 fixed-support, 599 ordinary mixed, and 72 bounded inverse. All fail.
